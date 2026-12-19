import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../routes.dart';
import 'bloc/home_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Компьютерные сети'),
        centerTitle: true,
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        // Перестройка UI при каждом изменении состояния блока.
        builder: (context, state) {
          return switch (state) {
          // initial — ничего не загружено, показываем кнопку.
            HomeInitial() => Center(
              child: ElevatedButton(
                onPressed: () =>
                    context.read<HomeBloc>().add(const LoadTermsEvent()),
                child: const Text('Показать термины'),
              ),
            ),
          // loading — индикатор загрузки.
            HomeLoading() => const Center(child: CircularProgressIndicator()),
          // error — сообщение об ошибке.
            HomeError(:final message) => Center(child: Text(message)),
          // loaded — список терминов с картинками.
            HomeLoaded(:final terms) => terms.isEmpty
                ? const Center(child: Text('Список терминов пуст'))
                : ListView.builder(
              itemCount: terms.length,
              itemBuilder: (context, index) {
                final term = terms[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        term.image,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                        const Icon(Icons.image_not_supported),
                      ),
                    ),
                    title: Text(term.title),
                    subtitle: Text(term.shortDescription),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        Routes.detail,
                        arguments: term,
                      );
                    },
                  ),
                );
              },
            ),
          };
        },
      ),
    );
  }
}
