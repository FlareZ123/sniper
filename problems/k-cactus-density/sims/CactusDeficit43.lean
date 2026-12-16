import CactusMinor43
namespace CactusMinor43

def triangle : Nat → Nat
  | 0 => 0
  | n+1 => triangle n + n

theorem edges_le_triangle (a : Adj) (vs : List Nat) : edges a vs ≤ triangle vs.length := by
  induction vs with
  | nil => simp [edges, triangle]
  | cons u us ih =>
    have h := List.length_filter_le (p := a u) (l := us)
    simp only [edges, neighbors, List.length_cons, triangle]
    omega

theorem triangle_twice (n : Nat) : 2*triangle n = n*(n-1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ n =>
      rw [triangle, Nat.mul_add, ih]
      change (n+1)*n + 2*(n+1) = ((n+1)+1)*(n+1)
      calc
        (n+1)*n + 2*(n+1) = ((n+1)*n + (n+1)) + (n+1) := by omega
        _ = (n+1)*(n+1)+(n+1) := by rw [Nat.mul_add, Nat.mul_one]
        _ = ((n+1)+1)*(n+1) := (Nat.succ_mul (n+1) (n+1)).symm

-- Stop the low-codegree contraction induction at d rather than at one.
-- In ordinary notation this is m <= dn - d(d+1)/2, for n >= d.
theorem density_deficit (a : Adj) (vs : List Nat) (k d : Nat)
    (hn : vs.Nodup) (hir : ∀ x, a x x = false) (hsym : ∀ x y, a x y = a y x)
    (hk : KCactus a vs k) (hP : k+1 < P d) (hd : d ≤ vs.length) :
    edges a vs ≤ triangle d + d*(vs.length-d) := by
  by_cases he : edges a vs = 0
  · omega
  by_cases hlen : vs.length = d
  · simpa [hlen] using edges_le_triangle a vs
  · rcases low_common_edge a vs k d hn hir hsym hk hP (by omega) with
      ⟨u, hu, v, hv, huv, hc⟩
    have hsize := List.length_erase_of_mem hv
    have hnew := density_deficit (contractAdj a u v) (vs.erase v) k d
      (hn.erase v) (contract_irrefl a u v) (contract_symm a u v hsym)
      (contraction_closed k a vs u v hn hir hsym hu hv huv hk) hP (by omega)
    have hcnt := contract_count a vs u v hn hu hv huv hir hsym
    have hmul : d*(vs.length-d) = d*((vs.erase v).length-d)+d := by
      have h' : vs.length-d = ((vs.erase v).length-d)+1 := by omega
      rw [h', Nat.mul_add, Nat.mul_one]
    omega
termination_by vs.length
decreasing_by simp [List.length_erase_of_mem hv]; omega

end CactusMinor43
#print axioms CactusMinor43.edges_le_triangle
#print axioms CactusMinor43.triangle_twice
#print axioms CactusMinor43.density_deficit
