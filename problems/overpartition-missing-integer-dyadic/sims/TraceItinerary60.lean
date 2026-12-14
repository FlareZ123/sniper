import Std

namespace TraceItinerary60

/-- An elementary bound needed to control the subtracted power of two. -/
theorem pow_ge_succ (s : Nat) : s + 1 <= 2^s := by
  induction s with
  | zero => decide
  | succ s ih =>
    rw [Nat.pow_succ]
    omega

def traceLift (b : Nat) (u : Int) : Nat → Int
  | 0 => u
  | s+1 => traceLift b u s * traceLift b u s - (2 : Int)^(b*2^s+1)

/-- Squaring an odd number lifts its 1-congruence by one binary digit. -/
theorem square_lift (a k : Int) (s : Nat)
    (ha : a = 1 + (2 : Int)^(s+1)*k) :
    a*a = 1 + (2 : Int)^(s+2)*(k + (2 : Int)^s*k*k) := by
  rw [ha, Int.pow_succ (2 : Int) (s+1), Int.pow_succ (2 : Int) s]
  grind

/-- The oriented trace is 1 modulo 2^(s+1) after s doublings. -/
theorem traceLift_congruence (b : Nat) (u : Int) (hb : 0 < b)
    (hu : ∃ k : Int, u = 1+2*k) (s : Nat) :
    ∃ k : Int, traceLift b u s = 1+(2 : Int)^(s+1)*k := by
  induction s with
  | zero =>
    simpa [traceLift] using hu
  | succ s ih =>
    obtain ⟨k,hk⟩ := ih
    have hb' : s+2 <= b*2^s+1 := by
      have hh := pow_ge_succ s
      have hh' : 2^s <= b*2^s := by
        simpa using Nat.mul_le_mul_right (2^s) (show 1 <= b by omega)
      omega
    have he : b*2^s+1 = (s+2) + (b*2^s+1-(s+2)) := by omega
    have hp : (2 : Int)^(b*2^s+1) = (2 : Int)^(s+2)*(2 : Int)^(b*2^s+1-(s+2)) := by
      calc
        (2 : Int)^(b*2^s+1) = (2 : Int)^((s+2) + (b*2^s+1-(s+2))) := congrArg (fun n : Nat => (2 : Int)^n) he
        _ = _ := Int.pow_add _ _ _
    refine ⟨k + (2 : Int)^s*k*k - (2 : Int)^(b*2^s+1-(s+2)), ?_⟩
    rw [traceLift, square_lift _ _ _ hk, hp]
    grind

/-- Changing the sign of a 1-congruent trace produces the -1 residue. -/
theorem signed_residue (a k M : Int) (hM : 2 < M)
    (ha : a = 1+M*k) :
    (if a < 0 then -a else a) % M = (if a < 0 then M-1 else 1) := by
  split <;> rename_i hh
  · have hh' : -a = (M-1)+M*(-k-1) := by grind
    rw [hh', Int.add_mul_emod_self_left]
    exact Int.emod_eq_of_lt (by omega) (by omega)
  · rw [ha, Int.add_mul_emod_self_left]
    exact Int.emod_eq_of_lt (by decide) (by omega)

/-- If the consecutive binary-difference stream repeats at a shift, the
    differences between the original stream and its shift are constant. -/
theorem xor_rectangle (a b c d : Bool)
    (h : (a ^^ b) = (c ^^ d)) : (a ^^ c) = (b ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

theorem xor_cancel_pair (a b c : Bool) (h : (a ^^ b) = (b ^^ c)) : a=c := by
  cases a <;> cases b <;> cases c <;> simp_all

/-- The binary Gray-code (adjacent xor) itinerary of an irrational cannot
    become periodic: any period p would force binary period 2p.  This lemma
    formalizes the purely combinatorial implication, not irrationality. -/
theorem gray_period_implies_double (d : Nat → Bool) (N p : Nat)
    (h : ∀ n, N <= n → (d n ^^ d (n+1)) = (d (n+p) ^^ d (n+p+1))) :
    ∀ n, N <= n → d n = d (n+2*p) := by
  let e := fun n => d n ^^ d (n+p)
  have he : ∀ n, N <= n → e n = e (n+1) := by
    intro n hn
    unfold e
    have hx := xor_rectangle _ _ _ _ (h n hn)
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hx
  have hstep : ∀ n k, N <= n → e n = e (n+k) := by
    intro n k hn
    induction k with
    | zero => simp
    | succ k ih =>
      exact ih.trans (by simpa [Nat.add_assoc] using he (n+k) (by omega))
  intro n hn
  have hpair := hstep n p hn
  unfold e at hpair
  have hindex : n+p+p = n+2*p := by omega
  rw [hindex] at hpair
  exact xor_cancel_pair _ _ _ hpair

end TraceItinerary60

#print axioms TraceItinerary60.traceLift_congruence
#print axioms TraceItinerary60.signed_residue
#print axioms TraceItinerary60.gray_period_implies_double
