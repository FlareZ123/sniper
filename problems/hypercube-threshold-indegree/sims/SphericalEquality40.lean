import Std

/-! Core certificates for the free-block equality classification.
The real Gram/spectral argument and the finite digraph classification are
proved in the accompanying manuscript. All assertions here are kernel checked. -/
namespace SphericalEquality40

abbrev Mat (n : Nat) := Fin n → Fin n → Int

def delta {n : Nat} (i j : Fin n) : Int := if i = j then 1 else 0

def ls {n : Nat} (xs : List (Fin n)) (f : Fin n → Int) : Int := (xs.map f).sum

def dot {n : Nat} (f g : Fin n → Int) : Int :=
  ls (List.finRange n) (fun k => f k * g k)

private theorem ls_cons {n : Nat} (x : Fin n) (xs : List (Fin n)) (f : Fin n → Int) :
    ls (x :: xs) f = f x + ls xs f := rfl

private theorem delta_sum_list {n : Nat} (i : Fin n) (xs : List (Fin n))
    (f : Fin n → Int) (hn : xs.Nodup) :
    ls xs (fun k => delta i k * f k) = if i ∈ xs then f i else 0 := by
  induction xs with
  | nil => simp [ls]
  | cons k ks ih =>
    have hd := List.nodup_cons.mp hn
    rw [ls_cons, ih hd.2]
    by_cases h : i = k
    · subst k
      simp [delta, hd.1]
    · simp [delta, h, List.mem_cons]

private theorem delta_sum {n : Nat} (i : Fin n) (f : Fin n → Int) :
    ls (List.finRange n) (fun k => delta i k * f k) = f i := by
  rw [delta_sum_list i _ f (List.nodup_finRange n)]
  simp [List.mem_finRange]

private theorem delta_sum_right {n : Nat} (i : Fin n) (f : Fin n → Int) :
    ls (List.finRange n) (fun k => f k * delta i k) = f i := by
  have he : (fun k => f k * delta i k) = (fun k => delta i k * f k) := by
    funext k
    exact Int.mul_comm _ _
  rw [he, delta_sum]

private theorem expand_list {n : Nat} (xs : List (Fin n))
    (f g h k : Fin n → Int) :
    ls xs (fun t => (f t - g t) * (h t - k t)) =
      ls xs (fun t => f t * h t) - ls xs (fun t => f t * k t) -
      ls xs (fun t => g t * h t) + ls xs (fun t => g t * k t) := by
  induction xs with
  | nil => simp [ls]
  | cons x xs ih =>
    simp only [ls_cons, ih]
    have he : (f x - g x) * (h x - k x) =
        f x * h x - f x * k x - g x * h x + g x * k x := by grind
    rw [he]
    omega

theorem delta_symmetric {n : Nat} (i j : Fin n) : delta i j = delta j i := by
  simp [delta, eq_comm]

/-- Exact matrix-entry transformation: orthogonality of I-B is equivalent
    to the normally-regular directed common-neighbor equation. -/
theorem nrd_entry_iff {n : Nat} (B : Mat n) (i j : Fin n) :
    dot (fun k => delta i k - B i k) (fun k => delta j k - B j k) = 4 * delta i j ↔
    dot (B i) (B j) = 3 * delta i j + B i j + B j i := by
  unfold dot
  rw [expand_list, delta_sum, delta_sum, delta_sum_right, delta_symmetric j i]
  omega

def signed {n : Nat} (A : Mat n) (p : Fin n → Fin n) : Mat n :=
  fun i j => delta (p i) j - A i j

def rotateRows {n : Nat} (A : Mat n) (p : Fin n → Fin n) : Mat n :=
  fun i j => A (p i) j

/-- The transformation B=PA is valid for any size and involution P, not a
    certificate restricted to the small listed blocks. -/
theorem signed_to_nrd {n : Nat} (A : Mat n) (p : Fin n → Fin n)
    (hinv : ∀ i, p (p i) = i)
    (horth : ∀ i j, dot (signed A p i) (signed A p j) = 4 * delta i j) :
    ∀ i j, dot (rotateRows A p i) (rotateRows A p j) =
      3 * delta i j + rotateRows A p i j + rotateRows A p j i := by
  intro i j
  apply (nrd_entry_iff (rotateRows A p) i j).mp
  have hi : (fun k => delta i k - rotateRows A p i k) = signed A p (p i) := by
    funext k
    simp [signed, rotateRows, hinv]
  have hj : (fun k => delta j k - rotateRows A p j k) = signed A p (p j) := by
    funext k
    simp [signed, rotateRows, hinv]
  rw [hi, hj, horth]
  have he : p i = p j ↔ i = j := by
    constructor
    · intro h
      have := congrArg p h
      simpa [hinv] using this
    · intro h
      rw [h]
  simp [delta, he]

theorem reverse_arcs {n : Nat} (A : Mat n) (p : Fin n → Fin n)
    (hinv : ∀ i, p (p i) = i) (hs : ∀ i j, A i j = A j i) (i j : Fin n) :
    rotateRows A p (p i) (p j) = rotateRows A p j i := by
  simp [rotateRows, hinv, hs i (p j)]

theorem partner_nonadjacent {n : Nat} (A : Mat n) (p : Fin n → Fin n)
    (hinv : ∀ i, p (p i) = i) (hd : ∀ i, A i i = 0) (i : Fin n) :
    rotateRows A p i (p i) = 0 ∧ rotateRows A p (p i) i = 0 := by
  simp [rotateRows, hinv, hd]

/-- Every reflection of a cyclic quotient has a fixed class or exchanges
    neighboring classes: choose the floor of half its parameter. -/
theorem reflection_obstruction (m c : Nat) (hc : c < m) :
    ∃ j : Nat, j < m ∧ j ≤ c ∧ c-j < m ∧ (c-j = j ∨ c-j = j+1) := by
  refine ⟨c/2, ?_⟩
  omega

/-- The unique-nonneighbor involution of an asymmetric digraph with no
    common in/out neighbor for nonneighbors preserves every directed arc. -/
theorem unique_partner_preserves {V : Type} (E : V → V → Prop) (p : V → V)
    (hinv : ∀ x, p (p x) = x) (_hfix : ∀ x, p x ≠ x)
    (hloop : ∀ x, ¬ E x x) (hpn : ∀ x, ¬ E x (p x))
    (hcomplete : ∀ x y, x ≠ y → y ≠ p x → E x y ∨ E y x)
    (hnoIn : ∀ x w, ¬ (E w x ∧ E w (p x)))
    (_hnoOut : ∀ x w, ¬ (E x w ∧ E (p x) w))
    (i j : V) (hij : E i j) : E (p i) (p j) := by
  have hijne : i ≠ j := by intro h; subst j; exact hloop i hij
  have hjpi : j ≠ p i := by intro h; subst j; exact hpn i hij
  have hipj : i ≠ p j := by
    intro h
    have he := congrArg p h
    rw [hinv] at he
    exact hjpi he.symm
  have hpi_pj : p i ≠ p j := by
    intro h
    have he := congrArg p h
    simp only [hinv] at he
    exact hijne he
  have hji' : E (p j) i := by
    rcases hcomplete i (p j) hipj (Ne.symm hpi_pj) with h|h
    · exact False.elim (hnoIn j i ⟨hij,h⟩)
    · exact h
  have hthird : p j ≠ p (p i) := by
    rw [hinv]
    exact Ne.symm hipj
  rcases hcomplete (p i) (p j) hpi_pj hthird with h|h
  · exact h
  · exact False.elim (hnoIn i (p j) ⟨hji',h⟩)

/-- Explicit representatives of the three bounded NRD block types. -/
def k4 : Mat 4 := fun i j => if i = j then 0 else 1

def paley7 : Mat 7 := fun i j =>
  let d := (j.val + 7 - i.val) % 7
  if d = 1 ∨ d = 2 ∨ d = 4 then 1 else 0

/-- x=0, y=1, U=2..4, V=5..7. The two directed triangles have
    the same orientation; cross arcs go to the previous label. -/
def double3 : Mat 8 := fun i j =>
  let a := i.val
  let b := j.val
  if a = 0 then if 2 ≤ b ∧ b < 5 then 1 else 0
  else if a = 1 then if 5 ≤ b then 1 else 0
  else if a < 5 then
    if b = 1 ∨ b = 2 + ((a-2+1)%3) ∨ b = 5 + ((a-2+2)%3) then 1 else 0
  else
    if b = 0 ∨ b = 5 + ((a-5+1)%3) ∨ b = 2 + ((a-5+2)%3) then 1 else 0

def nrd {n : Nat} (B : Mat n) : Prop :=
  (∀ i j, B i j = 0 ∨ B i j = 1) ∧
  (∀ i, B i i = 0) ∧
  (∀ i j, dot (B i) (B j) = 3*delta i j+B i j+B j i) ∧
  (∀ i j, dot (fun k => B k i) (fun k => B k j) = 3*delta i j+B i j+B j i)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem k4_nrd : nrd k4 := by unfold nrd; decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem paley7_nrd : nrd paley7 := by unfold nrd; decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem double3_nrd : nrd double3 := by unfold nrd; decide

/-- K2 blow-up of a directed cycle. This formula is meaningful for every m. -/
def thickCycle (m : Nat) : Mat (2*m) := fun i j =>
  if (i.val / 2 = j.val / 2 ∧ i ≠ j) ∨
    (j.val / 2 = (i.val / 2 + 1) % m) then 1 else 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem thickCycle3_nrd : nrd (thickCycle 3) := by unfold nrd; decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem thickCycle4_nrd : nrd (thickCycle 4) := by unfold nrd; decide

/-- The attached six-cycle has three-dimensional residual Gram. -/
def attachedResidual : Mat 6 := fun i j =>
  let d := (j.val + 6 - i.val) % 6
  if d = 0 then 3 else if d = 3 then 1 else if d = 1 ∨ d = 5 then -2 else 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem attachedResidual_sq : ∀ i j : Fin 6,
    dot (attachedResidual i) (attachedResidual j) = 6 * attachedResidual i j := by decide

#print axioms delta_symmetric
#print axioms nrd_entry_iff
#print axioms signed_to_nrd
#print axioms reverse_arcs
#print axioms partner_nonadjacent
#print axioms reflection_obstruction
#print axioms unique_partner_preserves
#print axioms k4_nrd
#print axioms paley7_nrd
#print axioms double3_nrd
#print axioms thickCycle3_nrd
#print axioms thickCycle4_nrd
#print axioms attachedResidual_sq
end SphericalEquality40
