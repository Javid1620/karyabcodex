import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/job_provider.dart';
import 'job_details_screen.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JobProvider>();
    final items = provider.favourites;

    if (items.isEmpty) {
      return const Center(child: Text('No favourite jobs yet.'));
    }

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final job = items[index];
        return ListTile(
          title: Text(job.title),
          subtitle: Text(job.company),
          trailing: IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => context.read<JobProvider>().toggleFavourite(job.id),
          ),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => JobDetailsScreen(job: job)),
          ),
        );
      },
    );
  }
}
