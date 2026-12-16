import Std

/-!
Exact combinatorial and arithmetic parts of Agent147's detour gap proof.
All path lengths p,c,L count EDGES; exterior runs count VERTICES.
The graph-to-run bridge, Nikoghosyan's circumference theorem, endpoint rotations,
and the final connectivity contradiction are analytic in the manuscript.
No graph theorem is asserted by replacing those obligations with axioms.
-/
namespace DetourGap147

def total : List Nat → Nat
  | [] => 0
  | a :: xs => a + total xs

theorem total_le_length_mul (xs : List Nat) (b : Nat)
    (h : ∀ a ∈ xs, a ≤ b) : total xs ≤ xs.length * b := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    have ha : a ≤ b := h a (by simp)
    have ht : ∀ z ∈ xs, z ≤ b := by
      intro z hz
      exact h z (by simp [hz])
    have hi := ih ht
    simp only [total, List.length_cons, Nat.succ_mul]
    omega

theorem total_eq_forces_each (xs : List Nat) (b : Nat)
    (h : ∀ a ∈ xs, a ≤ b) (he : total xs = xs.length * b) :
    ∀ a ∈ xs, a = b := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ b := h a (by simp)
    have ht : ∀ z ∈ xs, z ≤ b := by
      intro z hz
      exact h z (by simp [hz])
    have hs := total_le_length_mul xs b ht
    simp only [total, List.length_cons, Nat.succ_mul] at he
    have hab : a = b := by omega
    have hes : total xs = xs.length * b := by omega
    have hi := ih ht hes
    intro z hz
    simp only [List.mem_cons] at hz
    rcases hz with hz | hz
    · exact hz.trans hab
    · exact hi z hz

theorem exterior_run_count (p t L : Nat) (runs : List Nat)
    (hlen : runs.length = t + 1)
    (hcap : ∀ a ∈ runs, a ≤ L + 1)
    (hcount : p + 1 = t + total runs) :
    p ≤ (L + 2) * t + L := by
  have hs := total_le_length_mul runs (L + 1) hcap
  rw [hlen] at hs
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at hs ⊢
  rw [Nat.mul_comm t L] at hs
  omega

theorem positive_mul_cancel (a b f : Nat) (hf : 0 < f)
    (hm : f * a ≤ f * b) : a ≤ b := by
  by_cases hab : a ≤ b
  · exact hab
  · have hba : b + 1 ≤ a := by omega
    have hp := Nat.mul_le_mul_left f hba
    simp only [Nat.mul_add, Nat.mul_one] at hp
    omega

theorem numerical_degree_bound (p c t L delta : Nat)
    (hld : L ≤ delta)
    (hext : c + L ≤ p)
    (hrun : p ≤ (L + 2) * t + L)
    (hcirc : (L + 2) * (delta - L) ≤ c) :
    delta ≤ t + L := by
  have hm : (L + 2) * (delta - L) ≤ (L + 2) * t := by omega
  have hs := positive_mul_cancel (delta - L) t (L + 2) (by omega) hm
  omega

theorem equality_collapse (p c t L : Nat)
    (hext : c + L ≤ p)
    (hrun : p ≤ (L + 2) * t + L)
    (hcirc : (L + 2) * t ≤ c) :
    c = (L + 2) * t ∧ p = c + L := by
  omega

theorem saturated_exterior_runs (p c t L : Nat) (runs : List Nat)
    (hlen : runs.length = t + 1)
    (hcap : ∀ a ∈ runs, a ≤ L + 1)
    (hcount : p + 1 = t + total runs)
    (hext : c + L ≤ p)
    (hcirc : (L + 2) * t ≤ c) :
    ∀ a ∈ runs, a = L + 1 := by
  have hr := exterior_run_count p t L runs hlen hcap hcount
  have he := equality_collapse p c t L hext hr hcirc
  have hid : (L + 2) * t + L + 1 = t + (t + 1) * (L + 1) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    rw [Nat.mul_comm t L]
    omega
  have hsum : total runs = runs.length * (L + 1) := by
    rw [hlen]
    omega
  exact total_eq_forces_each runs (L + 1) hcap hsum

/- A literal word models core membership of vertices in a simple path.
   outsideEdges counts actual consecutive pairs outside the core. -/
def coreCount : List Bool → Nat
  | [] => 0
  | a :: xs => (if a then 1 else 0) + coreCount xs

def outsideEdges : List Bool → Nat
  | [] => 0
  | [_] => 0
  | a :: b :: xs => (if !a && !b then 1 else 0) + outsideEdges (b :: xs)

def startsCore : List Bool → Nat
  | [] => 0
  | a :: _ => if a then 1 else 0

theorem word_count (xs : List Bool) :
    xs.length + startsCore xs ≤ 2 * coreCount xs + outsideEdges xs + 1 := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    cases xs with
    | nil => cases a <;> decide
    | cons b ys =>
      cases a <;> cases b <;>
        simp [coreCount, outsideEdges, startsCore, Nat.mul_add] at ih ⊢ <;> omega

theorem one_exceptional_edge_path_bound (xs : List Bool)
    (h : outsideEdges xs ≤ 1) : xs.length ≤ 2 * coreCount xs + 2 := by
  have hw := word_count xs
  omega

theorem independent_exterior_path_bound (xs : List Bool)
    (h : outsideEdges xs = 0) : xs.length ≤ 2 * coreCount xs + 1 := by
  have hw := word_count xs
  omega

theorem long_word_contains_full_core (xs : List Bool) (k : Nat)
    (hcore : coreCount xs ≤ k) (hedges : outsideEdges xs ≤ 1)
    (hlong : 2 * k < xs.length) : coreCount xs = k := by
  have hw := one_exceptional_edge_path_bound xs hedges
  omega

end DetourGap147
