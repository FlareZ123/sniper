import Std

set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace LadderBridgeChunks3

-- Each code stores the five multiplicities of direct, diamond,
-- triangle-prism, matching-prism and cube connections in base 128.
def decode (z : Nat) : Nat × Nat × Nat × Nat × Nat :=
  (z%128,(z/128)%128,(z/128^2)%128,(z/128^3)%128,(z/128^4)%128)

def valid (C : Nat) (z : Nat) : Prop :=
  let (u,a,b,c,t) := decode z
  let S := u+4*a+7*b+8*c+14*t
  let D := 3*a+14*b+22*c+77*t
  2≤a+b+c+t ∧ 4≤u+a+b+c+t ∧ 2*C+2*D=S*(S-1)

theorem chunk_sound (lo : Nat) (codes : Array Nat)
    (h : ∀ i : Fin codes.size, valid (lo+i.val) codes[i.val]!)
    (C : Nat) (hlo : lo≤C) (hhi : C<lo+codes.size) : ∃ z, valid C z := by
  let i : Fin codes.size := ⟨C-lo,by omega⟩
  have he : lo+i.val=C := by dsimp [i];omega
  have hh := h i
  rw [he] at hh
  exact ⟨codes[i.val]!,hh⟩
def data0 : Array Nat := #[782,16539,2114304,658,8388740,2114180,534,8388616,2114056,410,33537,2113932,286,2098051,2113808,6307849,2097927,2113684,17408,2097803,2113560,17284,2097679,6291720,17160,2097555,6291596,17036,2097431,1155,16912,2097307]
theorem check0 : ∀ i : Fin data0.size, valid (685+i.val) data0[i.val]! := by
  unfold valid
  decide +kernel
theorem cover0 (C : Nat) (hlo : 685≤C) (hhi : C≤716) : ∃ z, valid C z :=
  chunk_sound 685 data0 check0 C hlo (by change C<717;omega)

def data1 : Array Nat := #[1031,16788,4210829,907,16664,4210705,783,16540,268436227,659,4194700,268436103,535,4194576,268435979,411,4194452,2098176,287,4194328,2098052,2113809,2162817,2097928,2113685,17409,2097804,2113561,17285,2097680,2146688,17161]
theorem check1 : ∀ i : Fin data1.size, valid (717+i.val) data1[i.val]! := by
  unfold valid
  decide +kernel
theorem cover1 (C : Nat) (hlo : 717≤C) (hhi : C≤748) : ∃ z, valid C z :=
  chunk_sound 717 data1 check1 C hlo (by change C<749;omega)

def data2 : Array Nat := #[2097556,1280,17037,2097432,1156,16913,2097308,1032,16789,4195073,908,16665,4194949,784,16541,4194825,660,2114306,4194701,536,2114182,4194577,412,2114058,4194453,288,2113934,4194329,2098053,2113810,272629897,2097929]
theorem check2 : ∀ i : Fin data2.size, valid (749+i.val) data2[i.val]! := by
  unfold valid
  decide +kernel
theorem cover2 (C : Nat) (hlo : 749≤C) (hhi : C≤780) : ∃ z, valid C z :=
  chunk_sound 749 data2 check2 C hlo (by change C<781;omega)

def data3 : Array Nat := #[2113686,17410,2097805,2113562,17286,2097681,270549130,17162,2097557,1281,17038,2097433,1157,16914,2097309,1033,16790,270532877,909,16666,270532753,785,16542,49793,661,268452110,2114307,537,268451986,2114183,413,33664]
theorem check3 : ∀ i : Fin data3.size, valid (781+i.val) data3[i.val]! := by
  unfold valid
  decide +kernel
theorem cover3 (C : Nat) (hlo : 781≤C) (hhi : C≤812) : ∃ z, valid C z :=
  chunk_sound 781 data3 check3 C hlo (by change C<813;omega)

def data4 : Array Nat := #[2114059,289,2098178,2113935,4194330,2098054,2113811,268435733,2097930,2113687,17411,2097806,2113563,17287,2097682,6291847,17163,2097558,1282,17039,2097434,1158,16915,2097310,1034,16791,4210956,910,16667,4210832,786,16543]
theorem check4 : ∀ i : Fin data4.size, valid (813+i.val) data4[i.val]! := by
  unfold valid
  decide +kernel
theorem cover4 (C : Nat) (hlo : 813≤C) (hhi : C≤844) : ∃ z, valid C z :=
  chunk_sound 813 data4 check4 C hlo (by change C<845;omega)

def data5 : Array Nat := #[4210708,662,4194827,268436354,538,4194703,268436230,414,4194579,33665,290,4194455,2098179,2113936,4194331,2098055,2113812,17536,2097931,2113688,17412,2097807,2113564,17288,2097683,82177,17164,2097559,1283,17040,2097435,1159]
theorem check5 : ∀ i : Fin data5.size, valid (845+i.val) data5[i.val]! := by
  unfold valid
  decide +kernel
theorem cover5 (C : Nat) (hlo : 845≤C) (hhi : C≤876) : ∃ z, valid C z :=
  chunk_sound 845 data5 check5 C hlo (by change C<877;omega)

def data6 : Array Nat := #[16916,2097311,1035,16792,4195200,911,16668,4195076,787,16544,4194952,663,2114433,4194828,539,2114309,4194704,415,2114185,4194580,291,2114061,4194456,2098180,2113937,4194332,2098056,2113813,17537,2097932,2113689,17413]
theorem check6 : ∀ i : Fin data6.size, valid (877+i.val) data6[i.val]! := by
  unfold valid
  decide +kernel
theorem cover6 (C : Nat) (hlo : 877≤C) (hhi : C≤908) : ∃ z, valid C z :=
  chunk_sound 877 data6 check6 C hlo (by change C<909;omega)

def data7 : Array Nat := #[2097808,2113565,17289,2097684,1408,17165,2097560,1284,17041,2097436,1160,16917,2097312,1036,16793,6291477,912,16669,270533004,788,16545,49920,664,4210710,2114434,540,268452237,2114310,416,268452113,2114186,292]
theorem check7 : ∀ i : Fin data7.size, valid (909+i.val) data7[i.val]! := by
  unfold valid
  decide +kernel
theorem cover7 (C : Nat) (hlo : 909≤C) (hhi : C≤940) : ∃ z, valid C z :=
  chunk_sound 909 data7 check7 C hlo (by change C<941;omega)

def data8 : Array Nat := #[2098305,2114062,4194457,2098181,2113938,4194333,2098057,2113814,17538,2097933,2113690,17414,2097809,2113566,17290,2097685,1409,17166,2097561,1285,17042,2097437,1161,16918,2097313,1037,16794,4211083,913,16670,4210959,789]
theorem check8 : ∀ i : Fin data8.size, valid (941+i.val) data8[i.val]! := by
  unfold valid
  decide +kernel
theorem cover8 (C : Nat) (hlo : 941≤C) (hhi : C≤972) : ∃ z, valid C z :=
  chunk_sound 941 data8 check8 C hlo (by change C<973;omega)

def data9 : Array Nat := #[16546,4210835,665,4194954,4210711,541,4194830,268436481,417,4194706,33792,293,4194582,2098306,2114063,4194458,2098182,2113939,4194334,2098058,2113815,17539,2097934,2113691,17415,2097810,2113567,17291,2097686,1410,17167,2097562]
theorem check9 : ∀ i : Fin data9.size, valid (973+i.val) data9[i.val]! := by
  unfold valid
  decide +kernel
theorem cover9 (C : Nat) (hlo : 973≤C) (hhi : C≤1004) : ∃ z, valid C z :=
  chunk_sound 973 data9 check9 C hlo (by change C<1005;omega)

def data10 : Array Nat := #[1286,17043,2097438,1162,16919,2097314,1038,16795,2130689,914,16671,4195203,790,16547,4195079,666,2114560,4194955,542,2114436,4194831,418,2114312,4194707,294,2114188,4194583,2098307,2114064,4194459,2098183,2113940]
theorem check10 : ∀ i : Fin data10.size, valid (1005+i.val) data10[i.val]! := by
  unfold valid
  decide +kernel
theorem cover10 (C : Nat) (hlo : 1005≤C) (hhi : C≤1036) : ∃ z, valid C z :=
  chunk_sound 1005 data10 check10 C hlo (by change C<1037;omega)

def data11 : Array Nat := #[17664,2098059,2113816,17540,2097935,2113692,17416,2097811,2113568,17292,2097687,1411,17168,2097563,1287,17044,2097439,1163,16920,2097315,1039,16796,6291604,915,16672,6291480,791,16548,270533131,667,4210837,2114561]
theorem check11 : ∀ i : Fin data11.size, valid (1037+i.val) data11[i.val]! := by
  unfold valid
  decide +kernel
theorem cover11 (C : Nat) (hlo : 1037≤C) (hhi : C≤1068) : ∃ z, valid C z :=
  chunk_sound 1037 data11 check11 C hlo (by change C<1069;omega)

def data12 : Array Nat := #[543,4210713,2114437,419,268452364,2114313,295,2098432,2114189,4194584,2098308,2114065,4194460,2098184,2113941,17665,2098060,2113817,17541,2097936,2113693,17417,2097812,1536,17293,2097688,1412,17169,2097564,1288,17045,2097440]
theorem check12 : ∀ i : Fin data12.size, valid (1069+i.val) data12[i.val]! := by
  unfold valid
  decide +kernel
theorem cover12 (C : Nat) (hlo : 1069≤C) (hhi : C≤1100) : ∃ z, valid C z :=
  chunk_sound 1069 data12 check12 C hlo (by change C<1101;omega)

def data13 : Array Nat := #[1164,16921,2097316,1040,16797,4211210,916,16673,4211086,792,16549,4210962,668,4195081,4210838,544,4194957,4210714,420,4194833,268436608,296,4194709,2098433,2114190,4194585,2098309,2114066,4194461,2098185,2113942,17666]
theorem check13 : ∀ i : Fin data13.size, valid (1101+i.val) data13[i.val]! := by
  unfold valid
  decide +kernel
theorem cover13 (C : Nat) (hlo : 1101≤C) (hhi : C≤1132) : ∃ z, valid C z :=
  chunk_sound 1101 data13 check13 C hlo (by change C<1133;omega)

def data14 : Array Nat := #[2098061,2113818,17542,2097937,2113694,17418,2097813,1537,17294,2097689,1413,17170,2097565,1289,17046,2097441,1165,16922,2097317,1041,16798,2130816,917,16674,4195330,793,16550,4195206,669,50049,4195082,545]
theorem check14 : ∀ i : Fin data14.size, valid (1133+i.val) data14[i.val]! := by
  unfold valid
  decide +kernel
theorem cover14 (C : Nat) (hlo : 1133≤C) (hhi : C≤1164) : ∃ z, valid C z :=
  chunk_sound 1133 data14 check14 C hlo (by change C<1165;omega)

def data15 : Array Nat := #[2114563,4194958,421,2114439,4194834,297,2114315,4194710,2098434,2114191,4194586,2098310,2114067,4194462,2098186,2113943,17667,2098062,2113819,17543,2097938,2113695,17419,2097814,1538,17295,2097690,1414,17171,2097566,1290,17047]
theorem check15 : ∀ i : Fin data15.size, valid (1165+i.val) data15[i.val]! := by
  unfold valid
  decide +kernel
theorem cover15 (C : Nat) (hlo : 1165≤C) (hhi : C≤1196) : ∃ z, valid C z :=
  chunk_sound 1165 data15 check15 C hlo (by change C<1197;omega)

def data16 : Array Nat := #[2097442,1166,16923,2097318,1042,16799,6291731,918,16675,6291607,794,16551,6291483,670,4210964,2114688,546,4210840,2114564,422,4210716,2114440,298,33921,2114316,4194711,2098435,2114192,4194587,2098311,2114068,4194463]
theorem check16 : ∀ i : Fin data16.size, valid (1197+i.val) data16[i.val]! := by
  unfold valid
  decide +kernel
theorem cover16 (C : Nat) (hlo : 1197≤C) (hhi : C≤1228) : ∃ z, valid C z :=
  chunk_sound 1197 data16 check16 C hlo (by change C<1229;omega)

def data17 : Array Nat := #[2098187,2113944,17668,2098063,2113820,17544,2097939,2113696,17420,2097815,1539,17296,2097691,1415,17172,2097567,1291,17048,2097443,1167,16924,2097319,1043,16800,4211337,919,16676,4211213,795,16552,4211089,671]
theorem check17 : ∀ i : Fin data17.size, valid (1229+i.val) data17[i.val]! := by
  unfold valid
  decide +kernel
theorem cover17 (C : Nat) (hlo : 1229≤C) (hhi : C≤1260) : ∃ z, valid C z :=
  chunk_sound 1229 data17 check17 C hlo (by change C<1261;omega)

def data18 : Array Nat := #[4195208,4210965,547,4195084,4210841,423,4194960,4210717,299,4194836,2098560,2114317,4194712,2098436,2114193,4194588,2098312,2114069,4194464,2098188,2113945,17669,2098064,2113821,17545,2097940,2113697,17421,2097816,1540,17297,2097692]
theorem check18 : ∀ i : Fin data18.size, valid (1261+i.val) data18[i.val]! := by
  unfold valid
  decide +kernel
theorem cover18 (C : Nat) (hlo : 1261≤C) (hhi : C≤1292) : ∃ z, valid C z :=
  chunk_sound 1261 data18 check18 C hlo (by change C<1293;omega)

def data19 : Array Nat := #[1416,17173,2097568,1292,17049,2097444,1168,16925,2097320,1044,16801,66305,920,16677,4195457,796,16553,4195333,672,6291485,4195209,548,2114690,4195085,424,2114566,4194961,300,2114442,4194837,2098561,2114318]
theorem check19 : ∀ i : Fin data19.size, valid (1293+i.val) data19[i.val]! := by
  unfold valid
  decide +kernel
theorem cover19 (C : Nat) (hlo : 1293≤C) (hhi : C≤1324) : ∃ z, valid C z :=
  chunk_sound 1293 data19 check19 C hlo (by change C<1325;omega)

def data20 : Array Nat := #[4194713,2098437,2114194,4194589,2098313,2114070,4194465,2098189,2113946,17670,2098065,2113822,17546,2097941,2113698,17422,2097817,1541,17298,2097693,1417,17174,2097569,1293,17050,2097445,1169,16926,2097321,1045,16802,6291858]
theorem check20 : ∀ i : Fin data20.size, valid (1325+i.val) data20[i.val]! := by
  unfold valid
  decide +kernel
theorem cover20 (C : Nat) (hlo : 1325≤C) (hhi : C≤1356) : ∃ z, valid C z :=
  chunk_sound 1325 data20 check20 C hlo (by change C<1357;omega)

def data21 : Array Nat := #[921,16678,6291734,797,16554,6291610,673,4211091,6291486,549,4210967,2114691,425,4210843,2114567,301,4210719,2114443,4194838,2098562,2114319,4194714,2098438,2114195,4194590,2098314,2114071,4194466,2098190,2113947,17671,2098066]
theorem check21 : ∀ i : Fin data21.size, valid (1357+i.val) data21[i.val]! := by
  unfold valid
  decide +kernel
theorem cover21 (C : Nat) (hlo : 1357≤C) (hhi : C≤1388) : ∃ z, valid C z :=
  chunk_sound 1357 data21 check21 C hlo (by change C<1389;omega)

def data22 : Array Nat := #[2113823,17547,2097942,2113699,17423,2097818,1542,17299,2097694,1418,17175,2097570,1294,17051,2097446,1170,16927,2097322,1046,16803,4211464,922,16679,4211340,798,16555,4211216,674,4195335,4211092,550,4195211]
theorem check22 : ∀ i : Fin data22.size, valid (1389+i.val) data22[i.val]! := by
  unfold valid
  decide +kernel
theorem cover22 (C : Nat) (hlo : 1389≤C) (hhi : C≤1420) : ∃ z, valid C z :=
  chunk_sound 1389 data22 check22 C hlo (by change C<1421;omega)

def data23 : Array Nat := #[4210968,426,4195087,4210844,302,4194963,4210720,2114444,4194839,2098563,2114320,4194715,2098439,2114196,4194591,2098315,2114072,4194467,2098191,2113948,17672,2098067,2113824,17548,2097943,2113700,17424,2097819,1543,17300,2097695,1419]
theorem check23 : ∀ i : Fin data23.size, valid (1421+i.val) data23[i.val]! := by
  unfold valid
  decide +kernel
theorem cover23 (C : Nat) (hlo : 1421≤C) (hhi : C≤1452) : ∃ z, valid C z :=
  chunk_sound 1421 data23 check23 C hlo (by change C<1453;omega)

def data24 : Array Nat := #[17176,2097571,1295,17052,2097447,1171,16928,2097323,1047,16804,66432,923,16680,4195584,799,16556,4195460,675,6291612,4195336,551,2114817,4195212,427,2114693,4195088,303,2114569,4194964,2098688,2114445,4194840]
theorem check24 : ∀ i : Fin data24.size, valid (1453+i.val) data24[i.val]! := by
  unfold valid
  decide +kernel
theorem cover24 (C : Nat) (hlo : 1453≤C) (hhi : C≤1484) : ∃ z, valid C z :=
  chunk_sound 1453 data24 check24 C hlo (by change C<1485;omega)

def data25 : Array Nat := #[2098564,2114321,4194716,2098440,2114197,4194592,2098316,2114073,4194468,2098192,2113949,17673,2098068,2113825,17549,2097944,2113701,17425,2097820,1544,17301,2097696,1420,17177,2097572,1296,17053,2097448,1172,16929,2097324,1048]
theorem check25 : ∀ i : Fin data25.size, valid (1485+i.val) data25[i.val]! := by
  unfold valid
  decide +kernel
theorem cover25 (C : Nat) (hlo : 1485≤C) (hhi : C≤1516) : ∃ z, valid C z :=
  chunk_sound 1485 data25 check25 C hlo (by change C<1517;omega)

def data26 : Array Nat := #[16805,6291985,924,16681,6291861,800,16557,6291737,676,4211218,6291613,552,4211094,2114818,428,4210970,2114694,304,4210846,2114570,4194965,2098689,2114446,4194841,2098565,2114322,4194717,2098441,2114198,4194593,2098317,2114074]
theorem check26 : ∀ i : Fin data26.size, valid (1517+i.val) data26[i.val]! := by
  unfold valid
  decide +kernel
theorem cover26 (C : Nat) (hlo : 1517≤C) (hhi : C≤1548) : ∃ z, valid C z :=
  chunk_sound 1517 data26 check26 C hlo (by change C<1549;omega)

def data27 : Array Nat := #[4194469,2098193,2113950,17674,2098069,2113826,17550,2097945,2113702,17426,2097821,1545,17302,2097697,1421,17178,2097573,1297,17054,2097449,1173,16930,2097325,1049,16806,4211591,925,16682,4211467,801,16558,4211343]
theorem check27 : ∀ i : Fin data27.size, valid (1549+i.val) data27[i.val]! := by
  unfold valid
  decide +kernel
theorem cover27 (C : Nat) (hlo : 1549≤C) (hhi : C≤1580) : ∃ z, valid C z :=
  chunk_sound 1549 data27 check27 C hlo (by change C<1581;omega)

def data28 : Array Nat := #[677,4195462,4211219,553,4195338,4211095,429,4195214,4210971,305,4195090,4210847,2114571,4194966,2098690,2114447,4194842,2098566,2114323,4194718,2098442,2114199,4194594,2098318,2114075,4194470,2098194,2113951,17675,2098070,2113827,17551]
theorem check28 : ∀ i : Fin data28.size, valid (1581+i.val) data28[i.val]! := by
  unfold valid
  decide +kernel
theorem cover28 (C : Nat) (hlo : 1581≤C) (hhi : C≤1612) : ∃ z, valid C z :=
  chunk_sound 1581 data28 check28 C hlo (by change C<1613;omega)

def data29 : Array Nat := #[2097946,2113703,17427,2097822,1546,17303,2097698,1422,17179,2097574,1298,17055,2097450,1174,16931,2097326,1050,16807,6307868,926,16683,2131073,802,16559,4195587,678,6291739,4195463,554,6291615,4195339,430]
theorem check29 : ∀ i : Fin data29.size, valid (1613+i.val) data29[i.val]! := by
  unfold valid
  decide +kernel
theorem cover29 (C : Nat) (hlo : 1613≤C) (hhi : C≤1644) : ∃ z, valid C z :=
  chunk_sound 1613 data29 check29 C hlo (by change C<1645;omega)

def data30 : Array Nat := #[2114820,4195215,306,2114696,4195091,4210848,2114572,4194967,2098691,2114448,4194843,2098567,2114324,4194719,2098443,2114200,4194595,2098319,2114076,4194471,2098195,2113952,17676,2098071,2113828,17552,2097947,2113704,17428,2097823,1547,17304]
theorem check30 : ∀ i : Fin data30.size, valid (1645+i.val) data30[i.val]! := by
  unfold valid
  decide +kernel
theorem cover30 (C : Nat) (hlo : 1645≤C) (hhi : C≤1676) : ∃ z, valid C z :=
  chunk_sound 1645 data30 check30 C hlo (by change C<1677;omega)

def data31 : Array Nat := #[2097699,1423,17180,2097575,1299,17056,2097451,1175,16932,2097327,1051,16808,6292112,927,16684,6291988,803,16560,6291864,679,4211345,6291740,555,4211221,6291616,431,4211097,2114821,307,4210973,2114697,4195092]
theorem check31 : ∀ i : Fin data31.size, valid (1677+i.val) data31[i.val]! := by
  unfold valid
  decide +kernel
theorem cover31 (C : Nat) (hlo : 1677≤C) (hhi : C≤1708) : ∃ z, valid C z :=
  chunk_sound 1677 data31 check31 C hlo (by change C<1709;omega)

def data32 : Array Nat := #[4210849,2114573,4194968,2098692,2114449,4194844,2098568,2114325,4194720,2098444,2114201,4194596,2098320,2114077,4194472,2098196,2113953,17677,2098072,2113829,17553,2097948,2113705,17429,2097824,1548,17305,2097700,1424,17181,2097576,1300]
theorem check32 : ∀ i : Fin data32.size, valid (1709+i.val) data32[i.val]! := by
  unfold valid
  decide +kernel
theorem cover32 (C : Nat) (hlo : 1709≤C) (hhi : C≤1740) : ∃ z, valid C z :=
  chunk_sound 1709 data32 check32 C hlo (by change C<1741;omega)

def data33 : Array Nat := #[17057,2097452,1176,16933,2097328,1052,16809,4211718,928,16685,4211594,804,16561,4211470,680,4195589,4211346,556,4195465,4211222,432,4195341,4211098,308,4195217,4210974,2114698,4195093,4210850,2114574,4194969,2098693]
theorem check33 : ∀ i : Fin data33.size, valid (1741+i.val) data33[i.val]! := by
  unfold valid
  decide +kernel
theorem cover33 (C : Nat) (hlo : 1741≤C) (hhi : C≤1772) : ∃ z, valid C z :=
  chunk_sound 1741 data33 check33 C hlo (by change C<1773;omega)

def data34 : Array Nat := #[2114450,4194845,2098569,2114326,4194721,2098445,2114202,4194597,2098321,2114078,4194473,2098197,2113954,17678,2098073,2113830,17554,2097949,2113706,17430,2097825,1549,17306,2097701,1425,17182,2097577,1301,17058,2097453,1177,16934]
theorem check34 : ∀ i : Fin data34.size, valid (1773+i.val) data34[i.val]! := by
  unfold valid
  decide +kernel
theorem cover34 (C : Nat) (hlo : 1773≤C) (hhi : C≤1804) : ∃ z, valid C z :=
  chunk_sound 1773 data34 check34 C hlo (by change C<1805;omega)

def data35 : Array Nat := #[2097329,1053,16810,268435752,929,16686,6307871,805,16562,4195714,681,6291866,4195590,557,6291742,4195466,433,6291618,4195342,309,2114823,4195218,4210975,2114699,4195094,4210851,2114575,4194970,2098694,2114451,4194846,2098570]
theorem check35 : ∀ i : Fin data35.size, valid (1805+i.val) data35[i.val]! := by
  unfold valid
  decide +kernel
theorem cover35 (C : Nat) (hlo : 1805≤C) (hhi : C≤1836) : ∃ z, valid C z :=
  chunk_sound 1805 data35 check35 C hlo (by change C<1837;omega)

def data36 : Array Nat := #[2114327,4194722,2098446,2114203,4194598,2098322,2114079,4194474,2098198,2113955,17679,2098074,2113831,17555,2097950,2113707,17431,2097826,1550,17307,2097702,1426,17183,2097578,1302,17059,2097454,1178,16935,2097330,1054,16811]
theorem check36 : ∀ i : Fin data36.size, valid (1837+i.val) data36[i.val]! := by
  unfold valid
  decide +kernel
theorem cover36 (C : Nat) (hlo : 1837≤C) (hhi : C≤1868) : ∃ z, valid C z :=
  chunk_sound 1837 data36 check36 C hlo (by change C<1869;omega)

def data37 : Array Nat := #[6292239,930,16687,6292115,806,16563,6291991,682,4211472,6291867,558,4211348,6291743,434,4211224,6291619,310,4211100,2114824,4195219,4210976,2114700,4195095,4210852,2114576,4194971,2098695,2114452,4194847,2098571,2114328,4194723]
theorem check37 : ∀ i : Fin data37.size, valid (1869+i.val) data37[i.val]! := by
  unfold valid
  decide +kernel
theorem cover37 (C : Nat) (hlo : 1869≤C) (hhi : C≤1900) : ∃ z, valid C z :=
  chunk_sound 1869 data37 check37 C hlo (by change C<1901;omega)

def data38 : Array Nat := #[2098447,2114204,4194599,2098323,2114080,4194475,2098199,2113956,17680,2098075,2113832,17556,2097951,2113708,17432,2097827,1551,17308,2097703,1427,17184,2097579,1303,17060,2097455,1179,16936,2097331,1055,16812,4211845,931]
theorem check38 : ∀ i : Fin data38.size, valid (1901+i.val) data38[i.val]! := by
  unfold valid
  decide +kernel
theorem cover38 (C : Nat) (hlo : 1901≤C) (hhi : C≤1932) : ∃ z, valid C z :=
  chunk_sound 1901 data38 check38 C hlo (by change C<1933;omega)

def data39 : Array Nat := #[16688,4211721,807,16564,4211597,683,4195716,4211473,559,4195592,4211349,435,4195468,4211225,311,4195344,4211101,2114825,4195220,4210977,2114701,4195096,4210853,2114577,4194972,2098696,2114453,4194848,2098572,2114329,4194724,2098448]
theorem check39 : ∀ i : Fin data39.size, valid (1933+i.val) data39[i.val]! := by
  unfold valid
  decide +kernel
theorem cover39 (C : Nat) (hlo : 1933≤C) (hhi : C≤1964) : ∃ z, valid C z :=
  chunk_sound 1933 data39 check39 C hlo (by change C<1965;omega)

def data40 : Array Nat := #[2114205,4194600,2098324,2114081,4194476,2098200,2113957,17681,2098076,2113833,17557,2097952,2113709,17433,2097828,1552,17309,2097704,1428,17185,2097580,1304,17061,2097456,1180,16937,2097332,1056,16813,268435879,932,16689]
theorem check40 : ∀ i : Fin data40.size, valid (1965+i.val) data40[i.val]! := by
  unfold valid
  decide +kernel
theorem cover40 (C : Nat) (hlo : 1965≤C) (hhi : C≤1996) : ∃ z, valid C z :=
  chunk_sound 1965 data40 check40 C hlo (by change C<1997;omega)

def data41 : Array Nat := #[268435755,808,16565,4195841,684,6291993,4195717,560,6291869,4195593,436,6291745,4195469,312,6291621,4195345,4211102,2114826,4195221,4210978,2114702,4195097,4210854,2114578,4194973,2098697,2114454,4194849,2098573,2114330,4194725,2098449]
theorem check41 : ∀ i : Fin data41.size, valid (1997+i.val) data41[i.val]! := by
  unfold valid
  decide +kernel
theorem cover41 (C : Nat) (hlo : 1997≤C) (hhi : C≤2028) : ∃ z, valid C z :=
  chunk_sound 1997 data41 check41 C hlo (by change C<2029;omega)

def data42 : Array Nat := #[2114206,4194601,2098325,2114082,4194477,2098201,2113958,17682,2098077,2113834,17558,2097953,2113710,17434,2097829,1553,17310,2097705,1429,17186,2097581,1305,17062,2097457,1181,16938,2097333,1057,16814,6292366,933,16690]
theorem check42 : ∀ i : Fin data42.size, valid (2029+i.val) data42[i.val]! := by
  unfold valid
  decide +kernel
theorem cover42 (C : Nat) (hlo : 2029≤C) (hhi : C≤2060) : ∃ z, valid C z :=
  chunk_sound 2029 data42 check42 C hlo (by change C<2061;omega)

def data43 : Array Nat := #[6292242,809,16566,6292118,685,4211599,6291994,561,4211475,6291870,437,4211351,6291746,313,4211227,6291622,4195346,4211103,2114827,4195222,4210979,2114703,4195098,4210855,2114579,4194974,2098698,2114455,4194850,2098574,2114331,4194726]
theorem check43 : ∀ i : Fin data43.size, valid (2061+i.val) data43[i.val]! := by
  unfold valid
  decide +kernel
theorem cover43 (C : Nat) (hlo : 2061≤C) (hhi : C≤2092) : ∃ z, valid C z :=
  chunk_sound 2061 data43 check43 C hlo (by change C<2093;omega)

def data44 : Array Nat := #[2098450,2114207,4194602,2098326,2114083,4194478,2098202,2113959,17683,2098078,2113835,17559,2097954,2113711,17435,2097830,1554,17311,2097706,1430,17187,2097582,1306,17063,2097458,1182,16939,2097334,1058,16815,4211972,934]
theorem check44 : ∀ i : Fin data44.size, valid (2093+i.val) data44[i.val]! := by
  unfold valid
  decide +kernel
theorem cover44 (C : Nat) (hlo : 2093≤C) (hhi : C≤2124) : ∃ z, valid C z :=
  chunk_sound 2093 data44 check44 C hlo (by change C<2125;omega)

def data45 : Array Nat := #[16691,4211848,810,16567,4211724,686,4195843,4211600,562,4195719,4211476,438,4195595,4211352,314,4195471,4211228,6291623,4195347,4211104,2114828,4195223,4210980,2114704,4195099,4210856,2114580,4194975,2098699,2114456,4194851,2098575]
theorem check45 : ∀ i : Fin data45.size, valid (2125+i.val) data45[i.val]! := by
  unfold valid
  decide +kernel
theorem cover45 (C : Nat) (hlo : 2125≤C) (hhi : C≤2156) : ∃ z, valid C z :=
  chunk_sound 2125 data45 check45 C hlo (by change C<2157;omega)

def data46 : Array Nat := #[2114332,4194727,2098451,2114208,4194603,2098327,2114084,4194479,2098203,2113960,17684,2098079,2113836,17560,2097955,2113712,17436,2097831,1555,17312,2097707,1431,17188,2097583,1307,17064,2097459,1183,16940,2097335,1059,16816]
theorem check46 : ∀ i : Fin data46.size, valid (2157+i.val) data46[i.val]! := by
  unfold valid
  decide +kernel
theorem cover46 (C : Nat) (hlo : 2157≤C) (hhi : C≤2188) : ∃ z, valid C z :=
  chunk_sound 2157 data46 check46 C hlo (by change C<2189;omega)

def data47 : Array Nat := #[268436006,935,16692,268435882,811,16568,268435758,687,6292120,4195844,563,6291996,4195720,439,6291872,4195596,315,6291748,4195472,4211229,6291624,4195348,4211105,2114829,4195224,4210981,2114705,4195100,4210857,2114581,4194976,2098700]
theorem check47 : ∀ i : Fin data47.size, valid (2189+i.val) data47[i.val]! := by
  unfold valid
  decide +kernel
theorem cover47 (C : Nat) (hlo : 2189≤C) (hhi : C≤2220) : ∃ z, valid C z :=
  chunk_sound 2189 data47 check47 C hlo (by change C<2221;omega)

def data48 : Array Nat := #[2114457,4194852,2098576,2114333,4194728,2098452,2114209,4194604,2098328,2114085,4194480,2098204,2113961,17685,2098080,2113837,17561,2097956,2113713,17437,2097832,1556,17313,2097708,1432,17189,2097584,1308,17065,2097460,1184,16941]
theorem check48 : ∀ i : Fin data48.size, valid (2221+i.val) data48[i.val]! := by
  unfold valid
  decide +kernel
theorem cover48 (C : Nat) (hlo : 2221≤C) (hhi : C≤2252) : ∃ z, valid C z :=
  chunk_sound 2221 data48 check48 C hlo (by change C<2253;omega)

def data49 : Array Nat := #[2097336,1060,16817,6292493,936,16693,6292369,812,16569,6292245,688,4211726,6292121,564,4211602,6291997,440,4211478,6291873,316,4211354,6291749,4195473,4211230,6291625,4195349,4211106,2114830,4195225,4210982,2114706,4195101]
theorem check49 : ∀ i : Fin data49.size, valid (2253+i.val) data49[i.val]! := by
  unfold valid
  decide +kernel
theorem cover49 (C : Nat) (hlo : 2253≤C) (hhi : C≤2284) : ∃ z, valid C z :=
  chunk_sound 2253 data49 check49 C hlo (by change C<2285;omega)

def data50 : Array Nat := #[4210858,2114582,4194977,2098701,2114458,4194853,2098577,2114334,4194729,2098453,2114210,4194605,2098329,2114086,4194481,2098205,2113962,17686,2098081,2113838,17562,2097957,2113714,17438,2097833,1557,17314,2097709,1433,17190,2097585,1309]
theorem check50 : ∀ i : Fin data50.size, valid (2285+i.val) data50[i.val]! := by
  unfold valid
  decide +kernel
theorem cover50 (C : Nat) (hlo : 2285≤C) (hhi : C≤2316) : ∃ z, valid C z :=
  chunk_sound 2285 data50 check50 C hlo (by change C<2317;omega)

def data51 : Array Nat := #[17066,2097461,1185,16942,2097337,1061,16818,8388770,937,16694,4211975,813,16570,4211851,689,268435760,4211727,565,4195846,4211603,441,4195722,4211479,317,4195598,4211355,6291750,4195474,4211231,6291626,4195350,4211107]
theorem check51 : ∀ i : Fin data51.size, valid (2317+i.val) data51[i.val]! := by
  unfold valid
  decide +kernel
theorem cover51 (C : Nat) (hlo : 2317≤C) (hhi : C≤2348) : ∃ z, valid C z :=
  chunk_sound 2317 data51 check51 C hlo (by change C<2349;omega)

def data52 : Array Nat := #[2114831,4195226,4210983,2114707,4195102,4210859,2114583,4194978,2098702,2114459,4194854,2098578,2114335,4194730,2098454,2114211,4194606,2098330,2114087,4194482,2098206,2113963,17687,2098082,2113839,17563,2097958,2113715,17439,2097834,1558,17315]
theorem check52 : ∀ i : Fin data52.size, valid (2349+i.val) data52[i.val]! := by
  unfold valid
  decide +kernel
theorem cover52 (C : Nat) (hlo : 2349≤C) (hhi : C≤2380) : ∃ z, valid C z :=
  chunk_sound 2349 data52 check52 C hlo (by change C<2381;omega)

def data53 : Array Nat := #[2097710,1434,17191,2097586,1310,17067,2097462,1186,16943,2097338,1062,16819,268436133,938,16695,268436009,814,16571,268435885,690,6292247,268435761,566,6292123,4195847,442,6291999,4195723,318,6291875,4195599,4211356]
theorem check53 : ∀ i : Fin data53.size, valid (2381+i.val) data53[i.val]! := by
  unfold valid
  decide +kernel
theorem cover53 (C : Nat) (hlo : 2381≤C) (hhi : C≤2412) : ∃ z, valid C z :=
  chunk_sound 2381 data53 check53 C hlo (by change C<2413;omega)

def data54 : Array Nat := #[6291751,4195475,4211232,6291627,4195351,4211108,2114832,4195227,4210984,2114708,4195103,4210860,2114584,4194979,2098703,2114460,4194855,2098579,2114336,4194731,2098455,2114212,4194607,2098331,2114088,4194483,2098207,2113964,17688,2098083,2113840,17564]
theorem check54 : ∀ i : Fin data54.size, valid (2413+i.val) data54[i.val]! := by
  unfold valid
  decide +kernel
theorem cover54 (C : Nat) (hlo : 2413≤C) (hhi : C≤2444) : ∃ z, valid C z :=
  chunk_sound 2413 data54 check54 C hlo (by change C<2445;omega)

def data55 : Array Nat := #[2097959,2113716,17440,2097835,1559,17316,2097711,1435,17192,2097587,1311,17068,2097463,1187,16944,2097339,1063,16820,6292620,939,16696,6292496,815,16572,6292372,691,4211853,6292248,567,4211729,6292124,443]
theorem check55 : ∀ i : Fin data55.size, valid (2445+i.val) data55[i.val]! := by
  unfold valid
  decide +kernel
theorem cover55 (C : Nat) (hlo : 2445≤C) (hhi : C≤2476) : ∃ z, valid C z :=
  chunk_sound 2445 data55 check55 C hlo (by change C<2477;omega)

def data56 : Array Nat := #[4211605,6292000,319,4211481,6291876,4195600,4211357,6291752,4195476,4211233,6291628,4195352,4211109,2114833,4195228,4210985,2114709,4195104,4210861,2114585,4194980,2098704]
theorem check56 : ∀ i : Fin data56.size, valid (2477+i.val) data56[i.val]! := by
  unfold valid
  decide +kernel
theorem cover56 (C : Nat) (hlo : 2477≤C) (hhi : C≤2498) : ∃ z, valid C z :=
  chunk_sound 2477 data56 check56 C hlo (by change C<2499;omega)

theorem exists_code (C : Nat) (hlo : 685≤C) (hhi : C≤2498) : ∃ z, valid C z := by
  by_cases h0 : C≤716
  · exact cover0 C (by omega) h0
  by_cases h1 : C≤748
  · exact cover1 C (by omega) h1
  by_cases h2 : C≤780
  · exact cover2 C (by omega) h2
  by_cases h3 : C≤812
  · exact cover3 C (by omega) h3
  by_cases h4 : C≤844
  · exact cover4 C (by omega) h4
  by_cases h5 : C≤876
  · exact cover5 C (by omega) h5
  by_cases h6 : C≤908
  · exact cover6 C (by omega) h6
  by_cases h7 : C≤940
  · exact cover7 C (by omega) h7
  by_cases h8 : C≤972
  · exact cover8 C (by omega) h8
  by_cases h9 : C≤1004
  · exact cover9 C (by omega) h9
  by_cases h10 : C≤1036
  · exact cover10 C (by omega) h10
  by_cases h11 : C≤1068
  · exact cover11 C (by omega) h11
  by_cases h12 : C≤1100
  · exact cover12 C (by omega) h12
  by_cases h13 : C≤1132
  · exact cover13 C (by omega) h13
  by_cases h14 : C≤1164
  · exact cover14 C (by omega) h14
  by_cases h15 : C≤1196
  · exact cover15 C (by omega) h15
  by_cases h16 : C≤1228
  · exact cover16 C (by omega) h16
  by_cases h17 : C≤1260
  · exact cover17 C (by omega) h17
  by_cases h18 : C≤1292
  · exact cover18 C (by omega) h18
  by_cases h19 : C≤1324
  · exact cover19 C (by omega) h19
  by_cases h20 : C≤1356
  · exact cover20 C (by omega) h20
  by_cases h21 : C≤1388
  · exact cover21 C (by omega) h21
  by_cases h22 : C≤1420
  · exact cover22 C (by omega) h22
  by_cases h23 : C≤1452
  · exact cover23 C (by omega) h23
  by_cases h24 : C≤1484
  · exact cover24 C (by omega) h24
  by_cases h25 : C≤1516
  · exact cover25 C (by omega) h25
  by_cases h26 : C≤1548
  · exact cover26 C (by omega) h26
  by_cases h27 : C≤1580
  · exact cover27 C (by omega) h27
  by_cases h28 : C≤1612
  · exact cover28 C (by omega) h28
  by_cases h29 : C≤1644
  · exact cover29 C (by omega) h29
  by_cases h30 : C≤1676
  · exact cover30 C (by omega) h30
  by_cases h31 : C≤1708
  · exact cover31 C (by omega) h31
  by_cases h32 : C≤1740
  · exact cover32 C (by omega) h32
  by_cases h33 : C≤1772
  · exact cover33 C (by omega) h33
  by_cases h34 : C≤1804
  · exact cover34 C (by omega) h34
  by_cases h35 : C≤1836
  · exact cover35 C (by omega) h35
  by_cases h36 : C≤1868
  · exact cover36 C (by omega) h36
  by_cases h37 : C≤1900
  · exact cover37 C (by omega) h37
  by_cases h38 : C≤1932
  · exact cover38 C (by omega) h38
  by_cases h39 : C≤1964
  · exact cover39 C (by omega) h39
  by_cases h40 : C≤1996
  · exact cover40 C (by omega) h40
  by_cases h41 : C≤2028
  · exact cover41 C (by omega) h41
  by_cases h42 : C≤2060
  · exact cover42 C (by omega) h42
  by_cases h43 : C≤2092
  · exact cover43 C (by omega) h43
  by_cases h44 : C≤2124
  · exact cover44 C (by omega) h44
  by_cases h45 : C≤2156
  · exact cover45 C (by omega) h45
  by_cases h46 : C≤2188
  · exact cover46 C (by omega) h46
  by_cases h47 : C≤2220
  · exact cover47 C (by omega) h47
  by_cases h48 : C≤2252
  · exact cover48 C (by omega) h48
  by_cases h49 : C≤2284
  · exact cover49 C (by omega) h49
  by_cases h50 : C≤2316
  · exact cover50 C (by omega) h50
  by_cases h51 : C≤2348
  · exact cover51 C (by omega) h51
  by_cases h52 : C≤2380
  · exact cover52 C (by omega) h52
  by_cases h53 : C≤2412
  · exact cover53 C (by omega) h53
  by_cases h54 : C≤2444
  · exact cover54 C (by omega) h54
  by_cases h55 : C≤2476
  · exact cover55 C (by omega) h55
  exact cover56 C (by omega) hhi

theorem all_bridge (C : Nat) (hlo : 685≤C) (hhi : C≤2498) :
  ∃ u a b c t : Nat,
    2≤a+b+c+t ∧ 4≤u+a+b+c+t ∧
    2*C+2*(3*a+14*b+22*c+77*t)=
      (u+4*a+7*b+8*c+14*t)*(u+4*a+7*b+8*c+14*t-1) := by
  obtain ⟨z,h⟩ := exists_code C hlo hhi
  unfold valid at h
  rcases hv : decode z with ⟨u,a,b,c,t⟩
  rw [hv] at h
  exact ⟨u,a,b,c,t,h⟩
#print axioms check0
#print axioms check56
#print axioms all_bridge
end LadderBridgeChunks3
