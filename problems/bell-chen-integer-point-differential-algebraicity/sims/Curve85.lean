import Lean
open Lean.Grind Std
namespace Curve85

-- Exact periodicity of any integer polynomial modulo a fixed modulus.
def evalInt : List Int → Int → Int
  | [], _ => 0
  | c::cs, x => c+x*evalInt cs x

theorem eval_congr (cs : List Int) (x y m : Int) (h : x%m=y%m) :
    evalInt cs x % m=evalInt cs y % m := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [evalInt]
    rw [Int.add_emod, Int.mul_emod, h, ih]
    rw [← Int.mul_emod, ← Int.add_emod]

theorem eval_periodic (cs : List Int) (x m k : Int) :
    evalInt cs (x+m*k)%m=evalInt cs x%m := by
  apply eval_congr
  rw [Int.add_emod]
  simp

-- The coefficient of x^(d-1) is removed by translating by a/(d*b).
-- Here the equality is cleared of denominators, and d is a scalar.
theorem centered_coefficient (d b a beta : Rat) (h : d*b*beta=a) :
    a-d*b*beta=0 := by grind

-- Odd-order root-of-unity cancellation is impossible in characteristic zero.
section Field
variable {R : Type u} [Field R]

theorem odd_neg_power (x : R) (n : Nat) : (-x)^(2*n+1) = -(x^(2*n+1)) := by
  induction n with
  | zero => simp [Semiring.pow_succ]; grind
  | succ n ih =>
    have he : 2*(n+1)+1=(2*n+1)+1+1 := by omega
    rw [he]
    simp only [Semiring.pow_succ] at ih ⊢
    grind

theorem odd_roots_no_cancel (x y : R) (n : Nat) (h2 : (1:R) ≠ -1)
    (hx : x^(2*n+1)=1) (hy : y^(2*n+1)=1) : x+y≠0 := by
  intro h
  have he : y = -x := by grind
  rw [he, odd_neg_power, hx] at hy
  exact h2 hy.symm
end Field

-- Quantitative index bands in the separated Laurent-sequence argument.
theorem matching_index_bounds (D t k l B : Nat)
    (ht : 1≤t) (htD : t≤D) (h1 : D*k≤t*l+B) (h2 : t*l≤D*k+B) :
    k≤l+B ∧ l≤D*k+B := by
  have hD : 1≤D := by omega
  have htl : t*l≤D*l := Nat.mul_le_mul_right l htD
  have hl : l≤t*l := by simpa using Nat.mul_le_mul_right l ht
  have hb : B≤D*B := by simpa using Nat.mul_le_mul_right B hD
  have h : D*k≤D*(l+B) := by rw [Nat.mul_add]; omega
  exact ⟨Nat.le_of_mul_le_mul_left h (by omega),by omega⟩

-- If a matching exponent used a lower power, its own top power is isolated.
theorem lower_power_top_separated (D t k l B : Nat)
    (ht : t<D) (hl : 2*B<l) (h : D*k≤t*l+B) :
    D*k+B < D*l := by
  have hm : (t+1)*l≤D*l := Nat.mul_le_mul_right l (by omega)
  rw [Nat.add_mul, Nat.one_mul] at hm
  omega

-- The entire positive-exponent band is contained in [k-B,D^2 k+D B].
theorem whole_band (D j k l B : Nat) (hj : 1≤j) (hjD : j≤D)
    (hlo : k≤l+B) (hhi : l≤D*k+B) :
    k≤j*l+B ∧ j*l≤D*D*k+D*B := by
  have h1 : l≤j*l := by simpa using Nat.mul_le_mul_right l hj
  have h2 : j*l≤D*l := Nat.mul_le_mul_right l hjD
  have h3 := Nat.mul_le_mul_left D hhi
  rw [Nat.mul_add,← Nat.mul_assoc] at h3
  omega

-- Widely separated target indices force every matching band to stay separate.
theorem bands_separated (D k1 k2 e1 e2 B : Nat)
    (hgap : D*D*k1+D*B+2*B<k2)
    (h1 : e1≤D*D*k1+D*B) (h2 : k2≤e2+B) : e1+B<e2 := by omega

-- Once every selected label has a matching actual term and lengths agree,
-- one actual term per target follows; no lower-degree polynomial term can enter.
theorem permutation_of_cover {A : Type u} [BEq A] [LawfulBEq A]
    (wanted actual : List A) (nd : wanted.Nodup)
    (sub : wanted ⊆ actual) (len : actual.length ≤ wanted.length) :
    actual.Perm wanted := by
  induction wanted generalizing actual with
  | nil =>
    have h : actual.length=0 := by simpa using len
    have he : actual=[] := List.length_eq_zero_iff.mp h
    subst actual
    exact List.Perm.refl _
  | cons a t ih =>
    have hn := List.nodup_cons.mp nd
    have ha : a ∈ actual := sub List.mem_cons_self
    have hsub : t ⊆ actual.erase a := by
      intro b hb
      have hba : b≠a := by
        intro eq
        subst b
        exact hn.1 hb
      exact (List.mem_erase_of_ne hba).mpr (sub (List.mem_cons_of_mem _ hb))
    have hl : (actual.erase a).length≤t.length := by
      rw [List.length_erase_of_mem ha]
      simp only [List.length_cons] at len
      omega
    exact (List.perm_cons_erase ha).trans ((ih (actual.erase a) hn.2 hsub hl).cons a)

#print axioms eval_congr
#print axioms eval_periodic
#print axioms centered_coefficient
#print axioms odd_neg_power
#print axioms odd_roots_no_cancel
#print axioms matching_index_bounds
#print axioms lower_power_top_separated
#print axioms whole_band
#print axioms bands_separated
#print axioms permutation_of_cover
end Curve85
