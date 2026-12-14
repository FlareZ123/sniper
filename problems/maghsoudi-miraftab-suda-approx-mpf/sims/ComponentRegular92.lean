import Std

namespace ComponentRegular92

theorem int_jump (x : Int) : 0 ≤ x*x-x := by
  have h : 0 ≤ x*(x-1) := by
    by_cases h0 : x ≤ 0
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h0 (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  simpa [Int.mul_sub] using h

theorem jump_eq (x : Int) (h : x*x-x=0) : x=0 ∨ x=1 := by
  have hz : x*(x-1)=0 := by simpa [Int.mul_sub] using h
  rcases Int.mul_eq_zero.mp hz with h0 | h1
  · exact Or.inl h0
  · exact Or.inr (by omega)

theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

def penalty : List Int → Int
  | [] => 0
  | x::xs => x*x-x+penalty xs

def energy : List Int → Int
  | [] => 0
  | x::xs => x*x+energy xs

theorem penalty_nonneg (xs : List Int) : 0 ≤ penalty xs := by
  induction xs with
  | nil => simp [penalty]
  | cons x xs ih => simp only [penalty]; have h := int_jump x; omega

theorem energy_nonneg (xs : List Int) : 0 ≤ energy xs := by
  induction xs with
  | nil => simp [energy]
  | cons x xs ih => simp only [energy]; have h := square_nonneg x; omega

theorem penalty_zero (xs : List Int) (h : penalty xs=0) : ∀ x ∈ xs, x=0 ∨ x=1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hp := int_jump x
    have ht := penalty_nonneg xs
    simp only [penalty] at h
    have hx : x*x-x=0 := by omega
    have hxs : penalty xs=0 := by omega
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with he | he
    · subst y; exact jump_eq x hx
    · exact ih hxs y he

theorem energy_zero (xs : List Int) (h : energy xs=0) : ∀ x ∈ xs, x=0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hp := square_nonneg x
    have ht := energy_nonneg xs
    simp only [energy] at h
    have hx : x*x=0 := by omega
    have hxs : energy xs=0 := by omega
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with he | he
    · subst y; exact (Int.mul_eq_zero.mp hx).elim id id
    · exact ih hxs y he

theorem energy_minus_sum (xs : List Int) : energy xs-xs.sum=penalty xs := by
  induction xs with
  | nil => simp [energy, penalty]
  | cons x xs ih => simp only [energy, List.sum_cons, penalty]; omega

theorem star_saturation (special rest : List Int)
    (h : energy special + energy rest = special.sum) :
    (∀ x ∈ special, x=0 ∨ x=1) ∧ (∀ x ∈ rest, x=0) := by
  have hp := energy_minus_sum special
  have hn := penalty_nonneg special
  have he := energy_nonneg rest
  have hz : penalty special=0 := by omega
  have hr : energy rest=0 := by omega
  exact ⟨penalty_zero special hz, energy_zero rest hr⟩

theorem equal_component_degrees (b r p x : Nat)
    (hbr : b=r+1) (hcount : b*x=r*x+p) : x=p := by
  subst b
  simp [Nat.add_mul] at hcount
  omega

theorem upper_component_parity (b size : Nat) (hb : 0<b) (hs : 0<size)
    (hhand : (size*b-1)%2=0) : b%2=1 ∧ size%2=1 := by
  have hpos : 0 < size*b := Nat.mul_pos hs hb
  have hodd : (size*b)%2=1 := by omega
  rw [Nat.mul_mod] at hodd
  have hb2 : b%2<2 := Nat.mod_lt _ (by decide)
  have hs2 : size%2<2 := Nat.mod_lt _ (by decide)
  by_cases h0 : b%2=0
  · simp [h0] at hodd
  · have hb1 : b%2=1 := by omega
    rw [hb1, Nat.mul_one, Nat.mod_mod] at hodd
    exact ⟨hb1,hodd⟩

#print axioms int_jump
#print axioms jump_eq
#print axioms star_saturation
#print axioms equal_component_degrees
#print axioms upper_component_parity
end ComponentRegular92
