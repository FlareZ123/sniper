import Std

namespace OverlapLocal321

/-- Local inversions, with period d and horizon n. The triangle conditions
are exactly transitivity plus avoidance of a decreasing triple. -/
structure LocalInv (n d : Int) where
  inv : Int → Int → Prop
  periodic : ∀ a b, a < b → b-a ≤ n → (inv a b ↔ inv (a+d) (b+d))
  triangle : ∀ a b c, a < b → b < c → c-a ≤ n →
    (¬ (inv a b ∧ inv b c)) ∧ (inv a c → inv a b ∨ inv b c)

/-- If a predicate holds at the first point and propagates one step,
it holds throughout a finite integer interval. -/
theorem propagate (P : Int → Prop) (s t : Int) (hst : s ≤ t)
    (hs : P s) (step : ∀ j, s ≤ j → j < t → P j → P (j+1)) : P t := by
  have he : ∃ k : Nat, t = s + (k : Int) := ⟨(t-s).toNat, by omega⟩
  obtain ⟨k,hk⟩ := he
  have go : ∀ m : Nat, m ≤ k → P (s+(m:Int)) := by
    intro m
    induction m with
    | zero => intro _; simpa using hs
    | succ m ih =>
      intro hm
      have hp := ih (by omega)
      have hx := step (s+(m:Int)) (by omega) (by omega) hp
      have heq : s + (↑(m+1) : Int) = s + (m : Int) + 1 := by omega
      rw [heq]
      exact hx
  rw [hk]
  exact go k (by omega)

/-- Stable-range same-residue increase. -/
theorem same_residue (n d : Int) (E : LocalInv n d)
    (hd : 0 < d) (hn : d+1 ≤ n) (i : Int) : ¬ E.inv i (i+d) := by
  intro h
  by_cases h1 : d=1
  · have hs := (E.periodic i (i+d) (by omega) (by omega)).mp h
    exact (E.triangle i (i+d) (i+d+d) (by omega) (by omega) (by omega)).1 ⟨h,hs⟩
  have hFirstNeg : ¬ E.inv i (i+1) := by
    intro h0
    have hshift := (E.periodic i (i+1) (by omega) (by omega)).mp h0
    exact (E.triangle i (i+d) (i+1+d) (by omega) (by omega) (by omega)).1 ⟨h,hshift⟩
  have hFirst : E.inv (i+1) (i+d) := by
    rcases (E.triangle i (i+1) (i+d) (by omega) (by omega) (by omega)).2 h with ha|hb
    · contradiction
    · exact hb
  have hLastNeg : ¬ E.inv (i+d-1) (i+d) := by
    intro h0
    have hshift : E.inv ((i-1)+d) (i+d) := by
      have he : (i-1)+d=i+d-1 := by omega
      rw [he]
      exact h0
    have hprev := (E.periodic (i-1) i (by omega) (by omega)).mpr hshift
    exact (E.triangle (i-1) i (i+d) (by omega) (by omega) (by omega)).1 ⟨hprev,h⟩
  apply hLastNeg
  apply propagate (fun j => E.inv j (i+d)) (i+1) (i+d-1) (by omega) hFirst
  intro j hj hj' hhigh
  rcases (E.triangle i (j+1) (i+d) (by omega) (by omega) (by omega)).2 h with hlow|hnext
  · have hshift := (E.periodic i (j+1) (by omega) (by omega)).mp hlow
    exact False.elim ((E.triangle j (i+d) (j+1+d) (by omega) (by omega) (by omega)).1 ⟨hhigh,hshift⟩)
  · exact hnext

/-- Shorten an incoming inversion without changing its later endpoint. -/
theorem shorten_in (n d : Int) (E : LocalInv n d) (hd : 0 < d)
    (hn : d+1 ≤ n) (a i : Int) (hai : a < i) (horizon : i-a ≤ n)
    (h : E.inv a i) : ∃ a', a' < i ∧ i-a' < d ∧ E.inv a' i := by
  let P := fun k : Nat => ∀ a : Int, a < i → i-a ≤ n → (i-a).toNat = k → E.inv a i →
    ∃ a', a' < i ∧ i-a' < d ∧ E.inv a' i
  have go : ∀ k : Nat, P k := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro a ha hh hk hi
      by_cases hs : i-a < d
      · exact ⟨a,ha,hs,hi⟩
      by_cases he : i-a = d
      · have he' : i=a+d := by omega
        rw [he'] at hi
        exact False.elim (same_residue n d E hd hn a hi)
      have hnext : E.inv (a+d) i := by
        rcases (E.triangle a (a+d) i (by omega) (by omega) hh).2 hi with hbad|hgood
        · exact False.elim (same_residue n d E hd hn a hbad)
        · exact hgood
      exact ih (i-(a+d)).toNat (by omega) (a+d) (by omega) (by omega) rfl hnext
  exact go (i-a).toNat a hai horizon rfl h

/-- Shorten an outgoing inversion without changing its earlier endpoint. -/
theorem shorten_out (n d : Int) (E : LocalInv n d) (hd : 0 < d)
    (hn : d+1 ≤ n) (i b : Int) (hib : i < b) (horizon : b-i ≤ n)
    (h : E.inv i b) : ∃ b', i < b' ∧ b'-i < d ∧ E.inv i b' := by
  let P := fun k : Nat => ∀ b : Int, i < b → b-i ≤ n → (b-i).toNat = k → E.inv i b →
    ∃ b', i < b' ∧ b'-i < d ∧ E.inv i b'
  have go : ∀ k : Nat, P k := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro b hb hh hk hi
      by_cases hs : b-i < d
      · exact ⟨b,hb,hs,hi⟩
      by_cases he : b-i = d
      · have he' : b=i+d := by omega
        rw [he'] at hi
        exact False.elim (same_residue n d E hd hn i hi)
      have hnext : E.inv i (b-d) := by
        rcases (E.triangle i (b-d) b (by omega) (by omega) hh).2 hi with hgood|hbad
        · exact hgood
        · have hb' : E.inv (b-d) ((b-d)+d) := by
            have heq : b-d+d=b := by omega
            rw [heq]
            exact hbad
          exact False.elim (same_residue n d E hd hn (b-d) hb')
      exact ih ((b-d)-i).toNat (by omega) (b-d) (by omega) (by omega) rfl hnext
  exact go (b-i).toNat b hib horizon rfl h

/-- No position can be both an inversion source and sink in the stable range. -/
theorem no_source_sink (n d : Int) (E : LocalInv n d)
    (hd : 0 < d) (hn : d+1 ≤ n) (a i b : Int)
    (hai : a < i) (hib : i < b) (haN : i-a ≤ n) (hbN : b-i ≤ n) :
    ¬ (E.inv a i ∧ E.inv i b) := by
  intro h
  obtain ⟨a',ha',ha'd,ha⟩ := shorten_in n d E hd hn a i hai haN h.1
  obtain ⟨b',hb',hb'd,hb⟩ := shorten_out n d E hd hn i b hib hbN h.2
  by_cases hspan : b'-a' ≤ n
  · exact (E.triangle a' i b' ha' hb' hspan).1 ⟨ha,hb⟩
  have hAB : a'+d < b' := by omega
  have hstart : E.inv (a'+d) (i+d) := (E.periodic a' i ha' (by omega)).mp ha
  have hend : ¬ E.inv b' (i+d) := by
    intro he
    exact (E.triangle i b' (i+d) hb' (by omega) (by omega)).1 ⟨hb,he⟩
  apply hend
  apply propagate (fun j => E.inv j (i+d)) (a'+d) b' (by omega) hstart
  intro j hj hj' hhigh
  by_cases hnext : E.inv (j+1) (i+d)
  · exact hnext
  have hlow : E.inv i (j+1) := by
    by_cases hlast : j+1=b'
    · rwa [hlast]
    apply Classical.byContradiction
    intro hnlow
    have hleft : E.inv (a'+d) (j+1) := by
      rcases (E.triangle (a'+d) (j+1) (i+d) (by omega) (by omega) (by omega)).2 hstart with hx|hy
      · exact hx
      · contradiction
    have hright : E.inv (j+1) b' := by
      rcases (E.triangle i (j+1) b' (by omega) (by omega) (by omega)).2 hb with hx|hy
      · contradiction
      · exact hy
    exact (E.triangle (a'+d) (j+1) b' (by omega) (by omega) (by omega)).1 ⟨hleft,hright⟩
  have hshift := (E.periodic i (j+1) (by omega) (by omega)).mp hlow
  exact False.elim ((E.triangle j (i+d) (j+1+d) (by omega) (by omega) (by omega)).1 ⟨hhigh,hshift⟩)

#print axioms same_residue
#print axioms no_source_sink

end OverlapLocal321
