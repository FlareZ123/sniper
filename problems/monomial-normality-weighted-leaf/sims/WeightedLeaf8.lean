import Std

namespace WeightedLeaf8

abbrev Vec (ι : Type) := ι → Nat

def Split {ι : Type} (u w z : Vec ι) : Prop := ∀ i, u i + w i ≤ z i

def Old (G : Bool → Vec ι → Prop) : Nat → Nat → Vec ι → Prop
  | 0, c, _ => c = 0
  | k+1, c, z => ∃ (b : Bool) (u w : Vec ι) (d : Nat),
      G b u ∧ Split u w z ∧ c = (if b then 1 else 0) + d ∧ Old G k d w

def Fresh (H : Vec κ → Prop) : Nat → Vec κ → Prop
  | 0, _ => True
  | k+1, v => ∃ f w, H f ∧ Split f w v ∧ Fresh H k w

-- Exact number c of high-coordinate generators; their x-exponent is s*c.
-- The zero branch has fresh factor H; the high branch has no fresh cost.
def Joined (G : Bool → Vec ι → Prop) (H : Vec κ → Prop) :
    Nat → Nat → Vec ι → Vec κ → Prop
  | 0, c, _, _ => c = 0
  | k+1, c, z, v =>
    (∃ (b : Bool) (u w : Vec ι) (d : Nat),
      G b u ∧ Split u w z ∧ c = d+1 ∧ Joined G H k d w v) ∨
    (∃ (u w : Vec ι) (f t : Vec κ),
      G false u ∧ Split u w z ∧ H f ∧ Split f t v ∧ Joined G H k c w t)

theorem old_count (G : Bool → Vec ι → Prop) (k c : Nat) (z : Vec ι)
    (h : Old G k c z) : c ≤ k := by
  induction k generalizing c z with
  | zero => simp [Old] at h; omega
  | succ k ih =>
    rcases h with ⟨b,u,w,d,_,_,he,hr⟩
    have hd := ih d w hr
    cases b <;> simp at he <;> omega

theorem fresh_mono (H : Vec κ → Prop) (m n : Nat) (v w : Vec κ)
    (hmn : m ≤ n) (hvw : ∀ i, v i ≤ w i) (h : Fresh H n v) : Fresh H m w := by
  induction n generalizing m v w with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    trivial
  | succ n ih =>
    cases m with
    | zero => trivial
    | succ m =>
      rcases h with ⟨f,t,hf,hs,hr⟩
      exact ⟨f,t,hf,fun i => Nat.le_trans (hs i) (hvw i),
        ih m t t (by omega) (fun _ => Nat.le_refl _) hr⟩

theorem joined_extract (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (k c : Nat) (z : Vec ι) (v : Vec κ) (h : Joined G H k c z v) :
    c ≤ k ∧ (∃ d, d ≤ c ∧ Old G k d z) ∧ Fresh H (k-c) v := by
  induction k generalizing c z v with
  | zero =>
    have hc : c = 0 := h
    subst c
    exact ⟨by omega, ⟨0, by omega, rfl⟩, trivial⟩
  | succ k ih =>
    rcases h with ⟨b,u,w,d,hg,hs,hc,hr⟩ | ⟨u,w,f,t,hg,hs,hf,ht,hr⟩
    · rcases ih d w v hr with ⟨hd,⟨e,he,ho⟩,hh⟩
      refine ⟨by omega, ⟨(if b then 1 else 0)+e, ?_, ⟨b,u,w,e,hg,hs,rfl,ho⟩⟩, ?_⟩
      · cases b <;> simp <;> omega
      · have heq : k+1-c = k-d := by omega
        rw [heq]; exact hh
    · rcases ih c w t hr with ⟨hc,⟨e,he,ho⟩,hh⟩
      refine ⟨by omega, ⟨e,he,⟨false,u,w,e,hg,hs,by simp,ho⟩⟩, ?_⟩
      have heq : k+1-c = (k-c)+1 := by omega
      rw [heq]
      exact ⟨f,t,hf,ht,hh⟩

theorem joined_build (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (k c d : Nat) (z : Vec ι) (v : Vec κ) (hc : c ≤ k) (hd : d ≤ c)
    (ho : Old G k d z) (hh : Fresh H (k-c) v) : Joined G H k c z v := by
  induction k generalizing c d z v with
  | zero => exact Nat.eq_zero_of_le_zero hc
  | succ k ih =>
    rcases ho with ⟨b,u,w,e,hg,hs,he,hr⟩
    cases b with
    | true =>
      simp at he
      have hcp : c = (c-1)+1 := by omega
      refine Or.inl ⟨true,u,w,c-1,hg,hs,hcp,?_⟩
      apply ih (c-1) e w v (by omega) (by omega) hr
      have heq : k-(c-1) = k+1-c := by omega
      rw [heq]; exact hh
    | false =>
      simp at he
      by_cases h : c ≤ k
      · have heq : k+1-c = (k-c)+1 := by omega
        rw [heq] at hh
        rcases hh with ⟨f,t,hf,ht,hrest⟩
        exact Or.inr ⟨u,w,f,t,hg,hs,hf,ht,ih c e w t h (by omega) hr hrest⟩
      · have hcp : c = k+1 := by omega
        have hcount := old_count G k e w hr
        refine Or.inl ⟨false,u,w,k,hg,hs,hcp,?_⟩
        exact ih k e w v (by omega) hcount hr (by simp [Fresh])

def OldMem (G : Bool → Vec ι → Prop) (s k a : Nat) (z : Vec ι) : Prop :=
  ∃ c, s*c ≤ a ∧ Old G k c z

def BMem (H : Vec κ → Prop) (s k a : Nat) (v : Vec κ) : Prop :=
  ∃ c, c ≤ k ∧ s*c ≤ a ∧ Fresh H (k-c) v

def JoinMem (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (s k a : Nat) (z : Vec ι) (v : Vec κ) : Prop :=
  ∃ c, s*c ≤ a ∧ Joined G H k c z v

/-- The actual arbitrary-generator monomial power identity, for every weight s,
    with old x-exponents in {0,s}. The generator predicates need not be finite. -/
theorem power_identity (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (s k a : Nat) (z : Vec ι) (v : Vec κ) :
    JoinMem G H s k a z v ↔ OldMem G s k a z ∧ BMem H s k a v := by
  constructor
  · rintro ⟨c,hsc,hj⟩
    rcases joined_extract G H k c z v hj with ⟨hc,⟨d,hd,ho⟩,hf⟩
    exact ⟨⟨d,Nat.le_trans (Nat.mul_le_mul_left s hd) hsc,ho⟩,⟨c,hc,hsc,hf⟩⟩
  · rintro ⟨⟨d,hd,ho⟩,⟨c,hc,hsc,hf⟩⟩
    have hdk := old_count G k d z ho
    by_cases hdc : d ≤ c
    · exact ⟨c,hsc,joined_build G H k c d z v hc hdc ho hf⟩
    · have hcd : c ≤ d := by omega
      exact ⟨d,hd,joined_build G H k d d z v hdk (by omega) ho
        (fresh_mono H (k-d) (k-c) v v (by omega) (fun _ => Nat.le_refl _) hf)⟩

theorem bmem_one (H : Vec κ → Prop) (k a : Nat) (v : Vec κ) :
    BMem H 1 k a v ↔ Fresh H (k-a) v := by
  constructor
  · rintro ⟨c,hc,hca,hf⟩
    simp at hca
    exact fresh_mono H (k-a) (k-c) v v (by omega) (fun _ => Nat.le_refl _) hf
  · intro h
    refine ⟨min k a, by omega, by simp; omega, ?_⟩
    have he : k-min k a = k-a := by omega
    rw [he]; exact h

def scale (q : Nat) (z : Vec ι) : Vec ι := fun i => z i*q

def NormalOld (G : Bool → Vec ι → Prop) (s : Nat) : Prop :=
  ∀ k a z q, 0 < q → OldMem G s (k*q) (a*q) (scale q z) → OldMem G s k a z

def NormalFresh (H : Vec κ → Prop) : Prop :=
  ∀ k v q, 0 < q → Fresh H (k*q) (scale q v) → Fresh H k v

def NormalJoin (G : Bool → Vec ι → Prop) (H : Vec κ → Prop) (s : Nat) : Prop :=
  ∀ k a z v q, 0 < q → JoinMem G H s (k*q) (a*q) (scale q z) (scale q v) →
    JoinMem G H s k a z v

/-- Normality of the weighted leaf at the original unit old coordinate. -/
theorem normal_join_one (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (hG : NormalOld G 1) (hH : NormalFresh H) : NormalJoin G H 1 := by
  intro k a z v q hq h
  rcases (power_identity G H 1 (k*q) (a*q) (scale q z) (scale q v)).mp h with ⟨ho,hb⟩
  have hf := (bmem_one H (k*q) (a*q) (scale q v)).mp hb
  rw [← Nat.sub_mul] at hf
  exact (power_identity G H 1 k a z v).mpr
    ⟨hG k a z q hq ho,(bmem_one H k a v).mpr (hH (k-a) v q hq hf)⟩

-- A principal fresh monomial ideal is normal in this exact power model.
theorem principal_power (f v : Vec κ) (k : Nat) :
    Fresh (fun t => t = f) k v ↔ ∀ i, k*f i ≤ v i := by
  induction k generalizing v with
  | zero => simp [Fresh]
  | succ k ih =>
    constructor
    · rintro ⟨t,w,ht,hs,hh⟩
      subst t
      have h := (ih w).mp hh
      intro i
      have h1 := h i
      have h2 := hs i
      rw [Nat.succ_mul]
      omega
    · intro h
      refine ⟨f,fun i => k*f i,rfl,?_,(ih _).mpr (fun _ => Nat.le_refl _)⟩
      intro i
      have h1 := h i
      rw [Nat.succ_mul] at h1
      change f i + k*f i ≤ v i
      omega

theorem principal_normal (f : Vec κ) : NormalFresh (fun t => t = f) := by
  intro k v q hq h
  apply (principal_power f v k).mpr
  intro i
  have h1 := (principal_power f (scale q v) (k*q)).mp h i
  change (k*q)*f i ≤ v i*q at h1
  have he : (k*q)*f i = (k*f i)*q := by ac_rfl
  rw [he] at h1
  exact Nat.le_of_mul_le_mul_right h1 hq

/-- Literal Q2.11 in the exponent-vector model, with any fresh principal monomial.
    Taking κ = Unit and f = fun _ => ell recovers the source question. -/
theorem weighted_leaf (G : Bool → Vec ι → Prop) (f : Vec κ)
    (hG : NormalOld G 1) : NormalJoin G (fun t => t = f) 1 :=
  normal_join_one G _ hG (principal_normal f)

-- A literal, generic monomial-power relation, separate from the allocation model.
abbrev Gen (ι κ : Type) := Nat → Vec ι → Vec κ → Prop

def Up (P : Gen ι κ) (a : Nat) (z : Vec ι) (v : Vec κ) : Prop :=
  ∃ b u f, P b u f ∧ b ≤ a ∧ (∀ i, u i ≤ z i) ∧ (∀ i, f i ≤ v i)

def Power (P : Gen ι κ) : Nat → Nat → Vec ι → Vec κ → Prop
  | 0, _, _, _ => True
  | k+1, a,z,v => ∃ b d u w f t,
      P b u f ∧ b+d ≤ a ∧ Split u w z ∧ Split f t v ∧ Power P k d w t

theorem power_one (P : Gen ι κ) (a : Nat) (z : Vec ι) (v : Vec κ) :
    Power P 1 a z v ↔ Up P a z v := by
  constructor
  · rintro ⟨b,d,u,w,f,t,hg,ha,hz,hv,_⟩
    exact ⟨b,u,f,hg,by omega,fun i => by have h := hz i; omega,
      fun i => by have h := hv i; omega⟩
  · rintro ⟨b,u,f,hg,ha,hz,hv⟩
    exact ⟨b,0,u,fun _ => 0,f,fun _ => 0,hg,by omega,
      fun i => by simpa using hz i,fun i => by simpa using hv i,trivial⟩

theorem power_up (P : Gen ι κ) (k a : Nat) (z : Vec ι) (v : Vec κ) :
    Power (Up P) k a z v ↔ Power P k a z v := by
  induction k generalizing a z v with
  | zero => rfl
  | succ k ih =>
    constructor
    · rintro ⟨b,d,u,w,f,t,⟨b',u',f',hp,hb,hu,hf⟩,ha,hz,hv,hr⟩
      exact ⟨b',d,u',w,f',t,hp,by omega,
        fun i => by have h1 := hz i; have h2 := hu i; omega,
        fun i => by have h1 := hv i; have h2 := hf i; omega,(ih _ _ _).mp hr⟩
    · rintro ⟨b,d,u,w,f,t,hp,ha,hz,hv,hr⟩
      exact ⟨b,d,u,w,f,t,⟨b,u,f,hp,by omega,fun _ => Nat.le_refl _,fun _ => Nat.le_refl _⟩,
        ha,hz,hv,(ih _ _ _).mpr hr⟩

def OldGen (G : Bool → Vec ι → Prop) (s : Nat) : Gen ι κ :=
  fun a z v => ∃ b, G b z ∧ a = (if b then s else 0) ∧ ∀ i, v i = 0

def BGen (H : Vec κ → Prop) (s : Nat) : Gen ι κ :=
  fun a z v => (∀ i, z i = 0) ∧ ((a=s ∧ ∀ i, v i=0) ∨ (a=0 ∧ H v))

def JoinGen (G : Bool → Vec ι → Prop) (H : Vec κ → Prop) (s : Nat) : Gen ι κ :=
  fun a z v => (a=s ∧ (∃ b, G b z) ∧ ∀ i, v i=0) ∨ (a=0 ∧ G false z ∧ H v)

theorem old_literal (G : Bool → Vec ι → Prop) (s k a : Nat) (z : Vec ι) (v : Vec κ) :
    OldMem G s k a z ↔ Power (OldGen G s) k a z v := by
  induction k generalizing a z v with
  | zero =>
    constructor
    · intro _; trivial
    · intro _; exact ⟨0,by simp,rfl⟩
  | succ k ih =>
    constructor
    · rintro ⟨c,hc,⟨b,u,w,d,hg,hz,he,hr⟩⟩
      refine ⟨(if b then s else 0),s*d,u,w,(fun _ => 0),v,⟨b,hg,rfl,fun _ => rfl⟩,?_,hz,
        fun i => by simp,(ih _ _ _).mp ⟨d,Nat.le_refl _,hr⟩⟩
      cases b
      · simp at he ⊢
        rw [he] at hc
        exact hc
      · simp at he ⊢
        rw [he,Nat.mul_add] at hc
        simpa [Nat.add_comm] using hc
    · rintro ⟨e,f,u,w,g,t,⟨b,hg,he,_⟩,ha,hz,hv,hr⟩
      rcases (ih _ _ _).mpr hr with ⟨d,hd,ho⟩
      refine ⟨(if b then 1 else 0)+d,?_,⟨b,u,w,d,hg,hz,rfl,ho⟩⟩
      cases b <;> simp [Nat.mul_add] at he ⊢ <;> omega

theorem fresh_budget_add (H : Vec κ → Prop) (k : Nat) (v w : Vec κ)
    (hvw : ∀ i, v i ≤ w i) (h : Fresh H k v) : Fresh H k w :=
  fresh_mono H k k v w (Nat.le_refl _) hvw h

theorem joined_fresh_mono (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (k c : Nat) (z : Vec ι) (v w : Vec κ) (hvw : ∀ i, v i ≤ w i)
    (h : Joined G H k c z v) : Joined G H k c z w := by
  induction k generalizing c z v w with
  | zero => exact h
  | succ k ih =>
    rcases h with ⟨b,u,z',d,hg,hs,hc,hr⟩ | ⟨u,z',f,t,hg,hs,hf,ht,hr⟩
    · exact Or.inl ⟨b,u,z',d,hg,hs,hc,ih d z' v w hvw hr⟩
    · exact Or.inr ⟨u,z',f,t,hg,hs,hf,fun i => Nat.le_trans (ht i) (hvw i),hr⟩

theorem b_literal (H : Vec κ → Prop) (s k a : Nat) (z : Vec ι) (v : Vec κ) :
    BMem H s k a v ↔ Power (BGen H s) k a z v := by
  induction k generalizing a z v with
  | zero =>
    constructor
    · intro _; trivial
    · intro _; exact ⟨0,by omega,by simp,trivial⟩
  | succ k ih =>
    constructor
    · rintro ⟨c,hc,ha,hf⟩
      by_cases h : c ≤ k
      · have he : k+1-c = (k-c)+1 := by omega
        rw [he] at hf
        rcases hf with ⟨f,t,hg,ht,hr⟩
        exact ⟨0,s*c,(fun _ => 0),z,f,t,⟨fun _ => rfl,Or.inr ⟨rfl,hg⟩⟩,
          by simp; exact ha,fun i => by simp,ht,(ih _ _ _).mp ⟨c,h,by omega,hr⟩⟩
      · have he : c = k+1 := by omega
        rw [he,Nat.mul_succ] at ha
        exact ⟨s,s*k,(fun _ => 0),z,(fun _ => 0),v,⟨fun _ => rfl,Or.inl ⟨rfl,fun _ => rfl⟩⟩,
          by omega,fun i => by simp,fun i => by simp,(ih _ _ _).mp ⟨k,by omega,by omega,by simp [Fresh]⟩⟩
    · rintro ⟨b,d,u,w,f,t,⟨_,⟨hb,_⟩ | ⟨hb,hf⟩⟩,ha,_,ht,hr⟩
      · rcases (ih _ _ _).mpr hr with ⟨c,hc,hsc,hh⟩
        refine ⟨c+1,by omega,?_,?_⟩
        · rw [Nat.mul_succ]; omega
        · have he : k+1-(c+1) = k-c := by omega
          rw [he]
          exact fresh_budget_add H _ t v (fun i => by have h := ht i; omega) hh
      · rcases (ih _ _ _).mpr hr with ⟨c,hc,hsc,hh⟩
        refine ⟨c,by omega,by omega,?_⟩
        have he : k+1-c = (k-c)+1 := by omega
        rw [he]; exact ⟨f,t,hf,ht,hh⟩

theorem join_literal (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (s k a : Nat) (z : Vec ι) (v : Vec κ) :
    JoinMem G H s k a z v ↔ Power (JoinGen G H s) k a z v := by
  induction k generalizing a z v with
  | zero =>
    constructor
    · intro _; trivial
    · intro _; exact ⟨0,by simp,rfl⟩
  | succ k ih =>
    constructor
    · rintro ⟨c,hc,⟨b,u,w,d,hg,hz,he,hr⟩ | ⟨u,w,f,t,hg,hz,hf,ht,hr⟩⟩
      · rw [he,Nat.mul_succ] at hc
        exact ⟨s,s*d,u,w,(fun _ => 0),v,Or.inl ⟨rfl,⟨b,hg⟩,fun _ => rfl⟩,
          by omega,hz,fun i => by simp,(ih _ _ _).mp ⟨d,by omega,hr⟩⟩
      · exact ⟨0,s*c,u,w,f,t,Or.inr ⟨rfl,hg,hf⟩,by omega,hz,ht,
          (ih _ _ _).mp ⟨c,Nat.le_refl _,hr⟩⟩
    · rintro ⟨b,d,u,w,f,t,⟨hb,⟨h,hg⟩,_⟩ | ⟨hb,hg,hf⟩,ha,hz,ht,hr⟩
      · rcases (ih _ _ _).mpr hr with ⟨c,hc,hh⟩
        refine ⟨c+1,?_,Or.inl ⟨h,u,w,c,hg,hz,rfl,?_⟩⟩
        · rw [Nat.mul_succ]; omega
        · exact joined_fresh_mono G H k c w t v (fun i => by have h := ht i; omega) hh
      · rcases (ih _ _ _).mpr hr with ⟨c,hc,hh⟩
        exact ⟨c,by omega,Or.inr ⟨u,w,f,t,hg,hz,hf,ht,hh⟩⟩

def Inter (P Q : Gen ι κ) : Gen ι κ := fun a z v => Up P a z v ∧ Up Q a z v

theorem joined_up_inter (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (s a : Nat) (z : Vec ι) (v : Vec κ) :
    Up (JoinGen G H s) a z v ↔ Inter (OldGen G s) (BGen H s) a z v := by
  rw [← power_one, ← join_literal, power_identity, old_literal G s 1 a z v,
    b_literal H s 1 a z v, power_one, power_one]
  rfl

theorem power_congr (P Q : Gen ι κ) (h : ∀ a z v, P a z v ↔ Q a z v)
    (k a : Nat) (z : Vec ι) (v : Vec κ) : Power P k a z v ↔ Power Q k a z v := by
  induction k generalizing a z v with
  | zero => rfl
  | succ k ih =>
    constructor
    · rintro ⟨b,d,u,w,f,t,hp,ha,hz,hv,hr⟩
      exact ⟨b,d,u,w,f,t,(h _ _ _).mp hp,ha,hz,hv,(ih _ _ _).mp hr⟩
    · rintro ⟨b,d,u,w,f,t,hp,ha,hz,hv,hr⟩
      exact ⟨b,d,u,w,f,t,(h _ _ _).mpr hp,ha,hz,hv,(ih _ _ _).mpr hr⟩

/-- Explicit power of the literal intersection, not merely a joined generator family. -/
theorem literal_intersection_powers (G : Bool → Vec ι → Prop) (H : Vec κ → Prop)
    (s k a : Nat) (z : Vec ι) (v : Vec κ) :
    Power (Inter (OldGen G s) (BGen H s)) k a z v ↔
    Power (Up (OldGen G s)) k a z v ∧ Power (Up (BGen H s)) k a z v := by
  rw [← power_congr (Up (JoinGen G H s)) _ (joined_up_inter G H s) k a z v,
    power_up, ← join_literal, power_identity, old_literal G s k a z v, b_literal H s k a z v,
    power_up, power_up]

def NormalP (P : Gen ι κ) : Prop :=
  ∀ k a z v q, 0 < q → Power P (k*q) (a*q) (scale q z) (scale q v) → Power P k a z v

/-- Q2.11 in the literal exponent-vector intersection model. -/
theorem literal_q211 (G : Bool → Vec ι → Prop) (f : Vec κ)
    (h : NormalP (Up (OldGen G 1) : Gen ι κ)) :
    NormalP (Inter (OldGen G 1) (BGen (fun t => t=f) 1)) := by
  have hOld : NormalOld G 1 := by
    intro k a z q hq ho
    let v : Vec κ := fun _ => 0
    have hp := (old_literal G 1 (k*q) (a*q) (scale q z) (scale q v)).mp ho
    have hup := (power_up (OldGen G 1) (k*q) (a*q) (scale q z) (scale q v)).mpr hp
    exact (old_literal G 1 k a z v).mpr
      ((power_up (OldGen G 1) k a z v).mp (h k a z v q hq hup))
  intro k a z v q hq hp
  have h1 := (literal_intersection_powers G (fun t => t=f) 1 (k*q) (a*q) (scale q z) (scale q v)).mp hp
  have ho := (old_literal G 1 (k*q) (a*q) (scale q z) (scale q v)).mpr
    ((power_up (OldGen G 1) (k*q) (a*q) (scale q z) (scale q v)).mp h1.1)
  have hb := (b_literal (fun t => t=f) 1 (k*q) (a*q) (scale q z) (scale q v)).mpr
    ((power_up (BGen (fun t => t=f) 1) (k*q) (a*q) (scale q z) (scale q v)).mp h1.2)
  have hJ := weighted_leaf G f hOld k a z v q hq
    ((power_identity G (fun t => t=f) 1 (k*q) (a*q) (scale q z) (scale q v)).mpr ⟨ho,hb⟩)
  have h2 := (power_identity G (fun t => t=f) 1 k a z v).mp hJ
  exact (literal_intersection_powers G (fun t => t=f) 1 k a z v).mpr
    ⟨(power_up (OldGen G 1) k a z v).mpr ((old_literal G 1 k a z v).mp h2.1),
     (power_up (BGen (fun t => t=f) 1) k a z v).mpr ((b_literal (fun t => t=f) 1 k a z v).mp h2.2)⟩

end WeightedLeaf8

#print axioms WeightedLeaf8.old_count
#print axioms WeightedLeaf8.fresh_mono
#print axioms WeightedLeaf8.joined_extract
#print axioms WeightedLeaf8.joined_build
#print axioms WeightedLeaf8.power_identity
#print axioms WeightedLeaf8.bmem_one
#print axioms WeightedLeaf8.normal_join_one
#print axioms WeightedLeaf8.principal_power
#print axioms WeightedLeaf8.principal_normal
#print axioms WeightedLeaf8.weighted_leaf

#print axioms WeightedLeaf8.power_one
#print axioms WeightedLeaf8.power_up
#print axioms WeightedLeaf8.old_literal
#print axioms WeightedLeaf8.b_literal
#print axioms WeightedLeaf8.join_literal
#print axioms WeightedLeaf8.joined_up_inter
#print axioms WeightedLeaf8.literal_intersection_powers
#print axioms WeightedLeaf8.literal_q211
