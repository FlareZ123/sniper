import Std

set_option warningAsError true

namespace ForcedRectangle32

-- A chosen set has u members, b of them in the missing-column subset of size d,
-- and c in its complement. The two bounds survive forgetting the actual labels.
theorem group_count_interval (n u d b c : Nat)
    (hu : u = b + c) (hb : b <= d) (hc : c <= n - d) :
    u - d <= c ∧ c <= min u (n - d) := by
  omega

-- Summing exact or relaxed endpoints across disjoint groups is valid.
theorem add_intervals (l₁ x₁ u₁ l₂ x₂ u₂ : Int)
    (a : l₁ <= x₁) (b : x₁ <= u₁)
    (c : l₂ <= x₂) (d : x₂ <= u₂) :
    l₁ + l₂ <= x₁ + x₂ ∧ x₁ + x₂ <= u₁ + u₂ := by
  omega

-- Cap clipping does not remove a feasible common-neighborhood count.
theorem clip_interval (l x u cap : Int)
    (hl : l <= x) (hu : x <= u) (hc : x <= cap) :
    l <= x ∧ x <= min u cap := by
  omega

-- The summation inequality used for an independently bounded list of terms.
theorem sum_bound (xs : List Int) (M : Int)
    (h : ∀ x ∈ xs, x <= M) : xs.sum <= (xs.length : Int) * M := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a <= M := h a (by simp)
    have ht : ∀ x ∈ xs, x <= M := by
      intro x hx
      exact h x (by simp [hx])
    have hs := ih ht
    simp only [List.sum_cons, List.length_cons, Int.natCast_add, Int.natCast_one, Int.add_mul, Int.one_mul]
    omega

-- Exact scalar coupling of a residue contribution and service weight per mark.
def residueSum (xs : List (Int × Int)) : Int := (xs.map Prod.fst).sum
def serviceSum (xs : List (Int × Int)) : Int := (xs.map Prod.snd).sum

theorem sum_pair_add (xs : List (Int × Int)) :
    (xs.map (fun p => p.1 + p.2)).sum = residueSum xs + serviceSum xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp [residueSum, serviceSum] at ih ⊢
    omega

theorem coupled_service_bound (xs : List (Int × Int)) (target demand M : Int)
    (hres : residueSum xs = target)
    (hservice : demand <= serviceSum xs)
    (hpoint : ∀ p ∈ xs, p.1 + p.2 <= M) :
    target + demand <= (xs.length : Int) * M := by
  have hmap : ∀ x ∈ xs.map (fun p => p.1 + p.2), x <= M := by
    intro x hx
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
    exact hpoint p hp
  have h := sum_bound (xs.map (fun p => p.1 + p.2)) M hmap
  rw [sum_pair_add, List.length_map, hres] at h
  omega

-- Mark profile separation: group terms by clique size; the groups may have different maxima.
theorem profile_bound (groups : List (List Int × Int))
    (h : ∀ g ∈ groups, ∀ x ∈ g.1, x <= g.2) :
    (groups.map (fun g => g.1.sum)).sum <=
      (groups.map (fun g => (g.1.length : Int) * g.2)).sum := by
  induction groups with
  | nil => simp
  | cons a groups ih =>
    have ha : a.1.sum <= (a.1.length : Int) * a.2 := sum_bound a.1 a.2 (h a (by simp))
    have ht : ∀ g ∈ groups, ∀ x ∈ g.1, x <= g.2 := by
      intro g hg x hx
      exact h g (by simp [hg]) x hx
    have hb := ih ht
    simp only [List.map_cons, List.sum_cons]
    omega

#print axioms group_count_interval
#print axioms add_intervals
#print axioms clip_interval
#print axioms sum_bound
#print axioms sum_pair_add
#print axioms coupled_service_bound
#print axioms profile_bound

end ForcedRectangle32
