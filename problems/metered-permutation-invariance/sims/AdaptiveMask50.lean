import Std

namespace AdaptiveMask50

def retained (b u k c : Nat) : Nat := max (min k b) (min b (u+c))

-- A high insertion increases b but not the number u of occupied low sites.
theorem high_insert (b u k c h : Nat) (_hu : u ≤ b) (hh : h ≤ b) :
    retained (b+1) u k c ≤ retained b u k c + 1 ∧
    (retained b u k c < retained (b+1) u k c → h < retained (b+1) u k c) := by
  unfold retained
  omega

-- A low insertion also increases u and has spatial rank at most u.
theorem low_insert (b u k c h : Nat) (hu : u ≤ b) (hh : h ≤ u) :
    retained (b+1) (u+1) k c ≤ retained b u k c + 1 ∧
    (retained b u k c < retained (b+1) (u+1) k c → h < retained (b+1) (u+1) k c) := by
  unfold retained
  omega

-- Every old label required by the new prefix has known rank before insertion.
theorem old_rank_known (old new h j : Nat)
    (bound : new ≤ old+1) (grow : old < new → h < new)
    (hj : j < new) (ne : j ≠ h) :
    (if j < h then j else j-1) < old := by
  split <;> omega

def endpointMin (G h : Nat) (s : Int) : Int :=
  if h = G then (h : Int) * s else min 0 ((h : Int) * s)

-- If the tail is saturated its leading occupied run is forced; otherwise
-- the minimum over feasible leading-run lengths is at 0 or h.
theorem endpoint_lower (G h x : Nat) (_hh : h ≤ G) (hx : x ≤ h)
    (sat : h = G → x = h) (s : Int) :
    endpointMin G h s ≤ (x : Int)*s := by
  unfold endpointMin
  split
  · rename_i heq
    rw [sat heq]
    exact Int.le_refl _
  · by_cases hs : 0 ≤ s
    · have h0 : (0 : Int) ≤ (x : Int)*s := Int.mul_nonneg (by omega) hs
      omega
    · have h1 : (h : Int)*s ≤ (x : Int)*s := Int.mul_le_mul_of_nonpos_right (by omega) (by omega)
      omega

theorem endpoint_attained (G h : Nat) (_hh : h ≤ G) (s : Int) :
    ∃ x : Nat, x ≤ h ∧ (h = G → x = h) ∧ endpointMin G h s = (x : Int)*s := by
  by_cases he : h = G
  · exact ⟨h, Nat.le_refl _, fun _ => rfl, by simp [endpointMin,he]⟩
  · by_cases hs : 0 ≤ (h : Int)*s
    · exact ⟨0, Nat.zero_le _, fun e => False.elim (he e), by simp [endpointMin,he]; omega⟩
    · exact ⟨h, Nat.le_refl _, fun _ => rfl, by simp [endpointMin,he]; omega⟩

#print axioms high_insert
#print axioms low_insert
#print axioms old_rank_known
#print axioms endpoint_lower
#print axioms endpoint_attained
end AdaptiveMask50
