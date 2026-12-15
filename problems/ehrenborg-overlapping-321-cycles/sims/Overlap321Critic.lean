import Std

/-! Independent formal support for Ehrenborg--Kitaev--Steingrimsson Q8.2.
The graph-walk to local comparisons correspondence is an external bridge.
`inv` is the inversion relation for pairs within a finite horizon. -/
namespace Overlap321Critic

structure Local (n d : Int) where
  inv : Int → Int → Prop
  valid : ∀ {a b}, inv a b → a < b ∧ b - a ≤ n
  period : ∀ a b, inv (a + d) (b + d) ↔ inv a b
  noChain : ∀ {a b c}, a < b → b < c → c - a ≤ n → inv a b → inv b c → False
  split : ∀ {a b c}, a < b → b < c → c - a ≤ n → inv a c → inv a b ∨ inv b c

namespace Local

variable {n d : Int} (L : Local n d)

theorem no_period_inv (hd : 0 < d) (hn : d < n) (i : Int) : ¬ L.inv i (i+d) := by
  intro h
  have hprev : L.inv (i-d) i := by
    apply (L.period (i-d) i).mp
    simpa [show i - d + d = i by omega] using h
  have hleft : ¬ L.inv i (i+1) := by
    intro hi
    exact L.noChain (by omega) (by omega) (by omega) hprev hi
  have hright : ¬ L.inv (i+d-1) (i+d) := by
    intro hi
    have hp : L.inv (i-1) i := by
      apply (L.period (i-1) i).mp
      simpa [show i - 1 + d = i + d - 1 by omega] using hi
    exact L.noChain (by omega) (by omega) (by omega) hp h
  by_cases he : d = 1
  · apply hleft
    simpa [he] using h
  have high : ∀ k : Nat, 1 ≤ (k : Int) → (k : Int) < d → L.inv (i+(k : Int)) (i+d) := by
    intro k
    induction k with
    | zero => intro hk; omega
    | succ k ih =>
      intro hk hkd
      by_cases hz : k = 0
      · subst k
        have hs := L.split (a:=i) (b:=i+1) (c:=i+d) (by omega) (by omega) (by omega) h
        rcases hs with hs | hs
        · exact False.elim (hleft hs)
        · simpa using hs
      · have prev := ih (by omega) (by omega)
        have hnot : ¬ L.inv i (i+(↑(k+1) : Int)) := by
          intro hlow
          have hp := (L.period i (i+(↑(k+1) : Int))).mpr hlow
          exact L.noChain (by omega) (by omega) (by omega) prev hp
        rcases L.split (a:=i) (b:=i+(↑(k+1) : Int)) (c:=i+d) (by omega) (by omega) (by omega) h with hs | hs
        · exact False.elim (hnot hs)
        · exact hs
  have hs := high (Int.toNat (d-1)) (by omega) (by omega)
  apply hright
  rw [← show i + (Int.toNat (d-1) : Int) = i+d-1 by omega]
  exact hs

/- Shorten inversions by whole periods, preserving their later or earlier endpoint. -/
theorem shorten_incoming (hd : 0 < d) (hn : d < n) {a b : Int} (h : L.inv a b) :
    ∃ a', b-d < a' ∧ a' < b ∧ L.inv a' b := by
  have hv := L.valid h
  by_cases hs : b-a < d
  · exact ⟨a, by omega, hv.1, h⟩
  by_cases he : b-a = d
  · have hh : L.inv a (a+d) := by simpa [show a+d=b by omega] using h
    exact False.elim (L.no_period_inv hd hn a hh)
  have hh : L.inv (a+d) b := by
    rcases L.split (a:=a) (b:=a+d) (c:=b) (by omega) (by omega) hv.2 h with h1 | h2
    · exact False.elim (L.no_period_inv hd hn a h1)
    · exact h2
  exact shorten_incoming hd hn hh
termination_by (b-a).toNat

theorem shorten_outgoing (hd : 0 < d) (hn : d < n) {a b : Int} (h : L.inv a b) :
    ∃ b', a < b' ∧ b' < a+d ∧ L.inv a b' := by
  have hv := L.valid h
  by_cases hs : b-a < d
  · exact ⟨b, hv.1, by omega, h⟩
  by_cases he : b-a = d
  · have hh : L.inv a (a+d) := by simpa [show a+d=b by omega] using h
    exact False.elim (L.no_period_inv hd hn a hh)
  have hh : L.inv a (b-d) := by
    rcases L.split (a:=a) (b:=b-d) (c:=b) (by omega) (by omega) hv.2 h with h1 | h2
    · exact h1
    · have hp : L.inv (b-d) ((b-d)+d) := by simpa [show b-d+d=b by omega] using h2
      exact False.elim (L.no_period_inv hd hn (b-d) hp)
  exact shorten_outgoing hd hn hh
termination_by (b-a).toNat

/- A residue cannot be both an inversion source and a sink.  The statement
below is at a fixed representative; periodicity aligns any two representatives. -/
theorem no_both (hd : 0 < d) (hn : d < n) {a i b : Int} (ha : L.inv a i) (hb : L.inv i b) : False := by
  obtain ⟨a', ha1, ha2, hai⟩ := L.shorten_incoming hd hn ha
  obtain ⟨b', hb1, hb2, hib⟩ := L.shorten_outgoing hd hn hb
  by_cases hs : b'-a' ≤ n
  · exact L.noChain ha2 hb1 hs hai hib
  have hpa : L.inv (a'+d) (i+d) := (L.period a' i).mpr hai
  -- Every intermediate point above i+d forces the next intermediate point
  -- to be above i+d: otherwise splitting the inversion from i to b'
  -- supplies a low point, and the translated low comparison contradicts
  -- the preceding high comparison.
  have step : ∀ j : Int, a'+d ≤ j → j < b' → L.inv j (i+d) → L.inv (j+1) (i+d) := by
    intro j hj hjb hhigh
    by_cases hjend : j+1=b'
    · exfalso
      have hp := (L.period i b').mpr hib
      have hpb : L.inv (i+d) (j+d+1) := by simpa [show j+d+1=b'+d by omega] using hp
      exact L.noChain (by omega) (by omega) (by omega) hhigh hpb
    have hnot : ¬ L.inv i (j+1) := by
      intro hlow
      have hp := (L.period i (j+1)).mpr hlow
      exact L.noChain (by omega) (by omega) (by omega) hhigh hp
    -- Since i -> b' is inverted, a non-low intermediate must invert b'.
    have hmid : L.inv (j+1) b' := by
      rcases L.split (a:=i) (b:=j+1) (c:=b') (by omega) (by omega) (by omega) hib with h1 | h2
      · exact False.elim (hnot h1)
      · exact h2
    -- Split hhigh at j+1. If j -> j+1 is inverted, it chains
    -- with hmid in a short window. Hence j+1 -> i+d is inverted.
    rcases L.split (a:=j) (b:=j+1) (c:=i+d) (by omega) (by omega) (by omega) hhigh with h1 | h2
    · exact False.elim (L.noChain (by omega) (by omega) (by omega) h1 hmid)
    · exact h2
  have allHigh : ∀ k : Nat, a'+d+(k:Int) ≤ b' → L.inv (a'+d+(k:Int)) (i+d) := by
    intro k
    induction k with
    | zero => intro h; simpa using hpa
    | succ k ih =>
      intro h
      have hh := step (a'+d+(k:Int)) (by omega) (by omega) (ih (by omega))
      rw [show a'+d+(↑(k+1):Int)=a'+d+(k:Int)+1 by omega]
      exact hh
  have hlast := allHigh (Int.toNat (b'-(a'+d))) (by omega)
  have hlast' : L.inv b' (i+d) := by
    rw [show a'+d+(Int.toNat (b'-(a'+d)) : Int)=b' by omega] at hlast
    exact hlast
  have hp := (L.period i b').mpr hib
  exact L.noChain (by omega) (by omega) (by omega) hlast' hp

/- Exact residue alignment (including negative shifts). -/
theorem shift_nat (k : Nat) (a b : Int) :
    L.inv (a+(k:Int)*d) (b+(k:Int)*d) ↔ L.inv a b := by
  induction k with
  | zero => simp
  | succ k ih =>
    have he (x : Int) : x+(↑(k+1):Int)*d=x+(k:Int)*d+d := by
      rw [Int.natCast_succ, Int.add_mul, Int.one_mul]
      omega
    rw [he a, he b, L.period, ih]

theorem shift_int (k a b : Int) :
    L.inv (a+k*d) (b+k*d) ↔ L.inv a b := by
  obtain ⟨m, hm | hm⟩ := Int.eq_nat_or_neg k
  · rw [hm]
    exact L.shift_nat m a b
  · rw [hm, Int.neg_mul]
    have h := L.shift_nat m (a+(-(m:Int)*d)) (b+(-(m:Int)*d))
    rw [Int.neg_mul] at h
    have ha : a+-((m:Int)*d)+(m:Int)*d=a := by omega
    have hb : b+-((m:Int)*d)+(m:Int)*d=b := by omega
    rw [ha, hb] at h
    exact h.symm

theorem no_both_residue (hd : 0 < d) (hn : d < n)
    {a i j b k : Int} (he : j=i+k*d) (ha : L.inv a i) (hb : L.inv j b) : False := by
  have h := (L.shift_int k a i).mpr ha
  rw [← he] at h
  exact L.no_both hd hn h hb

theorem no_same_residue (hd : 0 < d) (hn : d < n)
    (a k : Int) : ¬ L.inv a (a+k*d) := by
  intro h
  exact L.no_both_residue hd hn (i:=a+k*d) (j:=a) (k:=-k)
    (by rw [Int.neg_mul]; omega) h h

end Local

end Overlap321Critic

#print axioms Overlap321Critic.Local.no_period_inv
#print axioms Overlap321Critic.Local.shorten_incoming
#print axioms Overlap321Critic.Local.shorten_outgoing
#print axioms Overlap321Critic.Local.no_both
#print axioms Overlap321Critic.Local.shift_int
#print axioms Overlap321Critic.Local.no_both_residue
#print axioms Overlap321Critic.Local.no_same_residue
