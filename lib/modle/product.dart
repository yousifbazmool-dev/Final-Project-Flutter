class Product {
  final int id, price;
  final String title, subTitle, description, image;

  Product({
    required this.id,
    required this.price,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.image,
  });
}

List<Product> products = [
  Product(
    id: 0,
    price: 600,
    title: "Motorola Edge 50",
    subTitle: "تصميم جلد نباتي فاخر",
    description:
        "يأتي بتصميم أنيق من الجلد النباتي ومقاومة كاملة للماء بمعيار IP68. يتميز بشاشة pOLED منحنية مذهلة بتردد 144Hz لتجربة مشاهدة فائقة السلاسة. كاميرا احترافية بدقة 50MP مدعومة بالذكاء الاصطناعي وألوان معتمدة من Pantone.",
    image: "images/0.jpeg",
  ),
  Product(
    id: 2,
    price: 280,
    title: "Tecno Pova 6 Pro",
    subTitle: "وحش الألعاب الاقتصادي",
    description:
        "هاتف ألعاب ببطارية عملاقة 6000mAh تدعم الشحن السريع بقوة 70 واط لتدوم طويلاً. يتميز بتصميم خلفي تفاعلي مع إضاءة LED ديناميكية تتزامن مع الألعاب والإشعارات. شاشة AMOLED كبيرة بحواف نحيفة ومعدل تحديث 120Hz لأداء سلس.",
    image: "images/2.jpeg",
  ),
  Product(
    id: 3,
    price: 450,
    title: "Realme GT Series",
    subTitle: "أداء فلاجشيب بسعر منافس",
    description:
        "قاتل الهواتف الرائدة بمعالج Snapdragon قوي جداً ونظام تبريد متطور للألعاب الثقيلة. شاشة خارقة بسطوع يصل إلى 6000 شمعة لرؤية واضحة تحت ضوء الشمس المباشر. بطارية كبيرة مع شحن فائق السرعة بتقنية SuperVOOC لتقليل وقت الانتظار.",
    image: "images/3.jpeg",
  ),
  Product(
    id: 4,
    price: 350,
    title: "POCO X6 Pro",
    subTitle: "ملك الفئة المتوسطة",
    description:
        "يقدم أفضل أداء في فئته بفضل معالج Dimensity 8300 Ultra وشاشة CrystalRes Flow AMOLED. يعمل بنظام HyperOS الجديد لتجربة مستخدم سريعة وسلسة جداً. تصميم عصري باللون الأصفر الأيقوني مع كاميرا ثلاثية تدعم التثبيت البصري OIS.",
    image: "images/4.jpeg",
  ),
  Product(
    id: 5,
    price: 1800,
    title: "Galaxy Z Fold 6",
    subTitle: "إنتاجية بلا حدود",
    description:
        "الجيل الجديد من الهواتف القابلة للطي بتصميم أنحف وأخف وزناً مع متانة Armor Aluminum المحسنة. شاشة داخلية ضخمة مقاس 7.6 بوصة مثالية لتعدد المهام وتشغيل عدة تطبيقات معاً. مدعوم بالكامل بذكاء Galaxy AI للترجمة الفورية وتلخيص الملاحظات.",
    image: "images/5.jpeg",
  ),
  Product(
    id: 6,
    price: 1200,
    title: "iPhone 16 Pro",
    subTitle: "تيتانيوم صحراوي",
    description:
        "مصنوع من التيتانيوم القوي وخفيف الوزن باللون الصحراوي الجديد، مع زر 'التحكم بالكاميرا' الجانبي. شاشة Super Retina XDR أكبر بحواف أنحف ومعالج A18 Pro الأقوى في العالم. يدعم تصوير فيديو سينمائي بدقة 4K ومعدل 120 إطاراً في الثانية.",
    image: "images/6.jpeg",
  ),
  Product(
    id: 7,
    price: 1150,
    title: "Samsung S24 Ultra",
    subTitle: "بنفسجي تيتانيوم",
    description:
        "وحش الإنتاجية مع قلم S-Pen مدمج وشاشة مسطحة تماماً لسهولة الكتابة والرسم. نظام كاميرا رباعي بدقة 200MP مع تقريب بصري مذهل وميزات التصوير الليلي المحسنة. هيكل من التيتانيوم البنفسجي الفريد ومزايا الذكاء الاصطناعي المتقدمة من سامسونج.",
    image: "images/7.jpeg",
  ),
  Product(
    id: 8,
    price: 1300,
    title: "Huawei Pura 70",
    subTitle: "إعادة تعريف التصوير",
    description:
        "تحفة فنية بتصميم 'Forward Symbol' المميز وكاميرا بعدسة قابلة للسحب بمستشعر 1 بوصة. زجاج Crystal Armor Kunlun المقاوم للخدش والسقوط لحماية فائقة للشاشة. نظام تصوير فائق السرعة لالتقاط اللحظات الخاطفة بوضوح تام حتى أثناء الحركة.",
    image: "images/8.jpeg",
  ),
  Product(
    id: 9,
    price: 1100,
    title: "Sony Xperia 1 VI",
    subTitle: "سينما في جيبك",
    description:
        "الخيار الأول للمبدعين بشاشة OLED وتنسيق سينمائي وتقنيات بصرية مستوحاة من كاميرات Alpha. عدسة تقريب بصري حقيقي (Optical Zoom) متغيرة المدى لتصوير بورتريه احترافي. دعم صوتي عالي الدقة Hi-Res مع منفذ 3.5mm ومكبرات صوت ستيريو قوية.",
    image: "images/9.jpeg",
  ),
  Product(
    id: 10,
    price: 1200,
    title: "Samsung S24 Ultra",
    subTitle: "تيتانيوم رمادي",
    description:
        "يتميز بطبقة Corning Gorilla Armor التي تقلل الانعكاسات بشكل كبير لرؤية مريحة للعين. معالج Snapdragon 8 Gen 3 المخصص لجالاكسي لتقديم أداء لا يضاهى في الألعاب. دعم تحديثات النظام والأمان لمدة 7 سنوات لضمان استمرارية الهاتف لسنوات.",
    image: "images/10.jpeg",
  ),
  Product(
    id: 11,
    price: 1150,
    title: "Xiaomi 14 Ultra",
    subTitle: "عدسة Leica الأسطورية",
    description:
        "تعاون أسطوري مع Leica لتقديم نظام كاميرا رباعي بمستشعر رئيسي 1 بوصة وفتحة عدسة متغيرة. تصميم فاخر من الجلد النباتي وهيكل Xiaomi Shield Glass المقاوم للصدمات. يدعم مجموعة التصوير الاحترافية (Photography Kit) لتحويل الهاتف إلى كاميرا.",
    image: "images/11.jpeg",
  ),
  Product(
    id: 12,
    price: 999,
    title: "Google Pixel 9 Pro",
    subTitle: "سحر جوجل وGemini",
    description:
        "أذكى هاتف أندرويد مع دمج عميق لمساعد Gemini للقيام بمهام معقدة وتحليل النصوص والصور. شاشة Super Actua ساطعة للغاية وكاميرا خلفية ثلاثية بقدرات تقريب ومعالجة صور مذهلة. تصميم جديد بحواف مصقولة وشريط كاميرا خلفي عائم بمظهر فريد.",
    image: "images/12.jpeg",
  ),
  Product(
    id: 13,
    price: 1100,
    title: "iPhone 16 Plus",
    subTitle: "ألوان جريئة وبطارية أطول",
    description:
        "خيار مثالي لمن يبحث عن شاشة كبيرة وبطارية تدوم لأكثر من يوم كامل بتصميم عصري. يأتي بزر الإجراءات (Action Button) القابل للتخصيص وجزيرة ديناميكية تفاعلية. كاميرا رئيسية بدقة 48MP مع ميزة التقريب 2x بجودة بصرية ممتازة.",
    image: "images/13.jpeg",
  ),
  Product(
    id: 14,
    price: 1400,
    title: "Samsung S25 Ultra",
    subTitle: "نظرة على المستقبل",
    description:
        "الإصدار المستقبلي المرتقب بتصميم جديد كلياً يركز على الراحة مع حواف أكثر انسيابية ونحافة. يتوقع أن يأتي بمعالج Snapdragon 8 Elite الجبار لتحطيم أرقام الأداء في الألعاب. تحسينات جذرية في الكاميرات وتقنيات الذكاء الاصطناعي لفتح آفاق جديدة.",
    image: "images/14.jpeg",
  ),
  Product(
    id: 51,
    price: 200,
    title: "Vivo Y400 5G",
    subTitle: "أناقة اللون الأخضر",
    description:
        "يجمع بين الأناقة والنحافة بسمك قليل جداً ووزن خفيف لسهولة الحمل والاستخدام بيد واحدة. يدعم شبكات الجيل الخامس 5G لتصفح سريع، مع بطارية قوية تصمد طويلاً. كاميرا خلفية بتصميم الحلقة الذهبية الفاخرة تلتقط صوراً واضحة بألوان زاهية.",
    image: "images/51.jpeg",
  ),
];
