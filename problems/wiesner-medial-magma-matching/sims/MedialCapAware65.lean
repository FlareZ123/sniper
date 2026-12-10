import Std

namespace MedialCapAware65

-- All data are exact integers. The finite arithmetic certificate is distinct
-- from the analytic palette, row-law and cap-aware coverage arguments.
structure Row where
  inherited : Nat
  ts : List Nat
  a : List Nat
  rhs : Int
  deriving Repr, DecidableEq, Inhabited
structure Test where
  r : Nat
  qs : List Nat
  mult : Int
  deriving Repr, DecidableEq, Inhabited
structure Term where
  t : Nat
  w : Int
  u : Int
  deriving Repr, DecidableEq, Inhabited
structure Cap where
  i : Nat
  eta : Int
  v : List (Nat × Int)
  w : List Term
  deriving Repr, DecidableEq, Inhabited
def N : Nat := 384
def dn : Int := 847
def dd : Int := 200
def scale : Int := 1000000
def L : Int := 44579118314928349519548211428098833959967690796788872458455849632586543096677648000
def rows : List Row := [
  ⟨1,[24,48,74],[43,83,66],1247⟩,
  ⟨1,[34,57,79],[48,96,48],1201⟩,
  ⟨1,[29,43,55,84],[47,23,72,50],1221⟩,
  ⟨1,[23,39,44,65,78],[39,30,36,71,16],1266⟩,
  ⟨1,[22,41,49,70,73,76,82,87],[38,39,27,48,10,2,9,19],1214⟩,
  ⟨1,[40,76],[96,96],1207⟩,
  ⟨0,[56,80],[128,64],1152⟩,
  ⟨0,[58,77],[128,64],1152⟩,
  ⟨0,[61,71],[128,64],1152⟩,
  ⟨0,[62,68],[128,64],1152⟩,
  ⟨0,[33,43,73,84],[64,64,48,16],1280⟩,
  ⟨0,[29,41,69,82],[48,80,32,32],1283⟩,
  ⟨0,[25,36,47,73],[32,32,64,64],1280⟩,
  ⟨0,[36,48,72],[64,64,64],1280⟩,
  ⟨0,[64],[192],1152⟩]
def tests : List Test := [
  ⟨0,[0,0,0],283122⟩,
  ⟨1,[0,0,0],99188⟩,
  ⟨2,[0,0,0,0],23973⟩,
  ⟨3,[0,0,0,0,0],255232⟩,
  ⟨4,[0,0,0,0,0,0,0,0],10378⟩,
  ⟨5,[0,0],56231⟩,
  ⟨6,[0,0],14096⟩,
  ⟨7,[0,0],36077⟩,
  ⟨8,[0,0],30890⟩,
  ⟨9,[0,0],56959⟩,
  ⟨10,[0,0,0,0],22676⟩,
  ⟨11,[0,0,0,0],8673⟩,
  ⟨12,[0,0,0,0],51743⟩,
  ⟨13,[0,0,0],31714⟩,
  ⟨14,[0],19048⟩]
def cap146 : Cap := ⟨146,1730176347,[(120,376425600),(146,1353750746)],[⟨120,1481337,3048460⟩,⟨121,1523948,3136149⟩,⟨122,1522345,3132851⟩,⟨123,1523935,3136122⟩,⟨124,1520931,3129942⟩,⟨125,1523910,3136073⟩,⟨126,1523910,3136073⟩,⟨127,1523910,3136073⟩,⟨128,1522356,3132874⟩,⟨129,1523898,3136048⟩,⟨130,1516075,3119949⟩,⟨131,1523839,3135925⟩,⟨132,1523839,3135925⟩,⟨133,1523839,3135925⟩,⟨134,1523839,3135925⟩,⟨135,1523839,3135925⟩,⟨136,1522193,3132538⟩,⟨137,1523827,3135901⟩,⟨138,1523700,3135639⟩,⟨139,1523826,3135899⟩,⟨140,1523594,3135422⟩,⟨141,1523824,3135895⟩,⟨142,1522893,3133978⟩,⟨143,1523818,3135882⟩,⟨144,1522848,3133886⟩,⟨145,1523811,3135868⟩]⟩
def cap147 : Cap := ⟨147,1732168284,[(119,367576035),(147,1364592249)],[⟨119,1458364,3001183⟩,⟨120,1500620,3088143⟩,⟨121,1500620,3088143⟩,⟨122,1499017,3084845⟩,⟨123,1500607,3088117⟩,⟨124,1497604,3081936⟩,⟨125,1500583,3088067⟩,⟨126,1500583,3088067⟩,⟨127,1500583,3088067⟩,⟨128,1499028,3084868⟩,⟨129,1500571,3088042⟩,⟨130,1492748,3071943⟩,⟨131,1500511,3087920⟩,⟨132,1500511,3087920⟩,⟨133,1500511,3087920⟩,⟨134,1500511,3087920⟩,⟨135,1500511,3087920⟩,⟨136,1498865,3084533⟩,⟨137,1500499,3087895⟩,⟨138,1500372,3087633⟩,⟨139,1500498,3087893⟩,⟨140,1500267,3087417⟩,⟨141,1500497,3087890⟩,⟨142,1499565,3085972⟩,⟨143,1500490,3087876⟩,⟨144,1499520,3085880⟩,⟨145,1500484,3087862⟩,⟨146,1498302,3083373⟩]⟩
def cap148 : Cap := ⟨148,1742080281,[(119,360343355),(148,1381736916)],[⟨119,1428835,2940415⟩,⟨120,1471086,3027365⟩,⟨121,1471086,3027365⟩,⟨122,1469483,3024067⟩,⟨123,1471073,3027338⟩,⟨124,1468070,3021158⟩,⟨125,1471049,3027289⟩,⟨126,1471049,3027289⟩,⟨127,1471049,3027289⟩,⟨128,1469494,3024089⟩,⟨129,1471037,3027264⟩,⟨130,1463214,3011165⟩,⟨131,1470977,3027141⟩,⟨132,1470977,3027141⟩,⟨133,1470977,3027141⟩,⟨134,1470977,3027141⟩,⟨135,1470977,3027141⟩,⟨136,1469331,3023754⟩,⟨137,1470965,3027116⟩,⟨138,1470838,3026855⟩,⟨139,1470964,3027114⟩,⟨140,1470733,3026638⟩,⟨141,1470963,3027111⟩,⟨142,1470031,3025194⟩,⟨143,1470956,3027097⟩,⟨144,1469986,3025102⟩,⟨145,1470949,3027084⟩,⟨146,1468768,3022594⟩,⟨147,1470935,3027053⟩]⟩
def cap149 : Cap := ⟨149,1744793454,[(118,351553962),(149,1393239464)],[⟨118,1405471,2892334⟩,⟨119,1447361,2978540⟩,⟨120,1447361,2978540⟩,⟨121,1447361,2978540⟩,⟨122,1445758,2975242⟩,⟨123,1447348,2978514⟩,⟨124,1444344,2972333⟩,⟨125,1447324,2978464⟩,⟨126,1447324,2978464⟩,⟨127,1447324,2978464⟩,⟨128,1445769,2975265⟩,⟨129,1447312,2978439⟩,⟨130,1439489,2962340⟩,⟨131,1447252,2978317⟩,⟨132,1447252,2978317⟩,⟨133,1447252,2978317⟩,⟨134,1447252,2978317⟩,⟨135,1447252,2978317⟩,⟨136,1445606,2974930⟩,⟨137,1447240,2978292⟩,⟨138,1447113,2978030⟩,⟨139,1447239,2978290⟩,⟨140,1447008,2977814⟩,⟨141,1447237,2978287⟩,⟨142,1446306,2976369⟩,⟨143,1447231,2978273⟩,⟨144,1446261,2976277⟩,⟨145,1447224,2978259⟩,⟨146,1445042,2973770⟩,⟨147,1447209,2978229⟩,⟨148,1438034,2959347⟩]⟩
def cap150 : Cap := ⟨150,1670600109,[(26,355),(27,825),(28,1262),(29,1668),(30,2047),(31,2402),(32,2735),(33,3047),(34,3341),(35,3619),(36,3881),(37,4128),(38,4363),(39,4586),(40,4797),(41,4998),(42,5190),(43,5373),(44,5038),(45,1931),(46,1597),(66,7570),(68,12013),(78,6515),(88,18026),(90,6826),(91,101295458),(118,232207861),(145,173115442),(150,1163863182)],[⟨91,11970958,30049973⟩,⟨118,1497616,3081961⟩,⟨119,1497616,3081961⟩,⟨120,1497616,3081961⟩,⟨121,1497616,3081961⟩,⟨122,1496013,3078663⟩,⟨123,1497603,3081935⟩,⟨124,1494600,3075754⟩,⟨125,1497579,3081885⟩,⟨126,1497579,3081885⟩,⟨127,1497579,3081885⟩,⟨128,1496024,3078686⟩,⟨129,1497567,3081860⟩,⟨130,1489744,3065761⟩,⟨131,1497507,3081737⟩,⟨132,1497507,3081737⟩,⟨133,1497507,3081737⟩,⟨134,1497507,3081737⟩,⟨135,1497507,3081737⟩,⟨136,1495861,3078351⟩,⟨137,1497495,3081713⟩,⟨138,1497368,3081451⟩,⟨139,1497494,3081711⟩,⟨140,1497263,3081235⟩,⟨141,1497493,3081708⟩,⟨142,1496561,3079790⟩,⟨143,1497486,3081694⟩,⟨144,1496516,3079698⟩,⟨145,11970958,21350020⟩,⟨149,2085,4290⟩]⟩
def cap151 : Cap := ⟨151,1655355360,[(44,1691),(46,14448),(68,2851),(78,28021),(87,98833390),(88,6690),(94,9641),(96,12280),(114,190898),(117,225484572),(147,322992226),(148,240416),(151,1007538027)],[⟨87,13590404,34048436⟩,⟨117,1489490,3065239⟩,⟨118,1489490,3065239⟩,⟨119,1489490,3065239⟩,⟨120,1489490,3065239⟩,⟨121,1489490,3065239⟩,⟨122,1487888,3061941⟩,⟨123,1489477,3065212⟩,⟨124,1486474,3059032⟩,⟨125,1489453,3065163⟩,⟨126,1489453,3065163⟩,⟨127,1489453,3065163⟩,⟨128,1487898,3061963⟩,⟨129,1489441,3065138⟩,⟨130,1481618,3049039⟩,⟨131,1489381,3065015⟩,⟨132,1489382,3065015⟩,⟨133,1489382,3065015⟩,⟨134,1489382,3065016⟩,⟨135,1489382,3065016⟩,⟨136,1487736,3061629⟩,⟨137,1489370,3064991⟩,⟨138,1489242,3064729⟩,⟨139,1489369,3064989⟩,⟨140,1489137,3064513⟩,⟨141,1489367,3064986⟩,⟨142,1488436,3063069⟩,⟨143,1489361,3064972⟩,⟨144,1488391,3062977⟩,⟨145,1489354,3064959⟩,⟨146,1487172,3060469⟩,⟨147,13590404,21034356⟩]⟩
def cap152 : Cap := ⟨152,1632539724,[(1,24569),(44,851),(46,7242),(68,1429),(78,14049),(86,340130),(87,128998360),(88,3352),(94,4840),(96,6151),(114,68513),(117,184514778),(144,282),(146,274765715),(148,104102),(152,1043685027)],[⟨87,18349315,44577188⟩,⟨117,1489194,3064630⟩,⟨118,1489194,3064630⟩,⟨119,1489194,3064630⟩,⟨120,1489194,3064630⟩,⟨121,1489194,3064630⟩,⟨122,1487592,3061332⟩,⟨123,1489181,3064603⟩,⟨124,1486178,3058423⟩,⟨125,1489157,3064554⟩,⟨126,1489157,3064554⟩,⟨127,1489157,3064554⟩,⟨128,1487603,3061354⟩,⟨129,1489145,3064529⟩,⟨130,1481322,3048430⟩,⟨131,1489085,3064406⟩,⟨132,1489086,3064406⟩,⟨133,1489086,3064406⟩,⟨134,1489086,3064406⟩,⟨135,1489086,3064406⟩,⟨136,1487440,3061019⟩,⟨137,1489074,3064382⟩,⟨138,1488946,3064120⟩,⟨139,1489073,3064380⟩,⟨140,1488841,3063903⟩,⟨141,1489071,3064376⟩,⟨142,1488139,3062459⟩,⟨143,1489064,3064363⟩,⟨144,1488096,3062369⟩,⟨145,1489059,3064351⟩,⟨146,18349315,29656759⟩]⟩
def cap153 : Cap := ⟨153,1579033165,[(42,1200),(44,2539),(46,21929),(68,4579),(78,60500),(84,114),(85,170983036),(102,62449151),(114,253228),(116,57752102),(146,159380),(147,176752567),(153,1110592727)],[⟨85,14683577,34186925⟩,⟨102,16859211,36738702⟩,⟨116,1516557,3120941⟩,⟨117,1518323,3124573⟩,⟨118,1518323,3124574⟩,⟨119,1518323,3124574⟩,⟨120,1518323,3124574⟩,⟨121,1518323,3124574⟩,⟨122,1516720,3121275⟩,⟨123,1518310,3124547⟩,⟨124,1515306,3118366⟩,⟨125,1518286,3124497⟩,⟨126,1518286,3124497⟩,⟨127,1518286,3124497⟩,⟨128,1516731,3121298⟩,⟨129,1518273,3124473⟩,⟨130,16859211,34694761⟩,⟨141,1349526,2777205⟩,⟨142,1517268,3122403⟩,⟨143,1518193,3124307⟩,⟨144,1517223,3122311⟩,⟨145,1518186,3124293⟩,⟨146,1516535,3120895⟩,⟨147,14683577,25924077⟩,⟨152,8438,17365⟩]⟩
def cap154 : Cap := ⟨154,1574565954,[(41,14144),(46,10041),(68,4555),(78,50037),(86,21127),(87,209049431),(104,70806528),(110,1705224),(145,106281283),(154,1186623490)],[⟨41,575,1603⟩,⟨87,18333759,40839515⟩,⟨95,862,2042⟩,⟨104,16564062,34143781⟩,⟨110,9028418,18579685⟩,⟨121,1443627,2970857⟩,⟨122,1504773,3096691⟩,⟨123,1506363,3099962⟩,⟨124,1503360,3093782⟩,⟨125,1506339,3099913⟩,⟨126,1506339,3099913⟩,⟨127,1506339,3099913⟩,⟨128,9028418,18579685⟩,⟨134,16564062,34087354⟩,⟨140,862,1774⟩,⟨145,18333759,34456181⟩,⟨152,575,971⟩,⟨153,3455,7110⟩]⟩
def cap155 : Cap := ⟨155,1524637494,[(44,1460),(46,12472),(68,6036),(76,83769872),(86,149438921),(100,1621578),(113,31895836),(133,36927909),(143,111084),(148,25875),(154,378346060),(155,842479884)],[⟨76,2141643,5503603⟩,⟨77,2141643,5503603⟩,⟨86,17169087,36621044⟩,⟨93,1718465,3665425⟩,⟨100,17177840,36569514⟩,⟨113,6097854,12548844⟩,⟨117,1521217,3130530⟩,⟨118,1524867,3138042⟩,⟨119,1524867,3138042⟩,⟨120,6097854,12548844⟩,⟨124,1521851,3131835⟩,⟨125,1524830,3137966⟩,⟨126,1524830,3137966⟩,⟨127,1524830,3137966⟩,⟨128,1523276,3134767⟩,⟨129,1524818,3137941⟩,⟨130,1516995,3121842⟩,⟨131,1524759,3137819⟩,⟨132,1524759,3137819⟩,⟨133,17177840,34148520⟩,⟨143,1718465,3416206⟩,⟨144,17169087,34131115⟩,⟨154,4283285,5870540⟩]⟩
def cap156 : Cap := ⟨156,3464884,[(44,2706),(46,23115),(68,13698),(72,27064),(74,49158),(75,244828),(84,46994),(114,202469),(136,192374),(137,75409),(152,107938),(155,45727),(156,2433402)],[⟨74,584,1564⟩,⟨75,4711,10915⟩,⟨77,10566,24478⟩,⟨84,17701,39911⟩,⟨89,292,658⟩,⟨93,2356,5311⟩,⟨94,35029,78982⟩,⟨115,2940,6051⟩,⟨116,1478,3042⟩,⟨117,3243,6675⟩,⟨118,3243,6675⟩,⟨119,3243,6675⟩,⟨120,3243,6675⟩,⟨121,3243,6675⟩,⟨122,1641,3377⟩,⟨123,3230,6648⟩,⟨124,227,467⟩,⟨125,3206,6598⟩,⟨126,3206,6598⟩,⟨127,3206,6598⟩,⟨128,1652,3399⟩,⟨129,3194,6574⟩,⟨132,1641,3376⟩,⟨133,3135,6451⟩,⟨134,3135,6451⟩,⟨135,3135,6451⟩,⟨136,2356,4478⟩,⟨137,35029,64459⟩,⟨145,17701,32572⟩,⟨152,10566,18611⟩,⟨155,5295,9154⟩]⟩
def cap157 : Cap := ⟨157,1258664,[(44,2709),(46,23111),(68,4563),(78,50102),(86,49100),(114,92862),(142,34501),(143,97892),(148,140455),(156,161321),(157,602048)],[⟨86,3596,8295⟩,⟨119,310,637⟩,⟨120,937,1928⟩,⟨121,937,1928⟩,⟨123,258,531⟩,⟨127,620,1277⟩,⟨129,233,479⟩,⟨141,105,217⟩,⟨143,3596,6383⟩]⟩
def cap158 : Cap := ⟨158,1321378,[(44,2706),(46,23115),(68,4562),(78,60530),(85,58329),(96,37275),(114,42801),(124,49166),(142,65353),(148,88276),(158,889265)],[⟨85,1022,2330⟩,⟨87,3308,7542⟩,⟨103,6525,14140⟩,⟨119,887,1826⟩,⟨120,1033,2126⟩,⟨121,1033,2126⟩,⟨123,451,928⟩,⟨125,6525,12676⟩,⟨142,1022,1849⟩,⟨143,3308,5984⟩]⟩
def cap159 : Cap := ⟨159,1143797,[(44,2691),(46,23121),(68,4562),(78,44821),(88,10706),(94,15418),(96,24156),(112,29374),(113,41279),(128,6210),(130,7231),(146,116408),(148,153657),(158,327495),(159,336658)],[⟨113,843,1736⟩,⟨120,266,547⟩,⟨121,797,1640⟩]⟩
def cap160 : Cap := ⟨160,1081590,[(44,2712),(46,23110),(68,4565),(78,44818),(88,10722),(94,15370),(96,24194),(112,29329),(113,29223),(122,11443),(128,7955),(130,7185),(146,116441),(148,141825),(160,612698)],[⟨113,791,1628⟩,⟨121,647,1331⟩]⟩
def cap161 : Cap := ⟨161,1049407,[(44,2706),(46,23111),(68,4563),(78,44824),(88,10706),(94,15410),(96,24166),(112,50916),(122,19513),(128,7858),(130,7257),(146,116404),(148,119495),(161,602476)],[⟨113,759,1563⟩,⟨121,390,804⟩]⟩
def cap162 : Cap := ⟨162,1009246,[(44,2704),(46,23114),(68,4561),(78,44823),(88,10701),(94,15430),(96,24148),(112,42204),(122,29015),(128,7862),(130,7230),(146,116422),(148,89987),(162,591042)],[⟨113,722,1485⟩]⟩
def cap163 : Cap := ⟨163,978786,[(44,2706),(46,23114),(68,4561),(78,44828),(88,10696),(94,15420),(96,30697),(110,10912),(111,17168),(114,3672),(122,31772),(128,7880),(130,7221),(146,116416),(148,64401),(163,587320)],[⟨111,701,1442⟩,⟨113,695,1430⟩]⟩
def cap164 : Cap := ⟨164,949559,[(44,2707),(46,23114),(68,4562),(78,44824),(88,10706),(94,15421),(96,30689),(110,10905),(111,10584),(114,10442),(122,31768),(128,7886),(130,7227),(146,116410),(148,42017),(164,580298)],[⟨111,672,1383⟩,⟨113,666,1371⟩]⟩
def cap165 : Cap := ⟨165,927578,[(44,2697),(46,23119),(68,4562),(78,44820),(88,10715),(94,15420),(96,30682),(110,16039),(114,15995),(122,31765),(128,7883),(130,7230),(146,116404),(148,25891),(165,574352)],[⟨111,648,1334⟩,⟨113,619,1274⟩]⟩
def cap166 : Cap := ⟨166,904263,[(44,2706),(46,23115),(68,4561),(78,44828),(88,10702),(94,15420),(96,30690),(110,10462),(114,21777),(122,31766),(128,7886),(130,7222),(146,116408),(148,8153),(166,568569)],[⟨111,622,1279⟩,⟨113,570,1172⟩]⟩
def cap167 : Cap := ⟨167,885150,[(44,2691),(46,23121),(68,4561),(78,44825),(88,10702),(94,15422),(96,35865),(114,26471),(122,31763),(128,7886),(130,7225),(146,109524),(167,565084)],[⟨109,367,754⟩,⟨111,582,1197⟩,⟨113,530,1090⟩]⟩
def cap168 : Cap := ⟨168,864864,[(44,2715),(46,23106),(68,4560),(78,44829),(88,10694),(94,15443),(96,31152),(114,32056),(122,31757),(128,7871),(130,7239),(146,96685),(168,556757)],[⟨111,534,1099⟩,⟨113,482,992⟩]⟩
def cap169 : Cap := ⟨169,860473,[(44,2706),(46,23114),(68,4560),(78,44828),(88,10697),(94,15451),(96,28735),(114,34907),(122,31770),(128,7855),(130,7250),(146,96324),(169,552276)],[⟨111,373,768⟩,⟨113,458,942⟩]⟩
def cap170 : Cap := ⟨170,843519,[(44,2693),(46,23115),(68,4566),(78,44819),(88,10701),(94,15436),(96,24576),(114,39866),(122,31765),(128,7875),(130,7232),(146,85169),(170,545695)],[⟨113,415,855⟩]⟩
def cap171 : Cap := ⟨171,828224,[(44,2702),(46,23114),(68,4560),(78,44828),(88,10693),(94,15477),(96,20620),(114,44522),(122,31762),(128,7836),(130,7280),(146,74894),(171,539931)],[]⟩
def cap172 : Cap := ⟨172,815166,[(44,2706),(46,23114),(68,4565),(78,44823),(88,10690),(94,15459),(96,19617),(114,45742),(122,31764),(128,7856),(130,7250),(146,65428),(172,536153)],[]⟩
def cap173 : Cap := ⟨173,803584,[(44,2703),(46,23116),(68,4561),(78,44828),(88,10690),(94,15451),(96,19624),(114,45736),(122,31761),(128,7874),(130,7237),(146,56660),(173,533341)],[]⟩
def cap174 : Cap := ⟨174,793058,[(44,2698),(46,23116),(68,4562),(78,44831),(88,10686),(94,15449),(96,19628),(114,45737),(122,31761),(128,7867),(130,7245),(146,48512),(174,530961)],[]⟩
def cap175 : Cap := ⟨175,784862,[(44,2706),(46,23113),(68,4561),(78,44830),(88,10689),(94,15455),(96,19620),(114,45733),(122,31766),(128,7851),(130,7259),(146,42107),(175,529170)],[]⟩
def cap176 : Cap := ⟨176,776130,[(44,2705),(46,23115),(68,4559),(78,44830),(88,10694),(94,15442),(96,19626),(114,45739),(122,31768),(128,7852),(130,7255),(146,34994),(176,527549)],[]⟩
def cap177 : Cap := ⟨177,768207,[(44,2698),(46,23116),(68,4562),(78,44832),(88,10685),(94,15435),(96,19644),(114,45727),(122,31774),(128,7858),(130,7246),(146,28344),(177,526279)],[]⟩
def cap178 : Cap := ⟨178,761030,[(44,2708),(46,23114),(68,4557),(78,44826),(88,10716),(94,15366),(96,19690),(114,45725),(122,31793),(128,7789),(130,7304),(146,22108),(178,525334)],[]⟩
def cap179 : Cap := ⟨179,754540,[(44,2709),(46,23113),(68,4558),(78,44825),(88,10715),(94,15367),(96,19690),(114,45727),(122,31783),(128,7825),(130,7273),(146,16252),(179,524703)],[]⟩
def cap180 : Cap := ⟨180,748693,[(44,2708),(46,23112),(68,4561),(78,44824),(88,10716),(94,15374),(96,19682),(114,45728),(122,31773),(128,7857),(130,7246),(146,10740),(180,524370)],[]⟩
def cap181 : Cap := ⟨181,743447,[(44,2709),(46,23112),(68,4560),(78,44827),(88,10711),(94,15377),(96,19682),(114,45730),(122,31765),(128,7903),(130,7205),(146,5545),(181,524323)],[]⟩
def cap182 : Cap := ⟨182,738767,[(44,2703),(46,23113),(68,4559),(78,44828),(88,10709),(94,15385),(96,19674),(114,45730),(122,31756),(128,7956),(130,7159),(146,638),(182,524552)],[]⟩
def cap183 : Cap := ⟨183,734601,[(44,2699),(46,23115),(68,4563),(78,44828),(88,10694),(94,15435),(96,19635),(114,45734),(122,31768),(128,7867),(130,4744),(183,523513)],[]⟩
def cap184 : Cap := ⟨184,730898,[(44,2702),(46,23114),(68,4561),(78,44826),(88,10700),(94,15431),(96,19635),(114,45737),(122,31764),(128,7879),(130,1957),(184,522588)],[]⟩
def cap185 : Cap := ⟨185,727642,[(44,2698),(46,23119),(68,4561),(78,44828),(88,10692),(94,15421),(96,19654),(114,45733),(122,31766),(128,7195),(185,521972)],[]⟩
def cap186 : Cap := ⟨186,724808,[(44,2709),(46,23112),(68,4562),(78,44823),(88,10710),(94,15408),(96,19651),(114,45731),(122,31764),(128,4748),(186,521591)],[]⟩
def cap187 : Cap := ⟨187,722387,[(44,2705),(46,23114),(68,4563),(78,44820),(88,10714),(94,15397),(96,19659),(114,45736),(122,31763),(128,2378),(187,521537)],[]⟩
def cap188 : Cap := ⟨188,720359,[(44,2707),(46,23114),(68,4561),(78,44825),(88,10703),(94,15391),(96,19672),(114,45743),(122,31762),(188,521804)],[]⟩
def cap189 : Cap := ⟨189,718717,[(44,2707),(46,23114),(68,4561),(78,44829),(88,10697),(94,15377),(96,19695),(114,45728),(122,29914),(189,522095)],[]⟩
def cap190 : Cap := ⟨190,717446,[(44,2708),(46,23111),(68,4564),(78,44825),(88,10697),(94,15384),(96,19689),(114,45731),(122,28045),(190,522691)],[]⟩
def cap191 : Cap := ⟨191,716542,[(44,2707),(46,23113),(68,4562),(78,44826),(88,10703),(94,15372),(96,19696),(114,45725),(122,26239),(191,523598)],[]⟩
def cap192 : Cap := ⟨192,715999,[(44,2709),(46,23111),(68,4561),(78,44828),(88,10703),(94,15378),(96,19688),(114,45726),(122,24477),(192,524816)],[]⟩
def caps : List Cap := [cap146,cap147,cap148,cap149,cap150,cap151,cap152,cap153,cap154,cap155,cap156,cap157,cap158,cap159,cap160,cap161,cap162,cap163,cap164,cap165,cap166,cap167,cap168,cap169,cap170,cap171,cap172,cap173,cap174,cap175,cap176,cap177,cap178,cap179,cap180,cap181,cap182,cap183,cap184,cap185,cap186,cap187,cap188,cap189,cap190,cap191,cap192]

def ker (i j : Nat) : Int := (N:Int)*(L/(max i j : Int))
def ff (j : Nat) : Int := (N:Int)*(L/(j:Int))
def ceilDiv (a b : Int) : Int := (a+b-1)/b

def rowValid (r : Row) : Bool :=
  decide (0<r.ts.length ∧ 1<=r.ts.head! ∧ r.ts.getLast!<96 ∧ r.ts.length=r.a.length ∧ r.a.sum=192 ∧ 768<=r.rhs ∧ r.rhs<=1536 ∧ r.inherited<=1) &&
  (r.ts.zip r.ts.tail).all (fun (a,b) => decide (a<b))
def counts : List Nat → Nat → List (List Nat)
  | [], _ => [[]]
  | t::ts, n => (List.range (n/t+1)).flatMap (fun x => (counts ts (n-x*t)).map (fun a => x::a))
def stepCheck (r : Row) (a : List Nat) : Bool :=
  if a.sum<2 then true else
    let levels := (List.range r.a.length).map (fun i => (r.a.take (i+1)).sum)
    let va := levels.zip a
    let s : Int := (va.map (fun (v,x) => (v:Int)*x)).sum
    let q : Int := (va.map (fun (v,x) => (v:Int)*v*x)).sum
    let m : Int := ((va.map (fun (v,x) => if 0<x then v else 0)).foldl max 0 : Nat)
    decide (s*s-q<=(r.rhs-768)*(s-m))
def rowStepValid (r : Row) : Bool := if r.inherited=0 then (counts r.ts 191).all (stepCheck r) else true

def testValid (t : Test) : Bool :=
  decide (t.r<rows.length ∧ 0<=t.mult ∧ t.qs.length=(rows[t.r]!).ts.length) && t.qs.all (fun q => decide (q<=8))

def covNumer (i j : Nat) : Int := (tests.map (fun t =>
  let r := rows[t.r]!
  let pref : Nat := ((r.ts.zip r.a).map (fun (k,a) => if k*N/192<j then a else 0)).sum
  let pen : Nat := (((r.ts.zip r.a).zip t.qs).map (fun ((k,a),q) => if i<=k*N/192 then a*q else 0)).sum
  let quad : Nat := ((r.a.zip t.qs).map (fun (a,q) => a*q*q)).sum
  t.mult*(128*(pref:Int)+16*(pen:Int)-16*r.rhs-(quad:Int)))).sum

def items (ws : List Term) : List (Nat × Int) := ws.map (fun x => (x.t, ((ws.filter (fun y=>y.t<=x.t)).map Term.w).sum))
def knapsack (ws : List Term) (cap : Nat) : Int :=
  let its := items ws
  let dp := (List.range cap).foldl (fun (dp : Array Int) k0 =>
    let k := k0+1
    let best := its.foldl (fun best x => if x.1<=k then max best (dp[k-x.1]!+x.2) else best) dp[k-1]!
    dp.push best) #[0]
  dp[cap]!

def capValid (c : Cap) : Bool :=
  decide (1<=c.i ∧ c.i<=N/2 ∧ 0<=c.eta ∧ (c.eta>0 ∨ c.v=[])) &&
  c.v.all (fun (j,v) => decide (1<=j ∧ j<=c.i ∧ 0<=v)) &&
  c.w.all (fun x => decide (1<=x.t ∧ x.t<c.i ∧ 0<x.w ∧ 0<=x.u)) &&
  (c.w.zip c.w.tail).all (fun (a,b) => decide (a.t<b.t)) &&
  (let energy := (c.v.map (fun (j,v) => (c.v.map (fun (k,w) => v*w*ker j k)).sum)).sum
   let kn := knapsack c.w (N-c.i)
   let rhs := ceilDiv (dn*c.eta*((N+1-c.i):Int)) (dd*(N:Int)) +
     (if c.eta=0 then 0 else ceilDiv energy (L*c.eta)) + ceilDiv (dn*kn) dd +
     (c.w.map (fun x => ceilDiv (x.u*x.u) x.w)).sum
   (List.range c.i).all (fun j0 =>
     let j := j0+1
     let hv := (c.v.map (fun (k,w) => ker j k * w)).sum
     let fu := ff j * ((c.w.filter (fun x=>x.t<j)).map Term.u).sum
     decide (L*covNumer c.i j+49152*(hv+fu)>24576*L*rhs)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem row_data_valid : rows.all rowValid = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem scalar_rows_valid : rows.all rowStepValid = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem test_data_valid : tests.all testValid = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lcm_valid : (List.range (N/2)).all (fun j => decide (L%(j+1:Int)=0)) = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_feasible_caps_present : (List.range (N/2)).all (fun j =>
  if dd*(N:Int)*(N:Int)<=dn*(j+1:Int)*(N-j:Int) then caps.any (fun c=>c.i=j+1) else true) = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap146 : capValid cap146 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap147 : capValid cap147 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap148 : capValid cap148 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap149 : capValid cap149 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap150 : capValid cap150 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap151 : capValid cap151 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap152 : capValid cap152 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap153 : capValid cap153 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap154 : capValid cap154 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap155 : capValid cap155 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap156 : capValid cap156 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap157 : capValid cap157 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap158 : capValid cap158 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap159 : capValid cap159 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap160 : capValid cap160 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap161 : capValid cap161 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap162 : capValid cap162 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap163 : capValid cap163 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap164 : capValid cap164 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap165 : capValid cap165 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap166 : capValid cap166 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap167 : capValid cap167 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap168 : capValid cap168 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap169 : capValid cap169 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap170 : capValid cap170 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap171 : capValid cap171 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap172 : capValid cap172 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap173 : capValid cap173 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap174 : capValid cap174 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap175 : capValid cap175 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap176 : capValid cap176 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap177 : capValid cap177 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap178 : capValid cap178 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap179 : capValid cap179 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap180 : capValid cap180 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap181 : capValid cap181 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap182 : capValid cap182 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap183 : capValid cap183 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap184 : capValid cap184 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap185 : capValid cap185 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap186 : capValid cap186 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap187 : capValid cap187 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap188 : capValid cap188 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap189 : capValid cap189 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap190 : capValid cap190 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap191 : capValid cap191 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check_cap192 : capValid cap192 = true := by native_decide
#print axioms row_data_valid
#print axioms scalar_rows_valid
#print axioms test_data_valid
#print axioms lcm_valid
#print axioms all_feasible_caps_present
#print axioms check_cap146
#print axioms check_cap147
#print axioms check_cap148
#print axioms check_cap149
#print axioms check_cap150
#print axioms check_cap151
#print axioms check_cap152
#print axioms check_cap153
#print axioms check_cap154
#print axioms check_cap155
#print axioms check_cap156
#print axioms check_cap157
#print axioms check_cap158
#print axioms check_cap159
#print axioms check_cap160
#print axioms check_cap161
#print axioms check_cap162
#print axioms check_cap163
#print axioms check_cap164
#print axioms check_cap165
#print axioms check_cap166
#print axioms check_cap167
#print axioms check_cap168
#print axioms check_cap169
#print axioms check_cap170
#print axioms check_cap171
#print axioms check_cap172
#print axioms check_cap173
#print axioms check_cap174
#print axioms check_cap175
#print axioms check_cap176
#print axioms check_cap177
#print axioms check_cap178
#print axioms check_cap179
#print axioms check_cap180
#print axioms check_cap181
#print axioms check_cap182
#print axioms check_cap183
#print axioms check_cap184
#print axioms check_cap185
#print axioms check_cap186
#print axioms check_cap187
#print axioms check_cap188
#print axioms check_cap189
#print axioms check_cap190
#print axioms check_cap191
#print axioms check_cap192

end MedialCapAware65
