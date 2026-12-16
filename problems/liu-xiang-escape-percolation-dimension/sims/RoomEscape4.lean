import Std

namespace RoomEscape4

-- A path inside the product room, then moving both coordinates toward the corner.
-- At least one coordinate of every point in the first piece is a depth-h leaf.
theorem cross_radial (remaining k d : Nat)
    (hnear : remaining <= d + 2*k) (hdepth : k <= d) :
    remaining + k <= 4*d := by omega

theorem cross_spine (remaining h t d : Nat)
    (hrem : remaining <= 4*h) (hdepth : h+t <= d) :
    remaining+h+t <= 5*d := by omega

theorem radial_spine (h k t d : Nat) (_hk : k <= h)
    (hd : d = 2*(h-k)+t) : h-k+t <= d := by omega

theorem room_upper_lipschitz (remaining k d : Nat)
    (hd : d <= remaining+2*k) : d <= 2*(remaining+k) := by omega

-- A long edge can be selected in a path by taking a maximum edge length.
def maxLen : List Nat -> Nat
  | [] => 0
  | x::xs => max x (maxLen xs)

theorem max_mem (xs : List Nat) (h : Not (xs = [])) : maxLen xs ∈ xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    cases xs with
    | nil => simp [maxLen]
    | cons y ys =>
      by_cases hxy : maxLen (y::ys) <= x
      · change max x (maxLen (y::ys)) ∈ x::y::ys
        rw [Nat.max_eq_left hxy]
        exact List.mem_cons_self
      · have hx : x <= maxLen (y::ys) := by omega
        change max x (maxLen (y::ys)) ∈ x::y::ys
        rw [Nat.max_eq_right hx]
        exact List.mem_cons_of_mem _ (ih (by simp))

theorem sum_le_length_max (xs : List Nat) :
    xs.sum <= xs.length * maxLen xs := by
  induction xs with
  | nil => simp [maxLen]
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons, maxLen, Nat.add_mul, Nat.one_mul]
    have hx : x <= max x (maxLen xs) := Nat.le_max_left _ _
    have ht : xs.sum <= xs.length * max x (maxLen xs) :=
      Nat.le_trans ih (Nat.mul_le_mul_left _ (Nat.le_max_right _ _))
    omega

theorem long_edge (xs : List Nat) (h : Not (xs = [])) (D : Nat)
    (hD : D <= xs.sum) : ∃ ell ∈ xs, D <= xs.length * ell :=
  ⟨maxLen xs, max_mem xs h, Nat.le_trans hD (sum_le_length_max xs)⟩

-- All fresh child indices M+1,...,M+b are ahead of the parent p.
theorem ray_child (p M b j : Nat) (hp : p <= M) (hb : M <= b)
    (hpos : 0 < j) (hj : j <= b) (hb1 : 0 < b) :
    p < M+j ∧ M+j > M ∧ 1+(M+j-p) <= 3*b := by omega

theorem ray_child_distinct (M i j : Nat) (h : Not (i = j)) : Not (M+i = M+j) := by omega

-- If the long edge is in position i of a k-edge path, the two tails use k-1 edges.
theorem split_path (i k : Nat) (hi : 1 <= i) (hik : i <= k) :
    (i-1)+(k-i)=k-1 := by omega

#print axioms cross_radial
#print axioms cross_spine
#print axioms radial_spine
#print axioms room_upper_lipschitz
#print axioms max_mem
#print axioms sum_le_length_max
#print axioms long_edge
#print axioms ray_child
#print axioms ray_child_distinct
#print axioms split_path
end RoomEscape4
