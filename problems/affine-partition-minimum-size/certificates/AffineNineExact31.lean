import Std

namespace AffineNineExact31
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- All planar component masses <81 not already excluded by the
-- first two checkpoints. This deliberately overcounts possibilities.
def mass (i : Fin 11) : Nat := ([57,63,72,73,74,75,76,77,78,79,80] : List Nat)[i.val]!
def hOK (m h : Nat) : Bool :=
  1 <= h && h <= 8 && (81-m)%h == 0 && (81-m)/h <= 9 &&
  (m != 57 || h == 3 || h == 6) && (m != 63 || h == 2 || h == 3 || h == 6)
def cost (a b h r : Nat) : Nat :=
  let k := (81-b)/h
  (r+9-(a+9-h)%9)%9 + (k-1)*((r+h)%9) + (9-k)*r
def resOK (a b h E r : Nat) : Bool :=
  cost a b h r <= E && (E-cost a b h r)%9 == 0
def anyRes (a b h E : Nat) : Bool := (List.range 9).any (resOK a b h E)
def viable (a b h1 h2 : Nat) : Bool :=
  a+b <= 144 && h1 <= h2 && (h1 != h2 || a <= b) && h1+h2 >= 9 &&
  hOK a h1 && hOK b h2 && anyRes a b h2 (144-a-b) && anyRes b a h1 (144-a-b)
abbrev Profile := Nat × Nat × Nat × Nat
def candidates : List Profile := [
  (57,57,3,6), (57,57,6,6), (57,63,3,6), (57,63,6,6),
  (57,73,3,8), (57,74,3,7), (57,75,3,6), (63,57,3,6),
  (63,63,3,6), (63,63,6,6), (63,73,2,8), (63,74,2,7), (72,57,3,6)]
theorem nonparallel_candidates (i j : Fin 11) (h1 h2 : Fin 9) :
  viable (mass i) (mass j) h1.val h2.val = true →
  candidates.contains (mass i,mass j,h1.val,h2.val) = true := by decide +revert

def slack (a b h r : Nat) : Nat := (144-a-b-cost a b h r)/9
def marked (a h r j : Nat) : Nat := a+9-h+(r+9-(a+9-h)%9)%9+9*j
def goodSlices (b h sl j : Nat) : Nat := 9-(81-b)/h-(sl-j)
def availableRows (p r : Nat) : Nat := 8-(p-(9+r))/9
def impossible (a b h1 h2 r j : Nat) : Bool :=
  let p := marked a h2 r j
  let c := 81-p
  let g := goodSlices b h2 (slack a b h2 r) j
  let z := availableRows p r
  (z<=2 && g>=4 && c>2*h1) || (z<=1 && g>=2 && c>h1)
def remaining (pr : Profile) (r j : Nat) : Bool :=
  let (a,b,h1,h2) := pr
  resOK a b h2 (144-a-b) r && j<=slack a b h2 r &&
  marked a h2 r j <=81 && marked a h2 r j >=9+r &&
  !impossible a b h1 h2 r j

theorem nonparallel_exception (i : Fin 13) (r : Fin 9) (j : Fin 4) :
  remaining candidates[i.val]! r.val j.val = true →
  candidates[i.val]! = (57,57,6,6) ∧ r.val=3 ∧ j.val=1 := by decide +revert

theorem exception_data : slack 57 57 6 3=1 ∧ marked 57 6 3 1=75 ∧
  goodSlices 57 6 1 1=5 ∧ availableRows 75 3=1 ∧ (75-3)/9=8 := by decide
theorem slack_bound (a b c j : Nat) (ha : a>=57) (hb : b>=57)
  (hj : j <= (144-a-b-c)/9) : j<=3 := by omega

def parBudget (p : Nat) : Bool :=
  57<=p && p<=81 && 2*p+7*(p%9)<=144 && (144-(2*p+7*(p%9)))%9==0
theorem parallel_cases (p : Fin 82) : parBudget p.val = true →
  p.val=57 ∨ p.val=58 ∨ p.val=63 ∨ p.val=64 ∨ p.val=65 ∨ p.val=72 := by decide +revert

theorem parallel_data :
  ([57,58,63,64,65,72].map fun p => (81-p,(144-2*p-7*(p%9))/9)) =
  [(24,1),(23,0),(18,2),(17,1),(16,0),(9,0)] := by decide

-- Given five quadratic labels with <=2 distinct values per slice,
-- at least four of the ten pairs agree per slice. At five slices this
-- saturates the degree-two agreement bound for every pair.
theorem five_binary_pairs (a b : Fin 6) : a.val+b.val=5 →
    4 <= a.val*(a.val-1)/2+b.val*(b.val-1)/2 := by decide +revert

theorem ten_saturation (a b c d e f g h i j : Nat)
  (ha : a<=2) (hb : b<=2) (hc : c<=2) (hd : d<=2) (he : e<=2)
  (hf : f<=2) (hg : g<=2) (hh : h<=2) (hi : i<=2) (hj : j<=2)
  (hs : 20<=a+b+c+d+e+f+g+h+i+j) :
  a=2 ∧ b=2 ∧ c=2 ∧ d=2 ∧ e=2 ∧ f=2 ∧ g=2 ∧ h=2 ∧ i=2 ∧ j=2 := by omega

def diff (x y : Bool) : Nat := if x==y then 0 else 1

theorem triangle_parity (x y z : Bool) :
  (diff x y+diff y z+diff z x)%2=0 := by decide +revert

theorem three_odd_distances (a b c : Nat) (h : (a+b+c)%2=0)
  (ha : a=3) (hb : b=3) (hc : c=3) : False := by omega

theorem three_classes (a b c : Nat) (ha : a<=6) (hb : b<=6) (hc : c<=6)
  (hs : a+b+c>=17) : a+b>=11 ∧ a+c>=11 ∧ b+c>=11 := by omega

theorem three_matchings (a b c : Nat) (ha : a<=2) (hb : b<=2) (hc : c<=2)
  (hs : a+b+c>=5) : a>=1 ∧ b>=1 ∧ c>=1 ∧ b+c>=3 := by omega

-- Arithmetic for the low-mass component planarity extension: for a
-- neighbor of weight v, its plane group has size at least 72-7v-S.
-- The following bounds force all outside neighbors to have high weight.
theorem planar_w1 (s v : Nat) (hs : s<=7) (h : 72-7*v-s<=35) : v>=5 := by omega
theorem planar_w2 (s v : Nat) (hs : s<=15) (h : 72-7*v-s<=27) : v>=5 := by omega
theorem planar_w3 (s v : Nat) (hs : s<=23) (h : 72-7*v-s<=26) : v>=4 := by omega

-- Concrete field F9 = F3[i]/(i^2+1).
abbrev F9 := Fin 9
def mk9 (n : Nat) : F9 := ⟨n%9,Nat.mod_lt _ (by decide)⟩
def zero9 : F9 := mk9 0
def one9 : F9 := mk9 1
def add9 (a b : F9) : F9 := mk9 (((a.val%3+b.val%3)%3)+3*((a.val/3+b.val/3)%3))
def neg9 (a : F9) : F9 := mk9 (((3-a.val%3)%3)+3*((3-a.val/3)%3))
def sub9 (a b : F9) : F9 := add9 a (neg9 b)
def mul9 (a b : F9) : F9 := mk9 (((a.val%3*(b.val%3)+2*(a.val/3)*(b.val/3))%3)+3*((a.val%3*(b.val/3)+(a.val/3)*(b.val%3))%3))
def sq9 (a : F9) : F9 := mul9 a a

theorem binary_sumset (a b : F9) : a != zero9 → b != zero9 →
  (a != b ∨ add9 a b != zero9 ∧ add9 a b != a) := by decide +revert

def tValue (t : F9) := mul9 t (sub9 one9 t)
def isSquare (a : F9) : Bool := (List.range 9).any (fun n => sq9 (mk9 n)==a)

theorem square_slices (t : F9) : t != zero9 → t != one9 →
  (isSquare (tValue t)=true ↔ t.val=2 ∨ t.val=5 ∨ t.val=8) := by decide +revert

theorem moment_class_obstruction (s t u v B : F9) :
  isSquare (tValue s)=true → isSquare (tValue t)=false →
  u != zero9 → sq9 u=mul9 (tValue s) B → sq9 v=mul9 (tValue t) B → False := by decide +revert

-- Large-mass component arithmetic (all m_t/e_t integrality is obtained
-- in the geometric proof). No large component can evade the narrow
-- transverse-count cases by an extreme residue.
theorem large_63_budget (d S : Nat) (hd : 1<=d) (hd9 : d<=9) (h : S=81-9*d)
  (hm : S%63=0) : d=2 ∨ d=9 := by omega

theorem large_57_budget (d e0 S c : Nat) (hd : 1<=d) (he : e0<=5)
  (hs : 9*S+9*d+9*e0=63) (hc : c=24-d-e0) :
  c>=17 ∧ S<=6 ∧ (c<=18 → S<=1) := by omega

theorem large_18_weight (w : Nat) (h1 : 1<=w) (h2 : w<=8)
  (h3 : 8*(9-w)<=18-w) : w=8 := by omega

#print axioms nonparallel_candidates
#print axioms nonparallel_exception
#print axioms exception_data
#print axioms slack_bound
#print axioms parallel_cases
#print axioms parallel_data
#print axioms five_binary_pairs
#print axioms ten_saturation
#print axioms triangle_parity
#print axioms three_odd_distances
#print axioms three_classes
#print axioms three_matchings
#print axioms planar_w1
#print axioms planar_w2
#print axioms planar_w3
#print axioms binary_sumset
#print axioms square_slices
#print axioms moment_class_obstruction
#print axioms large_63_budget
#print axioms large_57_budget
#print axioms large_18_weight
end AffineNineExact31
