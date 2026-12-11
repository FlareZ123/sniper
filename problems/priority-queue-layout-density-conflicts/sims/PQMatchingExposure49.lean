import Std

set_option warningAsError true

namespace PQMatchingExposure49

abbrev Label (n : Nat) := Fin n → Nat
abbrev Graph (n : Nat) := Fin n → Fin n → Prop

-- 0 = right-only, 1 = separator, 2 = left-only.
def Valid {n : Nat} (G : Graph n) (k : Nat) (s : Label n) : Prop :=
  (∀ v, s v ≤ 2) ∧
  (∀ v, v.val < k → 1 ≤ s v) ∧
  (∀ v, k ≤ v.val → s v ≤ 1) ∧
  (∀ u v, G u v → ¬ (s u = 2 ∧ s v = 0))

def meet {n : Nat} (s t : Label n) : Label n := fun v => min (s v) (t v)
def join {n : Nat} (s t : Label n) : Label n := fun v => max (s v) (t v)

def ind (a : Nat) : Nat := if a = 1 then 1 else 0

def costOn {n : Nat} (s : Label n) (vs : List (Fin n)) : Nat :=
  (vs.map (fun v => ind (s v))).sum

def cost {n : Nat} (s : Label n) : Nat := costOn s (List.finRange n)

def Optimal {n : Nat} (G : Graph n) (k : Nat) (s : Label n) : Prop :=
  Valid G k s ∧ ∀ t, Valid G k t → cost s ≤ cost t

def Largest {n : Nat} (G : Graph n) (k : Nat) (s : Label n) : Prop :=
  Optimal G k s ∧ ∀ t, Optimal G k t → ∀ v, t v ≤ s v

theorem valid_meet {n : Nat} {G : Graph n} {k l : Nat} {s t : Label n}
    (kl : k ≤ l) (hs : Valid G k s) (ht : Valid G l t) : Valid G k (meet s t) := by
  rcases hs with ⟨hsB, hsL, hsR, hsE⟩
  rcases ht with ⟨htB, htL, htR, htE⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro v; unfold meet; have := hsB v; omega
  · intro v h; unfold meet; have := hsL v h; have := htL v (by omega); omega
  · intro v h; unfold meet; have := hsR v h; omega
  · intro u v e H
    rcases H with ⟨hu,hv⟩
    unfold meet at hu hv
    have su := hsB u; have tu := htB u
    have su2 : s u = 2 := by omega
    have tu2 : t u = 2 := by omega
    have zero : s v = 0 ∨ t v = 0 := by omega
    rcases zero with H | H
    · exact hsE u v e ⟨su2,H⟩
    · exact htE u v e ⟨tu2,H⟩

theorem valid_join {n : Nat} {G : Graph n} {k l : Nat} {s t : Label n}
    (kl : k ≤ l) (hs : Valid G k s) (ht : Valid G l t) : Valid G l (join s t) := by
  rcases hs with ⟨hsB, hsL, hsR, hsE⟩
  rcases ht with ⟨htB, htL, htR, htE⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro v; unfold join; have := hsB v; have := htB v; omega
  · intro v h; unfold join; have := htL v h; omega
  · intro v h; unfold join; have := hsR v (by omega); have := htR v h; omega
  · intro u v e H
    rcases H with ⟨hu,hv⟩
    unfold join at hu hv
    have sv0 : s v = 0 := by omega
    have tv0 : t v = 0 := by omega
    have two : s u = 2 ∨ t u = 2 := by omega
    rcases two with H | H
    · exact hsE u v e ⟨H,sv0⟩
    · exact htE u v e ⟨H,tv0⟩

theorem local_modular (a b : Nat) : ind (min a b) + ind (max a b) = ind a + ind b := by
  by_cases h : a ≤ b
  · simp [Nat.min_eq_left h, Nat.max_eq_right h]
  · have hb : b ≤ a := by omega
    simp [Nat.min_eq_right hb, Nat.max_eq_left hb, Nat.add_comm]

theorem costOn_modular {n : Nat} (s t : Label n) (vs : List (Fin n)) :
    costOn (meet s t) vs + costOn (join s t) vs = costOn s vs + costOn t vs := by
  induction vs with
  | nil => simp [costOn]
  | cons v vs ih =>
    have h := local_modular (s v) (t v)
    simp only [costOn, List.map_cons, List.sum_cons, meet, join] at *
    omega

theorem cost_modular {n : Nat} (s t : Label n) :
    cost (meet s t) + cost (join s t) = cost s + cost t :=
  costOn_modular s t (List.finRange n)

theorem join_optimal {n : Nat} {G : Graph n} {k l : Nat} {s t : Label n}
    (kl : k ≤ l) (hs : Optimal G k s) (ht : Optimal G l t) :
    Optimal G l (join s t) := by
  have vm := valid_meet kl hs.1 ht.1
  have vj := valid_join kl hs.1 ht.1
  have hm := hs.2 _ vm
  have hj := ht.2 _ vj
  have hc := cost_modular s t
  refine ⟨vj, ?_⟩
  intro x hx
  have h := ht.2 x hx
  omega

-- Once the right-hand minimum is chosen maximal, every earlier optimum
-- lies below it. In particular canonical optima at all cuts are nested.
theorem canonical_nested {n : Nat} {G : Graph n} {k l : Nat} {s t : Label n}
    (kl : k ≤ l) (hs : Optimal G k s) (ht : Largest G l t) (v : Fin n) : s v ≤ t v := by
  have H := ht.2 _ (join_optimal kl hs ht.1) v
  unfold join at H
  omega

theorem exposure_convex (a b c : Nat) (ab : a ≤ b) (bc : b ≤ c)
    (ha : a = 1) (hc : c = 1) : b = 1 := by omega

theorem exposed_touches_anchor (v k : Nat) (s : Nat → Nat)
    (mono : ∀ i j, i ≤ j → s i ≤ s j)
    (left : ∀ i, v < i → 1 ≤ s i)
    (right : ∀ i, i ≤ v → s i ≤ 1)
    (exposed : s k = 1) : s v = 1 ∨ s (v+1) = 1 := by
  by_cases H : k ≤ v
  · left; have := mono k v H; have := right v (by omega); omega
  · right; have := mono (v+1) k (by omega); have := left (v+1) (by omega); omega

-- Any crossing edge is jointly visible at an endpoint event or a cover handoff.
theorem edge_handoff (s t : Nat → Nat) (a b : Nat) (ab : a ≤ b)
    (cover : ∀ k, a ≤ k → k ≤ b → s k = 1 ∨ t k = 1) :
    t a = 1 ∨ s b = 1 ∨ ∃ k, a ≤ k ∧ k < b ∧ s k = 1 ∧ t (k+1) = 1 := by
  induction b with
  | zero =>
    have aa : a = 0 := by omega
    subst a
    rcases cover 0 (by omega) (by omega) with H | H
    · exact Or.inr (Or.inl H)
    · exact Or.inl H
  | succ b ih =>
    by_cases H : a ≤ b
    · have h := ih H (fun k ka kb => cover k ka (by omega))
      rcases h with ha | hb | ⟨k,ka,kb,sk,tk⟩
      · exact Or.inl ha
      · rcases cover (b+1) ab (by omega) with h1 | h2
        · exact Or.inr (Or.inl h1)
        · exact Or.inr (Or.inr ⟨b,H,by omega,hb,h2⟩)
      · exact Or.inr (Or.inr ⟨k,ka,by omega,sk,tk⟩)
    · have aa : a = b+1 := by omega
      subst a
      rcases cover (b+1) (by omega) (by omega) with h1 | h2
      · exact Or.inr (Or.inl h1)
      · exact Or.inl h2

#print axioms valid_meet
#print axioms valid_join
#print axioms local_modular
#print axioms costOn_modular
#print axioms cost_modular
#print axioms join_optimal
#print axioms canonical_nested
#print axioms exposure_convex
#print axioms exposed_touches_anchor
#print axioms edge_handoff

end PQMatchingExposure49
