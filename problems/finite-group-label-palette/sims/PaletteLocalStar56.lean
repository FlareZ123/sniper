import Std.Tactic

-- All quantities are integer cut counts.  The sharper bound tracks the
-- complement component containing the center when the center is outside.
def tauBound (d p : Nat) (inside : Bool) : Nat :=
  if inside then d / 3 else min (d / 3) (1 + (d - max 3 p) / 3)

def slack (d p : Nat) (inside : Bool) : Int :=
  (d : Int) - 2 * (tauBound d p inside : Int)

theorem tau_period (d p : Nat) (inside : Bool) (hd : inside = false → max 3 p <= d) :
    tauBound (d + 3) p inside = tauBound d p inside + 1 := by
  cases inside <;> simp [tauBound] at * <;> omega

theorem slack_period (d p : Nat) (inside : Bool) (hd : inside = false → max 3 p <= d) :
    slack (d + 3) p inside = slack d p inside + 1 := by
  have h := tau_period d p inside hd
  simp [slack, h]
  omega

theorem slack_nonnegative (d p : Nat) (inside : Bool) : 0 <= slack d p inside := by
  cases inside <;> simp [slack, tauBound] <;> omega

theorem proper_slack (d p : Nat) (inside : Bool) (hd : 3 <= d) :
    1 <= slack d p inside := by
  cases inside <;> simp [slack, tauBound] <;> omega

theorem proper_slack_four (d p : Nat) (inside : Bool) (hd : 4 <= d) :
    2 <= slack d p inside := by
  cases inside <;> simp [slack, tauBound] <;> omega

-- For the star profile it suffices to check 3 consecutive candidate cuts.
-- The graph proof supplies the nondecreasing odd-component bound and the
-- lower bound on d (including p when the center is outside).
theorem slack_three (b d p : Nat) (inside : Bool) (hb : b <= d)
    (hp : inside = false → max 3 p <= b) :
    slack b p inside <= slack d p inside \/
    slack (b+1) p inside <= slack d p inside \/
    slack (b+2) p inside <= slack d p inside := by
  have hstep : ∀ q r : Nat, (inside = false → max 3 p <= q) →
      slack (q + 3*r) p inside = slack q p inside + (r : Int) := by
    intro q r hq
    induction r with
    | zero => simp
    | succ r ih =>
      have hqr : inside = false → max 3 p <= q + 3*r := by
        intro hi
        have := hq hi
        omega
      have hh := slack_period (q+3*r) p inside hqr
      have eq : q+3*(r+1) = q+3*r+3 := by omega
      rw [eq, hh, ih]
      omega
  let r := (d-b)/3
  let j := (d-b)%3
  have hj : j = 0 \/ j = 1 \/ j = 2 := by omega
  have hd : d = b+j+3*r := by omega
  have hq : inside = false → max 3 p <= b+j := by
    intro hi
    have := hp hi
    omega
  have hs := hstep (b+j) r hq
  rw [← hd] at hs
  rcases hj with hh | hh | hh <;> simp [hh] at hs <;> omega

-- Large-degree scalar margin; only the algebraic inequality is formalized.
theorem low_pin_margin (h t f c : Int)
    (_ht : 0 <= t) (hh : 2*t+9 <= h) (hf : 0 <= f)
    (hfc : 3*f <= h-1) (hc : 0 <= c) (hc1 : c <= 1) :
    3 <= h-f-c-t := by omega

theorem high_center_margin (h t f : Int)
    (_ht : 0 <= t) (hh : 2*t+9 <= h) (hfc : 3*f <= h+2) :
    0 <= h-f-5-t := by omega

theorem large_profile_margin (h b c z : Int)
    (hb : 2*b <= h) (hc : c <= 1) (hz : 2*h-1 <= z) :
    -3 <= z-4*b-2*c := by omega

theorem even_deficit (eta : Int) (he : eta % 2 = 0) (h : -3 <= 2*eta) :
    0 <= eta := by omega

#print axioms tau_period
#print axioms slack_period
#print axioms slack_nonnegative
#print axioms proper_slack
#print axioms proper_slack_four
#print axioms slack_three
#print axioms low_pin_margin
#print axioms high_center_margin
#print axioms large_profile_margin
#print axioms even_deficit
