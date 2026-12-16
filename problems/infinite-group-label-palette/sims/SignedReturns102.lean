import Std

namespace SignedReturns102

abbrev Counts := Int × Int × Int

def signed (c : Counts) : Int := c.2.2 - c.1
def parity (c : Counts) : Int × Int := (c.1 % 2, c.2.2 % 2)
def cert (a b : Counts) : Prop :=
  signed a - signed b = 1 ∨ signed a - signed b = -1 ∨
    ((signed a - signed b = 2 ∨ signed a - signed b = -2) ∧ parity a ≠ parity b)
instance (a b : Counts) : Decidable (cert a b) := inferInstanceAs (Decidable (_ ∨ _ ∨ (_ ∧ _)))

-- Any positive integer dividing all three literal coordinate differences is one.
def Primitive (a b : Counts) : Prop :=
  ∀ k : Int, 0 < k → k ∣ a.1 - b.1 → k ∣ a.2.1 - b.2.1 →
    k ∣ a.2.2 - b.2.2 → k = 1

theorem cert_primitive (a b : Counts) (h : cert a b) : Primitive a b := by
  intro k hk hn _ hp
  have hd : k ∣ signed a - signed b := by
    have H := Int.dvd_sub hp hn
    have e : signed a - signed b = (a.2.2-b.2.2)-(a.1-b.1) := by unfold signed; omega
    rw [e]
    exact H
  unfold cert at h
  rcases h with h | h | ⟨h, hpar⟩
  · rw [h] at hd
    exact Int.eq_one_of_dvd_one (by omega) hd
  · rw [h] at hd
    have h1 : k ∣ (1 : Int) := by simpa using (Int.dvd_neg.mp hd)
    exact Int.eq_one_of_dvd_one (by omega) h1
  · have h2 : k ∣ (2 : Int) := by
      rcases h with h | h
      · rwa [h] at hd
      · rw [h] at hd
        simpa using (Int.dvd_neg.mp hd)
    have hb := Int.le_of_dvd (by decide : (0 : Int) < 2) h2
    by_cases hne : k = 1
    · exact hne
    have hk2 : k = 2 := by omega
    subst k
    have hn' := Int.emod_eq_zero_of_dvd hn
    have hp' := Int.emod_eq_zero_of_dvd hp
    have e1 : a.1 % 2 = b.1 % 2 := by omega
    have e2 : a.2.2 % 2 = b.2.2 % 2 := by omega
    exact False.elim (hpar (by simp [parity,e1,e2]))

-- Color 0 is negative, 1 zero, 2 positive. These representatives encode
-- only signed sum and the parity of negative and positive counts.
def rep (s : Fin 3) : Counts :=
  if s = 0 then (1,0,0) else if s = 1 then (1,0,1) else (0,0,1)
def count (w : List (Fin 3)) : Counts :=
  (Int.ofNat (w.count 0), Int.ofNat (w.count 1), Int.ofNat (w.count 2))
def safe (s : Fin 3) (w : List (Fin 3)) : Prop := cert (rep s) (count w)
instance (s : Fin 3) (w : List (Fin 3)) : Decidable (safe s w) := inferInstanceAs (Decidable (cert _ _))

theorem profile_transfer (s : Fin 3) (a b : Counts)
    (hs : signed a = signed (rep s)) (hp : parity a = parity (rep s))
    (h : cert (rep s) b) : Primitive a b := by
  apply cert_primitive
  unfold cert at *
  rw [hs,hp]
  exact h

theorem direct_all : ∀ s t : Fin 3, s ≠ t → cert (rep s) (rep t) := by decide

theorem inward_two : ∀ s a : Fin 3, ∃ l k : Fin 3,
    l ≠ k ∧ safe s [a,l] ∧ safe s [a,k] := by decide

theorem returns_all : ∀ s a z : Fin 3, a ≠ z →
    ∃ l : Fin 3, safe s [a,l] ∧ safe s [z,l] := by decide

-- All exactly-one-nonzero port pairs; also both nonzero at the extreme pair.
def allowed (s t a z : Fin 3) : Prop :=
  (a = 1 ∧ z ≠ 1) ∨ (a ≠ 1 ∧ z = 1) ∨
    (((s = 0 ∧ t = 2) ∨ (s = 2 ∧ t = 0)) ∧ a ≠ 1 ∧ z ≠ 1 ∧ a ≠ z)
instance (s t a z : Fin 3) : Decidable (allowed s t a z) := inferInstanceAs (Decidable (_ ∨ _ ∨ _))

theorem decorated_all : ∀ s t a z : Fin 3, s ≠ t → allowed s t a z →
    ∃ l : Fin 3, safe s [a,z,l] ∧ safe t [a,z,l] := by decide

theorem length_three_all : ∀ s t a z : Fin 3, s ≠ t → allowed s t a z →
    ∃ l : Fin 3, safe s [a,l] ∧ safe t [z,l] := by decide

theorem direct_leaves : (safe 0 [1] ∧ safe 2 [1]) ∧ (safe 1 [0] ∧ safe 1 [2]) := by decide

-- The root triangle has seven ordinary orientation degree vectors, plus
-- (2,0,2) from the double-active extreme edge. Values 3 mean no forbidden count.
def rootCounts : List (Fin 3 × Fin 3 × Fin 3) :=
  [(0,1,2),(0,2,1),(1,0,2),(1,1,1),(1,2,0),(2,0,1),(2,1,0),(2,0,2)]
def avoids (c : Fin 3 × Fin 3 × Fin 3) (x y z : Fin 4) : Prop :=
  c.1.val ≠ x.val ∧ c.2.1.val ≠ y.val ∧ c.2.2.val ≠ z.val
instance (c : Fin 3 × Fin 3 × Fin 3) (x y z : Fin 4) : Decidable (avoids c x y z) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

theorem root_all : ∀ x y z : Fin 4, ∃ c ∈ rootCounts, avoids c x y z := by decide

-- The interval of q values is [b+r,b+2r+h].
-- Once length r+h >= 3, every residue is attained, uniformly in b and r.
theorem interval_all (b r h q : Nat) (hq : q < 4) (H : 3 ≤ r+h) :
    ∃ a x : Nat, a ≤ h ∧ x ≤ r ∧ (b+r+a+x)%4=q := by
  let k := (q+4-(b+r)%4)%4
  have hk : k < 4 := Nat.mod_lt _ (by decide)
  have he : (b+r+k)%4 = q := by dsimp [k]; omega
  by_cases hh : k ≤ h
  · exact ⟨k,0,hh,by omega,by omega⟩
  · exact ⟨h,k-h,by omega,by omega,by omega⟩

-- With length at least two, at most one of three consecutive starting
-- shifts fails. This directly supports the root forbidden-degree argument.
def reachable (b r h q c : Nat) : Prop :=
  ∃ k : Nat, k ≤ r+h ∧ (b+r+c+k)%4=q

theorem root_at_most_one (b r h q c d : Nat) (hq:q<4) (H:2≤r+h)
    (hc:c≤2) (hd:d≤2) (hne:c≠d) : reachable b r h q c ∨ reachable b r h q d := by
  let k := (q+4-(b+r+c)%4)%4
  let l := (q+4-(b+r+d)%4)%4
  have hk : k < 4 := Nat.mod_lt _ (by decide)
  have hl : l < 4 := Nat.mod_lt _ (by decide)
  have he : (b+r+c+k)%4=q := by dsimp [k]; omega
  have hf : (b+r+d+l)%4=q := by dsimp [l]; omega
  by_cases hh : k ≤ r+h
  · exact Or.inl ⟨k,hh,he⟩
  · have hll : l ≤ r+h := by omega
    exact Or.inr ⟨l,hll,hf⟩

-- The r+x nonzero return incidences include x opposite-sign pairs.
-- These lemmas reconstruct the free plus/minus counts; for an extreme
-- type its favored sign is present and may be prescribed at one root port.
theorem minus_allocation (t r x : Nat) (hx:x≤r) (hq:(t+r+x)%4=1) :
  ∃ n p : Nat, n+p=t+r-x ∧ n=p+1 ∧ 1≤n ∧ (n+x)%2=1 ∧ (p+x)%2=0 := by
  let m := t+r-x
  refine ⟨m/2+1,m/2,?_,?_,?_,?_,?_⟩ <;> dsimp [m] <;> omega

theorem zero_allocation (t r x : Nat) (hx:x≤r) (hq:(t+r+x)%4=2) :
  ∃ n p : Nat, n+p=t+r-x ∧ n=p ∧ (n+x)%2=1 ∧ (p+x)%2=1 := by
  let m := t+r-x
  refine ⟨m/2,m/2,?_,?_,?_,?_⟩ <;> dsimp [m] <;> omega

theorem plus_allocation (t r x : Nat) (hx:x≤r) (hq:(t+r+x)%4=1) :
  ∃ n p : Nat, n+p=t+r-x ∧ p=n+1 ∧ 1≤p ∧ (n+x)%2=0 ∧ (p+x)%2=1 := by
  let m := t+r-x
  refine ⟨m/2,m/2+1,?_,?_,?_,?_,?_⟩ <;> dsimp [m] <;> omega

#print axioms cert_primitive
#print axioms profile_transfer
#print axioms direct_all
#print axioms inward_two
#print axioms returns_all
#print axioms decorated_all
#print axioms length_three_all
#print axioms direct_leaves
#print axioms root_all
#print axioms interval_all
#print axioms root_at_most_one
#print axioms minus_allocation
#print axioms zero_allocation
#print axioms plus_allocation
end SignedReturns102
