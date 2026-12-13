import CycleMinimum91

namespace PathMinimum91
open CycleMinimum91

/-- The deletion step may have different guess budget s and fiber size k
at each vertex, as needed for heterogeneous path or cycle strategies. -/
theorem weighted_normalized_excess {A : Type} (rank : A → Nat)
    (sub : A → A → Prop) (I D : A → Int) (hpos : ∀ a, 0 < I a)
    (hparent : ∀ a u, sub a u → a ≠ u →
      ∃ (v t : A) (k s : Int), sub a v ∧ sub t v ∧ rank v < rank u ∧
        0 < k ∧ 0 <= s ∧ k * I u = k * I v - s * I t ∧
        k * D v - s * D t <= k * D u) :
    ∀ a u, sub a u → D a * I u <= D u * I a := by
  have h : ∀ n : Nat, ∀ u, rank u = n → ∀ a, sub a u →
      D a * I u <= D u * I a := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro u hu a hau
      by_cases he : a = u
      · subst a; exact Int.le_refl _
      · obtain ⟨v,t,k,s,hav,htv,hr,hk,hs,hi,hd⟩ := hparent a u hau he
        have hv : rank v < n := by omega
        have hav' := ih (rank v) hv v rfl a hav
        have htv' := ih (rank v) hv v rfl t htv
        have hvu := normalized_step hk hs (hpos v) hi hd htv'
        exact normalized_trans (hpos v) hav' hvu (Int.le_of_lt (hpos a)) (Int.le_of_lt (hpos u))
  exact fun a u ha => h (rank u) u rfl a ha

/-- Integer-scaled pathPrefix independent polynomial for a uniform-budget path.
The first vertex is an endpoint, later vertices are treated as interior. -/
def pathPrefix (q s : Nat) : Nat → Int
  | 0 => 1
  | 1 => (q : Int)-1-s
  | n+2 => ((q : Int)-1) * pathPrefix q s (n+1) - (s*q : Nat) * pathPrefix q s n

def pathMinimum (q s : Nat) : Nat → Int
  | 0 => 1
  | 1 => (q : Int)-s
  | n+2 => (q : Int) * (pathPrefix q s (n+1) - s * pathPrefix q s n)

/-- At eight colors, five-rim fans violate the unrestricted path count. -/
theorem fan5_arithmetic : pathMinimum 7 1 5 = 2478 ∧
    pathMinimum 7 1 5 > (7 : Int)^4 := by decide

/-- At nine colors, six-rim fans violate the unrestricted path count. -/
theorem fan6_arithmetic : pathMinimum 8 1 6 = 38624 ∧
    pathMinimum 8 1 6 > (8 : Int)^5 := by decide

end PathMinimum91
#print axioms PathMinimum91.weighted_normalized_excess
#print axioms PathMinimum91.fan5_arithmetic
#print axioms PathMinimum91.fan6_arithmetic
