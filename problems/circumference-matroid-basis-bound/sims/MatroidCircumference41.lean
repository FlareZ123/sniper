import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
/-! Independent finite rank-four matroid certificate. Ground elements are 0,...,7;
mask m denotes the subset given by its eight low bits. The analytic bridge in
review-agent41.md identifies these masks with bases, using the checked exchange
axiom rather than assuming a preexisting matroid library. -/
namespace Circumference41

def ground : List Nat := List.range 8
def masks : List Nat := List.range 256
def inMask (m x : Nat) : Bool := m.testBit x
def elems (m : Nat) : List Nat := ground.filter (inMask m)
def card (m : Nat) : Nat := (elems m).length
def xorIdx (m : Nat) : Nat := (elems m).foldl (fun a x => a ^^^ x) 0
def isBasis (m : Nat) : Bool := card m == 4 && xorIdx m != 0
def bases : List Nat := masks.filter isBasis

def swap (m x y : Nat) : Nat := (m - 2^x) + 2^y
def exchangePair (a b : Nat) : Bool := ground.all fun x =>
  if inMask a x && !inMask b x then
    ground.any fun y => inMask b y && !inMask a y && isBasis (swap a x y)
  else true

def exchangeAll : Bool := bases.all fun a => bases.all (exchangePair a)

def excludesFive (m : Nat) : Bool :=
  if card m == 5 then (elems m).any fun x => !isBasis (m - 2^x) else true

theorem cube_basis_count : bases.length = 56 := by decide

theorem cube_nonempty : isBasis 23 = true := by decide

theorem cube_exchange : exchangeAll = true := by decide

theorem cube_no_uniform_restriction : masks.all excludesFive = true := by decide

theorem cube_divisible_counterexample : 56^3 > 20^4 := by decide

/-! A rank-four simple binary affine cube has every 1-,2-,3-subset independent.
Number of bases containing each fixed j-subset, for j=1,2,3. -/
def contains (b s : Nat) : Bool := ground.all fun i => !inMask s i || inMask b i
def extensionCount (s : Nat) : Nat := (bases.filter (fun b => contains b s)).length

theorem one_point_extensions : (masks.filter (fun s => card s == 1)).all
  (fun s => extensionCount s == 28) = true := by decide

theorem two_point_extensions : (masks.filter (fun s => card s == 2)).all
  (fun s => extensionCount s == 12) = true := by decide

theorem three_point_extensions : (masks.filter (fun s => card s == 3)).all
  (fun s => extensionCount s == 4) = true := by decide

-- Exact counts of dependent four-subsets within restrictions, for 5..8 points.
def isPlane (m : Nat) : Bool := card m == 4 && xorIdx m == 0
def planes : List Nat := masks.filter isPlane
def planeCount (s : Nat) : Nat := (planes.filter (fun p => contains s p)).length

theorem five_planes : (masks.filter (fun s => card s == 5)).all
  (fun s => planeCount s == 1) = true := by decide

theorem six_planes : (masks.filter (fun s => card s == 6)).all
  (fun s => planeCount s == 3) = true := by decide

theorem seven_planes : (masks.filter (fun s => card s == 7)).all
  (fun s => planeCount s == 7) = true := by decide

-- Rank-4 book count: q=3 balanced page sizes, spine omitted.
def book4 (n : Nat) : Nat :=
  let a := n / 3
  let j := n % 3
  (n - 3) * a^(3-j) * (a+1)^j / 2

theorem book4_small : (List.range 9).map (fun i => book4 (i+4)) =
  [1,4,12,24,45,81,126,192,288] := by decide

theorem cube_book_12 : 56 * 12^4 <= 4096 * book4 12 := by decide

-- At n>=13, each of the factors (1-3/n) and
-- (1-3/n^2-2/n^3) increases, so the exact n=13 comparison suffices.
theorem cube_book_threshold :
  54 * 56 * 13^4 < 4096 * (13-3) * (13^3-3*13-2) := by decide

-- Rank-four exceptional matroids with <=8 parallel classes: crude bound
-- for the asymptotic result even without the sharper cube smoothing.
theorem exceptional_asymptotic : 70 * 54 < 8^4 := by decide

-- Scaled asymptotic coefficients C_1=1, C_2=2, C_3=9/2, C_4=128/27.
-- Strict partition improvements used in the residue-class optimization.
theorem partition_11 : 1*1 < 2 := by decide
theorem partition_12 : 1*2*2 < 9 := by decide
theorem partition_13 : 9*27 < 128*2 := by decide
theorem partition_14 : 128 < 9*27 := by decide
theorem partition_22 : 4*27 < 128 := by decide
theorem partition_24 : 128*2*4 < 81*27 := by decide
theorem partition_44 : 128^2*2 < 81*27^2 := by decide

-- Reflect the exact finite checks into quantified basis-exchange and
-- forbidden-restriction statements (not merely raw Boolean equality).
theorem cube_exchange_prop (a b x : Nat) (ha : a ∈ bases) (hb : b ∈ bases)
    (hx : x ∈ ground) (hxa : inMask a x = true) (hxb : inMask b x = false) :
    ∃ y ∈ ground, inMask b y = true ∧ inMask a y = false ∧
      isBasis (swap a x y) = true := by
  have h := List.all_eq_true.mp cube_exchange a ha
  have h' := List.all_eq_true.mp h b hb
  have h'' := List.all_eq_true.mp h' x hx
  simp [exchangePair, hxa, hxb] at h' h''
  simpa only [and_assoc] using h''

theorem cube_no_uniform_prop (m : Nat) (hm : m ∈ masks) (hc : card m = 5) :
    ∃ x ∈ elems m, isBasis (m - 2^x) = false := by
  have h := List.all_eq_true.mp cube_no_uniform_restriction m hm
  simp [excludesFive, hc] at h
  exact h

theorem all_cube_powers (h : Nat) (hh : 0 < h) : 20^(4*h) < 56^(3*h) := by
  rw [Nat.pow_mul, Nat.pow_mul]
  exact Nat.pow_lt_pow_left (by decide) (by omega)

-- Polynomial nonnegativity behind the elementary cube weight smoothing.
theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hh := Int.mul_nonneg hn hn
    have he : (-x)*(-x) = x*x := by grind
    rwa [he] at hh

theorem paired_sos (a b c d : Int) (hp : 0 ≤ c+d) (hm : 0 ≤ c-d) :
    0 ≤ (a*a+b*b)*c+2*a*b*d := by
  have h1 := Int.mul_nonneg (square_nonneg (a+b)) hp
  have h2 := Int.mul_nonneg (square_nonneg (a-b)) hm
  have he : 2*((a*a+b*b)*c+2*a*b*d) =
      (a+b)*(a+b)*(c+d)+(a-b)*(a-b)*(c-d) := by grind
  omega

theorem cube_weight_deficit (s0 s1 s2 s3 d0 d1 d2 d3 : Int)
    (h0 : 0 ≤ s0) (h1 : 0 ≤ s1) (h2 : 0 ≤ s2) (h3 : 0 ≤ s3)
    (hp : 0 ≤ s2*s3+d2*d3) (hm : 0 ≤ s2*s3-d2*d3) :
    0 ≤ d0*d0*(s1*s2+s1*s3+s2*s3) +
        d1*d1*(s0*s2+s0*s3+s2*s3) +
        d2*d2*(s0*s1+s0*s3+s1*s3) +
        d3*d3*(s0*s1+s0*s2+s1*s2) + 2*d0*d1*d2*d3 := by
  have h01 := Int.mul_nonneg h0 h1
  have h02 := Int.mul_nonneg h0 h2
  have h03 := Int.mul_nonneg h0 h3
  have h12 := Int.mul_nonneg h1 h2
  have h13 := Int.mul_nonneg h1 h3
  have ha := Int.mul_nonneg (square_nonneg d0) (Int.add_nonneg h12 h13)
  have hb := Int.mul_nonneg (square_nonneg d1) (Int.add_nonneg h02 h03)
  have hc := Int.mul_nonneg (square_nonneg d2) (Int.add_nonneg (Int.add_nonneg h01 h03) h13)
  have hd := Int.mul_nonneg (square_nonneg d3) (Int.add_nonneg (Int.add_nonneg h01 h02) h12)
  have hs := paired_sos d0 d1 (s2*s3) (d2*d3) hp hm
  have he : d0*d0*(s1*s2+s1*s3+s2*s3) +
        d1*d1*(s0*s2+s0*s3+s2*s3) +
        d2*d2*(s0*s1+s0*s3+s1*s3) +
        d3*d3*(s0*s1+s0*s2+s1*s2) + 2*d0*d1*d2*d3 =
        d0*d0*(s1*s2+s1*s3)+d1*d1*(s0*s2+s0*s3)+
        d2*d2*(s0*s1+s0*s3+s1*s3)+d3*d3*(s0*s1+s0*s2+s1*s2)+
        ((d0*d0+d1*d1)*(s2*s3)+2*d0*d1*(d2*d3)) := by grind
  rw [he]
  omega

#print axioms cube_exchange_prop
#print axioms cube_no_uniform_prop
#print axioms all_cube_powers
#print axioms square_nonneg
#print axioms paired_sos
#print axioms cube_weight_deficit
#print axioms cube_basis_count
#print axioms cube_nonempty
#print axioms cube_exchange
#print axioms cube_no_uniform_restriction
#print axioms cube_divisible_counterexample
#print axioms one_point_extensions
#print axioms two_point_extensions
#print axioms three_point_extensions
#print axioms five_planes
#print axioms six_planes
#print axioms seven_planes
#print axioms book4_small
#print axioms cube_book_12
#print axioms cube_book_threshold
#print axioms exceptional_asymptotic
#print axioms partition_11
#print axioms partition_12
#print axioms partition_13
#print axioms partition_14
#print axioms partition_22
#print axioms partition_24
#print axioms partition_44
end Circumference41
