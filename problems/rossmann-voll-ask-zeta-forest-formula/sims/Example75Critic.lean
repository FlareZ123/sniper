import Std

namespace Example75Critic

-- Literal signed Laurent monomials of Rossmann--Voll (7.3).
structure Mon where
  level : Nat
  degree : Int
  coeff : Int
  deriving DecidableEq, Repr

def one : Mon := ⟨0, 0, 1⟩
def xT : Mon := ⟨1, 1, 4⟩
def numerator : List Mon := [
  ⟨4,3,-1⟩, ⟨4,2,5⟩, ⟨3,2,-6⟩, ⟨2,2,4⟩,
  ⟨4,1,-6⟩, ⟨3,1,14⟩, ⟨2,1,-15⟩, xT,
  ⟨5,0,1⟩, ⟨4,0,-5⟩, ⟨3,0,5⟩, ⟨2,0,5⟩, ⟨1,0,-5⟩, one,
  ⟨4,-1,4⟩, ⟨3,-1,-15⟩, ⟨2,-1,14⟩, ⟨1,-1,-6⟩,
  ⟨3,-2,4⟩, ⟨2,-2,-6⟩, ⟨1,-2,5⟩, ⟨1,-3,-1⟩]

def defect (p : Mon) : Int := 3 * (p.level : Int) - 2 * p.degree

def goodMon (p : Mon) : Prop :=
  0 ≤ defect p ∧ (defect p = 0 ↔ p = one) ∧ (defect p = 1 ↔ p = xT)

instance (p : Mon) : Decidable (goodMon p) := by unfold goodMon; infer_instance

theorem literal_check : numerator.all (fun p => decide (goodMon p)) = true := by decide

theorem numerator_defect (p : Mon) (hp : p ∈ numerator) : goodMon p := by
  have h := List.all_eq_true.mp literal_check p hp
  exact of_decide_eq_true h

-- Expansion of (1-T)^(-1)(1-XT)^(-3)(1-X^3 T^2)^(-1)
-- with the three equal factors kept distinct. Each tuple contributes once.
structure Contribution where
  p : Mon
  a0 : Nat
  a1 : Nat
  a2 : Nat
  a3 : Nat
  b : Nat
  deriving DecidableEq, Repr

def level (w : Contribution) : Nat := w.p.level + w.a0 + w.a1 + w.a2 + w.a3 + 2*w.b

def degree (w : Contribution) : Int := w.p.degree + (w.a1 : Int) + w.a2 + w.a3 + 3*(w.b : Int)

def valid (w : Contribution) : Prop := w.p ∈ numerator

theorem defect_identity (w : Contribution) :
    3 * (level w : Int) - 2 * degree w = defect w.p + 3*(w.a0 : Int) + w.a1 + w.a2 + w.a3 := by
  simp [level, degree, defect]
  omega

theorem support_bound (w : Contribution) (hw : valid w) : 2 * degree w ≤ 3 * (level w : Int) := by
  have h := (numerator_defect w.p hw).1
  have hi := defect_identity w
  omega

def evenTop (h : Nat) : List Contribution := [⟨one,0,0,0,0,h⟩]
def oddTop (h : Nat) : List Contribution := [⟨one,0,1,0,0,h⟩,⟨one,0,0,1,0,h⟩,⟨one,0,0,0,1,h⟩,⟨xT,0,0,0,0,h⟩]

theorem even_top_complete (w : Contribution) (hw : valid w) (h : Nat)
    (hl : level w = 2*h) (hd : degree w = 3*(h : Int)) : w ∈ evenTop h := by
  have hg := numerator_defect w.p hw
  have hg0 := hg.1
  have hi := defect_identity w
  have hp0 : defect w.p = 0 := by omega
  have hp : w.p = one := hg.2.1.mp hp0
  have ha0 : w.a0 = 0 := by omega
  have ha1 : w.a1 = 0 := by omega
  have ha2 : w.a2 = 0 := by omega
  have ha3 : w.a3 = 0 := by omega
  have hb : w.b = h := by
    simp [level, hp, ha0, ha1, ha2, ha3, one] at hl
    omega
  cases w
  simp_all [evenTop]

theorem odd_top_complete (w : Contribution) (hw : valid w) (h : Nat)
    (hl : level w = 2*h+1) (hd : degree w = 3*(h : Int)+1) : w ∈ oddTop h := by
  have hg := numerator_defect w.p hw
  have hg0 := hg.1
  have hi := defect_identity w
  have ha0 : w.a0 = 0 := by omega
  have casesp : defect w.p = 0 ∨ defect w.p = 1 := by omega
  rcases casesp with h0 | h1
  · have hp : w.p = one := hg.2.1.mp h0
    have hs : w.a1+w.a2+w.a3 = 1 := by omega
    have hb : w.b = h := by
      simp [level, hp, ha0, one] at hl
      omega
    have hc : (w.a1=1 ∧ w.a2=0 ∧ w.a3=0) ∨ (w.a1=0 ∧ w.a2=1 ∧ w.a3=0) ∨ (w.a1=0 ∧ w.a2=0 ∧ w.a3=1) := by omega
    rcases hc with hA | hB | hC <;> cases w <;> simp_all [oddTop]
  · have hp : w.p = xT := hg.2.2.mp h1
    have ha1 : w.a1 = 0 := by omega
    have ha2 : w.a2 = 0 := by omega
    have ha3 : w.a3 = 0 := by omega
    have hb : w.b = h := by
      simp [level, hp, ha0, ha1, ha2, ha3, xT] at hl
      omega
    cases w
    simp_all [oddTop]

theorem even_top_iff (w : Contribution) (h : Nat) :
    (valid w ∧ level w = 2*h ∧ degree w = 3*(h : Int)) ↔ w ∈ evenTop h := by
  constructor
  · rintro ⟨hv,hl,hd⟩; exact even_top_complete w hv h hl hd
  · intro hm
    simp [evenTop] at hm
    subst w
    simp [valid,numerator,level,degree,one]

theorem odd_top_iff (w : Contribution) (h : Nat) :
    (valid w ∧ level w = 2*h+1 ∧ degree w = 3*(h : Int)+1) ↔ w ∈ oddTop h := by
  constructor
  · rintro ⟨hv,hl,hd⟩; exact odd_top_complete w hv h hl hd
  · intro hm
    simp [oddTop] at hm
    rcases hm with rfl | rfl | rfl | rfl <;> simp [valid,numerator,level,degree,one,xT] <;> omega

theorem top_even_coefficient (h : Nat) : ((evenTop h).map (fun w => w.p.coeff)).sum = 1 := by rfl

theorem top_odd_coefficient (h : Nat) : ((oddTop h).map (fun w => w.p.coeff)).sum = 7 := by rfl

theorem even_top_nodup (h : Nat) : (evenTop h).Nodup := by simp [evenTop]

theorem odd_top_nodup (h : Nat) : (oddTop h).Nodup := by
  simp [oddTop,one,xT]

-- All-level Euler exponent upper bound; write 3*k/2 for floor(3*k/2).
theorem global_bound (ell k : Nat) (he : 1 ≤ ell) (hk : 1 ≤ k) :
    2*(ell*(3*k/2)+1) ≤ (3*ell+1)*k := by
  by_cases hk1 : k = 1
  · subst k
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_comm, Nat.mul_left_comm]
    omega
  · have hh : 2*(3*k/2) ≤ 3*k := by omega
    have hh2 := Nat.mul_le_mul_left ell hh
    have hk2 : 2 ≤ k := by omega
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm] at hh2 ⊢
    omega

theorem global_attain (ell : Nat) :
    2*(ell*(3*2/2)+1) = (3*ell+1)*2 := by
  simp [Nat.mul_add, Nat.mul_left_comm, Nat.mul_comm]

#print axioms numerator_defect
#print axioms support_bound
#print axioms even_top_iff
#print axioms odd_top_iff
#print axioms top_even_coefficient
#print axioms top_odd_coefficient
#print axioms even_top_nodup
#print axioms odd_top_nodup
#print axioms global_bound
#print axioms global_attain
end Example75Critic
