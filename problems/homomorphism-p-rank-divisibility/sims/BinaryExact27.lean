import Lean

/-! Numerical steps in the exact binary paired-core residue theorem.
The graded module, parity determinant and relation arguments are analytic. -/
namespace BinaryExact27

theorem mobius_line_or_plane (l : Nat) :
    (l : Int) - 1 <= (l : Int) * ((l : Int) - 1) / 2 := by
  by_cases h0 : l = 0
  · subst l; decide
  by_cases h1 : l = 1
  · subst l; decide
  have hp := Int.mul_nonneg (by omega : 0 <= (l : Int) - 2) (by omega : 0 <= (l : Int) - 1)
  have he : ((l : Int) - 2) * ((l : Int) - 1) = (l : Int) * ((l : Int) - 1) - 2 * ((l : Int) - 1) := by rw [Int.sub_mul]
  rw [he] at hp
  omega

theorem off_code_two (n q w h l h0 D : Int) (hn : 0 < n)
    (hl : 0 <= l) (hh : 0 <= h) (hD : D < n*(h0-h-1))
    (hq : n*(w-l)+l+h-D <= q+w+h) :
    w+h <= (q+w+h)/n+h0+l*(l-1)/2 := by
  have hb : w-l-(h0-h-1) <= (q+w+h)/n := by
    apply (Int.le_ediv_iff_mul_le hn).2
    rw [Int.mul_comm (w-l-(h0-h-1)) n, Int.mul_sub n (w-l) (h0-h-1)]
    omega
  have hx := mobius_line_or_plane l.toNat
  have hc : (l.toNat : Int) = l := by omega
  rw [hc] at hx
  omega

theorem diagonal_plus_one_lines (n q w h l D : Int) (hn : 0 < n)
    (hl : 2 <= l) (hD : D <= h+2)
    (hq : n*(w-l)+l+h-D <= q+w+h) :
    w+h <= (q+w+h)/n+(h+1)+l*(l-1)/2 := by
  have hb : w-l <= (q+w+h)/n := by
    apply (Int.le_ediv_iff_mul_le hn).2
    rw [Int.mul_comm (w-l) n]
    omega
  have hx := mobius_line_or_plane l.toNat
  have hc : (l.toNat : Int) = l := by omega
  rw [hc] at hx
  omega

theorem diagonal_plus_one_last (n q w h m0 s : Int)
    (hm : m0=w-2) (hq : n*(w-1)-1<=q+w+h)
    (hs : q+w+h<=n*m0+s) : n-1<=s := by
  rw [Int.mul_sub, Int.mul_one] at hq
  rw [hm, Int.mul_sub] at hs
  have h2 : n*2 = n+n := by omega
  omega

theorem pair_radical_exclusion (n D h s Q l : Int)
    (hD : n*l+h-s<=D) (hQ : D-h<=n*(l-1)+Q) : n-Q<=s := by
  rw [Int.mul_sub, Int.mul_one] at hQ
  omega

theorem projected_relation_dimension (a h t : Int)
    (ha : h<=a) (ht : t<=h) (hp : 2*a-t<=a) : a=h ∧ h=t := by omega

theorem sole_relation_dimension (a h : Int) (hh : 1<=h)
    (ha : h<=a) (hp : 2*a-h<=1) : a=1 ∧ h=1 := by omega

theorem common_row_valuation (j w h v : Int)
    (hj : 4<=j) (hw : w=j-1) (hh : h=1) (hv : v=h+1) : v<w := by omega

theorem rank_two_intersection (j w : Int) (hj : 5<=j) (hw : w=j-1) :
    1<=w-3 := by omega

/-- The factor growth bound uses superadditivity of 2^x-1. -/
theorem pow_superadditive (a b : Nat) :
    2^a-1 + (2^b-1) <= (2:Nat)^(a+b)-1 := by
  have ha : 1 <= (2:Nat)^a := Nat.one_le_pow _ _ (by decide)
  have hb : 1 <= (2:Nat)^b := Nat.one_le_pow _ _ (by decide)
  rw [Nat.pow_add]
  have hm := Nat.mul_le_mul_right (2^b-1) ha
  rw [Nat.one_mul] at hm
  have he : (2:Nat)^a * (2^b-1) + 2^a = 2^a * 2^b := by
    have hc : (2^b-1).succ = (2:Nat)^b := by omega
    rw [← Nat.mul_succ, hc]
  omega

theorem pair_growth_step (d e : Nat) (he : e<d) :
    d-e+4*((2:Nat)^e-1) <= d-(e+1)+4*((2:Nat)^(e+1)-1) := by
  rw [Nat.pow_succ]
  have hp : 1 <= (2:Nat)^e := Nat.one_le_pow _ _ (by decide)
  omega

theorem pair_growth_monotone (d e k : Nat) (hek : e<=k) (hkd : k<=d) :
    d-e+4*((2:Nat)^e-1) <= d-k+4*((2:Nat)^k-1) := by
  induction k with
  | zero =>
    have he : e=0 := by omega
    subst e
    exact Nat.le_refl _
  | succ k ih =>
    by_cases h : e=k+1
    · subst e; exact Nat.le_refl _
    · have h1 := ih (by omega) (by omega)
      have h2 := pair_growth_step d k (by omega)
      exact Nat.le_trans h1 h2

example : (15:Nat)*64-(2^(6-4+2)+4-4)=944 := by decide

#print axioms off_code_two
#print axioms diagonal_plus_one_lines
#print axioms diagonal_plus_one_last
#print axioms pair_radical_exclusion
#print axioms projected_relation_dimension
#print axioms sole_relation_dimension
#print axioms common_row_valuation
#print axioms rank_two_intersection
#print axioms pow_superadditive
#print axioms pair_growth_step
#print axioms pair_growth_monotone
end BinaryExact27
