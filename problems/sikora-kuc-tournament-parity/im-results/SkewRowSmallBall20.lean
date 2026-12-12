import Std

namespace SkewRowSmallBall20

-- Bit 0/1 encodes sign +1/-1.
def px : List Bool → Bool
  | [] => false
  | b :: bs => b ^^ px bs

theorem px_xor_map {α : Type} (f g : α → Bool) (xs : List α) :
    px (xs.map (fun x => f x ^^ g x)) = (px (xs.map f) ^^ px (xs.map g)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, px, ih]
    cases f x <;> cases g x <;> cases px (List.map f xs) <;>
      cases px (List.map g xs) <;> decide

theorem px_not_map {α : Type} (f : α → Bool) (xs : List α) :
    px (xs.map (fun x => !(f x))) = ((xs.length % 2 == 1) ^^ px (xs.map f)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, px, List.length_cons, ih]
    have he : ((xs.length + 1) % 2 == 1) = !(xs.length % 2 == 1) := by
      rcases Nat.mod_two_eq_zero_or_one xs.length with h | h <;>
        simp [Nat.add_mod, h]
    rw [he]
    cases f x <;> cases (xs.length % 2 == 1) <;> cases px (List.map f xs) <;> decide

def cross {α β : Type} (f : α → β → Bool) (xs : List α) (ys : List β) : Bool :=
  px (xs.map (fun x => px (ys.map (f x))))

theorem cross_transpose {α β : Type} (f : α → β → Bool) (xs : List α) (ys : List β) :
    cross f xs ys = cross (fun y x => f x y) ys xs := by
  induction xs with
  | nil =>
    unfold cross
    simp only [List.map_nil, px]
    induction ys with
    | nil => rfl
    | cons y ys ih =>
      simp only [List.map_cons, px, ← ih]
      decide
  | cons x xs ih =>
    simp only [cross, List.map_cons, px] at *
    rw [ih]
    exact (px_xor_map (f x) (fun y => px (List.map (fun z => f z y) xs)) ys).symm

theorem odd_cross_opposite {α β : Type} (f : α → β → Bool)
    (xs : List α) (ys : List β) (hx : xs.length % 2 = 1) (hy : ys.length % 2 = 1) :
    cross (fun y x => !(f x y)) ys xs = !(cross f xs ys) := by
  unfold cross
  have hmap : (ys.map (fun y => px (xs.map (fun x => !(f x y))))) =
      ys.map (fun y => !(px (xs.map (fun x => f x y)))) := by
    apply List.map_congr_left
    intro y _
    rw [px_not_map]
    simp [hx]
  rw [hmap, px_not_map, hy]
  simp only [beq_self_eq_true, Bool.true_xor]
  exact congrArg Bool.not (cross_transpose f xs ys).symm

-- If every column matches its target bit and every reverse column matches
-- its target bit, the two target-word parities are opposite for odd sides.
theorem no_two_good_same_target {α β : Type} (f : α → β → Bool)
    (xs : List α) (ys : List β) (gx : α → Bool) (gy : β → Bool)
    (hx : xs.length % 2 = 1) (hy : ys.length % 2 = 1)
    (hcol : ∀ y, y ∈ ys → px (xs.map (fun x => f x y)) = gy y)
    (hrow : ∀ x, x ∈ xs → px (ys.map (fun y => !(f x y))) = gx x) :
    px (xs.map gx) = !(px (ys.map gy)) := by
  have h1 : cross (fun y x => f x y) ys xs = px (ys.map gy) := by
    unfold cross
    congr 1
    exact List.map_congr_left hcol
  have h2 : cross (fun x y => !(f x y)) xs ys = px (xs.map gx) := by
    unfold cross
    congr 1
    exact List.map_congr_left hrow
  have h3 := odd_cross_opposite f xs ys hx hy
  have h4 := cross_transpose (fun y x => !(f x y)) ys xs
  have h5 := cross_transpose f xs ys
  rw [h4, h2, h5, h1] at h3
  exact h3

-- Cross multiplication of a nonnegative small-ball recurrence, with the
-- even-step monotonicity and odd-step 4(2r+1)*eps bound cleared of denominators.
def oddProd : Nat → Nat
  | 0 => 1
  | r+1 => oddProd r * (2*r+1)

theorem recurrence_bound (a : Nat → Nat) (E D : Nat)
    (h0 : a 0 ≤ 1) (he : ∀ r, a (2*r+2) ≤ a (2*r+1))
    (ho : ∀ r, D * a (2*r+1) ≤ 4*(2*r+1)*E*a (2*r)) :
    ∀ r, D^r * a (2*r) ≤ (4*E)^r * oddProd r := by
  intro r
  induction r with
  | zero => simpa [oddProd] using h0
  | succ r ih =>
    have hn : D * a (2*r+2) ≤ 4*(2*r+1)*E*a (2*r) :=
      Nat.le_trans (Nat.mul_le_mul_left D (he r)) (ho r)
    calc
      D^(r+1) * a (2*(r+1)) = D^r * (D*a (2*r+2)) := by
        rw [Nat.pow_succ]
        have h : 2*(r+1) = 2*r+2 := by omega
        rw [h, Nat.mul_assoc]
      _ ≤ D^r * (4*(2*r+1)*E*a (2*r)) := Nat.mul_le_mul_left _ hn
      _ = (4*E*(2*r+1)) * (D^r*a (2*r)) := by ac_rfl
      _ ≤ (4*E*(2*r+1)) * ((4*E)^r*oddProd r) := Nat.mul_le_mul_left _ ih
      _ = (4*E)^(r+1) * oddProd (r+1) := by
        simp only [Nat.pow_succ, oddProd]
        ac_rfl

-- The coefficient identity 2^r (2r-1)!! r! = (2r)!.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => fact n * (n+1)

theorem oddProd_factorial (r : Nat) : 2^r * oddProd r * fact r = fact (2*r) := by
  induction r with
  | zero => rfl
  | succ r ih =>
    have h : 2*(r+1) = (2*r+1)+1 := by omega
    rw [h]
    simp only [Nat.pow_succ, oddProd, fact]
    calc
      2^r * 2 * (oddProd r * (2*r+1)) * (fact r * (r+1)) =
          (2^r * oddProd r * fact r) * (2*r+1) * (2*(r+1)) := by ac_rfl
      _ = fact (2*r) * (2*r+1) * (2*r+1+1) := by rw [ih]; congr 1

#print axioms px_xor_map
#print axioms px_not_map
#print axioms cross_transpose
#print axioms odd_cross_opposite
#print axioms no_two_good_same_target
#print axioms recurrence_bound
#print axioms oddProd_factorial

end SkewRowSmallBall20
