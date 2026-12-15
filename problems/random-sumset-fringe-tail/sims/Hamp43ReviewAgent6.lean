import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Hamp43ReviewAgent6

-- The exact translation identity underlying the span-deficit decomposition.
def diff (S : Nat → Prop) (d : Nat) : Prop := ∃ i j, S i ∧ S j ∧ i+d=j

def trans (S : Nat → Prop) (t x : Nat) : Prop := ∃ y, S y ∧ x=t+y

theorem translation (S : Nat → Prop) (t d : Nat) : diff (trans S t) d ↔ diff S d := by
  constructor
  · rintro ⟨i,j,⟨a,ha,hia⟩,⟨b,hb,hjb⟩,h⟩
    exact ⟨a,b,ha,hb,by omega⟩
  · rintro ⟨a,b,ha,hb,h⟩
    exact ⟨t+a,t+b,⟨a,ha,rfl⟩,⟨b,hb,rfl⟩,by omega⟩

theorem outside_span (S : Nat → Prop) (L d : Nat) (h : ∀ i, S i → i ≤ L) (hd : L < d) : ¬ diff S d := by
  rintro ⟨i,j,hi,hj,he⟩
  have := h j hj
  omega

-- Loss at most one for the two signed test functions, with exact exceptional
-- event. These are pointwise facts, prior to applying Harris.
def f (x : Nat) : Int := if x=2 then 1 else if x=1 then -1 else 0
def h (x : Nat) : Int := if x=1 then 1 else if x=0 then -1 else 0
def z (x : Nat) : Int := if x=0 then 1 else 0

theorem sign_f (R T : Nat) : f (R+T) ≥ f R - (if R≤2 ∧ 0<T then 1 else 0) := by
  unfold f
  first | (repeat' split <;> omega) | omega

theorem sign_h (R T : Nat) : h (R+T) ≥ h R - (if R≤1 ∧ 0<T then 1 else 0) := by
  unfold h
  first | (repeat' split <;> omega) | omega

theorem sign_zero (R T : Nat) : z (R+T) ≥ z R - (if R=0 ∧ 0<T then 1 else 0) := by
  unfold z
  split <;> split <;> split <;> omega

-- Elementary Harris induction arithmetic. Let a0<=a1 and b0<=b1
-- be slice counts. This is the exact nonnegative cross-term inequality.
theorem harris_cross (a0 a1 b0 b1 : Nat) (ha : a0≤a1) (hb : b0≤b1) :
  (a0+a1)*(b0+b1) ≤ 2*(a0*b0+a1*b1) := by
  have h1 : a0*(b1-b0) ≤ a1*(b1-b0) := Nat.mul_le_mul_right _ ha
  have h2 : b1 = b0+(b1-b0) := by omega
  conv => lhs; rw [h2]
  conv => rhs; rw [h2]
  simp only [Nat.mul_add,Nat.add_mul]
  omega

-- Closed Fibonacci path counts, with zero, one or two forced endpoints.
def fibPair : Nat → Nat × Nat
  | 0 => (0,1)
  | n+1 => let (a,b) := fibPair n; (b,a+b)

def fib (n : Nat) := (fibPair n).1

def pathCount (n d : Nat) (anchored : Bool) : Nat :=
  let L := n/d
  let r := n%d
  if !anchored then fib (L+3)^r * fib (L+2)^(d-r)
  else if d=1 then fib (n-2)
  else if r=0 then fib L^2 * fib (L+2)^(d-2)
  else if r=1 then fib (L-1) * fib (L+2)^(d-1)
  else fib (L+1)^2 * fib (L+3)^(r-2) * fib (L+2)^(d-r)

def epsCount (n m : Nat) (anchored : Bool) : Nat :=
  (List.range (n-m-1)).foldl (fun acc i => acc + pathCount n (i+1) anchored) 0

def g0 : Nat := 8592305829704
def g1 : Nat := 4442759682300
def g2 : Nat := 2367846591103

-- D(n)>0 after multiplication by 16*2^44*2^(n-2).
def harrisPositive (n : Nat) : Bool :=
  decide (g0*2^(n-2) + 4*(g0+g1+g2)*epsCount n 23 true +
    8*(g0+g1)*epsCount (n-1) 23 true + 12*g0*epsCount (n-2) 23 true < 4*g2*2^(n-2))

-- E(n)*2^n is an integer for both parities.
def eNum (n : Nat) : Nat := epsCount n (n/2) false + 2^(n%2)*3^(n/2+1)
def otherPositive (n : Nat) : Bool :=
  decide (200000*eNum n < 2895*2^n) && decide (100000*(eNum n+1) < 18713*2^n)

-- Bounded numerical checks; each exact path count uses the closed Fibonacci
-- formula and all operations are kernel reduction, not native oracle.


def r : Rat := 5/6
def s : Rat := 3/4
def A : Rat := s^22 + 804*r^100
def E : Rat := 201*r^100 + 4*s^101
def G0 : Rat := (g0 : Rat)/2^44
def G1 : Rat := (g1 : Rat)/2^44
def G2 : Rat := (g2 : Rat)/2^44

theorem uniform_positive : r*r≥r/2+1/4 ∧ r≥s ∧ (202 : Rat)/200*r<1 ∧
  G2/4-G0/16-((G0+G1+G2)*A+(G0+G1)*A)/4-3*G0*A/16>0 ∧
  2*E<2895/100000 ∧ 18713/100000-E>1/2^202 := by decide +kernel

def rows : List (List Nat) := [
  [1],
  [1,1],
  [3,0,1],
  [4,2,1,1],
  [9,2,4,0,1],
  [17,7,1,5,1,1],
  [33,15,6,3,6,0,1],
  [63,27,16,8,6,6,1,1],
  [128,61,24,24,6,3,9,0,1],
  [248,121,66,14,28,21,4,8,1,1],
  [495,251,121,62,29,40,10,5,10,0,1],
  [988,482,263,111,92,20,57,15,7,11,1,1],
  [1969,999,526,236,141,100,34,60,12,6,12,0,1],
  [3911,1973,1060,521,265,170,117,56,75,24,6,12,1,1],
  [7857,4058,2132,1035,496,305,199,149,34,80,17,6,15,0,1],
  [15635,8020,4254,2133,1092,615,365,225,230,53,96,24,10,14,1,1],
  [31304,16204,8766,4198,2102,1144,710,437,275,197,46,112,16,8,16,0,1],
  [62732,32277,17363,8522,4405,2252,1335,785,458,447,249,53,137,31,7,17,1,1],
  [125501,65159,35096,17116,8763,4060,2525,1528,922,612,364,257,51,144,18,9,18,0,1],
  [250793,129803,70092,34674,17453,8954,4771,2887,1797,988,966,499,344,42,156,37,12,18,1,1],
  [503203,261816,140531,70055,34185,16514,8926,4769,3573,1991,1142,812,421,321,85,183,18,9,21,0,1],
  [1006339,521689,281456,139971,68887,34123,18202,10277,5765,3942,2226,1769,1142,649,377,66,200,40,10,20,1,1],
  [2014992,1049238,564624,281705,137280,66153,33342,18085,11528,6123,4781,2551,1458,1139,564,402,63,220,22,11,22,0,1],
  [4035985,2095374,1126624,562977,275010,133499,68081,36233,20889,12789,7148,5243,3739,1994,1406,690,516,85,249,39,13,23,1,1],
  [8080448,4206476,2258940,1130773,548401,261654,127882,65135,38693,22017,14426,7995,6337,3257,1710,1527,676,487,56,260,29,12,24,0,1],
  [16169267,8404058,4517679,2258752,1098612,523682,260540,134309,73270,43395,26631,15558,9200,9000,4382,2411,1760,924,548,80,288,48,12,24,1,1],
  [32397761,16862258,9041292,4522279,2184806,1036760,493833,244396,129908,74548,47223,27939,18097,9791,8435,3725,1946,1910,879,609,93,312,24,12,27,0,1],
  [64826967,33683093,18070995,9042369,4380082,2074224,997562,498909,262200,149416,86668,54253,32949,19580,14956,11183,5086,2752,2268,1010,679,96,339,48,16,26,1,1],
  [129774838,67510840,36206208,18090809,8740587,4103437,1941591,930553,474200,262690,155032,91257,60800,35007,22879,12172,10883,4566,2494,2473,944,681,80,364,28,14,28,0,1],
  [259822143,134986326,72334770,36134938,17454870,8189072,3871464,1866914,950773,507809,292532,172104,100923,69164,39384,31772,18154,13602,5592,3021,2913,1324,755,92,397,60,13,29,1,1],
  [520063531,270349173,144773167,72295656,34843819,16280792,7588932,3582978,1741431,910241,518403,304453,186936,111509,77119,42677,28342,15150,13729,5346,2877,3094,1099,789,85,420,30,15,30,0,1],
  [1040616486,540513848,289421344,144486497,69659433,32571905,15182927,7177621,3523713,1815479,1005450,582063,347538,212007,124897,86355,63560,37985,21165,16689,6653,3601,3432,1392,947,107,448,56,18,30,1,1],
  [2083345793,1082369151,579113132,288807272,138947866,64654961,29820676,13816245,6549113,3247623,1742286,998551,596874,361902,226168,137026,96104,50814,34381,17855,17080,5998,3554,4012,1269,916,115,480,30,15,33,0,1],
  [4168640894,2163917038,1157648440,577291877,277842085,129236261,59637997,27653267,13170522,6547490,3468628,1924629,1136450,676341,413650,255946,151194,138873,73447,45037,25276,19976,7510,4207,4125,1713,987,106,512,64,16,32,1,1],
  [8342197304,4331705529,2316484373,1154315441,554542417,257325418,117835465,53941562,25017329,12006133,6121379,3365630,1946789,1171997,718081,439258,281623,168623,119313,61394,41915,22494,20950,7264,3710,4638,1404,1016,101,543,39,17,34,0,1],
  [16694070805,8662099739,4630353262,2306603787],
  [33404706520,17333639133,9263469996,4612297815],
  [66832674546,34663379448,18521545034,9219326886],
  [133736345590,69360224913,37046671881,18431546757],
  [267549380733,138698461564,74071767456,36846115852],
  [535276968609,277495147473,148165791798,73674255685],
  [1070901096854,554952672775,296248361130,147274870805],
  [2142390320982,1110136001180,592533664512,294491501935],
  [4285614852501,2220152258027,1184860450674,588779066252],
  [8573549460609,4441148683674,2369745996594,1177270619060],
  [17149970172725,8881642087944,4738748585248,2353895896267]
]

def finite (n k : Nat) : Nat := if k=n-1 then n else
  (List.range (k+1)).foldl (fun acc t => acc+(t+1)*((rows[n-t-2]?.getD [])[k-t]?.getD 0)) 0

def fullMode (n : Nat) : Bool :=
  decide (1 < finite n 2) && (List.range n).all (fun k => k==2 || decide (finite n k < finite n 2))

def smallMode (n : Nat) : Bool :=
  [0,1,3].all (fun k => decide (finite n k < finite n 2)) && decide (1 < finite n 2) &&
  decide (12119*2^n+100000*eNum n < 100000*finite n 2)

theorem full15to36 : (List.range 22).all (fun i => fullMode (i+15)) = true := by decide +kernel

theorem low37to47 : (List.range 11).all (fun i => smallMode (i+37)) = true := by decide +kernel

theorem sharp14 : finite 14 1=finite 14 2 := by decide +kernel

#print axioms translation
#print axioms outside_span
#print axioms sign_f
#print axioms sign_h
#print axioms sign_zero
#print axioms harris_cross
#print axioms uniform_positive
#print axioms full15to36
#print axioms low37to47
#print axioms sharp14
theorem harris48to201 : (List.range 154).all (fun i => harrisPositive (i+48)) = true := by decide +kernel
theorem other48to201 : (List.range 154).all (fun i => otherPositive (i+48)) = true := by decide +kernel
#print axioms harris48to201
#print axioms other48to201
end Hamp43ReviewAgent6
