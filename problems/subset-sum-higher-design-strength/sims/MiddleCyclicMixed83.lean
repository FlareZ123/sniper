import Std
namespace MiddleCyclicMixed83

def corr (q c : Nat) : Int :=
  if c%2=0 then (q:Int)-2*(c:Int) else 2*(c:Int)-(q:Int)

/-- An alternating cyclic correlation has fibres of size at most two. -/
theorem corr_eq (q c d : Nat) (h : corr q c = corr q d) : c=d ∨ c+d=q := by
  unfold corr at h
  split at h <;> split at h <;> omega

theorem three_not_constant (q c d e : Nat) (hcd : c≠d) (hce : c≠e) (hde : d≠e) :
    ¬ (corr q c=corr q d ∧ corr q c=corr q e) := by
  intro h
  have h1 := corr_eq q c d h.1
  have h2 := corr_eq q c e h.2
  omega

theorem corr_before_wrap (q c i : Nat) (h : i+c<q) :
    (i+(i+c)%q)%2 = c%2 := by
  rw [Nat.mod_eq_of_lt h]
  omega

theorem corr_after_wrap (q c i : Nat) (hq : q%2=1)
    (hc : c<q) (hi : i<q) (h : q≤i+c) :
    (i+(i+c)%q)%2 = 1-c%2 := by
  have hlt : i+c-q<q := by omega
  rw [Nat.mod_eq_sub_mod h, Nat.mod_eq_of_lt hlt]
  omega

theorem last_three (u v : Int) (hu : -1≤u ∧ u≤1) (hv : -1≤v ∧ v≤1)
    (h : 2*u+3*v=0) : u=0 ∧ v=0 := by omega

theorem dominant_digit (w d t : Int) (hw : 0<w)
    (ht : -w<t ∧ t<w) (h : w*d+t=0) : d=0 := by
  by_cases hn : d=0
  · exact hn
  · exfalso
    by_cases hp : 0<d
    · have h1 : (1:Int)≤d := by omega
      have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hw)
      omega
    · have h1 : d≤(-1:Int) := by omega
      have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hw)
      omega

def P (d a b z : Int) := (a+(d-a)*z)*(b+(d-b)*z)
theorem adjacent (d a b z : Int) :
    P d a b z-P d (a-1) (b+1) z=(b-a+1)*(1-z)^2 := by
  unfold P
  grind

theorem wrapped (d b z : Int) :
    P d 1 b z-z*P d d (b+1) z=b*(1-z)^2 := by
  unfold P
  grind

#print axioms corr_eq
#print axioms three_not_constant
#print axioms corr_before_wrap
#print axioms corr_after_wrap
#print axioms last_three
#print axioms dominant_digit
#print axioms adjacent
#print axioms wrapped
end MiddleCyclicMixed83
