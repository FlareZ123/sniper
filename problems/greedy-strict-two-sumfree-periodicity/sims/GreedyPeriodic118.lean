import Std

namespace GreedyPeriodic118

/-- The strict convention: the two summands must be distinct. -/
def RestrictedSum (S : Nat → Prop) (n : Nat) : Prop :=
  ∃ a b : Nat, a < b ∧ S a ∧ S b ∧ a + b = n

/-- Full recurrence, including all excluded indices up through the second seed. -/
def Greedy (f g : Nat) (S : Nat → Prop) : Prop :=
  (∀ n, n ≤ g → (S n ↔ n = f ∨ n = g)) ∧
  (∀ n, g < n → (S n ↔ ¬ RestrictedSum S n))

def PeriodicFrom (S : Nat → Prop) (p t : Nat) : Prop :=
  ∀ n, t ≤ n → (S (n + p) ↔ S n)

def EventuallyPeriodic (S : Nat → Prop) : Prop :=
  ∃ p t : Nat, 0 < p ∧ PeriodicFrom S p t

theorem positive {f g : Nat} {S : Nat → Prop}
    (hf : 0 < f) (hfg : f < g) (hs : Greedy f g S) : ¬ S 0 := by
  have h := (hs.1 0 (Nat.zero_le g)).mp
  intro h0
  rcases h h0 with e | e <;> omega

/-- No earlier indices can depend on later ones or on themselves. -/
theorem unique {f g : Nat} {S T : Nat → Prop}
    (hf : 0 < f) (hfg : f < g) (hs : Greedy f g S) (ht : Greedy f g T) :
    ∀ n, S n ↔ T n := by
  have hs0 := positive hf hfg hs
  have ht0 := positive hf hfg ht
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n ≤ g
    · exact (hs.1 n hn).trans (ht.1 n hn).symm
    · have hng : g < n := by omega
      have heq : RestrictedSum S n ↔ RestrictedSum T n := by
        constructor
        · rintro ⟨a,b,hab,ha,hb,hsum⟩
          have hap : 0 < a := by
            apply Nat.pos_of_ne_zero
            intro e
            exact hs0 (e ▸ ha)
          exact ⟨a,b,hab,(ih a (by omega)).mp ha,(ih b (by omega)).mp hb,hsum⟩
        · rintro ⟨a,b,hab,ha,hb,hsum⟩
          have hap : 0 < a := by
            apply Nat.pos_of_ne_zero
            intro e
            exact ht0 (e ▸ ha)
          exact ⟨a,b,hab,(ih a (by omega)).mpr ha,(ih b (by omega)).mpr hb,hsum⟩
      exact (hs.2 n hng).trans ((not_congr heq).trans (ht.2 n hng).symm)

/-- The two set identities used by the Presburger checker. -/
theorem from_set_identities {f g : Nat} {S : Nat → Prop}
    (seed : ∀ n, n ≤ g → (S n ↔ n = f ∨ n = g))
    (disjoint : ∀ n, g < n → ¬ (S n ∧ RestrictedSum S n))
    (cover : ∀ n, g < n → S n ∨ RestrictedSum S n) : Greedy f g S := by
  refine ⟨seed, ?_⟩
  intro n hn
  constructor
  · intro hs hsum
    exact disjoint n hn ⟨hs,hsum⟩
  · intro hsum
    rcases cover n hn with hs | hs
    · exact hs
    · exact False.elim (hsum hs)

/-- The restricted sumset of an eventually periodic set is eventually periodic.
    The bound here matches the manuscript's finite-ray certificate. -/
theorem restricted_sum_period {S : Nat → Prop} {p t : Nat}
    (hp : 0 < p) (hper : PeriodicFrom S p t) :
    PeriodicFrom (RestrictedSum S) p (2*t + 3*p) := by
  intro n hn
  constructor
  · rintro ⟨a,b,hab,ha,hb,hsum⟩
    have hbge : t ≤ b-p := by omega
    have hbsub : S (b-p) := by
      apply (hper (b-p) hbge).mp
      have he : b-p+p=b := by omega
      simpa only [he] using hb
    by_cases hEq : a = b-p
    · have hage : t ≤ a-p := by omega
      have hasub : S (a-p) := by
        apply (hper (a-p) hage).mp
        have he : a-p+p=a := by omega
        simpa only [he] using ha
      exact ⟨a-p,b,by omega,hasub,hb,by omega⟩
    · by_cases hlt : a < b-p
      · exact ⟨a,b-p,hlt,ha,hbsub,by omega⟩
      · exact ⟨b-p,a,by omega,hbsub,ha,by omega⟩
  · rintro ⟨a,b,hab,ha,hb,hsum⟩
    have hbge : t ≤ b := by omega
    exact ⟨a,b+p,by omega,ha,(hper b hbge).mpr hb,by omega⟩

/-- A finite interval suffices to prove the whole strict greedy recurrence. -/
theorem finite_certificate {f g p t : Nat} {S : Nat → Prop}
    (hp : 0 < p) (hper : PeriodicFrom S p t)
    (seed : ∀ n, n ≤ g → (S n ↔ n = f ∨ n = g))
    (checked : ∀ n, g < n → n < max (g+1) (2*t+3*p) + p →
       (S n ↔ ¬ RestrictedSum S n)) : Greedy f g S := by
  refine ⟨seed, ?_⟩
  have hsumper := restricted_sum_period hp hper
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hsmall : n < max (g+1) (2*t+3*p) + p
    · exact checked n hn hsmall
    · have hge1 : g+1 ≤ n-p := by
        have hle : g+1 ≤ max (g+1) (2*t+3*p) := Nat.le_max_left ..
        omega
      have hge2 : 2*t+3*p ≤ n-p := by
        have hle : 2*t+3*p ≤ max (g+1) (2*t+3*p) := Nat.le_max_right ..
        omega
      have hlt : n-p < n := by omega
      have he : n-p+p=n := by omega
      have hs := hper (n-p) (by omega)
      have ht := hsumper (n-p) hge2
      rw [he] at hs ht
      exact hs.trans ((ih (n-p) hlt (by omega)).trans (not_congr ht).symm)

/-- Periodic candidate certificates transfer to the actual strict greedy set. -/
theorem certified_periodic {f g p t : Nat} {S T : Nat → Prop}
    (hf : 0 < f) (hfg : f < g) (hp : 0 < p)
    (hs : Greedy f g S) (ht : Greedy f g T) (hper : PeriodicFrom T p t) :
    EventuallyPeriodic S := by
  refine ⟨p,t,hp,?_⟩
  intro n hn
  exact (unique hf hfg hs ht (n+p)).trans
    ((hper n hn).trans (unique hf hfg hs ht n).symm)

/-- A genuine greedy set is unbounded, so periodicity is nontrivial. -/
theorem greedy_unbounded {f g : Nat} {S : Nat → Prop}
    (hs : Greedy f g S) : ∀ B, ∃ n, B < n ∧ S n := by
  intro B
  apply Classical.byContradiction
  intro h
  have hbounded : ∀ n, S n → n ≤ B := by
    intro n hsn
    apply Classical.byContradiction
    intro hn
    exact h ⟨n,by omega,hsn⟩
  let n := 2*B+g+1
  have hn : g < n := by dsimp [n]; omega
  have hns : S n := by
    apply (hs.2 n hn).mpr
    rintro ⟨a,b,hab,ha,hb,hsum⟩
    have h1 := hbounded a ha
    have h2 := hbounded b hb
    dsimp [n] at hsum
    omega
  exact h ⟨n,by dsimp [n]; omega,hns⟩

end GreedyPeriodic118

#print axioms GreedyPeriodic118.unique
#print axioms GreedyPeriodic118.from_set_identities
#print axioms GreedyPeriodic118.restricted_sum_period
#print axioms GreedyPeriodic118.finite_certificate
#print axioms GreedyPeriodic118.certified_periodic
#print axioms GreedyPeriodic118.greedy_unbounded
