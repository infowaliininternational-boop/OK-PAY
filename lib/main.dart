import 'package:flutter/material.dart';

void main() {
  runApp(const OkPayApp());
}

class OkPayApp extends StatelessWidget {
  const OkPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OK PAY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A7E5C)),
        useMaterial3: true,
      ),
      home: const OkPayHubPage(),
    );
  }
}

class ActivityEntry {
  final String title;
  final String detail;
  final int coinDelta;
  final String timeLabel;

  const ActivityEntry({
    required this.title,
    required this.detail,
    required this.coinDelta,
    required this.timeLabel,
  });
}

class RewardItem {
  final String name;
  final String category;
  final int coinCost;
  final IconData icon;

  const RewardItem({
    required this.name,
    required this.category,
    required this.coinCost,
    required this.icon,
  });
}

class OpportunityItem {
  final String title;
  final String zone;
  final String summary;
  final String tag;

  const OpportunityItem({
    required this.title,
    required this.zone,
    required this.summary,
    required this.tag,
  });
}

class SectorCodeEntry {
  final String code;
  final String sectorName;
  final String dailyIntel;

  const SectorCodeEntry({
    required this.code,
    required this.sectorName,
    required this.dailyIntel,
  });
}

class EventLogisticsItem {
  final String kind;
  final String title;
  final String routeOrVenue;
  final double priceBirr;
  final bool booked;

  const EventLogisticsItem({
    required this.kind,
    required this.title,
    required this.routeOrVenue,
    required this.priceBirr,
    this.booked = false,
  });

  EventLogisticsItem copyWith({bool? booked}) {
    return EventLogisticsItem(
      kind: kind,
      title: title,
      routeOrVenue: routeOrVenue,
      priceBirr: priceBirr,
      booked: booked ?? this.booked,
    );
  }
}

class OrderHubListing {
  final String type;
  final String title;
  final String detail;
  final double priceBirr;
  final String partnerTrack;
  final String sectorCode;
  final bool escrowVerified;
  final bool completed;

  const OrderHubListing({
    required this.type,
    required this.title,
    required this.detail,
    required this.priceBirr,
    required this.partnerTrack,
    required this.sectorCode,
    this.escrowVerified = false,
    this.completed = false,
  });

  OrderHubListing copyWith({bool? escrowVerified, bool? completed}) {
    return OrderHubListing(
      type: type,
      title: title,
      detail: detail,
      priceBirr: priceBirr,
      partnerTrack: partnerTrack,
      sectorCode: sectorCode,
      escrowVerified: escrowVerified ?? this.escrowVerified,
      completed: completed ?? this.completed,
    );
  }
}

class ChatMessage {
  final bool fromUser;
  final String lang;
  final String text;
  final bool isVoice;

  const ChatMessage({
    required this.fromUser,
    required this.lang,
    required this.text,
    this.isVoice = false,
  });
}

class OkPayHubPage extends StatefulWidget {
  const OkPayHubPage({super.key});

  @override
  State<OkPayHubPage> createState() => _OkPayHubPageState();
}

class _OkPayHubPageState extends State<OkPayHubPage> {
  int _selectedTab = 0;
  int _coinBalance = 250;
  int _lifetimeCoins = 250;
  int _socialImpactScore = 120;
  double _savingsBirr = 3500;
  double _familyCareBirr = 600;
  double _communityCareBirr = 850;
  int _invitedFriends = 1;
  bool _dailyBonusClaimed = false;
  String _selectedCurrency = 'ETB';
  String _selectedLang = 'አማርኛ';
  String _activeAtmCode = '842-190';
  int _atmCounter = 1;
  int _nomineeIndex = 0;
  int _broadcastCount = 0;
  String _newListingType = 'አዲስ ሀሳብ';
  String _selectedSectorCode = '65511';

  final TextEditingController _aiController = TextEditingController();
  final TextEditingController _sendAmountController = TextEditingController(text: '250');
  final TextEditingController _familyOrderController = TextEditingController(
    text: 'ለእናቴ የወር እህልና ዘይት ዴሊቨሪ ይደረግ',
  );
  final TextEditingController _partnerInviteController = TextEditingController(
    text: 'አምራች፣ አከፋፋይ እና ሎጂስቲክስ አጋር',
  );
  final TextEditingController _orderTitleController = TextEditingController();
  final TextEditingController _orderDetailController = TextEditingController();
  final TextEditingController _orderPriceController = TextEditingController(text: '400');

  static const Map<String, double> _ratesFromEtb = {
    'ETB': 1.0,
    'USD': 0.0078,
    'EUR': 0.0072,
    'CNY': 0.0565,
    'KES': 1.01,
    'SOS': 4.45,
    'AED': 0.0286,
  };

  static const List<String> _languages = [
    'አማርኛ',
    'Afaan Oromoo',
    'Soomaali',
    'English',
    '中文',
    'العربية',
    'Français',
  ];

  static const List<String> _dailyNominees = [
    'ወላጅ አልባ ወጣት ሥራ ፈጣሪ (የትምህርትና መነሻ ካፒታል ድጋፍ)',
    'ጎዳና ላይ የነበረ ወጣት (የዕደ-ጥበብና መጠለያ ድጋፍ)',
    'አነስተኛ የሻይና ቡና ንግድ ባለቤት (የንግድ ማስፋፊያ ስጦታ)',
    'የዩኒቨርሲቲ ተማሪ፣ አስተማሪና ተመራማሪ (የፈጠራ ፕሮጀክት ድጋፍ)',
  ];

  static const List<String> _collaborationGroups = [
    'አምራች',
    'ገዢ',
    'ሻጭ',
    'አከፋፋይ',
    'አገልግሎት ሰጪ',
    'ተማሪዎች',
    'አስተማሪዎች',
    'ምሁራንና ሪሰርቸሮች',
    'ባለሀብቶች',
    'ትራንስፖርትና ሎጂስቲክስ',
    'ኮንሰርትና ዝግጅት አዘጋጆች',
    'ዓለም አቀፍ አምራች (ኢትዮጵያ / ቻይና)',
  ];

  static const List<SectorCodeEntry> _sectorCodes = [
    SectorCodeEntry(
      code: '65511',
      sectorName: 'የግንባታ ዕቃዎች፣ ፌሮ፣ አሉሚኒየምና መስታወት ንግድ',
      dailyIntel: 'የጅምላ ፍላጎትና የአቅርቦት መስመር (አዲስ አበባ / አዳማ / ድሬዳዋ)',
    ),
    SectorCodeEntry(
      code: 'MFG-INT',
      sectorName: 'አምራች ኢንዱስትሪና የኢንዱስትሪ ፓርኮች',
      dailyIntel: 'የጥሬ ዕቃ ትስስር ከኢትዮጵያና ከቻይና አቅራቢዎች ጋር',
    ),
    SectorCodeEntry(
      code: 'LOG-TRN',
      sectorName: 'ትራንስፖርት፣ መጋዘን እና ሎጂስቲክስ ኢንፍራስትራክቸር',
      dailyIntel: 'የወደብ ኮሪደርና የከተማ ውስጥ ፈጣን ዴሊቨሪ አቅም',
    ),
    SectorCodeEntry(
      code: 'EDU-RES',
      sectorName: 'ተማሪዎች፣ አስተማሪዎች፣ ምሁራንና ሪሰርቸሮች',
      dailyIntel: 'አዳዲስ የፈጠራ ሀሳቦች ወደ ምርት የሚሸጋገሩበት ምድብ',
    ),
    SectorCodeEntry(
      code: 'EVT-CON',
      sectorName: 'ኮንሰርቶች፣ ኤግዚቢሽኖች እና የህዝብ ዝግጅቶች',
      dailyIntel: 'የቲኬት፣ የድምፅ/መድረክና የትራንስፖርት አንድ-ማቆሚያ ክፍያ',
    ),
  ];

  static const List<OpportunityItem> _opportunities = [
    OpportunityItem(
      title: 'የግብርና ምርት ማሸግ እና የጋራ ግዢ',
      zone: 'ቦሌ ለሚ / አዳማ ኮሪደር',
      summary: 'አምራች፣ አከፋፋይና ትንንሽ ሻጮች በሌቭሬጅ ሞዛይክ በጅምላ የሚገበያዩበት ዕድል።',
      tag: 'ዛሬ አዋጭ ቢዝነስ',
    ),
    OpportunityItem(
      title: 'የድንበር ተሻጋሪ ንግድና አምራች ትስስር',
      zone: 'ድሬዳዋ · ቻይና (Yiwu / Guangzhou) · ሞምባሳ',
      summary: 'ለአምራች ኢንዱስትሪዎች፣ ላኪዎችና አስመጪዎች የትራንስፖርት፣ የምንዛሬና የማሽነሪ ትስስር።',
      tag: 'ዓለም አቀፍ ኢንዱስትሪ',
    ),
    OpportunityItem(
      title: 'የፀሐይ ኃይል (Solar) መሳሪያዎች ጥገናና ኪራይ',
      zone: 'ሀዋሳ እና ክልል ከተሞች',
      summary: 'ለወጣት ቴክኒሻኖች እና ለገጠር ንግዶች በትንሽ ዕለታዊ ክፍያ የሚሰጥ አገልግሎት።',
      tag: 'ያልተሰራበት መስክ',
    ),
  ];

  final List<EventLogisticsItem> _eventsAndLogistics = [
    const EventLogisticsItem(
      kind: 'ኮንሰርት / ዝግጅት',
      title: 'የOK PAY ሥራ ፈጣሪዎችና ሙዚቃ ኮንሰርት ቲኬት',
      routeOrVenue: 'አዲስ አበባ · በQR ኮድ መግቢያ',
      priceBirr: 300,
    ),
    const EventLogisticsItem(
      kind: 'ትራንስፖርት / ሎጂስቲክስ',
      title: 'የንግድ ዕቃ ማጓጓዣና የመጋዘን ቦታ ማስያዣ',
      routeOrVenue: 'አዲስ አበባ → አዳማ → ድሬዳዋ',
      priceBirr: 450,
    ),
  ];

  final List<OrderHubListing> _orderListings = [
    const OrderHubListing(
      type: 'አዲስ ሀሳብ',
      title: 'በፀሐይ ኃይል የሚሰራ አነስተኛ የወተት ማቀዝቀዣ',
      detail: 'ሀሳቡ ሲገዛ ከአስተማሪዎች፣ ምሁራንና አምራች ኢንዱስትሪ ጋር ወደ ምርት ይሸጋገራል።',
      priceBirr: 500,
      partnerTrack: 'ተማሪዎች + ምሁራን + አምራች',
      sectorCode: 'EDU-RES',
    ),
    const OrderHubListing(
      type: 'ሽያጭ / ግብይት',
      title: 'የግንባታና የሱቅ መነሻ ዕቃዎች ጥቅል',
      detail: 'ክፍያው በOK PAY Escrow ይያዛል፤ ዕቃው ሲደርስ ለሻጭ ይለቀቃል።',
      priceBirr: 350,
      partnerTrack: 'አከፋፋይ + ሎጂስቲክስ',
      sectorCode: '65511',
    ),
  ];

  final List<ActivityEntry> _activities = [
    const ActivityEntry(
      title: 'የመጀመሪያ ሥራ ፈጣሪ ቦነስ',
      detail: 'የአካውንት ማስጀመሪያ OK Coin',
      coinDelta: 100,
      timeLabel: 'ዛሬ',
    ),
    const ActivityEntry(
      title: 'ጓደኛ መጋበዝ',
      detail: '1 አዲስ ተጠቃሚ ተቀላቅሏል',
      coinDelta: 150,
      timeLabel: 'ዛሬ',
    ),
  ];

  final List<String> _claimedRewards = [];
  final List<String> _familyDeliveries = [];
  final List<String> _invitedPartners = [];

  final List<ChatMessage> _messages = [
    const ChatMessage(
      fromUser: false,
      lang: 'አማርኛ',
      text: 'እንኳን ወደ OK PAY፣ ማርኬት ኢንተለጀንስ እና Order Hub ረዳት በደህና መጡ።',
    ),
  ];

  static const List<RewardItem> _rewards = [
    RewardItem(
      name: 'የሥራ ቦርሳ',
      category: 'ቦርሳና መገልገያ',
      coinCost: 300,
      icon: Icons.work_outline,
    ),
    RewardItem(
      name: 'የትምህርት ቤት ድጋፍ',
      category: 'ትምህርት ቤት',
      coinCost: 1200,
      icon: Icons.school_outlined,
    ),
    RewardItem(
      name: 'የንግድ ማስፋፊያ ፓኬጅ',
      category: 'ጥቃቅንና አነስተኛ ንግድ',
      coinCost: 2500,
      icon: Icons.storefront_outlined,
    ),
    RewardItem(
      name: 'የመኪና ሽልማት',
      category: 'ዋና ሽልማት',
      coinCost: 5000,
      icon: Icons.directions_car_outlined,
    ),
  ];

  @override
  void dispose() {
    _aiController.dispose();
    _sendAmountController.dispose();
    _familyOrderController.dispose();
    _partnerInviteController.dispose();
    _orderTitleController.dispose();
    _orderDetailController.dispose();
    _orderPriceController.dispose();
    super.dispose();
  }

  String get _tierName {
    if (_lifetimeCoins >= 5000) return 'ፕላቲኒየም (Platinum)';
    if (_lifetimeCoins >= 1000) return 'ጎልድ (Gold)';
    return 'ሲልቨር (Silver)';
  }

  Color get _tierColor {
    if (_lifetimeCoins >= 5000) return const Color(0xFF4A607A);
    if (_lifetimeCoins >= 1000) return const Color(0xFFC89211);
    return const Color(0xFF6E7781);
  }

  double get _tierProgress {
    if (_lifetimeCoins >= 5000) return 1.0;
    if (_lifetimeCoins >= 1000) return (_lifetimeCoins - 1000) / 4000;
    return _lifetimeCoins / 1000;
  }

  String get _nextTierLabel {
    if (_lifetimeCoins >= 5000) return 'ከፍተኛው ፕላቲኒየም ደረጃ ላይ ነዎት';
    if (_lifetimeCoins >= 1000) {
      return 'ወደ ፕላቲኒየም ${5000 - _lifetimeCoins} ኮይን ይቀራል';
    }
    return 'ወደ ጎልድ ${1000 - _lifetimeCoins} ኮይን ይቀራል';
  }

  String get _formattedConvertedBalance {
    final rate = _ratesFromEtb[_selectedCurrency] ?? 1.0;
    final val = _savingsBirr * rate;
    return '${val.toStringAsFixed(2)} $_selectedCurrency';
  }

  String _nowLabel() {
    final now = DateTime.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    return 'ዛሬ $hh:$mm';
  }

  void _recordActivity({
    required String title,
    required String detail,
    required int coins,
    double addedBirr = 0,
    int addedInvite = 0,
    int addedSocial = 0,
  }) {
    setState(() {
      _coinBalance += coins;
      _lifetimeCoins += coins;
      _socialImpactScore += addedSocial;
      _savingsBirr += addedBirr;
      if (_savingsBirr < 0) _savingsBirr = 0;
      _invitedFriends += addedInvite;
      _activities.insert(
        0,
        ActivityEntry(
          title: title,
          detail: detail,
          coinDelta: coins,
          timeLabel: _nowLabel(),
        ),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title — +$coins OK Coin ተጨምሯል')),
    );
  }

  void _postOrderHubItem() {
    final title = _orderTitleController.text.trim();
    final detail = _orderDetailController.text.trim();
    final price = double.tryParse(_orderPriceController.text.trim()) ?? 0;
    if (title.isEmpty || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('እባክዎ ርዕስ እና ትክክለኛ ዋጋ ያስገቡ')),
      );
      return;
    }
    final track = _newListingType == 'አዲስ ሀሳብ'
        ? 'ላቬንደር ኳንተም + የሚመለከተው አካል እድገት'
        : 'ሌቭሬጅ ሞዛይክ + የOK PAY Escrow';
    setState(() {
      _orderListings.insert(
        0,
        OrderHubListing(
          type: _newListingType,
          title: title,
          detail: detail.isEmpty ? 'በOrder Hub የቀረበ ዝርዝር' : detail,
          priceBirr: price,
          partnerTrack: track,
          sectorCode: _selectedSectorCode,
        ),
      );
      _orderTitleController.clear();
      _orderDetailController.clear();
    });
    _recordActivity(
      title: 'Order Hub ፖስት [$_selectedSectorCode]',
      detail: '$title (${price.toStringAsFixed(0)} ብር)',
      coins: 35,
      addedSocial: 15,
    );
  }

  void _buyOrderHubItem(int index) {
    final item = _orderListings[index];
    if (item.completed) return;
    if (!item.escrowVerified) {
      if (_savingsBirr < item.priceBirr) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('በOK PAY ዋሌት ውስጥ ያለው ቀሪ ሂሳብ አይበቃም')),
        );
        return;
      }
      setState(() {
        _orderListings[index] = item.copyWith(escrowVerified: true);
      });
      _recordActivity(
        title: 'ክፍያ በEscrow ተይዟል [${item.sectorCode}]',
        detail: item.title,
        coins: 20,
        addedBirr: -item.priceBirr,
      );
      return;
    }
    setState(() {
      _orderListings[index] = item.copyWith(completed: true);
    });
    _recordActivity(
      title: 'መድረስ ተረጋግጦ ክፍያ ተለቋል',
      detail: '${item.title} [${item.sectorCode}]',
      coins: 45,
      addedSocial: 25,
    );
  }

  void _bookEventOrLogistics(int index) {
    final entry = _eventsAndLogistics[index];
    if (entry.booked) return;
    if (_savingsBirr < entry.priceBirr) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ለክፍያው ቀሪ ሂሳብ አይበቃም')),
      );
      return;
    }
    setState(() {
      _eventsAndLogistics[index] = entry.copyWith(booked: true);
    });
    _recordActivity(
      title: '${entry.kind} ተይዟል',
      detail: '${entry.title} (${entry.routeOrVenue})',
      coins: 30,
      addedBirr: -entry.priceBirr,
      addedSocial: 15,
    );
  }

  void _generateAtmCode() {
    final partA = (810 + (_atmCounter * 17) % 180).toString();
    final partB = (120 + (_atmCounter * 53) % 870).toString();
    _atmCounter++;
    setState(() {
      _activeAtmCode = '$partA-$partB';
    });
    _recordActivity(
      title: 'የኤቲኤም (ATM) ኮድ ወጥቷል',
      detail: 'ኮድ $_activeAtmCode ($_selectedCurrency)',
      coins: 15,
    );
  }

  void _placeFamilyVoiceDelivery() {
    final orderText = _familyOrderController.text.trim();
    if (orderText.isEmpty) return;
    setState(() {
      _familyDeliveries.insert(0, '[ድምፅ ትዕዛዝ] $orderText (${_nowLabel()})');
    });
    _recordActivity(
      title: 'የቤተሰብ/አዛውንት ድምፅ ዴሊቨሪ',
      detail: orderText,
      coins: 30,
      addedSocial: 20,
    );
  }

  void _redeemReward(RewardItem item) {
    if (_coinBalance < item.coinCost) {
      final needed = item.coinCost - _coinBalance;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('ለ«${item.name}» $needed OK Coin ይቀራል')),
      );
      return;
    }
    setState(() {
      _coinBalance -= item.coinCost;
      _claimedRewards.insert(0, '${item.name} (${_nowLabel()})');
      _activities.insert(
        0,
        ActivityEntry(
          title: 'ሽልማት ተወስዷል: ${item.name}',
          detail: item.category,
          coinDelta: -item.coinCost,
          timeLabel: _nowLabel(),
        ),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('«${item.name}» በተሳካ ሁኔታ ተመዝግቧል')),
    );
  }

  String _replyForLanguage(String lang) {
    switch (lang) {
      case 'Afaan Oromoo':
        return 'Sadarkaa: $_tierName | $_coinBalance OK Coin | Kuusaa: $_formattedConvertedBalance.';
      case 'Soomaali':
        return 'Heerka: $_tierName | $_coinBalance OK Coin | Kaydka: $_formattedConvertedBalance.';
      case 'English':
        return 'Tier: $_tierName | $_coinBalance OK Coin | Balance: $_formattedConvertedBalance.';
      case '中文':
        return '等级: $_tierName | $_coinBalance OK Coin | 余额: $_formattedConvertedBalance。';
      case 'العربية':
        return 'المستوى: $_tierName | الرصيد: $_coinBalance OK Coin | $_formattedConvertedBalance.';
      case 'Français':
        return 'Niveau : $_tierName | $_coinBalance OK Coin | Solde : $_formattedConvertedBalance.';
      default:
        return 'ደረጃ፦ $_tierName | $_coinBalance OK Coin | ቀሪ ሂሳብ፦ $_formattedConvertedBalance።';
    }
  }

  void _sendAiMessage({required bool asVoice}) {
    final raw = _aiController.text.trim();
    final prompt = raw.isEmpty
        ? (asVoice ? '[ድምፅ → ጽሑፍ] የማርኬት ኢንተለጀንስ እና ኮድ $_selectedSectorCode ሁኔታን ንገረኝ' : 'የዋሌት ሁኔታ')
        : (asVoice ? '[ድምፅ → ጽሑፍ] $raw' : raw);
    _aiController.clear();
    setState(() {
      _messages.add(
        ChatMessage(fromUser: true, lang: _selectedLang, text: prompt, isVoice: asVoice),
      );
      _messages.add(
        ChatMessage(
          fromUser: false,
          lang: _selectedLang,
          text: _replyForLanguage(_selectedLang),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildWalletTab(),
      _buildLavenderOrderHubTab(),
      _buildCommunityGlobalTab(),
      _buildGlobalAtmTab(),
      _buildVoiceAiTab(),
      _buildRewardsTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('OK PAY · ዓለም አቀፍ ማዕከል'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: pages[_selectedTab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (i) => setState(() => _selectedTab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            label: 'ዋሌት',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            label: 'Order Hub',
          ),
          NavigationDestination(
            icon: Icon(Icons.volunteer_activism_outlined),
            label: 'ማህበረሰብ',
          ),
          NavigationDestination(
            icon: Icon(Icons.public),
            label: 'ATM',
          ),
          NavigationDestination(
            icon: Icon(Icons.record_voice_over_outlined),
            label: 'AI',
          ),
          NavigationDestination(
            icon: Icon(Icons.card_giftcard_outlined),
            label: 'ሽልማት',
          ),
        ],
      ),
    );
  }

  Widget _buildWalletTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: _tierColor,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ደረጃ፦ $_tierName · ማህበራዊ ነጥብ፦ $_socialImpactScore',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$_coinBalance OK Coin',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'ቁጠባ፦ $_formattedConvertedBalance · ጠቅላላ ኮይን፦ $_lifetimeCoins',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: _tierProgress,
                  backgroundColor: Colors.white24,
                  color: Colors.white,
                ),
                const SizedBox(height: 6),
                Text(
                  _nextTierLabel,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'የየዕለት እንቅስቃሴ (ጥቃቅን፣ አነስተኛና ሥራ ፈጣሪ ቦነስ)',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.icon(
              onPressed: _dailyBonusClaimed
                  ? null
                  : () {
                      _dailyBonusClaimed = true;
                      _recordActivity(
                        title: 'የዕለት መገኘት ቦነስ',
                        detail: 'የዛሬ ንቁ ተሳትፎ',
                        coins: 25,
                      );
                    },
              icon: const Icon(Icons.bolt),
              label: Text(_dailyBonusClaimed ? 'የዕለት ቦነስ ተወስዷል' : 'የዕለት ቦነስ (+25)'),
            ),
            OutlinedButton.icon(
              onPressed: () => _recordActivity(
                title: 'ሻይ እና ቡና ወጪ',
                detail: 'የየዕለት ትንሽ እንቅስቃሴ ቦነስ',
                coins: 10,
              ),
              icon: const Icon(Icons.local_cafe_outlined),
              label: const Text('ሻይ/ቡና (+10)'),
            ),
            OutlinedButton.icon(
              onPressed: () => _recordActivity(
                title: 'ትራንስፖርት እንቅስቃሴ',
                detail: 'የዕለት ጉዞ ምዝገባ ቦነስ',
                coins: 15,
              ),
              icon: const Icon(Icons.directions_bus_outlined),
              label: const Text('ትራንስፖርት (+15)'),
            ),
            OutlinedButton.icon(
              onPressed: () => _recordActivity(
                title: 'ትንንሽ ወጪዎች / ምዝገባ',
                detail: 'የጥቃቅን ንግድ ዕለታዊ መዝገብ',
                coins: 12,
              ),
              icon: const Icon(Icons.receipt_long_outlined),
              label: const Text('ትንሽ ወጪ (+12)'),
            ),
            OutlinedButton.icon(
              onPressed: () => _recordActivity(
                title: 'የዕለት ቁጠባ ተቀማጭ',
                detail: '+200 ብር ወደ ዋሌት',
                coins: 50,
                addedBirr: 200,
              ),
              icon: const Icon(Icons.savings_outlined),
              label: const Text('ቁጠባ +200 (+50)'),
            ),
            OutlinedButton.icon(
              onPressed: () => _recordActivity(
                title: 'ሰው መጋበዝ',
                detail: 'አዲስ ተጠቃሚ ተጋብዟል (ጠቅላላ ${_invitedFriends + 1})',
                coins: 150,
                addedInvite: 1,
                addedSocial: 15,
              ),
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('ሰው ጋብዝ (+150)'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'የቀን በቀን እንቅስቃሴ መዝገብ',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ..._activities.map(
          (entry) => Card(
            child: ListTile(
              leading: Icon(
                entry.coinDelta >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
                color: entry.coinDelta >= 0 ? Colors.green : Colors.red,
              ),
              title: Text(entry.title),
              subtitle: Text('${entry.detail} · ${entry.timeLabel}'),
              trailing: Text(
                '${entry.coinDelta >= 0 ? '+' : ''}${entry.coinDelta} Coin',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: entry.coinDelta >= 0 ? Colors.green : Colors.red,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLavenderOrderHubTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFEDE7F6),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Order Hub · ማርኬት ኢንተለጀንስ · ላቬንደር ኳንተም · ሌቭሬጅ ሞዛይክ',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  'አምራች፣ ገዢ፣ ሻጭ፣ አከፋፋይ፣ አገልግሎት ሰጪ፣ ተማሪ፣ አስተማሪና ሪሰርቸር በንግድ ዘርፍ ኮድ ተሳስረው የዕለት መረጃ የሚያገኙበትና በEscrow የሚገበያዩበት ማዕከል።',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'የንግድ ዘርፍ ኮዶች እና የዕለት ማርኬት ኢንተለጀንስ',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ..._sectorCodes.map(
          (sc) => Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  sc.code.length > 3 ? sc.code.substring(0, 3) : sc.code,
                  style: const TextStyle(fontSize: 11),
                ),
              ),
              title: Text('[${sc.code}] ${sc.sectorName}'),
              subtitle: Text(sc.dailyIntel),
              trailing: ChoiceChip(
                label: const Text('ምረጥ'),
                selected: _selectedSectorCode == sc.code,
                onSelected: (_) => setState(() => _selectedSectorCode = sc.code),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'በOrder Hub ፖስት ያድርጉ (የተመረጠ ኮድ: $_selectedSectorCode)',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: ['አዲስ ሀሳብ', 'ሽያጭ / ግብይት']
                      .map(
                        (t) => ChoiceChip(
                          label: Text(t),
                          selected: _newListingType == t,
                          onSelected: (_) => setState(() => _newListingType = t),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _orderTitleController,
                  decoration: const InputDecoration(
                    labelText: 'የሀሳቡ ወይም የዕቃው ርዕስ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _orderDetailController,
                  decoration: const InputDecoration(
                    labelText: 'አጭር ማብራሪያ (የእድገት አቅጣጫ ወይም ሁኔታ)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _orderPriceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'ዋጋ (በብር · በOK PAY Escrow የሚከፈል)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: _postOrderHubItem,
                  icon: const Icon(Icons.add_business_outlined),
                  label: const Text('ወደ Order Hub ፖስት አድርግ (+35 Coin)'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'የቀረቡ ሀሳቦች እና የግብይት ትዕዛዞች (Escrow)',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...List.generate(_orderListings.length, (idx) {
          final item = _orderListings[idx];
          return Card(
            child: ListTile(
              leading: Icon(
                item.type == 'አዲስ ሀሳብ'
                    ? Icons.lightbulb_outline
                    : Icons.shopping_cart_outlined,
              ),
              title: Text(item.title),
              subtitle: Text(
                '[${item.sectorCode}] ${item.type} · ${item.priceBirr.toStringAsFixed(0)} ብር · ${item.partnerTrack}\n${item.detail}',
              ),
              isThreeLine: true,
              trailing: item.completed
                  ? const Text(
                      'ተረጋግጧል',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : FilledButton(
                      onPressed: () => _buyOrderHubItem(idx),
                      child: Text(item.escrowVerified ? 'አረጋግጥ' : 'ግዛ'),
                    ),
            ),
          );
        }),
        const SizedBox(height: 12),
        const Text(
          'ኮንሰርቶች፣ ዝግጅቶች እና ትራንስፖርት / ሎጂስቲክስ',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...List.generate(_eventsAndLogistics.length, (idx) {
          final ev = _eventsAndLogistics[idx];
          return Card(
            child: ListTile(
              leading: Icon(
                ev.kind.contains('ኮንሰርት')
                    ? Icons.confirmation_number_outlined
                    : Icons.local_shipping_outlined,
              ),
              title: Text(ev.title),
              subtitle: Text(
                '${ev.kind} · ${ev.routeOrVenue} · ${ev.priceBirr.toStringAsFixed(0)} ብር',
              ),
              trailing: ev.booked
                  ? const Text(
                      'ተይዟል',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : OutlinedButton(
                      onPressed: () => _bookEventOrLogistics(idx),
                      child: const Text('ይያዙ'),
                    ),
            ),
          );
        }),
        const SizedBox(height: 12),
        const Text(
          'ዛሬ ምን አለ? — አዋጭ ቢዝነሶችና የኢንዱስትሪ ቀጠናዎች',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ..._opportunities.map(
          (op) => Card(
            child: ListTile(
              leading: const Icon(Icons.explore_outlined),
              title: Text(op.title),
              subtitle: Text('${op.zone} · ${op.tag}\n${op.summary}'),
              isThreeLine: true,
              trailing: TextButton(
                onPressed: () => _recordActivity(
                  title: 'የቢዝነስ ሀሳብ ተመርጧል',
                  detail: op.title,
                  coins: 20,
                ),
                child: const Text('ጀምር'),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'የቤተሰብና የአዛውንት ድምፅ ቁጠባ (${_familyCareBirr.toStringAsFixed(0)} ብር)',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _familyOrderController,
                  decoration: const InputDecoration(
                    labelText: 'ለእናት / ለአዛውንት የድምፅ ዴሊቨሪ ትዕዛዝ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() => _familyCareBirr += 200);
                          _recordActivity(
                            title: 'ለቤተሰብ ቁጠባ ተጨምሯል',
                            detail: '+200 ብር የአዛውንት ድጋፍ',
                            coins: 30,
                            addedSocial: 20,
                          );
                        },
                        child: const Text('+200 ብር አስቀምጥ'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _placeFamilyVoiceDelivery,
                        icon: const Icon(Icons.mic),
                        label: const Text('በድምፅ እዘዝ'),
                      ),
                    ),
                  ],
                ),
                if (_familyDeliveries.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  ..._familyDeliveries.map(
                    (d) => Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text('• $d'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCommunityGlobalTab() {
    final currentNominee = _dailyNominees[_nomineeIndex % _dailyNominees.length];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE8F5E9),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ዛሬ ለማን ይሰጠው? (200 ማህበራዊ ሚዲያ ስርጭት)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text('የዛሬው እጩ፦ $currentNominee'),
                const SizedBox(height: 4),
                Text('የተዘጋጁ ስርጭቶች፦ $_broadcastCount (ለ200 ቻናሎች መዝገብ)'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () {
                        setState(() {
                          _broadcastCount++;
                          _nomineeIndex++;
                        });
                        _recordActivity(
                          title: 'የዕለቱ ስጦታ መዝገብ ተዘጋጅቷል',
                          detail: currentNominee,
                          coins: 40,
                          addedSocial: 35,
                        );
                      },
                      icon: const Icon(Icons.campaign_outlined),
                      label: const Text('ስጦታውን መዝግብ (+40)'),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        setState(() => _communityCareBirr += 100);
                        _recordActivity(
                          title: 'ለወላጅ አልባና ጎዳና ድጋፍ',
                          detail: '+100 ብር ማህበራዊ ፈንድ',
                          coins: 35,
                          addedSocial: 40,
                        );
                      },
                      child: Text(
                        'ድጋፍ +100 ብር (${_communityCareBirr.toStringAsFixed(0)} ብር)',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'ሁሉም የጋራ ሥራ ፈጠራ እና የግብይት ተሳታፊዎች',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _collaborationGroups
              .map(
                (group) => ActionChip(
                  label: Text(group),
                  onPressed: () => _recordActivity(
                    title: 'የትስስር ምድብ ተመርጧል',
                    detail: group,
                    coins: 20,
                    addedSocial: 15,
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'አምራች፣ ሎጂስቲክስ፣ ኮንሰርትና ዓለም አቀፍ አጋር (ቻይናን ጨምሮ) ግብዣ',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _partnerInviteController,
                  decoration: const InputDecoration(
                    labelText: 'የተጋባዥ ዘርፍ / ሀገር',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: () {
                    final partner = _partnerInviteController.text.trim();
                    if (partner.isEmpty) return;
                    setState(() {
                      _invitedPartners.insert(0, '$partner (${_nowLabel()})');
                    });
                    _recordActivity(
                      title: 'የዘርፍ / ዓለም አቀፍ አጋር ተጋብዟል',
                      detail: partner,
                      coins: 60,
                      addedSocial: 25,
                    );
                  },
                  icon: const Icon(Icons.handshake_outlined),
                  label: const Text('አጋር ጋብዝ (+60 Coin)'),
                ),
                if (_invitedPartners.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  ..._invitedPartners.map((p) => Text('• $p')),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGlobalAtmTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ድንበር የለሽ የሀገራት ገንዘብ ምርጫ (ቻይና CNY ጨምሮ)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: _ratesFromEtb.keys
                      .map(
                        (code) => ChoiceChip(
                          label: Text(code),
                          selected: _selectedCurrency == code,
                          onSelected: (_) => setState(() => _selectedCurrency = code),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),
                Text(
                  'የዋሌት ቀሪ ሂሳብ፦ $_formattedConvertedBalance',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'በኮድ የሚሰራ ኤቲኤም (ATM) ማውጫ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'ንቁ ኮድ፦ $_activeAtmCode',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: _generateAtmCode,
                  icon: const Icon(Icons.qr_code_2),
                  label: const Text('አዲስ ATM ኮድ አውጣ (+15 Coin)'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'መላክ እና መቀበል',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _sendAmountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'መጠን (በብር)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          final amt = double.tryParse(_sendAmountController.text) ?? 100;
                          _recordActivity(
                            title: 'ገንዘብ መላክ',
                            detail: '$amt ብር ($_selectedCurrency)',
                            coins: 20,
                          );
                        },
                        child: const Text('ላክ (+20)'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          final amt = double.tryParse(_sendAmountController.text) ?? 100;
                          _recordActivity(
                            title: 'ገንዘብ መቀበል',
                            detail: '+$amt ብር ወደ ዋሌት',
                            coins: 20,
                            addedBirr: amt,
                          );
                        },
                        child: const Text('ተቀበል (+20)'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVoiceAiTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _languages
                .map(
                  (lang) => ChoiceChip(
                    label: Text(lang),
                    selected: _selectedLang == lang,
                    onSelected: (_) => setState(() => _selectedLang = lang),
                  ),
                )
                .toList(),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _messages.length,
            itemBuilder: (context, index) {
              final msg = _messages[index];
              return Card(
                color: msg.fromUser
                    ? Theme.of(context).colorScheme.primaryContainer
                    : null,
                child: ListTile(
                  leading: Icon(msg.isVoice ? Icons.mic : Icons.translate),
                  title: Text(msg.text),
                  subtitle: Text(msg.lang),
                  trailing: msg.fromUser
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.volume_up_outlined),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('ጽሑፍ → ድምፅ (${msg.lang})፦ ${msg.text}'),
                              ),
                            );
                          },
                        ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              IconButton.filledTonal(
                onPressed: () => _sendAiMessage(asVoice: true),
                icon: const Icon(Icons.mic),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _aiController,
                  decoration: InputDecoration(
                    hintText: 'በ$_selectedLang ይጻፉ...',
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: () => _sendAiMessage(asVoice: false),
                icon: const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRewardsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'ያለዎት ኮይን፦ $_coinBalance OK Coin ($_tierName)',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ..._rewards.map(
          (item) => Card(
            child: ListTile(
              leading: Icon(item.icon, size: 30),
              title: Text(item.name),
              subtitle: Text('${item.category} · ${item.coinCost} OK Coin'),
              trailing: FilledButton(
                onPressed: () => _redeemReward(item),
                child: const Text('ውሰድ'),
              ),
            ),
          ),
        ),
        if (_claimedRewards.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Text(
            'የተመዘገቡ ሽልማቶች',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          ..._claimedRewards.map(
            (r) => Card(
              child: ListTile(
                leading: const Icon(Icons.verified_outlined, color: Colors.green),
                title: Text(r),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

