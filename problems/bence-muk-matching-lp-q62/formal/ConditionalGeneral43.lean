import Std
namespace ConditionalGeneral43
theorem disjoint_local (u q au aq s : Nat)
    (hmon : u ≤ q → au ≤ aq)
    (hlip : q ≤ u → au ≤ aq + (u - q))
    (hq : aq ≤ s) : au + min u q ≤ s + u := by
  by_cases h : u ≤ q
  · rw [Nat.min_eq_left h]
    have := hmon h
    omega
  · have h' : q ≤ u := by omega
    rw [Nat.min_eq_right h']
    have := hlip h'
    omega
theorem overlap_local (l q u au a s bpre cpre : Nat)
    (ha : au ≤ a) (hq : l ≤ q) (hs : a + q ≤ l + s)
    (hp : bpre + cpre ≤ u + (q-l)) :
    au + bpre + cpre ≤ s + u := by omega
theorem high_slack (s a l q : Nat) (hs : a ≤ s)
    (hq : q = min (2*l) (l+s-a)) :
    q+a ≤ l+s ∧ l+s-a-q = s-(a+l) := by
  subst q
  by_cases h : 2*l ≤ l+s-a
  · rw [Nat.min_eq_left h]
    omega
  · have h' : l+s-a ≤ 2*l := by omega
    rw [Nat.min_eq_right h']
    omega
theorem low_slack (s a l z q : Nat) (hs : s < a)
    (ha : a ≤ l) (hz : z ≤ l-a) (hq : q=s+z) :
    q+a ≤ l+s ∧ l+s-a-q=l-a-z ∧ l+s-a-q < l := by omega
theorem singleton_high (s a q : Nat) (_ha : a ≤ 1) (hs : a ≤ s)
    (hq : q=min 2 (1+s-a)) : 1+s-a-q ≤ s-1 := by
  have h := high_slack s a 1 q hs (by simpa using hq)
  omega
theorem singleton_low (s a q : Nat) (_ha : a ≤ 1) (hs : s<a)
    (hq : q=0) : 1+s-a-q=0 := by omega
theorem reduce_total (u l q q' a s : Nat) (h : q' ≤ q)
    (hvalid : a + min (min (2*u) (u+(q-l))) q ≤ s+u) :
    a + min (min (2*u) (u+(q'-l))) q' ≤ s+u := by
  have h0 : q'-l ≤ q-l := Nat.sub_le_sub_right h l
  have h1 : u+(q'-l) ≤ u+(q-l) := by omega
  omega
theorem split_interval (q l : Nat) (h : q ≤ 2*l) :
    q-l ≤ min l q ∧ (q-l)+min l q=q := by
  by_cases h' : l ≤ q
  · rw [Nat.min_eq_left h']
    omega
  · have h'' : q ≤ l := by omega
    rw [Nat.min_eq_right h'']
    omega
def lowerSum (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum
def upperSum (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum
inductive Within : List (Nat × Nat) → List Nat → Prop where
  | nil : Within [] []
  | cons {p : Nat × Nat} {ps : List (Nat × Nat)} {y : Nat} {ys : List Nat} :
      p.1 ≤ y ∧ y ≤ p.2 → Within ps ys → Within (p::ps) (y::ys)
theorem interval_sum (xs : List (Nat × Nat)) (h : ∀ p ∈ xs, p.1 ≤ p.2)
    (k : Nat) (hl : lowerSum xs ≤ k) (hu : k ≤ upperSum xs) :
    ∃ ys : List Nat, ys.length = xs.length ∧ ys.sum=k ∧ Within xs ys := by
  induction xs generalizing k with
  | nil =>
    have hk : k=0 := by simp [lowerSum,upperSum] at hl hu; omega
    subst k
    exact ⟨[], by simp, by simp, .nil⟩
  | cons p xs ih =>
    have hp := h p (by simp)
    have hh : ∀ t ∈ xs, t.1 ≤ t.2 := by
      intro t ht
      exact h t (by simp [ht])
    have hls : lowerSum (p::xs) = p.1 + lowerSum xs := by simp [lowerSum]
    have hus : upperSum (p::xs) = p.2 + upperSum xs := by simp [upperSum]
    rw [hls] at hl
    rw [hus] at hu
    have hsum : lowerSum xs ≤ upperSum xs := by
      clear ih hl hu hls hus hp h k p
      induction xs with
      | nil => simp [lowerSum,upperSum]
      | cons q qs ih2 =>
        have hq := hh q (by simp)
        have hq' : ∀ t ∈ qs, t.1 ≤ t.2 := by intro t ht; exact hh t (by simp [ht])
        have hi := ih2 hq'
        simp [lowerSum,upperSum] at *
        omega
    let y := max p.1 (k-upperSum xs)
    have hy1 : p.1 ≤ y := Nat.le_max_left _ _
    have hy2 : y ≤ p.2 := by dsimp [y]; omega
    have hyk : y ≤ k := by dsimp [y]; omega
    have hlow : lowerSum xs ≤ k-y := by dsimp [y]; omega
    have hupp : k-y ≤ upperSum xs := by dsimp [y]; omega
    obtain ⟨ys,hlen,hsum',hrel⟩ := ih hh (k-y) hlow hupp
    exact ⟨y::ys, by simp [hlen], by simp [hsum']; omega, .cons ⟨hy1,hy2⟩ hrel⟩
#print axioms disjoint_local
#print axioms overlap_local
#print axioms high_slack
#print axioms low_slack
#print axioms singleton_high
#print axioms singleton_low
#print axioms reduce_total
#print axioms split_interval
#print axioms interval_sum
end ConditionalGeneral43
