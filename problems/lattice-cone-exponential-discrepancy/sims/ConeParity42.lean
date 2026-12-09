import Std

namespace ConeParity42

def evenIndicator (z : Int) : Int := if z % 2 = 0 then 1 else 0

def evenCount (f : Nat → Int) : Nat → Int
  | 0 => evenIndicator (f 0)
  | n+1 => evenCount f n + evenIndicator (f (n+1))

theorem indicator_nonneg (z : Int) : 0 ≤ evenIndicator z := by
  unfold evenIndicator
  split <;> omega

theorem edge_bound (x y : Int) (hlo : 1 ≤ x-y) (hhi : x-y ≤ 2) :
    2 - (x-y) ≤ evenIndicator x + evenIndicator y := by
  unfold evenIndicator
  split <;> split <;> omega

theorem count_telescope (f : Nat → Int) (n : Nat)
    (h : ∀ k < n, 1 ≤ f k - f (k+1) ∧ f k - f (k+1) ≤ 2) :
    2 * (n : Int) - f 0 + f n ≤
      2 * evenCount f n - evenIndicator (f 0) - evenIndicator (f n) := by
  induction n with
  | zero => simp [evenCount] <;> omega
  | succ n ih =>
    have hp := ih (fun k hk => h k (by omega))
    have he := edge_bound (f n) (f (n+1)) (h n (by omega)).1 (h n (by omega)).2
    rw [evenCount]
    omega

theorem count_lower_bound (f : Nat → Int) (n : Nat) (R : Int)
    (h : ∀ k < n, 1 ≤ f k - f (k+1) ∧ f k - f (k+1) ≤ 2)
    (hR : f 0 ≤ R) (hn : 0 ≤ f n) :
    2 * (n : Int) - R ≤ 2 * evenCount f n := by
  have ht := count_telescope f n h
  have h0 := indicator_nonneg (f 0)
  have he := indicator_nonneg (f n)
  omega

def alternatingSign (j : Nat) : Int := if j % 2 = 0 then 1 else -1

def alternatingRow : Nat → Int
  | 0 => 1
  | n+1 => alternatingRow n + alternatingSign (n+1)

theorem alternating_row (n : Nat) : alternatingRow n = evenIndicator n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [alternatingRow, ih]
    unfold evenIndicator alternatingSign
    split <;> split <;> split <;> omega

#print axioms edge_bound
#print axioms count_telescope
#print axioms count_lower_bound
#print axioms alternating_row
end ConeParity42
