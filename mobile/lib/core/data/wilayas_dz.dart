/// All 58 Algerian Wilayas for tomato weather & agronomic personalization.
class WilayaDz {
  const WilayaDz(this.code, this.nameAr);
  final String code;
  final String nameAr;

  String get displayLabel => '$code · $nameAr';

  static const List<WilayaDz> all = [
    WilayaDz('01', 'أدرار'),
    WilayaDz('02', 'الشلف'),
    WilayaDz('03', 'الأغواط'),
    WilayaDz('04', 'أم البواقي'),
    WilayaDz('05', 'باتنة'),
    WilayaDz('06', 'بجاية'),
    WilayaDz('07', 'بسكرة'),
    WilayaDz('08', 'بشار'),
    WilayaDz('09', 'البليدة'),
    WilayaDz('10', 'البويرة'),
    WilayaDz('11', 'تمنراست'),
    WilayaDz('12', 'تبسة'),
    WilayaDz('13', 'تلمسان'),
    WilayaDz('14', 'تيارت'),
    WilayaDz('15', 'تيزي وزو'),
    WilayaDz('16', 'الجزائر'),
    WilayaDz('17', 'الجلفة'),
    WilayaDz('18', 'جيجل'),
    WilayaDz('19', 'سطيف'),
    WilayaDz('20', 'سعيدة'),
    WilayaDz('21', 'سكيكدة'),
    WilayaDz('22', 'سيدي بلعباس'),
    WilayaDz('23', 'عنابة'),
    WilayaDz('24', 'قالمة'),
    WilayaDz('25', 'قسنطينة'),
    WilayaDz('26', 'المدية'),
    WilayaDz('27', 'مستغانم'),
    WilayaDz('28', 'المسيلة'),
    WilayaDz('29', 'معسكر'),
    WilayaDz('30', 'ورقلة'),
    WilayaDz('31', 'وهران'),
    WilayaDz('32', 'البيض'),
    WilayaDz('33', 'إليزي'),
    WilayaDz('34', 'برج بوعريريج'),
    WilayaDz('35', 'بومرداس'),
    WilayaDz('36', 'الطارف'),
    WilayaDz('37', 'تندوف'),
    WilayaDz('38', 'تيسمسيلت'),
    WilayaDz('39', 'الوادي'),
    WilayaDz('40', 'خنشلة'),
    WilayaDz('41', 'سوق أهراس'),
    WilayaDz('42', 'تيبازة'),
    WilayaDz('43', 'ميلة'),
    WilayaDz('44', 'عين الدفلى'),
    WilayaDz('45', 'النعامة'),
    WilayaDz('46', 'عين تموشنت'),
    WilayaDz('47', 'غرداية'),
    WilayaDz('48', 'غليزان'),
    WilayaDz('49', 'تيميمون'),
    WilayaDz('50', 'برج باجي مختار'),
    WilayaDz('51', 'أولاد جلال'),
    WilayaDz('52', 'بني عباس'),
    WilayaDz('53', 'عين صالح'),
    WilayaDz('54', 'عين قزام'),
    WilayaDz('55', 'تقرت'),
    WilayaDz('56', 'جانت'),
    WilayaDz('57', 'المغير'),
    WilayaDz('58', 'المنيعة'),
  ];

  static WilayaDz get defaultWilaya => all[11]; // 12 · تبسة

  static WilayaDz byCode(String code) =>
      all.firstWhere((w) => w.code == code, orElse: () => defaultWilaya);
}
