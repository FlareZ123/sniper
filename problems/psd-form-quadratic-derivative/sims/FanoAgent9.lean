import Std

namespace FanoAgent9

set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::add as bs

def scale (s : Int) (a : Poly) : Poly := a.map (s*·)

def mul : Poly → Poly → Poly
  | [], _ => []
  | a::as, b => add (scale a b) (0::mul as b)

def pow (a : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => mul a (pow a n)

def zero (a : Poly) : Bool := a.all (· == 0)
def eqp (a b : Poly) : Bool := zero (add a (scale (-1) b))
def nonneg (a : Poly) : Bool := a.all (fun v => decide (0 ≤ v))
def pos (a : Poly) : Bool := a.all (fun v => decide (0 < v))

def eval (x : Rat) : Poly → Rat
  | [] => 0
  | a::as => (a : Rat)+x*eval x as

theorem evalNonneg (x : Rat) (hx : 0 ≤ x) (p : Poly) (h : nonneg p = true) :
    0 ≤ eval x p := by
  induction p with
  | nil => simp [eval]
  | cons a as ih =>
    simp [nonneg, List.all_cons, Bool.and_eq_true] at h
    have ha : 0 ≤ (a : Rat) := Rat.intCast_nonneg.mpr h.1
    have hb : nonneg as = true := by simpa [nonneg] using h.2
    exact Rat.add_nonneg ha (Rat.mul_nonneg hx (ih hb))

-- Seven nonzero points of F_2^3, labeled 1,...,7, act on the sum-zero hyperplane.
def points : List Nat := List.range' 1 7

def linMap (a b c i : Nat) : Nat :=
  (Nat.xor (Nat.xor (if i.testBit 0 then a else 0) (if i.testBit 1 then b else 0))
    (if i.testBit 2 then c else 0))-1

def maps : List (List Nat) := points.flatMap fun a => points.flatMap fun b => points.filterMap fun c =>
  let p := points.map (linMap a b c)
  if (([0,a,b,c,Nat.xor a b,Nat.xor a c,Nat.xor b c,Nat.xor (Nat.xor a b) c]).eraseDups.length == 8)
  then some p else none

def orbit (e : List Nat) : List (List Nat) :=
  (maps.map (fun p => p.map (fun i => e.getD i 0))).eraseDups

def reps : List (List Nat) :=
  [[0,0,0,0,0,0,6],[0,0,0,0,0,2,4],[0,0,0,0,0,3,3],[0,0,0,0,1,1,4],
   [0,0,0,0,1,2,3],[0,0,0,0,2,2,2],[0,0,0,1,1,1,3],[0,0,0,1,1,2,2]]

theorem orbitCounts : maps.length = 168 ∧
    (reps.map (fun e => (orbit e).length)) = [7,42,21,84,168,28,28,42] := by decide

def monomial (p q : List Int) (e : List Nat) : Poly :=
  ((List.range 7).map (fun i => pow [q.getD i 0,p.getD i 0] (e.getD i 0))).foldl mul [1]

def form (p q : List Int) (k : Nat) : Poly :=
  (orbit (reps.getD k [])).foldl (fun z e => add z (monomial p q e)) []

-- Cleared target = 84*(t^2+12*t+8) times the 7*Laplacian value.
def target : List Poly :=
  [[47520, 25920, 2160], [52608, 74880, 6240], [-13176, -12960, -1080], [384, -13536, -1632], [-19392, -35136, -3264], [9984, 22368, 1920], [-3120, -7704, 408], [528, 624, -312]]

-- Positive coefficients after t=(L+U*s)/(D*(1+s)). These are Bernstein
-- coefficients multiplied by positive binomial factors and D^degree.
def transform (p : Poly) (L U D : Int) : Poly :=
  (List.range p.length).foldl (fun z k => add z
    (scale (p.getD k 0) (mul (pow [L,U] k) (pow [D,D] (p.length-1-k))))) []

structure Cert where
  L : Int
  U : Int
  D : Int
  curves : List (List Int × List Int)
  den : Poly
  nums : List Poly

def validWeights (c : Cert) : Bool :=
  pos (transform c.den c.L c.U c.D) &&
  c.nums.all (fun p => nonneg (transform p c.L c.U c.D))

def validSums (c : Cert) : Bool := c.curves.all (fun (p,q) =>
  p.length == 7 && q.length == 7 && p.sum == 0 && q.sum == 0)

def identity (c : Cert) (k : Nat) : Bool :=
  eqp ((List.zipWith (fun w z => mul w (form z.1 z.2 k)) c.nums c.curves).foldl add [])
      (mul c.den (target.getD k []))

def cert0 : Cert := {
  L := 2, U := 3, D := 2
  curves := [([0, 0, 0, 0, 0, 0, 0],[-1, -1, 0, -1, 1, 1, 1]),
    ([-1, -1, 0, -1, 1, 1, 1],[-1, 2, 0, 0, 0, 0, -1]),
    ([0, 0, 0, 0, 0, 0, 0],[-1, 0, 0, 0, 0, 0, 1]),
    ([0, 0, 0, 0, 0, 0, 0],[-3, -2, 2, -2, 2, 0, 3]),
    ([-6, -3, 0, -2, 5, 5, 1],[-6, 6, 0, -8, 2, 2, 4]),
    ([-2, -1, 0, 0, 1, 0, 2],[-8, -4, 0, -4, 8, 0, 8])]
  den := [-20069744640, 74648125440, 73891184640, -226635939840, -203429928960, 217888389120, 406464998400, 225919946880, -418582080, -54758883840, -22520792160, -3163505880, 17220300, 38494620, 2271000]
  nums := [[-13464974131200, -23005967155200, 104888708628480, 57627640332288, -278960469737472, -199768497315840, 247398632902656, 407723933062656, 214227078421248, -9371001490560, -69732451530432, -32801445174816, -2078587450800, 2591755940520, 819207211356, 110182879692, 10302342264, 885645360, 40068000],
    [-12217000919040, -17451523768320, 6438754713600, 26516135116800, 29112193843200, 15626642688000, 1881980974080, -1199589073920, -481324014720, -83124964800, -10351458720, -954290160, -40068000],
    [5172520550400, 816400218193920, 1238315947130880, -3538988906250240, -4417197786685440, 4645489738106880, 9079158093926400, 4337946431660160, -954020818751040, -1898216505763200, -557065618840080, 96140323913400, 76263718556340, 11807746581060, -247261206915, -214754758785, -14470822350, 32175000],
    [94266982400, 225276067840, -365338951680, -536267620352, 693495554048, 1334716088320, 474664098816, -720041783424, -731877454912, 44003119040, 264367451728, 74334734664, -18566428940, -13627455520, -2887081229, -280316043, -11425506, -89800],
    [494141440, -315228160, -2513264640, 2418554880, 2847782400, 176343680, -554420800, -241091840, -46054560, -4504560, -181440, 1600],
    [-523837440, 398200320, 3595196160, -2643240960, -6741894240, -423627120, 4898943000, 4487035140, -1550738700, -1661817600, 478071000, -810000]] }

def cert1 : Cert := {
  L := 3, U := 4, D := 2
  curves := [([0, 0, 0, 0, 0, 0, 0],[-1, -1, 0, -1, 1, 1, 1]),
    ([0, 0, 0, 0, 0, 0, 0],[-1, -1, 0, 0, 1, 1, 0]),
    ([0, 0, 0, 0, 0, 0, 0],[-1, 0, 0, 0, 0, 0, 1]),
    ([0, 0, 0, 0, 0, 0, 0],[-2, -1, 1, -1, 1, 0, 2]),
    ([-1, -1, 0, -1, 1, 1, 1],[-1, 2, 0, 0, 0, 0, -1]),
    ([-3, -2, 0, -1, 3, 1, 2],[-3, -2, 0, -2, 4, -1, 4])]
  den := [2528, -640, -14392, -7208, 21628, 26080, 8372, -592, -496]
  nums := [[890400, 2517872, -4257176, -11512284, 5597956, 24283056, 14800296, 1136800, 75740, 695940, -232792, -303408, -56448],
    [-1153176, -655332, 6682458, 2006745, -13010781, -10166838, 761175, 1246824, 285138, 1427181, 678678, -21168],
    [17893824, -3294528, -219116136, -204565068, 349858740, 542539680, 138170160, -85120800, -32950764, 4401348, 1847496, -84672],
    [-39144, -244412, -370090, -412041, -960715, -1156218, -193683, 556472, 399322, 105483, 15946, 2352],
    [1016064, 3321024, 4346496, 3088176, 1397088, 406896, 56448],
    [2400, -5328, -10128, 27648, -10560]] }

def cert2 : Cert := {
  L := 2, U := 3, D := 1
  curves := [([0, 0, 0, 0, 0, 0, 0],[-2, -1, 1, -1, 1, 0, 2]),
    ([0, 0, 0, 0, 0, 0, 0],[-3, -3, 0, -1, 3, 3, 1]),
    ([0, 0, 0, 0, 0, 0, 0],[-4, -4, 0, -3, 4, 4, 3]),
    ([-6, -3, 5, -2, 0, 5, 1],[-8, -12, 4, 8, 0, 4, 4]),
    ([-16, -8, 0, -6, 8, 16, 6],[16, 8, 0, 3, -12, -12, -3]),
    ([0, 0, 0, 0, 0, 0, 0],[-16, -3, 0, 0, 3, 16, 0])]
  den := [-55418925443481600, -39584946745344000, 861962215379865600, -534891592896460800, -2460668326317801600, 1989143573953536000, 2139844703242646400, -1836184865670355200, -359851906506892800, 246168887572608000, 49481183431680000]
  nums := [[1844867106681790464, 4539791149753946112, -46500184641373991424, 85442293265167627776, 42243474241104765408, -269147184781008731184, 113584642426258190226, 237297103246123384464, -159574315535797472622, -36132348227901499548, 22112853162255650808, 4572881603813830320, -264815594945740800],
    [4072645431218208768, -13245099298809511936, 445790086756134912, 41140630368939712512, -42516166557282736384, -12652149288328318208, 41160296759923303952, -22370690891249717632, 3260054617057566416, 1445008451930041504, -940015504100084544, 217956294290106240, -11093577303705600],
    [-76458737886806016, -25185372796459008, 884471375691891456, -735048037629215744, -1750367115026576032, 1810016116638253496, 1160976659174694971, -1415282127970642316, -41159316892603777, 192609341858215842, 2280818632536108, -10162874618240680, 3024223942639200],
    [59435405879850, -2667345044364000, 15843159777094650, -37989371865545100, 43645882932451800, -23716176590106000, 4824415384588800],
    [-989623668633600, -2144184615372800, -494811834316800, 1072092307686400, 320854548814800, -35435743343000, -12080367048750],
    [273209876459520, -1282883506544640, 1603137199023360, 3452610028707840, -10786799303840560, 5608064034212640, 6914072360630435, -7004034328391100, 481750299895865, 875627033831550, -110990300841420, -28224221265240, 4570794228000]] }

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem weights0 : validWeights cert0 = true := by decide
theorem sums0 : validSums cert0 = true := by decide
theorem lift0_0 : identity cert0 0 = true := by decide
theorem lift0_1 : identity cert0 1 = true := by decide
theorem lift0_2 : identity cert0 2 = true := by decide
theorem lift0_3 : identity cert0 3 = true := by decide
theorem lift0_4 : identity cert0 4 = true := by decide
theorem lift0_5 : identity cert0 5 = true := by decide
theorem lift0_6 : identity cert0 6 = true := by decide
theorem lift0_7 : identity cert0 7 = true := by decide
theorem weights1 : validWeights cert1 = true := by decide
theorem sums1 : validSums cert1 = true := by decide
theorem lift1_0 : identity cert1 0 = true := by decide
theorem lift1_1 : identity cert1 1 = true := by decide
theorem lift1_2 : identity cert1 2 = true := by decide
theorem lift1_3 : identity cert1 3 = true := by decide
theorem lift1_4 : identity cert1 4 = true := by decide
theorem lift1_5 : identity cert1 5 = true := by decide
theorem lift1_6 : identity cert1 6 = true := by decide
theorem lift1_7 : identity cert1 7 = true := by decide
theorem weights2 : validWeights cert2 = true := by decide
theorem sums2 : validSums cert2 = true := by decide
theorem lift2_0 : identity cert2 0 = true := by decide
theorem lift2_1 : identity cert2 1 = true := by decide
theorem lift2_2 : identity cert2 2 = true := by decide
theorem lift2_3 : identity cert2 3 = true := by decide
theorem lift2_4 : identity cert2 4 = true := by decide
theorem lift2_5 : identity cert2 5 = true := by decide
theorem lift2_6 : identity cert2 6 = true := by decide
theorem lift2_7 : identity cert2 7 = true := by decide

#print axioms FanoAgent9.evalNonneg
#print axioms FanoAgent9.orbitCounts
#print axioms FanoAgent9.weights0
#print axioms FanoAgent9.sums0
#print axioms FanoAgent9.lift0_0
#print axioms FanoAgent9.lift0_1
#print axioms FanoAgent9.lift0_2
#print axioms FanoAgent9.lift0_3
#print axioms FanoAgent9.lift0_4
#print axioms FanoAgent9.lift0_5
#print axioms FanoAgent9.lift0_6
#print axioms FanoAgent9.lift0_7
#print axioms FanoAgent9.weights1
#print axioms FanoAgent9.sums1
#print axioms FanoAgent9.lift1_0
#print axioms FanoAgent9.lift1_1
#print axioms FanoAgent9.lift1_2
#print axioms FanoAgent9.lift1_3
#print axioms FanoAgent9.lift1_4
#print axioms FanoAgent9.lift1_5
#print axioms FanoAgent9.lift1_6
#print axioms FanoAgent9.lift1_7
#print axioms FanoAgent9.weights2
#print axioms FanoAgent9.sums2
#print axioms FanoAgent9.lift2_0
#print axioms FanoAgent9.lift2_1
#print axioms FanoAgent9.lift2_2
#print axioms FanoAgent9.lift2_3
#print axioms FanoAgent9.lift2_4
#print axioms FanoAgent9.lift2_5
#print axioms FanoAgent9.lift2_6
#print axioms FanoAgent9.lift2_7

end FanoAgent9
