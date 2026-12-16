import Lean

/-!
Corrected root-degree parity for Agent 92's two-root construction.
The individual congruences l_u = B_u and l_v = B_v are not generally true;
the common floor(n/2) offset cancels only in the sum.
-/
namespace PaletteTightPair92RootParity47

def B (d : Nat) : Nat := (d / 2) % 2

def pairTarget (bu bv : Nat) : Int := (2 : Int) * (1 - (bu : Int) - (bv : Int))

def rootWeight (d s : Int) : Int := 2 * d + s

theorem root_loop_parity (n lu lv : Nat) (hn : n % 2 = 1) :
    (B (n + 2 * lu) + B (n + 2 * lv)) % 2 = (lu + lv) % 2 := by
  unfold B
  omega

theorem individual_congruence_counterexample :
    B (3 + 2 * 0) % 2 ≠ (0 : Nat) % 2 := by decide

theorem pairTarget_mod4 (bu bv : Nat) (hbu : bu ≤ 1) (hbv : bv ≤ 1) :
    pairTarget bu bv % 4 = (if bu = bv then 2 else 0) := by
  by_cases h : bu = bv <;> simp [pairTarget, h] <;> omega

theorem genuine_edge_difference_is_four (n lu lv bu bv : Nat)
    (D Cu Cv : Int)
    (hrootParity : (lu + lv) % 2 = (bu + bv) % 2)
    (hpair : (D + Cu - Cv) % 4 = pairTarget bu bv % 4)
    (hbu : bu ≤ 1) (hbv : bv ≤ 1) :
    (rootWeight (n + 2 * lu) (D + 2 * Cu) -
      rootWeight (n + 2 * lv) (-D + 2 * Cv)) % 8 = 4 := by
  have ht := pairTarget_mod4 bu bv hbu hbv
  unfold rootWeight pairTarget at *
  rw [ht] at hpair
  omega

theorem genuine_edge_difference_from_degree_bits (n lu lv : Nat)
    (D Cu Cv : Int) (hn : n % 2 = 1)
    (hpair : (D + Cu - Cv) % 4 =
      pairTarget (B (n + 2 * lu)) (B (n + 2 * lv)) % 4) :
    (rootWeight (n + 2 * lu) (D + 2 * Cu) -
      rootWeight (n + 2 * lv) (-D + 2 * Cv)) % 8 = 4 := by
  have hroot := (root_loop_parity n lu lv hn).symm
  have hbu : B (n + 2 * lu) ≤ 1 := by unfold B; omega
  have hbv : B (n + 2 * lv) ≤ 1 := by unfold B; omega
  exact genuine_edge_difference_is_four n lu lv
    (B (n + 2 * lu)) (B (n + 2 * lv)) D Cu Cv hroot hpair hbu hbv

end PaletteTightPair92RootParity47
