import Std

namespace AnchorSaturation143

def extra (a b u : Nat) : Nat := min (1+a) (u+b) - min 1 u

theorem overlap_split (a b u : Nat) :
    min (1+a) (u+b) = min 1 u + extra a b u := by
  unfold extra
  omega

theorem own_extra (k q L : Nat) : extra k q (L+1) = min k (L+q) := by
  unfold extra
  omega

theorem other_extra_positive (a b u : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hu : u ≤ 1) : 1 ≤ extra a b u := by
  unfold extra
  omega

theorem sum_ge_one {α : Type} (f : α → Nat) (xs : List α) (x : α)
    (hx : x ∈ xs) : f x ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [List.map_cons, List.sum_cons]
    rcases hx with rfl | hy
    · omega
    · have h := ih hy
      omega

theorem sum_ge_two {α : Type} (f : α → Nat) (xs : List α) (x y : α)
    (hxy : x ≠ y) (hx : x ∈ xs) (hy : y ∈ xs) :
    f x + f y ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp at hx
  | cons z zs ih =>
    simp only [List.mem_cons] at hx hy
    simp only [List.map_cons, List.sum_cons]
    rcases hx with rfl | hx'
    · rcases hy with he | hy'
      · exact False.elim (hxy he.symm)
      · have hh := sum_ge_one f zs y hy'
        omega
    · rcases hy with rfl | hy'
      · have hh := sum_ge_one f zs x hx'
        omega
      · have hh := ih hx' hy'
        omega

-- Degree at the anchor is forced small when a default has a large own degree.
theorem anchor_degree_bound (k q L : Nat) (h : min k (L+q) ≤ L+1)
    (hk : L+1 < k) : q ≤ 1 := by omega

-- For arbitrary finite colour list, one exact symmetric AA cell contributes at
-- least one unit of excess in its colour. If the own colour already exhausts
-- the pair budget, the symmetric cell is forced to have that colour.
theorem forced_cell {α : Type} (xs : List α) (a b u : α → Nat) (z edge : α)
    (L : Nat) (hz : z ∈ xs) (he : edge ∈ xs)
    (hu : u z = L+1) (hu' : ∀ c, c ≠ z → u c ≤ 1)
    (ha : 1 ≤ a edge) (hb : 1 ≤ b edge)
    (hs : min (a z) (L+b z) = L+1)
    (budget : (xs.map (fun c => extra (a c) (b c) (u c))).sum ≤ L+1) :
    edge = z := by
  by_cases hn : edge = z
  · exact hn
  · exfalso
    have hzv : extra (a z) (b z) (u z) = L+1 := by
      rw [hu, own_extra, hs]
    have hev := other_extra_positive (a edge) (b edge) (u edge) ha hb (hu' edge hn)
    have hsum := sum_ge_two (fun c => extra (a c) (b c) (u c)) xs z edge
      (Ne.symm hn) hz he
    omega

#print axioms overlap_split
#print axioms own_extra
#print axioms other_extra_positive
#print axioms sum_ge_one
#print axioms sum_ge_two
#print axioms anchor_degree_bound
#print axioms forced_cell
end AnchorSaturation143
