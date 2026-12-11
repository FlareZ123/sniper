/- Discrete interval-cover and scalar core of the common-lower-endpoint theorem.
   Lean 4.36.0-rc2; the real Frostman argument is in the manuscript. -/
import Lean
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace NarrowBandDimension92

def subsums : List Nat → List Nat
  | [] => [0]
  | g::gs => subsums gs ++ (subsums gs).map (g+·)

def fits (T : Nat) : List Nat → Prop
  | [] => True
  | g::gs => g ≤ T + gs.sum ∧ fits T gs

theorem discreteCover (T : Nat) (gs : List Nat) (h : fits T gs) :
    ∀ x ≤ T + gs.sum, ∃ p ∈ subsums gs, p ≤ x ∧ x ≤ p+T := by
  induction gs with
  | nil =>
    intro x hx
    exact ⟨0, by simp [subsums], by omega, by simpa using hx⟩
  | cons g gs ih =>
    obtain ⟨hg,hr⟩ := h
    intro x hx
    have hb : x ≤ T+g+gs.sum := by simpa [List.sum_cons, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hx
    by_cases hsmall : x ≤ T+gs.sum
    · obtain ⟨p,hp,hpx,hxp⟩ := ih hr x hsmall
      exact ⟨p, by simp only [subsums,List.mem_append]; exact Or.inl hp, hpx,hxp⟩
    · have hrest : x-g ≤ T+gs.sum := by omega
      obtain ⟨p,hp,hpx,hxp⟩ := ih hr (x-g) hrest
      refine ⟨g+p, ?_, by omega, by omega⟩
      simp only [subsums,List.mem_append,List.mem_map]
      exact Or.inr ⟨p,hp,rfl⟩

-- If the maximum of P_j+g_j exceeds S, the remaining tail is smaller
-- than the smallest selected generator. Otherwise the next generator fits
-- in the tail plus the smaller generators.
theorem chainArithmetic (S P g T rest : Nat) (h : S = P+T+rest) :
    (P+g ≤ S ↔ g ≤ T+rest) := by omega

-- Nearest-prefix error and spacing: use integer-scaled values, so no
-- division or rounding is hidden. |p_i-x_i| <= 2u and x2-x1 >= 6u.
theorem packing (p1 p2 x1 x2 u : Int)
    (h1 : p1 ≤ x1+2*u) (h2 : x2-2*u ≤ p2) (hs : x1+6*u ≤ x2) :
    p1+2*u ≤ p2 := by omega

-- Sum of generator errors <= 6 delta, nominal cover <= 2 delta,
-- and delta <= h/16 give total error <= 3h/2.
theorem errorBudget (err h delta : Int) (hd : 16*delta≤h)
    (he : err≤h+8*delta) : 2*err≤3*h := by omega

-- If P_j+g_j>S, then S-P_j<g_j. A list of j selected generators,
-- each >=g_j, has consecutive nested-prefix gaps at least the tail.
theorem separatedChain (S P g tail next : Nat)
    (he : S=P+tail) (h : S<P+g) (hg : g≤next) : tail<next := by omega

-- (k+1)^N targets at step 6u fit in [0,S] when 6u*(k+1)^N<=S.
theorem targetFits (K N : Nat) (u S : Nat)
    (h : 6*u*(K+1)^N≤S) : 6*u*((K+1)^N-1)≤S := by
  have hle : (K+1)^N-1≤(K+1)^N := Nat.sub_le _ _
  exact Nat.le_trans (Nat.mul_le_mul_left _ hle) h

#print axioms discreteCover
#print axioms chainArithmetic
#print axioms packing
#print axioms errorBudget
#print axioms separatedChain
#print axioms targetFits
end NarrowBandDimension92
