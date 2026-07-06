import 'package:flutter/material.dart';

void main() {
  runApp(const BuzelExchangeApp());
}

class BuzelExchangeApp extends StatelessWidget {
  const BuzelExchangeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BUZEL EXCHANGE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const ExchangeDashboard(),
      },
    );
  }
}

class ExchangeDashboard extends StatelessWidget {
  const ExchangeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('BUZEL EXCHANGE'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Text(
                'Welcome back!',
                style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),

              // Wallet Section
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text('Wallet Balance', style: textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        '\$0.00',
                        style: textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.arrow_downward),
                            label: const Text('Deposit'),
                          ),
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.arrow_upward),
                            label: const Text('Withdraw'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Buy'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Sell'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Market Prices
              Text('Market Prices', style: textTheme.titleLarge),
              const SizedBox(height: 16),
              _buildCryptoTile(
                name: 'Bitcoin',
                symbol: 'BTC',
                icon: Icons.currency_bitcoin,
                color: Colors.orange,
              ),
              _buildCryptoTile(
                name: 'Ethereum',
                symbol: 'ETH',
                icon: Icons.monetization_on,
                color: Colors.blueAccent,
              ),
              _buildCryptoTile(
                name: 'Tether',
                symbol: 'USDT',
                icon: Icons.attach_money,
                color: Colors.green,
              ),
              const SizedBox(height: 32),

              // Recent Transactions
              Text('Recent Transactions', style: textTheme.titleLarge),
              const SizedBox(height: 16),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Text(
                    'No recent transactions',
                    style: textTheme.bodyLarge?.copyWith(color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCryptoTile({
    required String name,
    required String symbol,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(name),
        subtitle: Text(symbol),
        trailing: const Text(
          '--.--',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
