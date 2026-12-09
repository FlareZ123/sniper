import Std
namespace DirectedRootGap24

def feasible {V : Type} (E : V -> V -> Prop) (b : V) (t : Int) (f : V -> Int) : Prop :=
  f b = 0 ∧ forall u v, E u v -> f u - f v <= t

def newPoint {V : Type} (E : V -> V -> Prop) (a b : V) (t : Int) (f : V -> Int) : Prop :=
  feasible E b t f ∧ t < f a

def canonical {V : Type} [DecidableEq V] (a b : V) (v : V) : Int :=
  if v = a then 2 else if v = b then 0 else 1

theorem bounded_three_level {V : Type} (E : V -> V -> Prop) (f : V -> Int)
    (bounds : forall v, 0 <= f v ∧ f v <= 2)
    (no20 : forall u v, E u v -> f u = 2 -> f v = 0 -> False) :
    forall u v, E u v -> f u - f v <= 1 := by
  intro u v huv
  have hu := bounds u
  have hv := bounds v
  by_cases h : f u - f v <= 1
  · exact h
  · have hu2 : f u = 2 := by omega
    have hv0 : f v = 0 := by omega
    exact (no20 u v huv hu2 hv0).elim

theorem canonical_new {V : Type} [DecidableEq V] (E : V -> V -> Prop)
    (a b : V) (hab : a ≠ b) (missing : ¬ E a b) : newPoint E a b 1 (canonical a b) := by
  have hba : b ≠ a := Ne.symm hab
  refine ⟨⟨by simp [canonical,hba], ?_⟩, by simp [canonical]⟩
  apply bounded_three_level
  · intro v
    by_cases ha : v = a <;> by_cases hb : v = b <;> simp [canonical,ha,hb,hba,hab]
  · intro u v huv hu hv
    have ua : u = a := by
      by_cases hn : u = a
      · exact hn
      · by_cases hb : u = b <;> simp [canonical,hn,hb,hba,hab] at hu
    have vb : v = b := by
      by_cases hn : v = b
      · exact hn
      · by_cases ha : v = a <;> simp [canonical,ha,hn] at hv
    subst u; subst v
    exact missing huv

def lowerWitness {V : Type} [DecidableEq V] (a b c : V) (v : V) : Int :=
  if v = a then 2 else if v = b ∨ v = c then 0 else 1

def upperWitness {V : Type} [DecidableEq V] (a b c : V) (v : V) : Int :=
  if v = b then 0 else if v = a ∨ v = c then 2 else 1

theorem lower_witness {V : Type} [DecidableEq V] (E : V -> V -> Prop)
    (a b c : V) (hab : a ≠ b) (hca : c ≠ a) (hcb : c ≠ b)
    (missing : ¬ E a b) (missing2 : ¬ E a c) :
    newPoint E a b 1 (lowerWitness a b c) ∧ lowerWitness a b c ≠ canonical a b := by
  have hba : b ≠ a := Ne.symm hab
  refine ⟨⟨⟨by simp [lowerWitness,hba], ?_⟩, by simp [lowerWitness]⟩, ?_⟩
  · apply bounded_three_level
    · intro v
      by_cases ha : v = a <;> by_cases hb : v = b <;> by_cases hc : v = c <;> simp [lowerWitness,ha,hb,hc,hab,hba,hca,hcb]
    · intro u v huv hu hv
      have ua : u = a := by
        by_cases hn : u = a
        · exact hn
        · by_cases hb : u = b <;> by_cases hc : u = c <;> simp [lowerWitness,hn,hb,hc,hab,hba,hca,hcb] at hu
      have hvbc : v = b ∨ v = c := by
        by_cases hb : v = b
        · exact Or.inl hb
        · by_cases hc : v = c
          · exact Or.inr hc
          · by_cases ha : v = a <;> simp [lowerWitness,ha,hb,hc,hab,hba,hca,hcb] at hv
      subst u
      rcases hvbc with h | h <;> subst v
      · exact missing huv
      · exact missing2 huv
  · intro heq
    have h := congrFun heq c
    simp [lowerWitness,canonical,hca,hcb] at h

theorem upper_witness {V : Type} [DecidableEq V] (E : V -> V -> Prop)
    (a b c : V) (hab : a ≠ b) (hca : c ≠ a) (hcb : c ≠ b)
    (missing : ¬ E a b) (missing2 : ¬ E c b) :
    newPoint E a b 1 (upperWitness a b c) ∧ upperWitness a b c ≠ canonical a b := by
  refine ⟨⟨⟨by simp [upperWitness], ?_⟩, by simp [upperWitness,hab]⟩, ?_⟩
  · apply bounded_three_level
    · intro v
      by_cases ha : v = a <;> by_cases hb : v = b <;> by_cases hc : v = c <;> simp [upperWitness,ha,hb,hc,hab,Ne.symm hab,hca,hcb,Ne.symm hca,Ne.symm hcb]
    · intro u v huv hu hv
      have hua : u = a ∨ u = c := by
        by_cases ha : u = a
        · exact Or.inl ha
        · by_cases hc : u = c
          · exact Or.inr hc
          · by_cases hb : u = b <;> simp [upperWitness,ha,hb,hc,hab,Ne.symm hab,hca,hcb,Ne.symm hca,Ne.symm hcb] at hu
      have vb : v = b := by
        by_cases hn : v = b
        · exact hn
        · by_cases ha : v = a <;> by_cases hc : v = c <;> simp [upperWitness,ha,hn,hc,hab,Ne.symm hab,hca,hcb,Ne.symm hca,Ne.symm hcb] at hv
      subst v
      rcases hua with h | h <;> subst u
      · exact missing huv
      · exact missing2 huv
  · intro heq
    have h := congrFun heq c
    simp [upperWitness,canonical,hca,hcb] at h

theorem box_iff {V : Type} (E : V -> V -> Prop) (a b : V) (hab : a ≠ b)
    (middle : ∃ c, c ≠ a ∧ c ≠ b) (missing : ¬ E a b)
    (twoPaths : forall c, c ≠ a -> c ≠ b -> E a c ∧ E c b)
    (t : Int) (ht : 0 <= t) (f : V -> Int) :
    newPoint E a b t f ↔ f b = 0 ∧ t < f a ∧ f a <= 2*t ∧
      (forall c, c ≠ a -> c ≠ b -> f a-t <= f c ∧ f c <= t) := by
  constructor
  · intro h
    have hr := h.1.1
    have hmid : forall c, c ≠ a -> c ≠ b -> f a-t <= f c ∧ f c <= t := by
      intro c hca hcb
      have he := twoPaths c hca hcb
      have h1 := h.1.2 a c he.1
      have h2 := h.1.2 c b he.2
      omega
    obtain ⟨c,hca,hcb⟩ := middle
    have hc := hmid c hca hcb
    exact ⟨hr,h.2,by omega,hmid⟩
  · intro h
    refine ⟨⟨h.1,?_⟩,h.2.1⟩
    intro u v huv
    by_cases hua : u = a
    · subst u
      by_cases hva : v = a
      · subst v; omega
      by_cases hvb : v = b
      · subst v; exact (missing huv).elim
      have hv := h.2.2.2 v hva hvb
      omega
    by_cases hub : u = b
    · subst u
      by_cases hva : v = a
      · subst v; omega
      by_cases hvb : v = b
      · subst v; omega
      have hv := h.2.2.2 v hva hvb
      omega
    have hu := h.2.2.2 u hua hub
    by_cases hva : v = a
    · subst v; omega
    by_cases hvb : v = b
    · subst v; omega
    have hv := h.2.2.2 v hva hvb
    omega

theorem equality_iff {V : Type} [DecidableEq V] (E : V -> V -> Prop)
    (a b : V) (hab : a ≠ b) (middle : ∃ c, c ≠ a ∧ c ≠ b) (missing : ¬ E a b) :
    (forall f, newPoint E a b 1 f -> f = canonical a b) ↔
    (forall c, c ≠ a -> c ≠ b -> E a c ∧ E c b) := by
  constructor
  · intro h c hca hcb
    constructor
    · by_cases hn : E a c
      · exact hn
      · have hw := lower_witness E a b c hab hca hcb missing hn
        exact (hw.2 (h _ hw.1)).elim
    · by_cases hn : E c b
      · exact hn
      · have hw := upper_witness E a b c hab hca hcb missing hn
        exact (hw.2 (h _ hw.1)).elim
  · intro h f hf
    have hb := (box_iff E a b hab middle missing h 1 (by omega) f).mp hf
    have ha : f a = 2 := by omega
    funext c
    by_cases hca : c = a
    · subst c; simp [canonical,ha]
    by_cases hcb : c = b
    · subst c; simp [canonical,hca,hb.1]
    have hc := hb.2.2.2 c hca hcb
    have hc1 : f c = 1 := by omega
    simp [canonical,hca,hcb,hc1]

#print axioms canonical_new
#print axioms lower_witness
#print axioms upper_witness
#print axioms box_iff
#print axioms equality_iff
end DirectedRootGap24
