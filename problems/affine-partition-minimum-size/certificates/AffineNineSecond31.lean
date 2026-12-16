import Std

namespace AffineNineSecond31
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The surviving planar component masses after the first checkpoint;
-- 70 and 71 fail the directional-divisor and radial-sum conditions.
def mass (i : Fin 9) : Nat := ([57,63,72,73,74,75,76,77,78] : List Nat)[i.val]!
def hOK (m h : Nat) : Bool :=
  1 <= h && h <= 8 && (81-m)%h == 0 && (81-m)/h <= 9 &&
  (m != 57 || h == 3 || h == 6) && (m != 63 || h == 2 || h == 3 || h == 6)

theorem no70 (h : Fin 9) : hOK 70 h.val = false := by decide +revert
theorem h71 (h : Fin 9) : hOK 71 h.val = true → 2 <= h.val := by decide +revert

-- Costs to repair the parallel-plane pencil of a support of mass a
-- intersecting a second support of mass b in a (9-h)-point line.
def cost (a b h r : Nat) : Nat :=
  let k := (81-b)/h
  (r+9-(a+9-h)%9)%9 + (k-1)*((r+h)%9) + (9-k)*r

def resOK (a b h E r : Nat) : Bool :=
  cost a b h r <= E && (E-cost a b h r)%9 == 0

def anyRes (a b h E : Nat) : Bool := (List.range 9).any (resOK a b h E)

def viable15 (a b h1 h2 : Nat) : Bool :=
  a <= b && a+b <= 135 && hOK a h1 && hOK b h2 && h1+h2 >= 9 &&
  anyRes a b h2 (135-a-b) && anyRes b a h1 (135-a-b)

theorem nonparallel15 (i j h1 h2 : Fin 9) :
  viable15 (mass i) (mass j) h1.val h2.val = true →
  (mass i = 57 ∧ mass j = 57 ∧
    ((h1.val = 3 ∧ h2.val = 6) ∨ (h1.val = 6 ∧ h2.val = 3) ∨ (h1.val = 6 ∧ h2.val = 6))) ∨
  (mass i = 57 ∧ mass j = 63 ∧
    ((h1.val = 3 ∧ h2.val = 6) ∨ (h1.val = 6 ∧ h2.val = 3) ∨ (h1.val = 6 ∧ h2.val = 6))) := by decide +revert

theorem high57_57 (r : Fin 9) : resOK 57 57 6 21 r.val = true →
  (r.val=0 ∨ r.val=3) ∧ cost 57 57 6 r.val=21 := by decide +revert
theorem high57_63 (r : Fin 9) : resOK 57 63 6 15 r.val = true →
  r.val=0 ∧ cost 57 63 6 r.val=15 := by decide +revert
theorem high63_57 (r : Fin 9) : resOK 63 57 6 15 r.val = true →
  r.val=3 ∧ cost 63 57 6 r.val=15 := by decide +revert

-- Parallel support planes must have the same finished hole count p:
-- no large line can be contained in either marked plane.
def parBudget (a b p : Nat) : Bool :=
  a <= b && a <= p && b <= p && p <= 81 &&
  2*p+7*(p%9) <= 135 && (135-(2*p+7*(p%9)))%9 == 0

theorem parallel15 (i j : Fin 9) (p : Fin 82) :
  parBudget (mass i) (mass j) p.val = true →
  (mass i=57 ∧ mass j=57 ∧ p.val=57) ∨
  ((mass i=57 ∨ mass i=63) ∧ (mass j=57 ∨ mass j=63) ∧
    (p.val=63 ∨ p.val=64)) := by decide +revert

theorem p57_rows : 81-57=24 ∧ 135-(2*57+7*(57%9))=0 := by decide
theorem p63_rows : 81-63=18 ∧ 135-(2*63+7*(63%9))=9 := by decide
theorem p64_rows : 81-64=17 ∧ 135-(2*64+7*(64%9))=0 := by decide

-- Binary-label polynomial collision arguments: three affine functions
-- cannot take <=2 values in four places; three distinct quadratics
-- cannot do so in seven places. Five quadratics in six places give
-- at least 24 pair-equalities, but ten pairs can contribute at most 20.
theorem three_linear (c1 c2 c3 : Nat) (h1 : c1<=1) (h2 : c2<=1) (h3 : c3<=1)
    (h : 4<=c1+c2+c3) : False := by omega
theorem three_quad (c1 c2 c3 : Nat) (h1 : c1<=2) (h2 : c2<=2) (h3 : c3<=2)
    (h : 7<=c1+c2+c3) : False := by omega
theorem five_binary_pairs (a b : Fin 6) : a.val+b.val=5 →
    4 <= a.val*(a.val-1)/2+b.val*(b.val-1)/2 := by decide +revert
theorem five_quad (c : Nat) (h1 : 24<=c) (h2 : c<=20) : False := by omega
theorem three_classes18 (a b c : Nat) (h1 : a<=6) (h2 : b<=6) (h3 : c<=6)
    (h : a+b+c=18) : a=6 ∧ b=6 ∧ c=6 := by omega
theorem four_pairs_saturation (a b c d e f : Nat)
    (ha : a<=2) (hb : b<=2) (hc : c<=2) (hd : d<=2) (he : e<=2) (hf : f<=2)
    (h : 12<=a+b+c+d+e+f) : a=2 ∧ b=2 ∧ c=2 ∧ d=2 ∧ e=2 ∧ f=2 := by omega
theorem four_class_impossible (a b c d : Nat) (h1 : a+b=9) (h2 : a+c=9)
    (h3 : b+c=9) : False := by omega

-- Concrete field F_9 = F_3[i]/(i^2+1). The field operations are exact
-- base-3 digit operations; no native_decide or additional axioms.
abbrev F9 := Fin 9
def mk9 (n : Nat) : F9 := ⟨n%9,Nat.mod_lt _ (by decide)⟩
def zero9 : F9 := mk9 0
def one9 : F9 := mk9 1
def add9 (a b : F9) : F9 := mk9 (((a.val%3+b.val%3)%3)+3*((a.val/3+b.val/3)%3))
def neg9 (a : F9) : F9 := mk9 (((3-a.val%3)%3)+3*((3-a.val/3)%3))
def sub9 (a b : F9) : F9 := add9 a (neg9 b)
def mul9 (a b : F9) : F9 := mk9 (((a.val%3*(b.val%3)+2*(a.val/3)*(b.val/3))%3)+3*((a.val%3*(b.val/3)+(a.val/3)*(b.val%3))%3))
def sq9 (a : F9) : F9 := mul9 a a

theorem sum_three_square (x y z : F9) : add9 (add9 x y) z = zero9 →
    neg9 (add9 (add9 (sq9 x) (sq9 y)) (sq9 z)) = sq9 (sub9 y x) := by decide +revert

theorem two_eval_values : mul9 (mk9 2) (sub9 one9 (mk9 2))=one9 ∧
    mul9 (mk9 3) (sub9 one9 (mk9 3))=mk9 4 := by decide

theorem square_ratio_impossible (u v B : F9) : u != zero9 → sq9 u=B →
    sq9 v=mul9 (mk9 4) B → False := by decide +revert

def roots (a b c : F9) : Nat := ((List.range 9).filter (fun t =>
  add9 a (add9 (mul9 b (mk9 t)) (mul9 c (sq9 (mk9 t)))) == zero9)).length

theorem quadratic_roots (a b c : F9) : a != zero9 ∨ b != zero9 ∨ c != zero9 →
  roots a b c <= 2 := by decide +revert

theorem linear_roots (a b : F9) : a != zero9 ∨ b != zero9 →
  roots a b zero9 <= 1 := by decide +revert

-- At a 209-block tail partition the exceptional deficit is T=9-h,
-- 2<=h<=4, N<=9h+6, and every projected line has >=h neighbors.
-- Cauchy's support inequality forces n<=2h (and <=8 globally).
theorem tail_n_bound (h N n : Nat) (hh : 2<=h ∧ h<=4) (hN : N<=9*h+6)
    (hc : 81*n<=N*(n+8)) : n<=2*h ∧ n<=8 := by
  have hcase : h=2 ∨ h=3 ∨ h=4 := by omega
  rcases hcase with h2 | h3 | h4
  · subst h
    have hb : N<=24 := by omega
    have hc' := Nat.le_trans hc (Nat.mul_le_mul_right (n+8) hb)
    omega
  · subst h
    have hb : N<=33 := by omega
    have hc' := Nat.le_trans hc (Nat.mul_le_mul_right (n+8) hb)
    omega
  · subst h
    have hb : N<=42 := by omega
    have hc' := Nat.le_trans hc (Nat.mul_le_mul_right (n+8) hb)
    omega

-- Given n<=2h, the maximum-weight argument gives 2M<=9n.
-- The pair-intersection union bound gives 2N>=18n-n(n-1).
-- N=M+(9-h) is then impossible in the restricted n-range.
theorem tail_profile (h : Fin 5) (n : Fin 9) :
    2<=h.val → h.val+1<=n.val → n.val<=2*h.val →
    (81*n.val <= (9*h.val+6)*(n.val+8)) →
    18*n.val <= 9*n.val+2*(9-h.val)+n.val*(n.val-1) → False := by decide +revert

#print axioms no70
#print axioms h71
#print axioms nonparallel15
#print axioms high57_57
#print axioms high57_63
#print axioms high63_57
#print axioms parallel15
#print axioms p57_rows
#print axioms p63_rows
#print axioms p64_rows
#print axioms three_linear
#print axioms three_quad
#print axioms five_binary_pairs
#print axioms five_quad
#print axioms three_classes18
#print axioms four_pairs_saturation
#print axioms four_class_impossible
#print axioms sum_three_square
#print axioms two_eval_values
#print axioms square_ratio_impossible
#print axioms quadratic_roots
#print axioms linear_roots
#print axioms tail_n_bound
#print axioms tail_profile
end AffineNineSecond31
