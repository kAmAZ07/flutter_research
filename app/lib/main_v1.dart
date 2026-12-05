import 'package:flutter/material.dart';

void main() => runApp(const MeridianApp());
const paper = Color(0xFFFAFAF8),
    ink = Color(0xFF1C1C1E),
    muted = Color(0xFF68686C),
    teal = Color(0xFF4A7C80),
    green = Color(0xFF007C5B),
    mint = Color(0xFFE0EFEB),
    soft = Color(0xFFF4F4F2);

class MeridianApp extends StatelessWidget {
  const MeridianApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Meridian',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      fontFamily: 'Space Grotesk',
      scaffoldBackgroundColor: paper,
      colorScheme: ColorScheme.fromSeed(seedColor: teal),
    ),
    home: const Home(),
  );
}

Text txt(
  String s,
  double size, {
  FontWeight w = FontWeight.w400,
  Color c = ink,
  double? tracking,
  int? lines,
}) => Text(
  s,
  maxLines: lines,
  overflow: lines == null ? null : TextOverflow.ellipsis,
  style: TextStyle(
    fontFamily: 'Space Grotesk',
    fontSize: size,
    height: 1.24,
    color: c,
    fontWeight: w,
    letterSpacing: tracking,
  ),
);
Widget rounded(
  Widget child, {
  double radius = 16,
  EdgeInsetsGeometry? pad,
  Color bg = Colors.white,
  VoidCallback? tap,
  String? semantics,
}) {
  final body = Padding(padding: pad ?? EdgeInsets.zero, child: child);
  return Container(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0F18201D),
          blurRadius: 22,
          offset: Offset(0, 7),
        ),
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 3,
          offset: Offset(0, 1),
        ),
      ],
    ),
    child: tap == null
        ? body
        : Material(
            color: Colors.transparent,
            child: Semantics(
              button: true,
              label: semantics,
              child: InkWell(
                onTap: tap,
                borderRadius: BorderRadius.circular(radius),
                child: body,
              ),
            ),
          ),
  );
}

class Account {
  const Account(this.name, this.suffix, this.balance, this.icon);
  final String name, suffix, balance;
  final IconData icon;
}

const current = Account(
  'Everyday',
  '4291',
  '£8,214.52',
  Icons.account_balance_wallet_outlined,
);
const savings = Account(
  'Reserve Savings',
  '7732',
  '£15,750.00',
  Icons.savings_outlined,
);

class Home extends StatelessWidget {
  const Home({super.key});
  void show(BuildContext context, String title, List<Widget> children) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: paper,
      showDragHandle: true,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(ctx).height * .83,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                txt(title, 24, w: FontWeight.w600),
                const SizedBox(height: 18),
                ...children,
                const SizedBox(height: 20),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: teal),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget entry(String name, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Expanded(child: txt(name, 14, c: muted)),
        txt(value, 14, w: FontWeight.w600),
      ],
    ),
  );
  void accountDetail(BuildContext c, Account account) => show(c, account.name, [
    txt(account.balance, 38, w: FontWeight.w600, tracking: -1.6),
    txt('Available balance', 14, c: muted),
    const Divider(height: 28),
    entry('Account ending', account.suffix),
    entry('Currency', 'GBP'),
    entry(
      'Account type',
      account == current ? 'Current account' : 'Savings account',
    ),
  ]);
  void action(BuildContext c, String name) {
    switch (name) {
      case 'Statements':
        show(c, 'Statements', [
          txt('Recent activity', 15, c: muted),
          entry('Grocery shop · 03 Jul', '−£42.80'),
          entry('Savings transfer · 02 Jul', '−£250.00'),
          entry('Salary · 01 Jul', '+£2,850.00'),
          const SizedBox(height: 12),
          txt('Sample transactions for this demo.', 13, c: muted),
        ]);
        return;
      case 'Pay':
        show(c, 'Pay', [
          txt('Your payees', 15, c: muted),
          entry('Rent', 'Saved payee'),
          entry('City Utilities', 'Saved payee'),
          txt('Payments are disabled in this demo.', 13, c: muted),
        ]);
        return;
      case 'Transfer':
        show(c, 'Transfer', [
          entry('From', 'Everyday • 4291'),
          entry('To', 'Reserve Savings • 7732'),
          txt('This is a demo. No money will move.', 14, c: muted),
        ]);
        return;
      case 'Support':
        show(c, 'Support', [
          txt('Help with your accounts', 18, w: FontWeight.w600),
          const SizedBox(height: 10),
          txt(
            'For this demo, tap an account to see its details or open Statements to review recent activity.',
            15,
            c: muted,
          ),
        ]);
        return;
      case 'Notifications':
        show(c, name, [txt('You’re all caught up.', 17)]);
        return;
      case 'Profile':
        show(c, name, [
          entry('Account holder', 'Alex Morgan'),
          entry('Accounts', '2'),
        ]);
        return;
      case 'Check your rate':
        show(c, 'Your illustration', [
          entry('Borrowing amount', '£25,000.00'),
          entry('Estimated APR', '5.9% to 8.4%'),
          txt(
            'Illustrative figures only. No credit check or loan application is made.',
            14,
            c: muted,
          ),
        ]);
        return;
      default:
        show(c, name, [
          txt(
            name == 'All products'
                ? 'Accounts, cards, loans and mortgages.'
                : 'Learn more about our ${name.toLowerCase()} range.',
            16,
          ),
          const SizedBox(height: 8),
          txt('Illustrative product information.', 13, c: muted),
        ]);
    }
  }

  Widget header(BuildContext c) => Container(
    height: 57,
    padding: const EdgeInsets.only(left: 16, right: 8),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: Color(0xFFDBDBD8))),
    ),
    child: Row(
      children: [
        Expanded(child: txt('Meridian', 21, w: FontWeight.w600, tracking: -.5)),
        IconButton(
          tooltip: 'Notifications',
          onPressed: () => action(c, 'Notifications'),
          icon: const Icon(
            Icons.notifications_none_rounded,
            size: 22,
            color: ink,
          ),
        ),
        Semantics(
          label: 'Profile',
          button: true,
          child: InkWell(
            onTap: () => action(c, 'Profile'),
            borderRadius: BorderRadius.circular(20),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: teal,
              child: txt('AM', 12, c: Colors.white, w: FontWeight.w700),
            ),
          ),
        ),
      ],
    ),
  );
  Widget bankCard(BuildContext c, Account a) => rounded(
    SizedBox(
      height: 116,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(a.icon, size: 19, color: muted),
              const Spacer(),
              txt('•••• ${a.suffix}', 12, c: muted),
            ],
          ),
          const Spacer(),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: txt(a.balance, 42, w: FontWeight.w600, tracking: -1.65),
          ),
          const SizedBox(height: 3),
          txt(a.name, 14, w: FontWeight.w500),
        ],
      ),
    ),
    pad: const EdgeInsets.all(16),
    tap: () => accountDetail(c, a),
    semantics: '${a.name}, account details',
  );
  Widget buttons(BuildContext c) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      for (final a in [
        ('Pay', Icons.qr_code_rounded),
        ('Transfer', Icons.swap_horiz_rounded),
        ('Statements', Icons.receipt_long_outlined),
        ('Support', Icons.headset_mic_outlined),
      ])
        Flexible(
          child: Semantics(
            button: true,
            label: a.$1,
            child: InkWell(
              onTap: () => action(c, a.$1),
              borderRadius: BorderRadius.circular(18),
              child: Column(
                children: [
                  rounded(
                    SizedBox(
                      width: 64,
                      height: 64,
                      child: Icon(a.$2, size: 27, color: ink),
                    ),
                    radius: 40,
                  ),
                  const SizedBox(height: 8),
                  txt(a.$1, 12, w: FontWeight.w500),
                ],
              ),
            ),
          ),
        ),
    ],
  );
  Widget offer(BuildContext c) => rounded(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundColor: mint,
              child: Icon(Icons.check_circle_outline, color: green, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: txt(
                'You are likely to be approved',
                17,
                w: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: soft,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              txt('You could borrow up to', 12, c: muted),
              const SizedBox(height: 4),
              FittedBox(
                child: txt(
                  '£25,000.00',
                  42,
                  w: FontWeight.w600,
                  tracking: -1.5,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: txt(
                      'Estimated APR',
                      12,
                      w: FontWeight.w500,
                      c: muted,
                    ),
                  ),
                  txt('5.9% to 8.4%', 17, w: FontWeight.w500),
                ],
              ),
              const SizedBox(height: 4),
              txt('Representative, as of 4 Jul 2026', 12, c: muted),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: mint,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shield_outlined, color: green, size: 16),
              const SizedBox(width: 8),
              Flexible(
                child: txt(
                  'No impact to your credit score',
                  12,
                  c: green,
                  w: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        txt('What could help', 12, w: FontWeight.w500),
        for (final b in [
          'Based on the accounts you already hold with us',
          'A soft check only, so your credit score is unaffected',
        ])
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_outline, size: 16, color: green),
                const SizedBox(width: 8),
                Expanded(child: txt(b, 14, c: muted)),
              ],
            ),
          ),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: teal,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => action(c, 'Check your rate'),
            child: txt(
              'Check your rate',
              14,
              c: Colors.white,
              w: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
    pad: const EdgeInsets.all(20),
  );
  Widget product(BuildContext c, String s, IconData icon, String count) =>
      Expanded(
        child: rounded(
          Row(
            children: [
              Icon(icon, size: 17, color: teal),
              const SizedBox(width: 7),
              Expanded(child: txt(s, 13, w: FontWeight.w500, lines: 1)),
              txt(count, 12, c: teal),
            ],
          ),
          pad: const EdgeInsets.all(14),
          tap: () => action(c, s),
        ),
      );
  @override
  Widget build(BuildContext c) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 510),
          child: Column(
            children: [
              header(c),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                  children: [
                    txt('Good morning', 14, c: muted),
                    const SizedBox(height: 5),
                    txt('Alex Morgan', 17, w: FontWeight.w600),
                    const SizedBox(height: 20),
                    txt('Total position', 14, c: muted),
                    const SizedBox(height: 2),
                    txt('£23,964.52', 42, w: FontWeight.w600, tracking: -1.6),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(Icons.trending_up, size: 16, color: green),
                        const SizedBox(width: 5),
                        txt(
                          'Across 2 accounts',
                          12,
                          c: muted,
                          w: FontWeight.w600,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    txt('Accounts', 14, w: FontWeight.w500),
                    const SizedBox(height: 12),
                    bankCard(c, current),
                    const SizedBox(height: 12),
                    bankCard(c, savings),
                    const SizedBox(height: 32),
                    buttons(c),
                    const SizedBox(height: 32),
                    txt('Recommended for you', 14, w: FontWeight.w500),
                    const SizedBox(height: 12),
                    offer(c),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: txt(
                            'Explore products',
                            14,
                            w: FontWeight.w500,
                          ),
                        ),
                        TextButton(
                          onPressed: () => action(c, 'All products'),
                          child: txt(
                            'See all products',
                            12,
                            c: teal,
                            w: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        product(
                          c,
                          'Accounts',
                          Icons.account_balance_wallet_outlined,
                          '4',
                        ),
                        const SizedBox(width: 12),
                        product(c, 'Cards', Icons.credit_card, '5'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        product(c, 'Loans', Icons.directions_car_outlined, '4'),
                        const SizedBox(width: 12),
                        product(c, 'Mortgages', Icons.home_outlined, '3'),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6EFEC),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.shield_outlined,
                            color: green,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                txt(
                                  'Your eligible deposits are protected by the Financial Services Compensation Scheme',
                                  14,
                                  w: FontWeight.w500,
                                ),
                                const SizedBox(height: 6),
                                txt(
                                  'Up to 85,000 GBP per person, per institution.',
                                  12,
                                  c: muted,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
