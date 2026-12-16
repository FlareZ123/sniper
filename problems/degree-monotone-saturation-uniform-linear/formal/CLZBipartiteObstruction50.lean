import Std

/-
A Hamilton path in a bipartite graph alternates sides. On a path with
2m-1 vertices, the two endpoints lie in the same side.
-/
def sideAt (start : Bool) (i : Nat) : Bool :=
  if i % 2 = 0 then start else !start

theorem sideAt_even (start : Bool) (m : Nat) :
    sideAt start (2*m) = start := by
  simp [sideAt]

theorem sideAt_odd (start : Bool) (m : Nat) :
    sideAt start (2*m+1) = !start := by
  simp [sideAt]

theorem sideAt_adjacent (start : Bool) (i : Nat) :
    sideAt start (i+1) != sideAt start i := by
  unfold sideAt
  by_cases h : i % 2 = 0 <;> simp [h] <;> omega

theorem alternating_forced (s : Nat → Bool) (start : Bool)
    (h0 : s 0 = start)
    (hstep : ∀ i, s (i+1) != s i) :
    ∀ i, s i = sideAt start i := by
  intro i
  induction i with
  | zero => simp [sideAt, h0]
  | succ i ih =>
      have hne := hstep i
      have hflip : s (i+1) = !(s i) := by
        cases hs : s i <;> cases hn : s (i+1) <;> simp_all
      rw [hflip, ih]
      unfold sideAt
      by_cases h : i % 2 = 0 <;> simp [h] <;> omega

theorem odd_order_path_endpoints_same_side
    (m : Nat) (hm : 1 ≤ m) (s : Nat → Bool)
    (h0 : s 0 = true)
    (hstep : ∀ i, s (i+1) != s i) :
    s (2*m-2) = true := by
  have h := alternating_forced s true h0 hstep (2*m-2)
  rw [h]
  have heven : 2*m-2 = 2*(m-1) := by omega
  rw [heven]
  exact sideAt_even true (m-1)
