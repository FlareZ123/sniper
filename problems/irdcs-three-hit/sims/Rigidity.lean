import Lean

namespace ThreeHit

def phi (u L : Int) : Int := u * (u - L)

theorem quadratic_second_difference (u L delta : Int) :
    phi u L - 2 * phi (u + delta) L + phi (u + 2 * delta) L = 2 * delta * delta := by
  unfold phi
  grind

theorem stratification (n a d k j : Int)
    (ha : 0 < a) (had : a ≤ d) (_hk : 1 ≤ k)
    (hj0 : 0 ≤ j) (hjk : j < k)
    (hlast : a+(k-1)*d ≤ n) (hnext : n < a+k*d) :
    j*n < k*(a+j*d) ∧ k*(a+j*d) ≤ (j+1)*n := by
  constructor
  · have h1 : j * n ≤ j * (a+k*d-1) := Int.mul_le_mul_of_nonneg_left (by omega) hj0
    have h2 : (k-j)*a > 0 := Int.mul_pos (by omega) ha
    grind
  · have h1 : (j+1)*(a+(k-1)*d) ≤ (j+1)*n := Int.mul_le_mul_of_nonneg_left hlast (by omega)
    have h2 : 0 ≤ (k-j-1)*(d-a) := Int.mul_nonneg (by omega) (by omega)
    grind

end ThreeHit

namespace ThreeHit

structure Row where
  a : Int
  d : Int
  ell : Nat

-- A row of p*ell hits, represented in p contiguous groups of ell hits.
def point (r : Row) (b j : Nat) : Int :=
  r.a + (b*r.ell+j : Nat) * r.d

def block (r : Row) (b : Nat) : List Int := (List.range r.ell).map (point r b)

def points (r : Row) (p : Nat) : List Int := (List.range p).flatMap (block r)

def fullRow (p L : Nat) (r : Row) : Prop :=
  0 < r.ell ∧ 0 < r.a ∧ r.a ≤ r.d ∧
  r.a + ((p*r.ell : Nat) - 1 : Int)*r.d ≤ (p*L : Nat) ∧
  (p*L : Nat) < r.a + (p*r.ell : Nat)*r.d

theorem block_bounds (p L : Nat) (r : Row) (hp : 0 < p)
    (hr : fullRow p L r) (b j : Nat) (hb : b < p) (hj : j < r.ell) :
    (b*L : Nat) < point r b j ∧ point r b j ≤ ((b+1)*L : Nat) := by
  obtain ⟨he,ha,had,hlast,hnext⟩ := hr
  have hidx : b*r.ell+j < p*r.ell := by
    have h := Nat.mul_le_mul_right r.ell (show b+1 ≤ p by omega)
    grind
  have h := stratification ((p*L : Nat):Int) r.a r.d ((p*r.ell : Nat):Int)
    ((b*r.ell+j : Nat):Int) ha had (by omega) (by omega) (by omega) (by omega) (by omega)
  simp only [Int.natCast_mul, Int.natCast_add] at h ⊢
  unfold point
  simp only [Int.natCast_mul, Int.natCast_add]
  have hp' : (0:Int) < p := by omega
  have he' : (0:Int) < r.ell := by omega
  have hl : (b*r.ell+j : Int) * L < r.ell * (r.a + (b*r.ell+j : Int)*r.d) := by
    apply Int.lt_of_mul_lt_mul_left (a := (p:Int)) _ (by omega)
    grind
  have hu : r.ell * (r.a + (b*r.ell+j : Int)*r.d) ≤ (b*r.ell+j+1 : Int)*L := by
    apply Int.le_of_mul_le_mul_left (a := (p:Int)) _ hp'
    grind
  have hL : (0:Int) ≤ L := by omega
  have hlow : (0:Int) ≤ (j:Int)*L := Int.mul_nonneg (by omega) hL
  have hhigh : (j:Int)*L+L ≤ r.ell*L := by
    have h := Int.mul_le_mul_of_nonneg_right (a := (j:Int)+1) (b := (r.ell:Int)) (c := (L:Int)) (by omega) hL
    grind
  constructor
  · apply Int.lt_of_mul_lt_mul_left (a := (r.ell:Int)) _ (by omega)
    grind
  · apply Int.le_of_mul_le_mul_left (a := (r.ell:Int)) _ he'
    grind

end ThreeHit

namespace ThreeHit

def weight (L x : Int) : Int :=
  if x ≤ L then phi x L
  else if x ≤ 2*L then -2*phi (x-L) L
  else if x ≤ 3*L then phi (x-2*L) L
  else 0

def blockWeight (L : Int) (r : Row) (b : Nat) : Int :=
  ((block r b).map (weight L)).sum

def delta (L : Int) (r : Row) : Int := r.ell*r.d-L

private theorem weight0 (p L : Nat) (r : Row) (hp : 3 ≤ p) (hr : fullRow p L r) (j : Nat) (hj : j < r.ell) :
  weight L (point r 0 j) = phi (point r 0 j) L := by
  have h := (block_bounds p L r (by omega) hr 0 j (by omega) hj).2
  simp [weight, show point r 0 j ≤ L by simpa using h]

private theorem weight1 (p L : Nat) (r : Row) (hp : 3 ≤ p) (hr : fullRow p L r) (j : Nat) (hj : j < r.ell) :
  weight L (point r 1 j) = -2 * phi (point r 0 j + delta L r) L := by
  have h := block_bounds p L r (by omega) hr 1 j (by omega) hj
  simp only [Int.natCast_mul, Int.natCast_add] at h
  have h1 : (L:Int) < point r 1 j := by simpa using h.1
  have h2 : point r 1 j ≤ 2*(L:Int) := by simpa using h.2
  have heq : point r 1 j - L = point r 0 j + delta L r := by
    simp [point, delta, Int.natCast_add]
    grind
  simp [weight, show ¬point r 1 j ≤ L by omega, h2, heq]

private theorem weight2 (p L : Nat) (r : Row) (hp : 3 ≤ p) (hr : fullRow p L r) (j : Nat) (hj : j < r.ell) :
  weight L (point r 2 j) = phi (point r 0 j + 2 * delta L r) L := by
  have h := block_bounds p L r (by omega) hr 2 j (by omega) hj
  simp only [Int.natCast_mul, Int.natCast_add] at h
  have h1 : 2*(L:Int) < point r 2 j := by simpa using h.1
  have h2 : point r 2 j ≤ 3*(L:Int) := by simpa using h.2
  have heq : point r 2 j - 2*L = point r 0 j + 2*delta L r := by
    simp [point, delta, Int.natCast_add]
    grind
  simp [weight, show ¬point r 2 j ≤ L by omega, show ¬point r 2 j ≤ 2*L by omega, h2, heq]

private theorem weight_later (p L : Nat) (r : Row) (hr : fullRow p L r) (b j : Nat)
    (hb0 : 3 ≤ b) (hb : b < p) (hj : j < r.ell) : weight L (point r b j) = 0 := by
  have h := (block_bounds p L r (by omega) hr b j hb hj).1
  have h3 : 3*(L:Int) ≤ (b*L : Nat) := by
    simp only [Int.natCast_mul]
    apply Int.mul_le_mul_of_nonneg_right <;> omega
  simp [weight, show ¬point r b j ≤ L by omega, show ¬point r b j ≤ 2*L by omega, show ¬point r b j ≤ 3*L by omega]

private theorem sum_three_maps {α : Type} (xs : List α) (f g h : α → Int) :
  (xs.map f).sum + (xs.map g).sum + (xs.map h).sum = (xs.map fun x => f x + g x + h x).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons]; omega

private theorem sum_const_map {α : Type} (xs : List α) (c : Int) :
  (xs.map fun _ => c).sum = (xs.length : Int)*c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add]; grind

private theorem sum_flatMap_int {α : Type} (xs : List α) (f : α → List Int) :
  (xs.flatMap f).sum = (xs.map fun x => (f x).sum).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.sum_append, ih]

private theorem three_blocks (p L : Nat) (r : Row) (hp : 3 ≤ p) (hr : fullRow p L r) :
    blockWeight L r 0 + blockWeight L r 1 + blockWeight L r 2 = 2 * (r.ell:Int) * (delta L r)^2 := by
  unfold blockWeight block
  simp only [List.map_map]
  rw [sum_three_maps]
  have heq : ((List.range r.ell).map fun x =>
    (weight L ∘ point r 0) x + (weight L ∘ point r 1) x + (weight L ∘ point r 2) x) =
    ((List.range r.ell).map fun _ => 2 * delta L r * delta L r) := by
    apply List.map_congr_left
    intro j hj
    have hj' := List.mem_range.mp hj
    simp only [Function.comp_apply]
    rw [weight0 p L r hp hr j hj', weight1 p L r hp hr j hj', weight2 p L r hp hr j hj']
    have he := quadratic_second_difference (point r 0 j) L (delta L r)
    omega
  rw [heq, sum_const_map, List.length_range]
  grind

end ThreeHit

namespace ThreeHit

private theorem sum_zero_map {α : Type} (xs : List α) (f : α → Int) (h : ∀ x ∈ xs, f x = 0) :
  (xs.map f).sum = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [hx, ht]

theorem row_contribution (p L : Nat) (r : Row) (hp : 3 ≤ p) (hr : fullRow p L r) :
    ((points r p).map (weight L)).sum = 2 * (r.ell:Int) * (delta L r)^2 := by
  unfold points
  rw [List.map_flatMap, sum_flatMap_int]
  change ((List.range p).map (blockWeight L r)).sum = _
  have split : List.range p = [0,1,2] ++ List.range' 3 (p-3) := by
    have h := List.range'_append (s:=0) (m:=3) (n:=p-3) (step:=1)
    simp only [Nat.one_mul, Nat.zero_add] at h
    have hp' : 3+(p-3)=p := by omega
    rw [hp'] at h
    rw [List.range_eq_range']
    exact h.symm
  rw [split, List.map_append, List.sum_append]
  have ht : ((List.range' 3 (p-3)).map (blockWeight L r)).sum = 0 := by
    apply sum_zero_map
    intro b hb
    obtain ⟨i,hi,he⟩ := List.mem_range'.mp hb
    unfold blockWeight block
    rw [List.map_map]
    apply sum_zero_map
    intro j hj
    exact weight_later p L r hr b j (by omega) (by omega) (List.mem_range.mp hj)
  rw [ht, Int.add_zero]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero]
  have h := three_blocks p L r hp hr
  omega

private theorem perm_sum_int {a b : List Int} (h : a.Perm b) : a.sum = b.sum := by
  induction h with
  | nil => rfl
  | cons x p ih => simp [ih]
  | swap x y xs => simp only [List.sum_cons]; omega
  | trans p q hp hq => omega

-- The block enumeration really is the complete consecutive range.
private theorem block_indices (p l : Nat) :
    (List.range p).flatMap (fun b => (List.range l).map (fun j => b*l+j)) = List.range (p*l) := by
  induction p with
  | zero => simp
  | succ p ih =>
    rw [List.range_succ, List.flatMap_append, ih]
    simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil]
    rw [← List.range'_eq_map_range]
    rw [List.range_eq_range']
    have h := List.range'_append (s:=0) (m:=p*l) (n:=l) (step:=1)
    simp only [Nat.one_mul, Nat.zero_add] at h
    rw [h, Nat.succ_mul, ← List.range_eq_range']

-- Equivalence with the usual increasing progression enumeration.
theorem points_eq (r : Row) (p : Nat) :
    points r p = (List.range (p*r.ell)).map (fun (j : Nat) => r.a+(j: Int)*r.d) := by
  unfold points block
  rw [← block_indices p r.ell, List.map_flatMap]
  simp only [List.map_map]
  rfl

def standardRow (L : Nat) : Row := ⟨1,1,L⟩

private theorem standard_full (p L : Nat) (hL : 0 < L) : fullRow p L (standardRow L) := by
  unfold fullRow standardRow
  simp [hL]; omega

private theorem delta_square_nonneg (L : Nat) (r : Row) : 0 ≤ (delta L r)^2 := by
  by_cases h : 0 ≤ delta L r
  · exact Int.pow_nonneg h
  · have hh : 0 ≤ (-delta L r)^2 := Int.pow_nonneg (by omega)
    grind

private theorem row_value_nonneg (L : Nat) (r : Row) : 0 ≤ 2*(r.ell:Int)*(delta L r)^2 :=
  Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (delta_square_nonneg L r)

private theorem sum_nonneg_map {α : Type} (xs : List α) (f : α → Int) (h : ∀ x ∈ xs, 0 ≤ f x) :
    0 ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons]
    omega

private theorem zero_sum_nonneg_map {α : Type} (xs : List α) (f : α → Int)
    (h : ∀ x ∈ xs, 0 ≤ f x) (hz : (xs.map f).sum = 0) : ∀ x ∈ xs, f x = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := sum_nonneg_map xs f (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons] at hz
    have hx' : f x = 0 := by omega
    have ht' : (xs.map f).sum = 0 := by omega
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hx'
    · exact ih (fun y hy => h y (by simp [hy])) ht' y hy

/-- Finite-interval rigidity: a full residue-class partition with every hit count a
multiple of p≥3 satisfies ell*d=L for each row, and hence k*d=n. The permutation
hypothesis encodes exact coverage including multiplicities. -/
theorem rigidity (p L : Nat) (rows : List Row) (hp : 3 ≤ p) (hL : 0 < L)
    (hrows : ∀ r ∈ rows, fullRow p L r)
    (cover : (rows.flatMap (fun r => points r p)).Perm
      ((List.range (p*L)).map (fun (j : Nat) => (j:Int)+1))) :
    ∀ r ∈ rows, (r.ell:Int)*r.d = (L:Int) := by
  have hstd : ((points (standardRow L) p).map (weight L)).sum = 0 := by
    rw [row_contribution p L (standardRow L) hp (standard_full p L hL)]
    simp [delta, standardRow]
  have hstd' : points (standardRow L) p = ((List.range (p*L)).map (fun (j : Nat) => (j:Int)+1)) := by
    rw [points_eq]
    simp [standardRow, Int.add_comm]
  rw [← hstd'] at cover
  have hsum := perm_sum_int (cover.map (weight L))
  rw [hstd, List.map_flatMap, sum_flatMap_int] at hsum
  have heq : (rows.map (fun r => ((points r p).map (weight L)).sum)) =
      (rows.map fun r => 2*(r.ell:Int)*(delta L r)^2) := by
    apply List.map_congr_left
    intro r hr
    exact row_contribution p L r hp (hrows r hr)
  rw [heq] at hsum
  have hv := zero_sum_nonneg_map rows (fun r => 2*(r.ell:Int)*(delta L r)^2)
    (fun r _ => row_value_nonneg L r) hsum
  intro r hr
  have h := hv r hr
  have he := (hrows r hr).1
  have hpos : 0 < 2*(r.ell:Int) := by omega
  have hd : (delta L r)^2 = 0 := by
    rcases Int.mul_eq_zero.mp h with h | h
    · omega
    · exact h
  have hmul : delta L r * delta L r = 0 := by
    simpa [Int.pow_succ] using hd
  have hz : delta L r = 0 := by
    rcases Int.mul_eq_zero.mp hmul with h | h <;> exact h
  unfold delta at hz
  omega

#print axioms rigidity

end ThreeHit
