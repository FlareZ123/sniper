import Std

/-! Independent dihedral coordinate reconstruction of Duro Q2.2--2.3,
    and exact arithmetic for the subgroup-norm companion. The latter uses
    the cyclic quotient presentation proved analytically in the manuscript. -/
namespace KnutsonAsymmetry111

theorem neg_power_not_one (c : Int) (hc : 2 ≤ c) (l : Nat) (hl : 0 < l) :
    (-c)^l ≠ 1 := by
  intro h
  have ha := congrArg Int.natAbs h
  rw [Int.natAbs_pow, Int.natAbs_neg] at ha
  have hc' : 1 < c.natAbs := by omega
  have hp := Nat.one_lt_pow (Nat.ne_of_gt hl) hc'
  simp at ha
  omega

theorem cyclic_recurrence (c t : Int) (hc : 2 ≤ c) (l : Nat) (hl : 0 < l)
    (w : Nat → Int) (per : ∀ i, w (i+l) = w i)
    (eq : ∀ i, c*w i+w (i+1)=t) : ∀ i, (c+1)*w i=t := by
  intro i
  let d : Nat → Int := fun j => (c+1)*w j-t
  have hd : ∀ j, d (j+1) = (-c)*d j := by
    intro j
    have hj : w (j+1) = t-c*w j := by have h := eq j; omega
    dsimp [d]
    rw [hj, Int.mul_sub, Int.mul_sub]
    simp [Int.mul_add, Int.mul_comm, Int.mul_neg]
    omega
  have step : ∀ j, d (i+j) = (-c)^j*d i := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Nat.add_succ, hd (i+j), ih, Int.pow_succ]
      simp [Int.mul_assoc, Int.mul_comm]
  have hp : d (i+l)=d i := by simp [d,per i]
  rw [step l] at hp
  have hzero : (((-c)^l)-1)*d i=0 := by
    rw [Int.sub_mul,hp,Int.one_mul]
    omega
  have hn : (-c)^l-1 ≠ 0 := by
    have h := neg_power_not_one c hc l hl
    omega
  have hz : d i=0 := (Int.mul_eq_zero.mp hzero).resolve_left hn
  dsimp [d] at hz
  omega

/-- The uniform-target integer image of the cyclic relation matrix cI+P. -/
theorem cyclic_system_iff (c t : Int) (hc : 2 ≤ c) (l : Nat) (hl : 0 < l) :
    (∃ w : Nat → Int, (∀ i, w (i+l)=w i) ∧ (∀ i, c*w i+w (i+1)=t)) ↔
    c+1 ∣ t := by
  constructor
  · intro ⟨w,per,eq⟩
    exact ⟨w 0,(cyclic_recurrence c t hc l hl w per eq 0).symm⟩
  · intro ⟨k,hk⟩
    refine ⟨fun _ => k,fun _ => rfl,?_⟩
    intro i
    rw [hk,Int.add_mul,Int.one_mul]

theorem reduced_multiplier_iff (d h q : Nat) (hd : 0 < d) :
    d ∣ q*h ↔ d / Nat.gcd d h ∣ q := by
  let g := Nat.gcd d h
  have hg : 0 < g := Nat.gcd_pos_of_pos_left h hd
  have hgd : g ∣ d := Nat.gcd_dvd_left d h
  have hgh : g ∣ h := Nat.gcd_dvd_right d h
  have hcop : (d/g).Coprime (h/g) := Nat.coprime_div_gcd_div_gcd hg
  have hdg : g*(d/g) = d := by rw [Nat.mul_comm, Nat.div_mul_cancel hgd]
  have hhg : g*(h/g) = h := by rw [Nat.mul_comm, Nat.div_mul_cancel hgh]
  constructor
  · intro hdiv
    have h1 : g*(d/g) ∣ g*(q*(h/g)) := by
      rw [hdg, ← Nat.mul_assoc, Nat.mul_comm g q, Nat.mul_assoc, hhg]
      exact hdiv
    exact hcop.dvd_of_dvd_mul_right ((Nat.mul_dvd_mul_iff_left hg).mp h1)
  · intro hdiv
    have h1 : d/g ∣ q*(h/g) := Nat.dvd_trans hdiv (Nat.dvd_mul_right q (h/g))
    have h2 := (Nat.mul_dvd_mul_iff_left hg).mpr h1
    rwa [hdg, ← Nat.mul_assoc, Nat.mul_comm g q, Nat.mul_assoc, hhg] at h2

/-- Once H-coset generators in each normal-closure class have been identified,
    the class-level system has exactly the asserted right index multipliers. -/
theorem cyclic_index_iff (c h l n : Nat) (hc : 2 ≤ c) (hl : 0 < l) :
    (∃ w : Nat → Int, (∀ i, w (i+l)=w i) ∧
      (∀ i, (c : Int)*w i+w (i+1)=(n : Int)*(h : Int))) ↔
    (c+1)/Nat.gcd (c+1) h ∣ n := by
  rw [cyclic_system_iff (c : Int) ((n : Int)*(h : Int)) (by omega) l hl]
  have hh : ((c : Int)+1 ∣ (n : Int)*(h : Int)) ↔ c+1 ∣ n*h := by
    simpa [Int.natCast_add, Int.natCast_mul] using
      (Int.natCast_dvd_natCast (m := c+1) (n := n*h))
  exact hh.trans (reduced_multiplier_iff (c+1) h n (by omega))

-- D_6 uses rotations mod 3 and a reflection bit, not a stored permutation table.
abbrev D3 := Fin 3 × Bool

local instance (p : D3 → Prop) [∀ g, Decidable (p g)] : Decidable (∀ g, p g) :=
  decidable_of_iff (∀ i : Fin 3, p (i,false) ∧ p (i,true)) (by
    constructor
    · intro h g
      obtain ⟨i,b⟩ := g
      cases b
      · exact (h i).1
      · exact (h i).2
    · intro h i
      exact ⟨h (i,false),h (i,true)⟩)

def prod (g h : D3) : D3 :=
  (g.1 + (if g.2 then -h.1 else h.1), Bool.xor g.2 h.2)

def e : D3 := (0,false)
def a : D3 := (0,true)
def b : D3 := (1,true)
def c : D3 := (1,false)
def inv (g : D3) : D3 := (if g.2 then g.1 else -g.1, g.2)
def all : List D3 := [(0,false),(0,true),(1,false),(1,true),(2,false),(2,true)]

theorem dihedral_group : (∀ g h k : D3, prod (prod g h) k = prod g (prod h k)) ∧
    (∀ g : D3, prod e g=g ∧ prod g e=g ∧ prod (inv g) g=e ∧ prod g (inv g)=e) := by decide

theorem all_elements : all.Nodup ∧ ∀ g : D3, g ∈ all := by decide

abbrev Vec := D3 → Int

def conv (x y : Vec) (k : D3) : Int :=
  (all.map fun g => x g * y (prod (inv g) k)).sum

def x : Vec := fun g => if g=e ∨ g=a then 2 else if g=b ∨ g=c then 1 else 0
def y : Vec := fun g => if g=e then -1 else if g=a ∨ g=b then 1 else 0
def z : Vec := fun g => if g=e ∨ g=b ∨ g=c then 1 else 0

theorem witness_right : ∀ g : D3, conv y x g=1 := by decide
theorem witness_left : ∀ g : D3, conv x z g=3 := by decide
theorem genuine_x : ∀ g : D3, 0 ≤ x g := by decide

theorem left_pair (w : Vec) :
    conv x w (2,false)+conv x w (2,true)=
      3*(w (1,false)+w (1,true)+w (2,false)+w (2,true)) := by
  simp [conv,all,x,e,a,b,c,prod,inv,Fin.add_def,Fin.neg_def]
  omega

theorem left_obstruction (w : Vec) (n : Int) (h : ∀ g, conv x w g=n) : 3 ∣ n := by
  have he := left_pair w
  rw [h,h] at he
  omega

theorem exact_counterexample : (∀ g,0≤x g) ∧
    (∃ y : Vec, ∀ g, conv y x g=1) ∧
    (∃ z : Vec, ∀ g, conv x z g=3) ∧
    (∀ (w : Vec) (n : Int), (∀ g, conv x w g=n) → 3 ∣ n) :=
  ⟨genuine_x,⟨y,witness_right⟩,⟨z,witness_left⟩,left_obstruction⟩

#print axioms neg_power_not_one
#print axioms cyclic_recurrence
#print axioms cyclic_system_iff
#print axioms reduced_multiplier_iff
#print axioms cyclic_index_iff
#print axioms dihedral_group
#print axioms all_elements
#print axioms witness_right
#print axioms witness_left
#print axioms left_pair
#print axioms left_obstruction
#print axioms exact_counterexample
end KnutsonAsymmetry111
