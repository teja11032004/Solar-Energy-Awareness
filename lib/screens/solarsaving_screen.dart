import 'package:flutter/material.dart';

class SolarSavingScreen extends StatefulWidget {
  const SolarSavingScreen({super.key});

  @override
  State<SolarSavingScreen> createState() => _SolarSavingScreenState();
}

class _SolarSavingScreenState extends State<SolarSavingScreen> {
  final TextEditingController _billController = TextEditingController(text: '5000');
  final TextEditingController _avgUnitsController = TextEditingController(text: '23');

  final List<String> _states = <String>[
    'Andhra Pradesh',
    'Telangana',
    'Karnataka',
    'Tamil Nadu',
    'Maharashtra',
    'Gujarat',
  ];

  final List<String> _pumpCapacities = <String>['3 HP', '5 HP', '7.5 HP', '10 HP'];

  String _selectedState = 'Andhra Pradesh';
  String _selectedCapacity = '5 HP';
  double _usageHours = 8.0;

  bool _showReport = false;
  Map<String, num> _reportData = {};

  // Derived values
  double get _monthlyBill => double.tryParse(_billController.text.replaceAll(',', '')) ?? 0;

  // Very simple model just to populate UI with realistic numbers
  Map<String, num> _calculate() {
    final double monthlySavings = (_monthlyBill * 0.84).clamp(0, double.infinity);
    final double annualSavings = monthlySavings * 12.0;

    // Assume base system cost scales mildly with capacity
    final Map<String, int> baseCostByCapacity = <String, int>{
      '3 HP': 180000,
      '5 HP': 240000,
      '7.5 HP': 320000,
      '10 HP': 390000,
    };
    final int systemCost = baseCostByCapacity[_selectedCapacity] ?? 240000;
    final double subsidy = systemCost * 0.60; // 60% subsidy
    final double investment = systemCost - subsidy;
    final double paybackYears = investment / (annualSavings == 0 ? 1 : annualSavings);

    // Environmental impact (very approximate): 0.7 tons CO2 saved per kW per year
    final Map<String, double> kwByCapacity = <String, double>{
      '3 HP': 2.2,
      '5 HP': 3.7,
      '7.5 HP': 5.6,
      '10 HP': 7.5,
    };
    final double capacityKw = kwByCapacity[_selectedCapacity] ?? 3.7;
    final double co2Saved = capacityKw * 0.7 * 3.2; // boost factor for pumps
    final int trees = (co2Saved * 14).round();

    return <String, num>{
      'monthlySavings': monthlySavings,
      'annualSavings': annualSavings,
      'paybackYears': paybackYears,
      'systemCost': systemCost,
      'subsidy': subsidy,
      'investment': investment,
      'co2Saved': co2Saved,
      'trees': trees,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC107),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(_showReport ? 'Your Solar Report' : 'Savings Calculator', style: const TextStyle(fontWeight: FontWeight.w700)),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _LanguageChip(),
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _showReport ? _buildReportView() : _buildCalculatorView(),
      ),
    );
  }

  Widget _buildCalculatorView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: <Color>[Color(0xFF1EC88A), Color(0xFF0EA86A)]),
              borderRadius: BorderRadius.circular(18),
              boxShadow: const <BoxShadow>[
                BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 6)),
              ],
            ),
            child: Row(
              children: const <Widget>[
                Icon(Icons.wb_sunny_rounded, color: Colors.white, size: 38),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Calculate Your Solar Savings', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                      SizedBox(height: 4),
                      Text('Get personalized estimates in 2 minutes', style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                Icon(Icons.lightbulb_rounded, color: Colors.white, size: 30),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _SectionCard(
            title: 'Current Electricity Usage',
            child: Column(
              children: <Widget>[
                _buildTextField(
                  controller: _billController,
                  label: 'Monthly Electricity Bill',
                  suffix: const Text('₹'),
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  controller: _avgUnitsController,
                  label: 'Average Daily Units (kWh)',
                  suffix: const Padding(
                    padding: EdgeInsets.only(right: 6),
                    child: Text('kWh'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Pump Details',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                DropdownButtonFormField<String>(
                  value: _selectedCapacity,
                  decoration: _inputDecoration('Pump Capacity'),
                  items: _pumpCapacities
                      .map<DropdownMenuItem<String>>((String e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (String? val) => setState(() => _selectedCapacity = val ?? _selectedCapacity),
                ),
                const SizedBox(height: 16),
                Text('Daily Usage Hours: ${_usageHours.toInt()} hours', style: const TextStyle(fontWeight: FontWeight.w600)),
                Slider(
                  min: 4,
                  max: 12,
                  divisions: 8,
                  label: _usageHours.toStringAsFixed(0),
                  value: _usageHours,
                  onChanged: (double v) => setState(() => _usageHours = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Location',
            child: DropdownButtonFormField<String>(
              value: _selectedState,
              decoration: _inputDecoration('State'),
              items: _states
                  .map<DropdownMenuItem<String>>((String e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                  .toList(),
              onChanged: (String? v) => setState(() => _selectedState = v ?? _selectedState),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF9800),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: () {
                FocusScope.of(context).unfocus();
                setState(() {
                  _reportData = _calculate();
                  _showReport = true;
                });
              },
              icon: const Icon(Icons.rocket_launch_rounded, color: Colors.white),
              label: const Text('Calculate My Savings', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportView() {
    final Map<String, num> data = _reportData;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const <BoxShadow>[
                BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 6)),
              ],
            ),
            child: Column(
              children: const <Widget>[
                Icon(Icons.celebration_rounded, size: 48, color: Color(0xFFEF5350)),
                SizedBox(height: 8),
                Text('Great News!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Text('You can save significantly with solar', style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _RowBigPill(
            background: const Color(0xFF2ECC71),
            label: 'Monthly Savings',
            value: '₹${_formatNumber(data['monthlySavings'] as num)}',
            icon: Icons.trending_up_rounded,
          ),
          const SizedBox(height: 12),
          _RowBigPill(
            background: const Color(0xFF42A5F5),
            label: 'Annual Savings',
            value: '₹${_formatNumber(data['annualSavings'] as num)}',
            icon: Icons.savings_rounded,
          ),
          const SizedBox(height: 12),
          _RowBigPill(
            background: const Color(0xFFE53935),
            label: 'Payback Period',
            value: '${(data['paybackYears'] as num).toStringAsFixed(1)} years',
            icon: Icons.timer_rounded,
          ),
          const SizedBox(height: 18),
          _SectionCard(
            title: 'Cost Breakdown',
            child: Column(
              children: <Widget>[
                _breakdownRow('Solar System Cost', '₹${_formatNumber(data['systemCost'] as num)}'),
                _breakdownRow('Government Subsidy', '-₹${_formatNumber(data['subsidy'] as num)}'),
                _breakdownRow('Your Investment', '₹${_formatNumber(data['investment'] as num)}'),
                const Divider(height: 24),
                _breakdownRow('25-Year Savings', '₹${_formatNumber((data['annualSavings'] as num) * 25)}'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1EC88A),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const <BoxShadow>[
                BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 6)),
              ],
            ),
            child: Row(
              children: <Widget>[
                const Icon(Icons.public_rounded, color: Colors.white, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Environmental Impact:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text('Equivalent to planting ${(data['trees'] as num).toInt()} trees annually!\nSave ${(data['co2Saved'] as num).toStringAsFixed(1)} tons of CO₂ per year',
                          style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _showReport = false),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.edit_rounded),
                  label: const Text('Edit Inputs'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _showCostComparison,
                  icon: const Icon(Icons.balance_rounded, color: Colors.white),
                  label: const Text('Cost Comparison', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showCostComparison() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.85,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (BuildContext context, ScrollController controller) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: ListView(
                controller: controller,
                children: <Widget>[
                  const _SheetHeader(title: 'Compare Options'),
                  const SizedBox(height: 10),
                  _CompareCard(
                    title: 'Grid Electricity',
                    icon: Icons.bolt_rounded,
                    accent: const Color(0xFFFFA000),
                    investment: '₹0',
                    totalCost5y: '₹3,00,000',
                    pros: const <String>['No upfront cost', 'Reliable supply', 'Easy maintenance', '24/7 availability'],
                    cons: const <String>['Rising electricity rates', 'Monthly bills', 'Power outages', 'Carbon footprint'],
                  ),
                  _CompareCard(
                    title: 'Diesel Generator',
                    icon: Icons.local_gas_station_rounded,
                    accent: const Color(0xFFEF5350),
                    investment: '₹45,000',
                    totalCost5y: '₹4,50,000',
                    pros: const <String>['Independent operation', 'Immediate availability', 'Weather independent', 'Portable'],
                    cons: const <String>['High fuel cost', 'Noise and emissions', 'Maintenance required'],
                  ),
                  _CompareCard(
                    title: 'Solar Pump System',
                    icon: Icons.wb_sunny_rounded,
                    accent: const Color(0xFF2ECC71),
                    badge: 'Best Choice',
                    investment: '₹96,000',
                    totalCost5y: '₹5,000',
                    pros: const <String>['90% cost reduction', '25-year warranty', 'Zero fuel costs', 'Eco-friendly'],
                    cons: const <String>['Higher upfront cost', 'Weather dependent', 'Battery replacement'],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    Widget? suffix,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: _inputDecoration(label).copyWith(suffixIcon: suffix == null ? null : _Suffix(suffix)),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    );
  }

  Widget _breakdownRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(child: Text(label, style: const TextStyle(color: Colors.black54))),
          const SizedBox(width: 12),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }

  static String _formatNumber(num n) {
    final String s = n.toStringAsFixed(0);
    final StringBuffer buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final int fromEnd = s.length - i;
      buf.write(s[i]);
      // Indian numbering format 12,34,567
      if (fromEnd > 3 && (fromEnd - 1) % 2 == 1 && i != s.length - 1) {
        buf.write(',');
      }
    }
    return buf.toString();
  }
}

class _LanguageChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: const <Widget>[
        Text('EN'),
        SizedBox(width: 6),
        Icon(Icons.translate_rounded, size: 18),
      ]),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.amber),
              const SizedBox(width: 6),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _RowBigPill extends StatelessWidget {
  final Color background;
  final String value;
  final String label;
  final IconData icon;
  const _RowBigPill({required this.background, required this.value, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 6)),
        ],
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Suffix extends StatelessWidget {
  final Widget child;
  const _Suffix(this.child);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Center(child: DefaultTextStyle.merge(style: const TextStyle(color: Colors.black54), child: child)),
    );
  }
}

class _SheetHeader extends StatelessWidget {
  final String title;
  const _SheetHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(20))),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            const Icon(Icons.scale_rounded, color: Colors.amber),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          ],
        ),
      ],
    );
  }
}

class _CompareCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color accent;
  final String investment;
  final String totalCost5y;
  final List<String> pros;
  final List<String> cons;
  final String? badge;

  const _CompareCard({
    required this.title,
    required this.icon,
    required this.accent,
    required this.investment,
    required this.totalCost5y,
    required this.pros,
    required this.cons,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              CircleAvatar(backgroundColor: accent.withValues(alpha: 0.15), child: Icon(icon, color: accent)),
              const SizedBox(width: 10),
              Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16))),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFF2ECC71), borderRadius: BorderRadius.circular(20)),
                  child: Row(children: const <Widget>[
                    Icon(Icons.emoji_events_rounded, color: Colors.white, size: 16),
                    SizedBox(width: 6),
                    Text('Best Choice', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                  ]),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              _AmountColumn(title: 'Initial Investment', amount: investment),
              const SizedBox(width: 16),
              _AmountColumn(title: '5-Year Total Cost', amount: totalCost5y),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: _ProsConsCard(
                  title: 'Advantages',
                  color: const Color(0xFFE8F5E9),
                  icon: Icons.check_circle_rounded,
                  iconColor: const Color(0xFF2ECC71),
                  points: pros,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ProsConsCard(
                  title: 'Considerations',
                  color: const Color(0xFFFFEBEE),
                  icon: Icons.warning_rounded,
                  iconColor: const Color(0xFFE53935),
                  points: cons,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProsConsCard extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final Color iconColor;
  final List<String> points;
  const _ProsConsCard({required this.title, required this.color, required this.icon, required this.iconColor, required this.points});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(children: <Widget>[
            Icon(icon, color: iconColor, size: 18),
            const SizedBox(width: 6),
            Text(title, style: TextStyle(color: iconColor, fontWeight: FontWeight.w800)),
          ]),
          const SizedBox(height: 8),
          for (final String p in points)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(icon == Icons.warning_rounded ? Icons.close_rounded : Icons.check_rounded, size: 16, color: icon == Icons.warning_rounded ? const Color(0xFFE53935) : const Color(0xFF2ECC71)),
                  const SizedBox(width: 6),
                  Expanded(child: Text(p)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AmountColumn extends StatelessWidget {
  final String title;
  final String amount;
  const _AmountColumn({required this.title, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF6F7FB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(amount, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
            const SizedBox(height: 2),
            Text(title, style: const TextStyle(color: Colors.black54, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}


