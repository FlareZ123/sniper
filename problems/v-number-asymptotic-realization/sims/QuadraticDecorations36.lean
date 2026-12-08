import Lean

namespace QuadraticDecorations36

def ceil3 (b : Nat) : Nat := (b+2)/3

def credits (a : List Nat) : Nat := (a.map (fun x => x/2)).sum

def odds (a : List Nat) : Nat := (a.map (fun x => x%2)).sum

theorem parity_mass (a : List Nat) : 2*credits a+odds a=a.sum := by
  induction a with
  | nil => simp [credits, odds]
  | cons x a ih =>
    simp [credits, odds, List.sum_cons] at ih ⊢
    omega

theorem square_replacement (a : List Nat) (m : Nat)
    (h : 2*m+odds a ≤ a.sum) : m ≤ credits a := by
  have := parity_mass a
  omega

theorem zero_or_unit_replacement (a : List Nat) (m : Nat)
    (h : 2*m ≤ a.sum) (o : odds a ≤ 1) : m ≤ credits a := by
  have := parity_mass a
  omega

theorem ceil3_le (b r : Nat) (h : b ≤ r) : ceil3 b ≤ r := by
  unfold ceil3
  omega

theorem residual_upper (q b r f t u : Nat)
    (br : b ≤ r) (mass : 2*f+t+u ≤ 2*q+r)
    (bad : b ≤ 3*t+u) : f ≤ q+(r-ceil3 b)/2 := by
  have hc := ceil3_le b r br
  unfold ceil3 at *
  omega

def mixed (b g : Nat) : Nat := if b%3=2 ∧ 0<g then 1 else 0

theorem residual_attainment (b g : Nat) :
    3*(b/3)+2*mixed b g ≤ b ∧ mixed b g ≤ g ∧
    b/3+mixed b g+(g-mixed b g)/2=(b+g-ceil3 b)/2 := by
  unfold mixed ceil3
  split <;> omega

theorem slice_threshold (b r h : Nat) (br : b ≤ r) :
    h ≤ (r-ceil3 b)/2 ↔ 2*h ≤ r ∧ 6*h-2*r ≤ r-b := by
  have hc := ceil3_le b r br
  unfold ceil3 at *
  omega

theorem odd_good_increment (e : Nat) :
    ((e+1)/2 > e/2) ↔ e%2=1 := by omega

theorem odd_good_decrement (e : Nat) (he : 0<e) :
    (1+(e-1)/2 > e/2) ↔ e%2=1 := by omega

theorem bad_odd_ceil (b : Nat) (hb : 0<b) :
    ceil3 (b-1)+(if b%3=1 then 1 else 0)=ceil3 b := by
  unfold ceil3
  split <;> omega

theorem bad_even_ceil (b : Nat) :
    ceil3 (b+1)=ceil3 b+(if b%3=0 then 1 else 0) := by
  unfold ceil3
  split <;> omega

theorem activation_threshold (b d : Nat) (hb : 0<b) (hd : d≤b) :
    ceil3 (b-d)<ceil3 b ↔ b-3*(ceil3 b-1)≤d := by
  unfold ceil3
  omega

theorem unit_activation_iff (b : Nat) (hb : 0<b) :
    b-3*(ceil3 b-1)=1 ↔ b%3=1 := by
  unfold ceil3
  omega

theorem four_activation (b d : Nat) (hb : 0<b) (hmod : b%3=1)
    (hd : d≤b) : ceil3 (b-d)+2≤ceil3 b ↔ 4≤d := by
  unfold ceil3
  omega

theorem odd_good_exists (b g : Nat) (hmod : b%3=1)
    (he : (b+g-ceil3 b)%2=1) : 0<g := by
  have hc := ceil3_le b (b+g) (by omega)
  unfold ceil3 at *
  omega

theorem homogeneous_maximum (n k h r : Nat)
    (hn : 2≤n) (hk : 0<k) (hh : 0<h) (hkh : h≤k)
    (hr : 2*h≤r) (hnr : r≤n) (hr3 : r<3*h) :
    4*h+r ≤ 4*min k (n/2)+min n (3*min k (n/2)-1) := by
  omega

theorem homogeneous_attainment (n k : Nat) (hn : 2≤n) (hk : 0<k) :
    let h := min k (n/2)
    let r := min n (3*h-1)
    0<h ∧ h≤k ∧ 2*h≤r ∧ r≤n ∧ r<3*h := by
  dsimp
  omega

#print axioms parity_mass
#print axioms square_replacement
#print axioms zero_or_unit_replacement
#print axioms residual_upper
#print axioms residual_attainment
#print axioms slice_threshold
#print axioms odd_good_increment
#print axioms odd_good_decrement
#print axioms bad_odd_ceil
#print axioms bad_even_ceil
#print axioms activation_threshold
#print axioms unit_activation_iff
#print axioms four_activation
#print axioms odd_good_exists
#print axioms homogeneous_maximum
#print axioms homogeneous_attainment

end QuadraticDecorations36
