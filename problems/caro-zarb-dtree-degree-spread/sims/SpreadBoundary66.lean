import Std

namespace SpreadBoundary66

-- A list of distinct integer degrees in a window of width h has size <= h.
theorem window_bound (xs : List Nat) (a h : Nat) (nd : xs.Nodup)
    (inside : forall x, x ∈ xs -> a <= x ∧ x < a+h) : xs.length <= h := by
  have sub : xs ⊆ List.range' a h := by
    intro x hx
    have H := inside x hx
    apply List.mem_range'.2
    exact ⟨x-a, by omega, by omega⟩
  simpa using nd.length_le_of_subset sub

-- Different birth positions give different terminal clipped excesses.
theorem terminal_inj (L i j : Nat) (hi : i < L) (hj : j < L)
    (he : L-1-i = L-1-j) : i = j := by omega

-- For bounded lifetimes, initial degrees equal the distinct expiry times.
theorem initial_expiry (L ell : Nat) (i : Int) (hi : i < 0)
    (he : ell <= L) (_ha : 0 <= i + (ell : Int)) :
    i + (ell : Int) < (L : Int) := by omega

-- Two opposite ranks of the packed minimum fit below the cap.
theorem packed_reflection (L s h i : Nat) (hi : i < L)
    (hc : h*((L-1)/s) <= L) :
    h*(i/s) + h*((L-1-i)/s) <= L := by
  have a : i + (L-1-i) = L-1 := by omega
  have b := Nat.div_add_div_le_add_div (x:=i) (y:=L-1-i) (z:=s)
  rw [a] at b
  have c := Nat.mul_le_mul_left h b
  rw [Nat.mul_add] at c
  exact Nat.le_trans c hc

-- A cap of L can accommodate the required sum when L >= 2*d.
theorem capped_sum (d L P : Nat) (hl : 2*d <= L) (hp : P <= d*L) :
    d*L <= L*L-P := by
  have a := Nat.mul_le_mul_right L hl
  rw [Nat.mul_assoc] at a
  omega

-- If the packing has insufficient cap capacity, all excess may be put
-- in the last position, without more than the exact capacity deficit.
theorem cap_deficit (L P S : Nat) (_hp : P <= L*L) (hs : L*L-P <= S) :
    L*L-P + (S-(L*L-P)) = S := by omega

-- Factorization proving the reciprocal-density bound for t=ceil(2d/h).
theorem density_identity (t r : Rat) :
    (t+r)*(t+1-r)-t*(t+1) = r*(1-r) := by grind

theorem density_bound (t r : Rat) (h0 : 0 <= r) (h1 : r <= 1) :
    t*(t+1) <= (t+r)*(t+1-r) := by
  have h := Rat.mul_nonneg h0 (show 0 <= 1-r by grind)
  grind

-- The finite-order lower bound minus the period's mean-d lower bound.
-- Cleared common denominator h*t*(t+1)/2.
theorem packed_gap (d L h t : Rat) :
    ((L+d)*(t*h-d)+d*(d+1)) - L*(t*h-d) = d*(t*h+1) := by grind

-- A d-tree has at least d-L+2 universal vertices when the bound is positive:
-- starting with d+1, at most one is lost per each of L-1 additions.
theorem universal_count_step (d L U Unew : Nat)
    (hU : d+2 <= U+L) (hstep : U <= Unew+1) :
    d+2 <= Unew+(L+1) := by omega

-- In q successive integers after a, a prescribed residue mod q appears.
theorem residue_between (q r a b : Nat) (hq : 0 < q) (hr : r < q)
    (hab : a+q <= b) : exists t, a < t ∧ t <= b ∧ t%q = r := by
  let u := q*(a/q)+r
  have hm := Nat.mod_add_div a q
  have har := Nat.mod_lt a hq
  have hmod : u%q = r := by
    dsimp [u]
    rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr]
  by_cases hu : a < u
  · exact ⟨u, hu, by dsimp [u] at *; omega, hmod⟩
  · refine ⟨u+q, by dsimp [u] at *; omega, by omega, ?_⟩
    rw [Nat.add_mod_right, hmod]

#print axioms window_bound
#print axioms terminal_inj
#print axioms initial_expiry
#print axioms packed_reflection
#print axioms capped_sum
#print axioms cap_deficit
#print axioms density_identity
#print axioms density_bound
#print axioms packed_gap
#print axioms universal_count_step
#print axioms residue_between
end SpreadBoundary66
