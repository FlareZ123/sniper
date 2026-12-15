import Std

namespace SquareTails

-- A tail at offset a contains a + n*n for integer n >= f a >= 1.
def Disjoint (A : Int → Prop) (f : Int → Int) : Prop :=
  ∀ a b n m : Int, A a → A b → f a ≤ n → f b ≤ m →
    a + n*n = b + m*m → a = b

-- Same residue offsets have an explicit two-step collision.
theorem collision (a b k : Int) (h : b - a = 4*k) :
    a + (k+1)*(k+1) = b + (k-1)*(k-1) := by
  simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub, Int.one_mul, Int.mul_one]
  omega

private theorem residue_bound (A : Int → Prop) (f : Int → Int)
    (_hf : ∀ a, A a → 1 ≤ f a) (hd : Disjoint A f) (r : Int) :
    ∃ L : Int, ∀ a, A a → a % 4 = r → a + f a * f a ≤ 0 → L ≤ a := by
  classical
  by_cases hb : ∃ b : Int, A b ∧ b % 4 = r
  · obtain ⟨b, hb, hbr⟩ := hb
    let K := max 8 (max (-b) (f b + 1))
    refine ⟨b - 4*K, ?_⟩
    intro a ha har hlow
    apply Classical.byContradiction; intro hlt
    let k := (b-a)/4
    have heq : b-a = 4*k := by dsimp [k]; omega
    have hk : K < k := by omega
    have hk8 : 8 ≤ k := by dsimp [K] at hk; omega
    have hkb : -b ≤ k := by dsimp [K] at hk; omega
    have hkm : f b ≤ k-1 := by dsimp [K] at hk; omega
    have hkn : f a ≤ k+1 := by
      apply Classical.byContradiction; intro hc
      have H : 5 * f a ≤ f a * f a :=
        Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      omega
    have hab := hd a b (k+1) (k-1) ha hb hkn hkm (collision a b k heq)
    omega
  · exact ⟨0, fun a ha hr _ => False.elim (hb ⟨a,ha,hr⟩)⟩

-- Stronger than the source: the union of any such disjoint family is bounded below.
theorem bounded_union (A : Int → Prop) (f : Int → Int)
    (hf : ∀ a, A a → 1 ≤ f a) (hd : Disjoint A f) :
    ∃ L : Int, ∀ a n : Int, A a → f a ≤ n → L ≤ a+n*n := by
  obtain ⟨l0,h0⟩ := residue_bound A f hf hd 0
  obtain ⟨l1,h1⟩ := residue_bound A f hf hd 1
  obtain ⟨l2,h2⟩ := residue_bound A f hf hd 2
  obtain ⟨l3,h3⟩ := residue_bound A f hf hd 3
  refine ⟨min 0 (min l0 (min l1 (min l2 l3))), ?_⟩
  intro a n ha hn
  have hfa := hf a ha
  have hsq : f a*f a ≤ n*n := calc
    f a*f a ≤ n*f a := Int.mul_le_mul_of_nonneg_right hn (by omega)
    _ ≤ n*n := Int.mul_le_mul_of_nonneg_left hn (by omega)
  have hnn : 0 ≤ n*n := Int.mul_nonneg (by omega) (by omega)
  by_cases hp : 0 ≤ a+n*n
  · omega
  · have hlo : a+f a*f a ≤ 0 := by omega
    have hr : a%4=0 ∨ a%4=1 ∨ a%4=2 ∨ a%4=3 := by omega
    rcases hr with hr|hr|hr|hr
    · have h := h0 a ha hr hlo; omega
    · have h := h1 a ha hr hlo; omega
    · have h := h2 a ha hr hlo; omega
    · have h := h3 a ha hr hlo; omega

-- Exact source-level impossibility. Offset uniqueness suffices.
theorem no_unique_representation (A : Int → Prop) (f : Int → Int)
    (hf : ∀ a, A a → 1 ≤ f a) (hd : Disjoint A f) :
    ¬ (∀ z : Int, ∃ a n : Int, A a ∧ f a ≤ n ∧ a+n*n=z) := by
  intro hc
  obtain ⟨L,hL⟩ := bounded_union A f hf hd
  obtain ⟨a,n,ha,hn,heq⟩ := hc (L-1)
  have H := hL a n ha hn
  omega

-- Every intersection of distinct offsets in [-H,H] is <= H+4H^2.
private theorem square_gap (n m : Int) (h : m < n) (hm : 0 ≤ m) :
    n+m ≤ n*n-m*m := by
  have h1 : 1 ≤ n-m := by omega
  have h2 : 0 ≤ n+m := by omega
  have hh := Int.mul_le_mul_of_nonneg_right h1 h2
  simp only [Int.one_mul, Int.sub_mul, Int.mul_add] at hh
  rw [Int.mul_comm m n] at hh
  omega

theorem pair_bound (a b n m H : Int) (hH : 0 ≤ H)
    (ha : -H ≤ a ∧ a ≤ H) (hb : -H ≤ b ∧ b ≤ H)
    (hn : 1 ≤ n) (hm : 1 ≤ m) (hne : a ≠ b)
    (he : a+n*n = b+m*m) : a+n*n ≤ H+(2*H)*(2*H) := by
  have hnm : n ≠ m := by
    intro h; subst m; omega
  have hbound : n ≤ 2*H := by
    by_cases h : m<n
    · have hgap := square_gap n m h (by omega)
      omega
    · have hgap := square_gap m n (by omega) (by omega)
      omega
  have hs : n*n ≤ (2*H)*(2*H) := calc
    n*n ≤ (2*H)*n := Int.mul_le_mul_of_nonneg_right hbound (by omega)
    _ ≤ (2*H)*(2*H) := Int.mul_le_mul_of_nonneg_left hbound (by omega)
  omega

def Rep (a k z : Int) : Prop := ∃ n : Int, k ≤ n ∧ a+n*n=z

def AtMostTwo (A : Int → Prop) (f : Int → Int) : Prop :=
  ∀ a b c z, A a → A b → A c → a ≠ b → a ≠ c → b ≠ c →
    Rep a (f a) z → Rep b (f b) z → Rep c (f c) z → False

def Add (A : Int → Prop) (b : Int) : Int → Prop := fun a => A a ∨ a=b

def Cut (f : Int → Int) (b F : Int) : Int → Int := fun a => if a=b then F else f a

-- At a fresh offset x-F^2, only its first point can lie below the second-point threshold.
theorem first_or_late (x F z : Int) (hF : 1 ≤ F) (hr : Rep (x-F*F) F z) :
    z=x ∨ x+2*F+1 ≤ z := by
  obtain ⟨n,hn,he⟩ := hr
  by_cases h : n=F
  · subst n; left; omega
  · right
    have H := square_gap n F (by omega) (by omega)
    omega

-- The exact one-stage invariant: choose the second new point above all prior pair intersections.
theorem extend_two (A : Int → Prop) (f : Int → Int) (x F H : Int)
    (hH : 0 ≤ H) (hF : 1 ≤ F)
    (hf : ∀ a, A a → 1 ≤ f a)
    (hb : ∀ a, A a → -H ≤ a ∧ a ≤ H)
    (h2 : AtMostTwo A f)
    (hx : ∀ a, A a → ¬Rep a (f a) x)
    (hnew : x-F*F < -H)
    (hlate : H+(2*H)*(2*H) < x+2*F+1) :
    AtMostTwo (Add A (x-F*F)) (Cut f (x-F*F) F) := by
  let d := x-F*F
  have hd : ¬A d := by
    intro ha
    have H := hb d ha
    dsimp [d] at H
    omega
  have oldcut : ∀ a, A a → Cut f d F a=f a := by
    intro a ha
    have hne : a ≠ d := by intro h; subst a; exact hd ha
    simp [Cut,hne]
  have two_old : ∀ a b z, A a → A b → a ≠ b →
      Rep a (Cut f d F a) z → Rep b (Cut f d F b) z →
      Rep d (Cut f d F d) z → False := by
    intro a b z ha hb' hab hra hrb hrd
    rw [oldcut a ha] at hra
    rw [oldcut b hb'] at hrb
    have Hrd : Rep (x-F*F) F z := by
      simpa [Cut,d] using hrd
    rcases first_or_late x F z hF Hrd with h|h
    · subst z; exact hx a ha hra
    · obtain ⟨n,hn,he⟩ := hra
      obtain ⟨m,hm,he'⟩ := hrb
      have H := pair_bound a b n m H hH (hb a ha) (hb b hb')
        (Int.le_trans (hf a ha) hn) (Int.le_trans (hf b hb') hm) hab (he.trans he'.symm)
      omega
  intro a b c z ha hb' hc hab hac hbc hra hrb hrc
  rcases ha with ha|ha
  · rcases hb' with hb'|hb'
    · rcases hc with hc|hc
      · rw [oldcut a ha] at hra
        rw [oldcut b hb'] at hrb
        rw [oldcut c hc] at hrc
        exact h2 a b c z ha hb' hc hab hac hbc hra hrb hrc
      · subst c; exact two_old a b z ha hb' hab hra hrb hrc
    · subst b
      rcases hc with hc|hc
      · exact two_old a c z ha hc hac hra hrc hrb
      · subst c; exact hbc rfl
  · subst a
    rcases hb' with hb'|hb'
    · rcases hc with hc|hc
      · exact two_old b c z hb' hc hbc hrb hrc hra
      · subst c; exact hac rfl
    · subst b; exact hab rfl

-- An arbitrary threshold T can be enforced in the same finite extension.
theorem choose_cutoff (x H T : Int) (hH : 0 ≤ H) :
    ∃ F : Int, 1 ≤ F ∧ x-F*F < -H ∧
      H+(2*H)*(2*H) < x+2*F+1 ∧ T < x+2*F+1 := by
  let F := 2+H+(2*H)*(2*H)+max 0 x+max 0 (-x)+max 0 T
  have hsq : 0 ≤ (2*H)*(2*H) := Int.mul_nonneg (by omega) (by omega)
  have hF : 1 ≤ F := by dsimp [F]; omega
  have hF2 : F ≤ F*F := by
    have hh := Int.mul_le_mul_of_nonneg_right hF (by omega : 0 ≤ F)
    simpa using hh
  refine ⟨F,hF,?_,?_,?_⟩ <;> dsimp [F] at hF2 ⊢ <;> omega

def UniqueNonpos (A : Int → Prop) (f : Int → Int) : Prop :=
  ∀ a b z, z ≤ 0 → A a → A b → Rep a (f a) z → Rep b (f b) z → a=b

theorem extend_nonpos (A : Int → Prop) (f : Int → Int) (x F : Int)
    (hF : 1 ≤ F) (hfresh : ¬A (x-F*F))
    (hu : UniqueNonpos A f) (hx : ∀ a, A a → ¬Rep a (f a) x)
    (hlate : 0 < x+2*F+1) :
    UniqueNonpos (Add A (x-F*F)) (Cut f (x-F*F) F) := by
  let d := x-F*F
  have oldcut : ∀ a, A a → Cut f d F a=f a := by
    intro a ha
    have hne : a ≠ d := by intro h; subst a; exact hfresh ha
    simp [Cut,hne]
  have bad : ∀ a z, z ≤ 0 → A a → Rep a (Cut f d F a) z →
      Rep d (Cut f d F d) z → False := by
    intro a z hz ha hra hrd
    rw [oldcut a ha] at hra
    have Hrd : Rep (x-F*F) F z := by simpa [Cut,d] using hrd
    rcases first_or_late x F z hF Hrd with h|h
    · subst z; exact hx a ha hra
    · omega
  intro a b z hz ha hb hra hrb
  rcases ha with ha|ha
  · rcases hb with hb|hb
    · rw [oldcut a ha] at hra
      rw [oldcut b hb] at hrb
      exact hu a b z hz ha hb hra hrb
    · subst b; exact False.elim (bad a z hz ha hra hrb)
  · subst a
    rcases hb with hb|hb
    · exact False.elim (bad b z hz hb hrb hra)
    · exact hb.symm

structure State where
  A : Int → Prop
  f : Int → Int
  H : Int
  hH : 0 ≤ H
  hf : ∀ a, A a → 1 ≤ f a
  hb : ∀ a, A a → -H ≤ a ∧ a ≤ H
  h2 : AtMostTwo A f
  hu : UniqueNonpos A f

def State.Covers (S : State) (z : Int) : Prop := ∃ a, S.A a ∧ Rep a (S.f a) z

def State.Extends (S T : State) : Prop := ∀ a, S.A a → T.A a ∧ T.f a=S.f a

theorem State.Extends.refl (S : State) : S.Extends S := fun _ h => ⟨h,rfl⟩

theorem State.Extends.trans {S T U : State} (h : S.Extends T) (h' : T.Extends U) : S.Extends U := by
  intro a ha
  obtain ⟨ht,he⟩ := h a ha
  obtain ⟨hu,he'⟩ := h' a ht
  exact ⟨hu,he'.trans he⟩

theorem State.Extends.covers {S T : State} (h : S.Extends T) {z : Int} (hz : S.Covers z) : T.Covers z := by
  obtain ⟨a,ha,hr⟩ := hz
  obtain ⟨ha',he⟩ := h a ha
  exact ⟨a,ha',he ▸ hr⟩

private def emptyState : State where
  A := fun _ => False
  f := fun _ => 1
  H := 0
  hH := by decide
  hf := fun _ ha => False.elim ha
  hb := fun _ ha => False.elim ha
  h2 := fun _ _ _ _ ha => False.elim ha
  hu := fun _ _ _ _ ha => False.elim ha

-- A legal finite extension exists and covers the specified target.
theorem extend_exists (S : State) (x : Int) : ∃ T : State, S.Extends T ∧ T.Covers x := by
  classical
  by_cases hx : S.Covers x
  · exact ⟨S, State.Extends.refl S, hx⟩
  · obtain ⟨F,hF,hnew,hlate,hpos⟩ := choose_cutoff x S.H 0 S.hH
    let b := x-F*F
    have hfresh : ¬S.A b := by
      intro ha
      have H := S.hb b ha
      dsimp [b] at H
      omega
    have huncovered : ∀ a, S.A a → ¬Rep a (S.f a) x := by
      intro a ha hr; exact hx ⟨a,ha,hr⟩
    let T : State := {
      A := Add S.A b
      f := Cut S.f b F
      H := max S.H (-b)
      hH := by have H := S.hH; omega
      hf := by
        intro a ha
        rcases ha with ha|ha
        · have hne : a ≠ b := by intro h; subst a; exact hfresh ha
          simpa [Cut,hne] using S.hf a ha
        · subst a; simpa [Cut] using hF
      hb := by
        intro a ha
        rcases ha with ha|ha
        · have H := S.hb a ha; omega
        · subst a
          have H := S.hH
          dsimp [b] at hnew ⊢
          omega
      h2 := extend_two S.A S.f x F S.H S.hH hF S.hf S.hb S.h2 huncovered hnew hlate
      hu := extend_nonpos S.A S.f x F hF hfresh S.hu huncovered hpos
    }
    refine ⟨T,?_,?_⟩
    · intro a ha
      have hne : a ≠ b := by intro h; subst a; exact hfresh ha
      exact ⟨Or.inl ha,by simp [T,Cut,hne]⟩
    · refine ⟨b,Or.inr rfl,F,?_,?_⟩
      · simp [T,Cut]
      · dsimp [b]; omega

noncomputable def step (S : State) (x : Int) : State := Classical.choose (extend_exists S x)

theorem step_extends (S : State) (x : Int) : S.Extends (step S x) := (Classical.choose_spec (extend_exists S x)).1

theorem step_covers (S : State) (x : Int) : (step S x).Covers x := (Classical.choose_spec (extend_exists S x)).2

-- Visit 0,+1,-1,+2,-2,... (two targets per index, 0 twice harmlessly).
noncomputable def stage : Nat → State
  | 0 => emptyState
  | n+1 => step (step (stage n) (Int.ofNat n)) (-(Int.ofNat n))

theorem stage_succ_extends (n : Nat) : (stage n).Extends (stage (n+1)) :=
  (step_extends (stage n) (Int.ofNat n)).trans (step_extends _ _)

theorem stage_extends (i j : Nat) (h : i ≤ j) : (stage i).Extends (stage j) := by
  induction j with
  | zero =>
    have hi : i=0 := by omega
    subst i
    exact State.Extends.refl _
  | succ j ih =>
    by_cases h' : i ≤ j
    · exact (ih h').trans (stage_succ_extends j)
    · have he : i=j+1 := by omega
      subst i; exact State.Extends.refl _

def limitA (a : Int) : Prop := ∃ i : Nat, (stage i).A a

noncomputable def limitF (a : Int) : Int := by
  classical
  exact if h : limitA a then (stage (Classical.choose h)).f a else 1

theorem limit_agrees (i : Nat) (a : Int) (ha : (stage i).A a) : limitF a = (stage i).f a := by
  classical
  have h : limitA a := ⟨i,ha⟩
  unfold limitF
  rw [dite_eq_left h]
  let j := Classical.choose h
  have hj : (stage j).A a := Classical.choose_spec h
  by_cases hle : i≤j
  · exact (stage_extends i j hle a ha).2
  · exact (stage_extends j i (by omega) a hj).2.symm

-- The elementary sharpness theorem, including the complete infinite construction.
-- The arbitrarily sparse quantitative strengthening in the manuscript uses sieve theory.
theorem exists_cover_two : ∃ (A : Int → Prop) (f : Int → Int),
    (∀ a, A a → 1 ≤ f a) ∧ AtMostTwo A f ∧ UniqueNonpos A f ∧
    (∀ z : Int, ∃ a, A a ∧ Rep a (f a) z) := by
  refine ⟨limitA,limitF,?_,?_,?_,?_⟩
  · intro a ha
    obtain ⟨i,hi⟩ := ha
    rw [limit_agrees i a hi]
    exact (stage i).hf a hi
  · intro a b c z ha hb hc hab hac hbc hra hrb hrc
    obtain ⟨i,hi⟩ := ha
    obtain ⟨j,hj⟩ := hb
    obtain ⟨k,hk⟩ := hc
    let m := max i (max j k)
    have him : (stage m).A a := (stage_extends i m (by dsimp [m]; omega) a hi).1
    have hjm : (stage m).A b := (stage_extends j m (by dsimp [m]; omega) b hj).1
    have hkm : (stage m).A c := (stage_extends k m (by dsimp [m]; omega) c hk).1
    rw [limit_agrees m a him] at hra
    rw [limit_agrees m b hjm] at hrb
    rw [limit_agrees m c hkm] at hrc
    exact (stage m).h2 a b c z him hjm hkm hab hac hbc hra hrb hrc
  · intro a b z hz ha hb hra hrb
    obtain ⟨i,hi⟩ := ha
    obtain ⟨j,hj⟩ := hb
    let m := max i j
    have him : (stage m).A a := (stage_extends i m (by dsimp [m]; omega) a hi).1
    have hjm : (stage m).A b := (stage_extends j m (by dsimp [m]; omega) b hj).1
    rw [limit_agrees m a him] at hra
    rw [limit_agrees m b hjm] at hrb
    exact (stage m).hu a b z hz him hjm hra hrb
  · intro z
    let n := if 0 ≤ z then z.toNat else (-z).toNat
    have H : (stage (n+1)).Covers z := by
      by_cases hz : 0 ≤ z
      · have he : z=Int.ofNat n := by dsimp [n]; simp [hz]; omega
        rw [he]
        exact (step_extends _ _).covers (step_covers _ _)
      · have he : z=-(Int.ofNat n) := by dsimp [n]; simp [hz]; omega
        rw [he]
        exact step_covers _ _
    obtain ⟨a,ha,hr⟩ := H
    exact ⟨a,⟨n+1,ha⟩,by rw [limit_agrees (n+1) a ha]; exact hr⟩

#print axioms SquareTails.collision
#print axioms SquareTails.bounded_union
#print axioms SquareTails.no_unique_representation
#print axioms SquareTails.pair_bound
#print axioms SquareTails.first_or_late
#print axioms SquareTails.extend_two
#print axioms SquareTails.choose_cutoff
#print axioms SquareTails.extend_nonpos
#print axioms SquareTails.exists_cover_two

end SquareTails
