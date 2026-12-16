import Std
namespace IdealSupport32
variable {V : Type} (r : V → V → Prop)

def Started (S : V → Nat → Prop) (i : Nat) (v : V) : Prop :=
  ∃ j, j < i ∧ S v j

def Weak (S : V → Nat → Prop) : Prop :=
  ∀ u v a b, r u v → S u a → S v b → a ≤ b

def InhabitedSupport (S : V → Nat → Prop) (k : Nat) : Prop :=
  ∀ v, (∃ j, S v j) ∧ (∀ j, S v j → j < k)

def Ideal (P : V → Prop) : Prop :=
  ∀ u v, r u v → P v → P u

def MaximalIn (P : V → Prop) (v : V) : Prop :=
  P v ∧ ∀ w, P w → ¬ r v w

def Step (P P' B : V → Prop) : Prop :=
  (∀ v, P' v ↔ P v ∨ B v) ∧
  (∀ u v, r u v → P v → ¬ B u)

-- If the previous state is an ideal, the mandatory vertices are P' \\ P;
-- optional vertices lie among maximal elements of P.
theorem step_iff (P P' B : V → Prop) (hi : Ideal r P) :
    Step r P P' B ↔
      (∀ v, P v → P' v) ∧
      (∀ v, P' v → ¬ P v → B v) ∧
      (∀ v, B v → (P' v ∧ ¬ P v) ∨ MaximalIn r P v) := by
  constructor
  · intro ⟨hu,hf⟩
    refine ⟨fun v hv => (hu v).mpr (Or.inl hv), ?_, ?_⟩
    · intro v hv hn
      cases (hu v).mp hv with
      | inl hp => exact False.elim (hn hp)
      | inr hb => exact hb
    · intro v hb
      by_cases hp : P v
      · exact Or.inr ⟨hp,fun w hw hr => hf v w hr hw hb⟩
      · exact Or.inl ⟨(hu v).mpr (Or.inr hb),hp⟩
  · intro ⟨hm,hn,hb⟩
    constructor
    · intro v
      constructor
      · intro hv
        by_cases hp : P v
        · exact Or.inl hp
        · exact Or.inr (hn v hv hp)
      · intro h
        cases h with
        | inl hp => exact hm v hp
        | inr hc =>
          cases hb v hc with
          | inl hd => exact hd.1
          | inr hx => exact hm v hx.1
    · intro u v huv hv hu
      cases hb u hu with
      | inl hd => exact hd.2 (hi u v huv hv)
      | inr hx => exact hx.2 v hv huv

structure Path (k : Nat) (P : Nat → V → Prop) (S : V → Nat → Prop) : Prop where
  firstEmpty : ∀ v, ¬ P 0 v
  lastFull : ∀ v, P k v
  ideals : ∀ i ≤ k, Ideal r (P i)
  steps : ∀ i < k, Step r (P i) (P (i+1)) (fun v => S v i)
  bounded : ∀ v j, S v j → j < k

theorem path_started (k : Nat) (P : Nat → V → Prop) (S : V → Nat → Prop)
    (h : Path r k P S) : ∀ i ≤ k, ∀ v, P i v ↔ Started S i v := by
  intro i
  induction i with
  | zero =>
    intro _ v
    constructor
    · intro hp
      exact False.elim (h.firstEmpty v hp)
    · intro hh
      obtain ⟨j,hj,_⟩ := hh
      omega
  | succ i ih =>
    intro hi v
    have hlt : i < k := by omega
    have he := (h.steps i hlt).1 v
    rw [he,ih (by omega) v]
    constructor
    · intro hh
      cases hh with
      | inl h0 =>
        obtain ⟨j,hj,hs⟩ := h0
        exact ⟨j,by omega,hs⟩
      | inr hs => exact ⟨i,by omega,hs⟩
    · intro hh
      obtain ⟨j,hj,hs⟩ := hh
      by_cases hj0 : j < i
      · exact Or.inl ⟨j,hj0,hs⟩
      · have : j = i := by omega
        subst j
        exact Or.inr hs

theorem path_to_support (k : Nat) (P : Nat → V → Prop) (S : V → Nat → Prop)
    (h : Path r k P S) : InhabitedSupport S k ∧ Weak r S := by
  constructor
  · intro v
    obtain ⟨j,_,hj⟩ := (path_started r k P S h k (by omega) v).mp (h.lastFull v)
    exact ⟨⟨j,hj⟩,h.bounded v⟩
  · intro u v a b huv hua hvb
    by_cases hab : a ≤ b
    · exact hab
    · have hlt := h.bounded u a hua
      have hp := (path_started r k P S h a (by omega) v).mpr ⟨b,by omega,hvb⟩
      exact False.elim ((h.steps a hlt).2 u v huv hp hua)

theorem support_to_path (k : Nat) (S : V → Nat → Prop)
    (h : InhabitedSupport S k) (hw : Weak r S) :
    Path r k (Started S) S := by
  constructor
  · intro v ⟨j,hj,_⟩
    omega
  · intro v
    obtain ⟨j,hj⟩ := (h v).1
    exact ⟨j,(h v).2 j hj,hj⟩
  · intro i _ u v huv hv
    obtain ⟨j,hj,hs⟩ := hv
    obtain ⟨a,ha⟩ := (h u).1
    have haj := hw u v a j huv ha hs
    exact ⟨a,by omega,ha⟩
  · intro i _
    constructor
    · intro v
      constructor
      · intro ⟨j,hj,hs⟩
        by_cases hj0 : j < i
        · exact Or.inl ⟨j,hj0,hs⟩
        · have he : j = i := by omega
          exact Or.inr (by simpa [he] using hs)
      · intro hh
        cases hh with
        | inl hp =>
          obtain ⟨j,hj,hs⟩ := hp
          exact ⟨j,by omega,hs⟩
        | inr hs => exact ⟨i,by omega,hs⟩
    · intro u v huv hv hu
      obtain ⟨j,hj,hs⟩ := hv
      have hij := hw u v i j huv hu hs
      omega
  · intro v j hj
    exact (h v).2 j hj

theorem convex_fiber (S : V → Nat → Prop) (h : Weak r S)
    (hne : ∀ v, ∃ j, S v j) (u v w : V) (i : Nat)
    (huv : r u v) (hvw : r v w) (hu : S u i) (hw : S w i) :
    S v i ∧ ∀ j, S v j → j = i := by
  have hh : ∀ j, S v j → j = i := by
    intro j hv
    have h1 := h u v i j huv hu hv
    have h2 := h v w j i hvw hv hw
    omega
  obtain ⟨j,hj⟩ := hne v
  exact ⟨by simpa [hh j hj] using hj,hh⟩

-- Two different state histories cannot encode the same literal support.
theorem path_unique (k : Nat) (P Q : Nat → V → Prop) (S : V → Nat → Prop)
    (hp : Path r k P S) (hq : Path r k Q S) :
    ∀ i ≤ k, ∀ v, P i v ↔ Q i v := by
  intro i hi v
  exact (path_started r k P S hp i hi v).trans (path_started r k Q S hq i hi v).symm

#print axioms step_iff
#print axioms path_started
#print axioms path_to_support
#print axioms support_to_path
#print axioms convex_fiber
#print axioms path_unique
end IdealSupport32
