import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace LocalTilt33

theorem shifted_weight (a b : Nat) : 2^(a+b)=2^a*2^b := by
  rw [Nat.pow_add]

theorem shifted_selection (a W n : Nat) (h : W=n*2^a) : W/2^a=n := by
  rw [h,Nat.mul_div_cancel _ (Nat.two_pow_pos a)]

theorem interior_window (a0 h j A u : Nat)
    (_hh : h ≤ j) (hlo : a0+1+2*u ≤ A) (hhi : A+1 ≤ a0+(j-h)) :
    a0+1 ≤ A-2*u ∧ A-u+1 ≤ a0+(j-h) := by omega

theorem danger_window (a0 h j A w : Nat)
    (hlo : a0+1 ≤ A) (hhi : A+w+1 ≤ a0+(j-h)) :
    a0+1 ≤ A ∧ A+w+1 ≤ a0+(j-h) := by omega

theorem tag_separation {alpha : Type} (u v x y z : List alpha)
    (hlen : u.length=v.length) (hne : u≠v)
    (h : (u++x)++z=v++y) : False := by
  have ht := congrArg (List.take u.length) h
  simp [List.append_assoc,hlen] at ht
  exact hne ht

theorem fixed_reserve_gap (D R E : Nat) (h : D ≤ R) (he : 8*E ≤ D) :
    7*R ≤ 8*(R-E) := by omega

#print axioms shifted_weight
#print axioms shifted_selection
#print axioms interior_window
#print axioms danger_window
#print axioms tag_separation
#print axioms fixed_reserve_gap
end LocalTilt33
