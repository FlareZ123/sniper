import Std

/-! Discrete arithmetic core of the minimum-rank insertion theorem.
The manuscript proves that nonancestor markers are exactly the blockers.
Here we formalize the rectangle and the rank-free state update, independently
of how the legal old diagram was obtained. -/
namespace MinimumInsertion121

def leftBound (lo j : Nat) : List Nat → Nat
  | [] => lo
  | m :: ms => if m ≤ j then max m (leftBound lo j ms) else leftBound lo j ms

def rightBound (hi j : Nat) : List Nat → Nat
  | [] => hi
  | m :: ms => if j < m then min (m-1) (rightBound hi j ms) else rightBound hi j ms

theorem left_bound (lo i j : Nat) (ms : List Nat) :
    leftBound lo j ms ≤ i ↔ lo ≤ i ∧ ∀ m ∈ ms, m ≤ j → m ≤ i := by
  induction ms with
  | nil => simp [leftBound]
  | cons m ms ih =>
    simp only [leftBound]
    split <;> rename_i hm
    · rw [Nat.max_le, ih]
      simp only [List.mem_cons]
      constructor
      · rintro ⟨h, hlo, hms⟩
        exact ⟨hlo, fun x hx hj => hx.elim (fun hxm => hxm ▸ h) (fun hxm => hms x hxm hj)⟩
      · rintro ⟨hlo,hall⟩
        exact ⟨hall m (Or.inl rfl) hm,hlo,fun x hx hj => hall x (Or.inr hx) hj⟩
    · rw [ih]
      simp only [List.mem_cons]
      constructor
      · rintro ⟨hlo,hms⟩
        refine ⟨hlo,fun x hx hj => ?_⟩
        rcases hx with rfl | hx
        · omega
        · exact hms x hx hj
      · rintro ⟨hlo,hall⟩
        exact ⟨hlo,fun x hx hj => hall x (Or.inr hx) hj⟩

theorem right_bound (hi k j : Nat) (ms : List Nat) :
    k ≤ rightBound hi j ms ↔ k ≤ hi ∧ ∀ m ∈ ms, j < m → k < m := by
  induction ms with
  | nil => simp [rightBound]
  | cons m ms ih =>
    simp only [rightBound]
    split <;> rename_i hm
    · rw [Nat.le_min, ih]
      simp only [List.mem_cons]
      constructor
      · rintro ⟨h,hhi,hms⟩
        refine ⟨hhi,fun x hx hj => ?_⟩
        rcases hx with rfl | hx
        · omega
        · exact hms x hx hj
      · rintro ⟨hhi,hall⟩
        have h := hall m (Or.inl rfl) hm
        exact ⟨by omega,hhi,fun x hx hj => hall x (Or.inr hx) hj⟩
    · rw [ih]
      simp only [List.mem_cons]
      constructor
      · rintro ⟨hhi,hms⟩
        refine ⟨hhi,fun x hx hj => ?_⟩
        rcases hx with rfl | hx
        · omega
        · exact hms x hx hj
      · rintro ⟨hhi,hall⟩
        exact ⟨hhi,fun x hx hj => hall x (Or.inr hx) hj⟩

theorem rectangle (lo hi i j k : Nat) (ms : List Nat) :
    (leftBound lo j ms ≤ i ∧ i ≤ j ∧ j ≤ k ∧ k ≤ rightBound hi j ms) ↔
    (lo ≤ i ∧ i ≤ j ∧ j ≤ k ∧ k ≤ hi ∧ ∀ m ∈ ms, ¬ (i < m ∧ m ≤ k)) := by
  rw [left_bound, right_bound]
  constructor
  · rintro ⟨⟨hlo,hl⟩,hij,hjk,hhi,hr⟩
    refine ⟨hlo,hij,hjk,hhi,fun m hm hc => ?_⟩
    by_cases h : m ≤ j
    · have := hl m hm h
      omega
    · have := hr m hm (by omega)
      omega
  · rintro ⟨hlo,hij,hjk,hhi,hm⟩
    exact ⟨⟨hlo,fun m hmem hj => by have h := hm m hmem; omega⟩,hij,hjk,hhi,
      fun m hmem hj => by have h := hm m hmem; omega⟩

-- If every allowed marker owner encloses the proposed parent, then no
-- old complete span can be swallowed by a new minimum within that parent.
theorem no_swallowed_span (i k fp lp fa ma la : Nat)
    (hleft : fp ≤ i) (hright : k < lp)
    (hmarker : fa < ma ∧ ma < la)
    (allowed : i < ma → ma ≤ k → fa ≤ fp ∧ lp ≤ la) :
    ¬ (i < fa ∧ la ≤ k) := by
  intro h
  have h' := allowed (by omega) (by omega)
  omega

def bit (b : Bool) : Nat := if b then 1 else 0

def project (i j k g : Nat) : Nat :=
  g - bit (i+1 ≤ g) - bit (j+2 ≤ g) - bit (k+3 ≤ g)

def lowerLift (i j k s : Nat) : Nat :=
  s + bit (i < s) + bit (j < s) + bit (k < s)

def upperLift (i j k s : Nat) : Nat :=
  s + bit (i ≤ s) + bit (j ≤ s) + bit (k ≤ s)

theorem lower_lift_iff (i j k g s : Nat) (hij : i ≤ j) (hjk : j ≤ k) :
    lowerLift i j k s ≤ g ↔ s ≤ project i j k g := by
  unfold lowerLift project bit
  simp only [decide_eq_true_eq]
  split <;> split <;> split <;> split <;> split <;> split <;> omega

theorem upper_lift_iff (i j k g s : Nat) (hij : i ≤ j) (hjk : j ≤ k) :
    g ≤ upperLift i j k s ↔ project i j k g ≤ s := by
  unfold upperLift project bit
  simp only [decide_eq_true_eq]
  split <;> split <;> split <;> split <;> split <;> split <;> omega

theorem project_interval (i j k g lo hi : Nat) (hij : i ≤ j) (hjk : j ≤ k) :
    (lowerLift i j k lo ≤ g ∧ g ≤ upperLift i j k hi) ↔
      (lo ≤ project i j k g ∧ project i j k g ≤ hi) := by
  rw [lower_lift_iff i j k g lo hij hjk, upper_lift_iff i j k g hi hij hjk]

theorem left_update (i j k g lo hi : Nat) (hij : i ≤ j) (hjk : j ≤ k) :
    (lowerLift i j k lo ≤ g ∧ g ≤ min (j+1) (upperLift i j k hi)) ↔
    (lo ≤ project i j k g ∧ project i j k g ≤ hi ∧ g < j+2) := by
  rw [Nat.le_min, lower_lift_iff i j k g lo hij hjk, upper_lift_iff i j k g hi hij hjk]
  omega

theorem right_update (i j k g lo hi : Nat) (hij : i ≤ j) (hjk : j ≤ k) :
    (max (j+2) (lowerLift i j k lo) ≤ g ∧ g ≤ upperLift i j k hi) ↔
    (lo ≤ project i j k g ∧ project i j k g ≤ hi ∧ j+2 ≤ g) := by
  rw [Nat.max_le, lower_lift_iff i j k g lo hij hjk, upper_lift_iff i j k g hi hij hjk]
  omega

-- The three extra tokens occur in their ordered gap positions.
theorem new_token_order (i j k : Nat) (hij : i ≤ j) (hjk : j ≤ k) :
    i+1 < j+2 ∧ j+2 < k+3 := by omega

theorem between_old_endpoint (i j k h : Nat) (hij : i ≤ j) (hjk : j ≤ k) :
    let x := h + bit (i<h) + bit (j<h) + bit (k<h)
    (i+1 < x ∧ x < k+3) ↔ (i < h ∧ h ≤ k) := by
  dsimp [bit]
  simp only [decide_eq_true_eq]
  split <;> split <;> split <;> omega

-- If a connected component is joined by at most three consecutive base
-- indices, at most two old cuts can be filled by the new extra.
theorem support_cuts (a b c d e : Nat) (hs : b ≤ a+2)
    (hc : a ≤ c ∧ c < d ∧ d < e ∧ e < b) : False := by omega

#print axioms left_bound
#print axioms right_bound
#print axioms rectangle
#print axioms no_swallowed_span
#print axioms lower_lift_iff
#print axioms upper_lift_iff
#print axioms project_interval
#print axioms left_update
#print axioms right_update
#print axioms new_token_order
#print axioms between_old_endpoint
#print axioms support_cuts

end MinimumInsertion121
