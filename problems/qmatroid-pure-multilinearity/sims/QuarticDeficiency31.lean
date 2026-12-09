import Std

namespace QuarticDeficiency31
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def mulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, r => r
  | n+1, x, y, r =>
    let r' := if y % 2 = 1 then r ^^^ x else r
    let x' := if x*2 >= 16 then (x*2) ^^^ 19 else x*2
    mulAux n x' (y/2) r'
def mul (a b : Nat) : Nat := mulAux 4 a b 0
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)

def ev (a b c d z : Nat) : Nat :=
  if z == 16 then d else a ^^^ mul b z ^^^ mul c (pow z 4) ^^^ mul d (pow z 5)
def f (z : Nat) : Nat := ev 0 1 1 0 z
def normalized (a b c d z : Nat) : Nat :=
  let h := ev a b c d z
  if f z == 0 then h else mul h (pow (f z) 14)

def recover (v0 v1 v2 v3 : Nat) : Nat × Nat × Nat × Nat :=
  let a := mul (f 2) v0; let b := mul (f 3) v1; let c := mul (f 4) v2; let d := mul (f 8) v3
  (mul 7 a ^^^ b ^^^ mul 7 d, mul 4 a ^^^ mul 5 b ^^^ mul 6 c ^^^ mul 7 d,
   mul 5 a ^^^ mul 4 b ^^^ mul 6 c ^^^ mul 7 d, mul 7 a ^^^ mul 6 b ^^^ c)

def packEval (v0 v1 v2 v3 : Nat) : Nat :=
  let (a,b,c,d) := recover v0 v1 v2 v3
  (List.range 4).foldl (fun u j => u + ((List.range 17).foldl (fun t z => t + (((normalized a b c d z >>> j) % 2) <<< z)) 0 <<< (17*j))) 0

def t0 : Array Nat := #[0, 1214986798231783, 159250749617836261376, 159249534631306719463, 159251720032523326529, 159250540230097298598, 1005614135055425, 2185416292623526, 286445913876987974721, 286444698908728943782, 131806850310925653057, 131808065279453095078, 131807855909984665600, 131809035693871722727, 286446884306750799872, 286445704522595561703]
theorem t0_correct : (List.range 16).all (fun x => t0[x]! == packEval x 0 0 0) = true := by decide
def t1 : Array Nat := #[0, 1417315661156009, 185770398339040411648, 185768981044871466665, 185769608466221318722, 185771008168070073579, 2027154130289218, 627430789467371, 82239398300446966338, 82237981006412238059, 265701119020577800770, 265702536336104738027, 265703146165268381696, 265701746441793343145, 82238608437067251712, 82240008139050225321]
theorem t1_correct : (List.range 16).all (fun x => t1[x]! == packEval 0 x 0 0) = true := by decide
def t2 : Array Nat := #[0, 469495047093874, 61537654812688252928, 61537185317674909298, 61538867324244748992, 61538402227244307634, 1216928138160832, 1682025105134770, 220465182050132978368, 220464712562249897138, 159503988015413619392, 159504457503330342066, 159505204925016571904, 159505670014853283442, 220466394580224573440, 220465929490354503282]
theorem t2_correct : (List.range 16).all (fun x => t2[x]! == packEval 0 0 x 0) = true := by decide
def t3 : Array Nat := #[0, 267234904047360, 35027013343295569920, 35026746108442771200, 35027867605773204675, 35027607071018238915, 860975712844995, 1121510416761795, 146997759070238162115, 146997491839411864515, 112848947671392599235, 112849214902270084035, 112849808634019184640, 112850069164696600320, 146998613345801994240, 146998352815073591040]
theorem t3_correct : (List.range 16).all (fun x => t3[x]! == packEval 0 0 0 x) = true := by decide
def packed (a b c d : Nat) : Nat := t0[a]! ^^^ t1[b]! ^^^ t2[c]! ^^^ t3[d]!
def plane (v i : Nat) : Nat := (v >>> (17*i)) &&& 131071
def upper (v : Nat) : Nat := (plane v 1 ||| plane v 2 ||| plane v 3) &&& 65340
def pairF (v : Nat) : Bool := ((plane v 2 ^^^ (plane v 1 &&& plane v 3)) &&& 65340) == 0
def ds : List Nat := [0,1,2,3,8,9,14,15]
def first : List Nat := [0,2,8,14]
def gen (a b : Nat) : List Nat :=
  (ds.flatMap fun c => ds.map fun d => packed a b c d).filter fun v => v != 0 && pairF v

def g0_0 : List Nat := [35027013343295569920, 35026746108442771200, 61537654812688252928, 86325656279857627136, 61537185317674909298, 86324997667384704433, 186018930814395870130, 222194094818464356209, 186020350037036630016, 222195790037808971776]
theorem g0_0_complete : gen 0 0 = g0_0 := by decide
def g0_1 : List Nat := [35027961095223898331, 35028050173508128731, 61538489365560331945, 86326212636985832042, 61538602616155664603, 86326693127249792987, 186020348130056430875, 222195790295509329179, 186018934989135056553, 222194098993203556970]
theorem g0_1_complete : gen 0 1 = g0_1 := by decide
def g0_2 : List Nat := []
theorem g0_2_complete : gen 0 2 = g0_2 := by decide
def g0_3 : List Nat := []
theorem g0_3_complete : gen 0 3 = g0_3 := by decide
def g0_8 : List Nat := []
theorem g0_8_complete : gen 0 8 = g0_8 := by decide
def g0_9 : List Nat := []
theorem g0_9_complete : gen 0 9 = g0_9 := by decide
def g0_14 : List Nat := []
theorem g0_14_complete : gen 0 14 = g0_14 := by decide
def g0_15 : List Nat := []
theorem g0_15_complete : gen 0 15 = g0_15 := by decide
def g2_0 : List Nat := []
theorem g2_0_complete : gen 2 0 = g2_0 := by decide
def g2_1 : List Nat := []
theorem g2_1_complete : gen 2 1 = g2_1 := by decide
def g2_2 : List Nat := [49582758393903054848, 97429365875069812736, 49582380107477778802, 97428622547999343281, 8564244480, 112848947662844083395, 112849808638556897280, 170886836071582832064, 159503988015509564096, 170888139827442089984, 159505204926467276800]
theorem g2_2_complete : gen 2 2 = g2_2 := by decide
def g2_3 : List Nat := [49583595077078912681, 97429926595884790378, 49583797405942222811, 97430318007831228635, 112850364978505233002, 112850643139889368745, 170888140119468893467, 159505202985111086363, 170886840246289166555, 159503992190232367067]
theorem g2_3_complete : gen 2 3 = g2_3 := by decide
def g2_8 : List Nat := []
theorem g2_8_complete : gen 2 8 = g2_8 := by decide
def g2_9 : List Nat := []
theorem g2_9_complete : gen 2 9 = g2_9 := by decide
def g2_14 : List Nat := []
theorem g2_14_complete : gen 2 14 = g2_14 := by decide
def g2_15 : List Nat := []
theorem g2_15_complete : gen 2 15 = g2_15 := by decide
def g8_0 : List Nat := []
theorem g8_0_complete : gen 8 0 = g8_0 := by decide
def g8_1 : List Nat := []
theorem g8_1_complete : gen 8 1 = g8_1 := by decide
def g8_2 : List Nat := []
theorem g8_2_complete : gen 8 2 = g8_2 := by decide
def g8_3 : List Nat := []
theorem g8_3_complete : gen 8 3 = g8_3 := by decide
def g8_8 : List Nat := [185937866020456835185, 222113030025867498674, 159422923220115958019, 170805771280400537091, 135107990859989955, 147132599826194104320, 147132867061098151680, 147133460801906949315, 147133721336610866115, 147133069321241198194, 147132978112619839858, 147133343153265263281, 147133258438684032433, 147133816754332265152, 147133903599233570240, 147134673263245022723, 147134762341546371331, 147134281851299239090, 147134019048835378098, 147134560012683389041, 147134295045539485553]
theorem g8_8_complete : gen 8 8 = g8_8 := by decide
def g8_9 : List Nat := [185939283336101209816, 222114725502879246040, 159424138189733996248, 170807075328319661784, 147134017141855260329, 147134282108999201193, 147134295303239414378, 147134558105703304554, 147133903891293663451, 147133814812992278491, 147134760400206416920, 147134673555305083672, 147132982184279860329, 147133066898861071209, 147133256016303937706, 147133347224925251498, 135112165548992216, 147132864535638153755, 147132604000934257947, 147133725511350986456, 147133458276446984664]
theorem g8_9_complete : gen 8 9 = g8_9 := by decide
def g8_14 : List Nat := [147134626980324393538, 147134781961106734402, 147133792393091972737, 147133954074074382721, 147134456554721786928, 147134407024781083440, 147134173926537560307, 147134117902556790771, 147133551340508358786, 147133605234169206658, 147132721220075983937, 147132772880336808769, 147133385312985831152, 147133225899763476976, 147133098355441560115, 147132941106899227955]
theorem g8_14_complete : gen 8 14 = g8_14 := by decide
def g8_15 : List Nat := [147133227256983571691, 147133384505525875691, 147132940299439304744, 147133099712661622568, 147133604392349119129, 147133552732088323481, 147132774271916740186, 147132720378255929690, 147134403502881089067, 147134459526861904171, 147134120874696874728, 147134170404637599208, 147134785036326721625, 147134623355344267097, 147133950449094288538, 147133795468311927706]
theorem g8_15_complete : gen 8 15 = g8_15 := by decide
def g14_0 : List Nat := []
theorem g14_0_complete : gen 14 0 = g14_0 := by decide
def g14_1 : List Nat := []
theorem g14_1_complete : gen 14 1 = g14_1 := by decide
def g14_2 : List Nat := []
theorem g14_2_complete : gen 14 2 = g14_2 := by decide
def g14_3 : List Nat := []
theorem g14_3_complete : gen 14 3 = g14_3 := by decide
def g14_8 : List Nat := [147133605440329159745, 147133551546668411713, 147132773086496761986, 147132721426236036994, 147133226105923463731, 147133385519145850163, 147132941313059215088, 147133098561601579504, 147134781617506713217, 147134626636724404609, 147133953730474361410, 147133792049491983682, 147134406681181028595, 147134456211121831923, 147134117558956735536, 147134173582937604912]
theorem g14_8_complete : gen 14 8 = g14_8 := by decide
def g14_9 : List Nat := [147134459733021924072, 147134403709041075688, 147134170610797618731, 147134121080856860971, 147134623561504318618, 147134785242486676378, 147133795674471979097, 147133950655254243161, 147133384161925918760, 147133226913383517992, 147133099369061666027, 147132939955839251435, 147133552388488334938, 147133604048749097306, 147132720034655941273, 147132773928316718489]
theorem g14_9_complete : gen 14 9 = g14_9 := by decide
def g14_14 : List Nat := [185939284624584343552, 222114724626715901952, 159424139512560615424, 170807074417763287040, 147133902980753544707, 147133816135852271875, 147134761723066346176, 147134672644765029824, 147134018430355318897, 147134281232819279729, 147134294427059426482, 147134559394203429810, 135109021659955200, 147132868091898117315, 147132600856994169795, 147133722367410831360, 147133461832707014400, 147132979143419839153, 147133070352041229745, 147133259469484031602, 147133344184065294706]
theorem g14_14_complete : gen 14 14 = g14_14 := by decide
def g14_15 : List Nat := [185937869576666517161, 222113033582077194858, 159422926776342220763, 170805774836643393755, 147133066280381110442, 147132981565799802794, 147133346606445290601, 147133255397823880041, 135111547068966171, 147132603382454265560, 147132863917158128088, 147133457657966991899, 147133724892870960411, 147134283139799233130, 147134018172655258986, 147134559136503336617, 147134296334039413161, 147133815843792342040, 147133904922093630232, 147134674586105147611, 147134761431006384091]
theorem g14_15_complete : gen 14 15 = g14_15 := by decide
def cs : List Nat := g0_0 ++ g0_1 ++ g0_2 ++ g0_3 ++ g0_8 ++ g0_9 ++ g0_14 ++ g0_15 ++ g2_0 ++ g2_1 ++ g2_2 ++ g2_3 ++ g2_8 ++ g2_9 ++ g2_14 ++ g2_15 ++ g8_0 ++ g8_1 ++ g8_2 ++ g8_3 ++ g8_8 ++ g8_9 ++ g8_14 ++ g8_15 ++ g14_0 ++ g14_1 ++ g14_2 ++ g14_3 ++ g14_8 ++ g14_9 ++ g14_14 ++ g14_15
def getVal (v z : Nat) : Nat :=
  ((plane v 0 >>> z) % 2) + 2*((plane v 1 >>> z) % 2) + 4*((plane v 2 >>> z) % 2) + 8*((plane v 3 >>> z) % 2)
def rootPairOK (x y : Nat) : Bool :=
  x == 0 || y == 0 || x == y || ([2,3,8,9,14,15] : List Nat).any (fun r => mul x r == y)
def roots : List Nat := [0,1,6,7,16]
def diffUpper (v w : Nat) : Nat := ((plane v 1 ^^^ plane w 1) ||| (plane v 2 ^^^ plane w 2) ||| (plane v 3 ^^^ plane w 3)) &&& 65340
def compatible (v w : Nat) : Bool :=
  (upper v &&& upper w &&& diffUpper v w) == 0 &&
    roots.all (fun z => rootPairOK (getVal v z) (getVal w z))
def fullRoot (v w z : Nat) : Bool :=
  let x := getVal v z; let y := getVal w z
  x != 0 && y != 0 && x != y
def profile (v w : Nat) : Bool :=
  (upper v ||| upper w) == 65340 &&
  roots.all (fun z => getVal v z != 0 || getVal w z != 0) &&
  (roots.filter (fun z => !fullRoot v w z)).length == 1

def good (v w : Nat) : Bool := v == w || !compatible v w || profile v w

theorem countCandidates : cs.length = 189 := by decide
theorem profile_0_0 : g0_0.all (fun v => cs.all (good v)) = true := by decide
theorem profile_0_1 : g0_1.all (fun v => cs.all (good v)) = true := by decide
theorem profile_0_2 : g0_2.all (fun v => cs.all (good v)) = true := by decide
theorem profile_0_3 : g0_3.all (fun v => cs.all (good v)) = true := by decide
theorem profile_0_8 : g0_8.all (fun v => cs.all (good v)) = true := by decide
theorem profile_0_9 : g0_9.all (fun v => cs.all (good v)) = true := by decide
theorem profile_0_14 : g0_14.all (fun v => cs.all (good v)) = true := by decide
theorem profile_0_15 : g0_15.all (fun v => cs.all (good v)) = true := by decide
theorem profile_2_0 : g2_0.all (fun v => cs.all (good v)) = true := by decide
theorem profile_2_1 : g2_1.all (fun v => cs.all (good v)) = true := by decide
theorem profile_2_2 : g2_2.all (fun v => cs.all (good v)) = true := by decide
theorem profile_2_3 : g2_3.all (fun v => cs.all (good v)) = true := by decide
theorem profile_2_8 : g2_8.all (fun v => cs.all (good v)) = true := by decide
theorem profile_2_9 : g2_9.all (fun v => cs.all (good v)) = true := by decide
theorem profile_2_14 : g2_14.all (fun v => cs.all (good v)) = true := by decide
theorem profile_2_15 : g2_15.all (fun v => cs.all (good v)) = true := by decide
theorem profile_8_0 : g8_0.all (fun v => cs.all (good v)) = true := by decide
theorem profile_8_1 : g8_1.all (fun v => cs.all (good v)) = true := by decide
theorem profile_8_2 : g8_2.all (fun v => cs.all (good v)) = true := by decide
theorem profile_8_3 : g8_3.all (fun v => cs.all (good v)) = true := by decide
theorem profile_8_8 : g8_8.all (fun v => cs.all (good v)) = true := by decide
theorem profile_8_9 : g8_9.all (fun v => cs.all (good v)) = true := by decide
theorem profile_8_14 : g8_14.all (fun v => cs.all (good v)) = true := by decide
theorem profile_8_15 : g8_15.all (fun v => cs.all (good v)) = true := by decide
theorem profile_14_0 : g14_0.all (fun v => cs.all (good v)) = true := by decide
theorem profile_14_1 : g14_1.all (fun v => cs.all (good v)) = true := by decide
theorem profile_14_2 : g14_2.all (fun v => cs.all (good v)) = true := by decide
theorem profile_14_3 : g14_3.all (fun v => cs.all (good v)) = true := by decide
theorem profile_14_8 : g14_8.all (fun v => cs.all (good v)) = true := by decide
theorem profile_14_9 : g14_9.all (fun v => cs.all (good v)) = true := by decide
theorem profile_14_14 : g14_14.all (fun v => cs.all (good v)) = true := by decide
theorem profile_14_15 : g14_15.all (fun v => cs.all (good v)) = true := by decide
theorem roots_exact : (List.range 17).filter (fun z => f z == 0) = roots := by decide
theorem inverseBasis : ([ (1,0,0,0), (0,1,0,0), (0,0,1,0), (0,0,0,1)] : List (Nat × Nat × Nat × Nat)).all (fun (a,b,c,d) => recover (normalized a b c d 2) (normalized a b c d 3) (normalized a b c d 4) (normalized a b c d 8) == (a,b,c,d)) = true := by decide
theorem ratioOrbit : (([1,2,3] : List Nat).flatMap fun x => ([1,2,3] : List Nat).filterMap fun y => if x == y then none else some (mul y (pow x 14))) = [2,3,9,8,14,15] := by decide
#print axioms t0_correct
#print axioms t1_correct
#print axioms t2_correct
#print axioms t3_correct
#print axioms countCandidates
#print axioms roots_exact
#print axioms inverseBasis
#print axioms ratioOrbit
#print axioms g0_0_complete
#print axioms g0_1_complete
#print axioms g0_2_complete
#print axioms g0_3_complete
#print axioms g0_8_complete
#print axioms g0_9_complete
#print axioms g0_14_complete
#print axioms g0_15_complete
#print axioms g2_0_complete
#print axioms g2_1_complete
#print axioms g2_2_complete
#print axioms g2_3_complete
#print axioms g2_8_complete
#print axioms g2_9_complete
#print axioms g2_14_complete
#print axioms g2_15_complete
#print axioms g8_0_complete
#print axioms g8_1_complete
#print axioms g8_2_complete
#print axioms g8_3_complete
#print axioms g8_8_complete
#print axioms g8_9_complete
#print axioms g8_14_complete
#print axioms g8_15_complete
#print axioms g14_0_complete
#print axioms g14_1_complete
#print axioms g14_2_complete
#print axioms g14_3_complete
#print axioms g14_8_complete
#print axioms g14_9_complete
#print axioms g14_14_complete
#print axioms g14_15_complete
#print axioms profile_0_0
#print axioms profile_0_1
#print axioms profile_0_2
#print axioms profile_0_3
#print axioms profile_0_8
#print axioms profile_0_9
#print axioms profile_0_14
#print axioms profile_0_15
#print axioms profile_2_0
#print axioms profile_2_1
#print axioms profile_2_2
#print axioms profile_2_3
#print axioms profile_2_8
#print axioms profile_2_9
#print axioms profile_2_14
#print axioms profile_2_15
#print axioms profile_8_0
#print axioms profile_8_1
#print axioms profile_8_2
#print axioms profile_8_3
#print axioms profile_8_8
#print axioms profile_8_9
#print axioms profile_8_14
#print axioms profile_8_15
#print axioms profile_14_0
#print axioms profile_14_1
#print axioms profile_14_2
#print axioms profile_14_3
#print axioms profile_14_8
#print axioms profile_14_9
#print axioms profile_14_14
#print axioms profile_14_15
end QuarticDeficiency31
