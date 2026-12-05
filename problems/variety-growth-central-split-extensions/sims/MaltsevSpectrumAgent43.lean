import Std

namespace MaltsevSpectrumAgent43

universe u v w

structure MalcevLaw {A : Type u} (p : A → A → A → A) : Prop where
  left : ∀ x y, p x y y = x
  right : ∀ x y, p x x y = y

structure Cong {A : Type u} (p : A → A → A → A) (e : A → A → Prop) : Prop where
  refl : ∀ x, e x x
  symm : ∀ {x y}, e x y → e y x
  trans : ∀ {x y z}, e x y → e y z → e x z
  compat : ∀ {x x' y y' z z'}, e x x' → e y y' → e z z' → e (p x y z) (p x' y' z')

def ImageRel {A : Type u} {B : Type v} (f : A → B) (e : A → A → Prop) (b c : B) : Prop :=
  ∃ x y, e x y ∧ f x = b ∧ f y = c

def Hom {A : Type u} {B : Type v} (p : A → A → A → A) (q : B → B → B → B) (f : A → B) : Prop :=
  ∀ x y z, f (p x y z) = q (f x) (f y) (f z)

/-- Image congruence classes have full lifts through every preimage point. -/
theorem image_lift {A : Type u} {B : Type v} {p : A → A → A → A} {q : B → B → B → B}
    (hp : MalcevLaw p) (hq : MalcevLaw q) {f : A → B} (hf : Hom p q f)
    {e : A → A → Prop} (he : Cong p e) (x : A) (b : B)
    (h : ImageRel f e (f x) b) : ∃ y, e x y ∧ f y = b := by
  obtain ⟨u, v, huv, hu, hv⟩ := h
  refine ⟨p x u v, ?_, ?_⟩
  · have hc := he.compat (he.refl x) (he.refl u) huv
    rw [hp.left] at hc
    exact hc
  · rw [hf, hu, hv, hq.right]

/-- Direct images of congruences under surjective homomorphisms are congruences. -/
theorem image_cong {A : Type u} {B : Type v} {p : A → A → A → A} {q : B → B → B → B}
    (hp : MalcevLaw p) (hq : MalcevLaw q) {f : A → B} (hf : Hom p q f)
    (hs : ∀ b, ∃ a, f a = b) {e : A → A → Prop} (he : Cong p e) : Cong q (ImageRel f e) := by
  constructor
  · intro b
    obtain ⟨a, ha⟩ := hs b
    exact ⟨a, a, he.refl a, ha, ha⟩
  · intro b c h
    obtain ⟨a, a', haa', h1, h2⟩ := h
    exact ⟨a', a, he.symm haa', h2, h1⟩
  · intro b c d hbc hcd
    obtain ⟨a, a', haa', h1, h2⟩ := hbc
    have hl : ImageRel f e (f a') d := by simpa [h2] using hcd
    obtain ⟨a'', ha'a'', h3⟩ := image_lift hp hq hf he a' d hl
    exact ⟨a, a'', he.trans haa' ha'a'', h1, h3⟩
  · intro b b' c c' d d' hb hc hd
    obtain ⟨a, a', haa', h1, h1'⟩ := hb
    obtain ⟨u, u', huu', h2, h2'⟩ := hc
    obtain ⟨v, v', hvv', h3, h3'⟩ := hd
    refine ⟨p a u v, p a' u' v', he.compat haa' huu' hvv', ?_, ?_⟩
    · rw [hf, h1, h2, h3]
    · rw [hf, h1', h2', h3']

def Compose {A : Type u} (e g : A → A → Prop) (x z : A) : Prop := ∃ y, e x y ∧ g y z

def Meet {A : Type u} (e g : A → A → Prop) (x z : A) : Prop := e x z ∧ g x z

/-- Congruences permute, by the explicit Mal'cev rectangularity witness. -/
theorem commute {A : Type u} {p : A → A → A → A} (hp : MalcevLaw p)
    {e g : A → A → Prop} (he : Cong p e) (hg : Cong p g) {x z : A}
    (h : Compose e g x z) : Compose g e x z := by
  obtain ⟨y, hxy, hyz⟩ := h
  refine ⟨p x y z, ?_, ?_⟩
  · have hc := hg.compat (hg.refl x) (hg.refl y) hyz
    rw [hp.left] at hc
    exact hc
  · have hc := he.compat hxy (he.refl y) (he.refl z)
    rw [hp.right] at hc
    exact hc

/-- Composed congruences are congruences, hence the least upper bound. -/
theorem compose_cong {A : Type u} {p : A → A → A → A} (hp : MalcevLaw p)
    {e g : A → A → Prop} (he : Cong p e) (hg : Cong p g) : Cong p (Compose e g) := by
  constructor
  · intro x
    exact ⟨x, he.refl x, hg.refl x⟩
  · intro x z h
    obtain ⟨y, hxy, hyz⟩ := h
    exact commute hp hg he ⟨y, hg.symm hyz, he.symm hxy⟩
  · intro x y z hxy hyz
    obtain ⟨u, hxu, huy⟩ := hxy
    obtain ⟨v, hyv, hvz⟩ := hyz
    obtain ⟨w, huw, hwv⟩ := commute hp hg he (x := u) (z := v) ⟨y, huy, hyv⟩
    exact ⟨w, he.trans hxu huw, hg.trans hwv hvz⟩
  · intro x x' y y' z z' hx hy hz
    obtain ⟨u, hxu, hux'⟩ := hx
    obtain ⟨v, hyv, hvy'⟩ := hy
    obtain ⟨w, hzw, hwz'⟩ := hz
    exact ⟨p u v w, he.compat hxu hyv hzw, hg.compat hux' hvy' hwz'⟩

/-- Images preserve composition; the difficult inclusion uses class lifting. -/
theorem image_compose {A : Type u} {B : Type v} {p : A → A → A → A} {q : B → B → B → B}
    (hp : MalcevLaw p) (hq : MalcevLaw q) {f : A → B} (hf : Hom p q f)
    {e g : A → A → Prop} (hg : Cong p g) (b c : B) :
    ImageRel f (Compose e g) b c ↔ Compose (ImageRel f e) (ImageRel f g) b c := by
  constructor
  · intro h
    obtain ⟨x, z, h, h1, h2⟩ := h
    obtain ⟨y, hxy, hyz⟩ := h
    exact ⟨f y, ⟨x, y, hxy, h1, rfl⟩, ⟨y, z, hyz, rfl, h2⟩⟩
  · intro h
    obtain ⟨d, hbd, hdc⟩ := h
    obtain ⟨x, y, hxy, h1, h2⟩ := hbd
    have hl : ImageRel f g (f y) c := by simpa [h2] using hdc
    obtain ⟨z, hyz, h3⟩ := image_lift hp hq hf hg y c hl
    exact ⟨x, z, ⟨y, hxy, hyz⟩, h1, h3⟩

/-- Modular law (join is relational composition for permuting congruences). -/
theorem modular_law {A : Type u} {p : A → A → A → A}
    {e g h : A → A → Prop} (hh : Cong p h) (hle : ∀ x y, e x y → h x y) (x z : A) :
    Meet (Compose e g) h x z ↔ Compose e (Meet g h) x z := by
  constructor
  · intro hc
    obtain ⟨⟨y, hxy, hyz⟩, hxz⟩ := hc
    exact ⟨y, hxy, hyz, hh.trans (hh.symm (hle x y hxy)) hxz⟩
  · intro hc
    obtain ⟨y, hxy, hyz, hyz'⟩ := hc
    exact ⟨⟨y, hxy, hyz⟩, hh.trans (hle x y hxy) hyz'⟩

/-- Private forks yield a Cartesian product of local class choices. -/
def PointwiseClosed {I : Type u} {A : I → Type v} (p : ∀ i, A i → A i → A i → A i)
    (R : (∀ i, A i) → Prop) : Prop := ∀ x y z, R x → R y → R z → R (fun i => p i (x i) (y i) (z i))

theorem private_fork_replace {I : Type u} {A : I → Type v} {p : ∀ i, A i → A i → A i → A i}
    (hp : ∀ i, MalcevLaw (p i)) {R : (∀ i, A i) → Prop} (hR : PointwiseClosed p R)
    (i : I) (x r s : ∀ j, A j) (hx : R x) (hr : R r) (hs : R s)
    (hxi : x i = r i) (hrest : ∀ j, j ≠ i → r j = s j) :
    ∃ y, R y ∧ y i = s i ∧ ∀ j, j ≠ i → y j = x j := by
  refine ⟨fun j => p j (x j) (r j) (s j), hR x r s hx hr hs, ?_, ?_⟩
  · change p i (x i) (r i) (s i) = s i
    rw [hxi, (hp i).right]
  · intro j hj
    change p j (x j) (r j) (s j) = x j
    rw [hrest j hj, (hp j).left]

/-- A list of distinct private forks can be applied simultaneously, not just one at a time. -/
theorem private_forks_patch {I : Type u} {A : I → Type v} {p : ∀ i, A i → A i → A i → A i}
    (hp : ∀ i, MalcevLaw (p i)) {R : (∀ i, A i) → Prop} (hR : PointwiseClosed p R)
    (is : List I) (hnd : is.Nodup) (x t : ∀ j, A j) (hx : R x)
    (hf : ∀ i, i ∈ is → ∃ r s, R r ∧ R s ∧ r i = x i ∧ s i = t i ∧ ∀ j, j ≠ i → r j = s j) :
    ∃ y, R y ∧ (∀ i, i ∈ is → y i = t i) ∧ (∀ i, i ∉ is → y i = x i) := by
  induction is with
  | nil => exact ⟨x, hx, by simp, by simp⟩
  | cons i is ih =>
    have hni : i ∉ is := (List.nodup_cons.mp hnd).1
    have hn : is.Nodup := (List.nodup_cons.mp hnd).2
    have hft : ∀ j, j ∈ is → ∃ r s, R r ∧ R s ∧ r j = x j ∧ s j = t j ∧ ∀ k, k ≠ j → r k = s k := by
      intro j hj
      exact hf j (List.mem_cons_of_mem _ hj)
    obtain ⟨w, hw, hwt, hwx⟩ := ih hn hft
    obtain ⟨r, s, hr, hs, hri, hsi, hrest⟩ := hf i (by simp)
    obtain ⟨y, hy, hyi, hyw⟩ := private_fork_replace hp hR i w r s hw hr hs ((hwx i hni).trans hri.symm) hrest
    refine ⟨y, hy, ?_, ?_⟩
    · intro j hj
      rcases List.mem_cons.mp hj with hji | hj'
      · subst j
        exact hyi.trans hsi
      · have hji : j ≠ i := by intro he; subst j; exact hni hj'
        exact (hyw j hji).trans (hwt j hj')
    · intro j hj
      have hji : j ≠ i := by intro he; subst j; exact hj (by simp)
      have hj' : j ∉ is := by intro hm; exact hj (List.mem_cons_of_mem _ hm)
      exact (hyw j hji).trans (hwx j hj')

/-- If two term functions agree at all earlier coordinates, duplication restriction
keeps the fork because ordered duplication preserves the strict order. -/
theorem restrict_fork {I : Type u} {J : Type v} {A : Type w} [LT I] [LT J]
    (d : I → J) (hd : ∀ x y, x < y → d x < d y) (i : I)
    (f g : J → A) (h : ∀ j, j < d i → f j = g j) (hne : f (d i) ≠ g (d i)) :
    (∀ j, j < i → f (d j) = g (d j)) ∧ f (d i) ≠ g (d i) :=
  ⟨fun j hj => h (d j) (hd j i hj), hne⟩

/-- The nonuniform three-element Mal'cev algebra. -/
inductive Three where
  | off | on0 | on1
  deriving DecidableEq, Repr

def act : Three → Bool
  | .off => false
  | _ => true

def bit : Three → Bool
  | .on1 => true
  | _ => false

def pack (a b : Bool) : Three := if a then if b then .on1 else .on0 else .off

def p3 (x y z : Three) : Three := pack (act x ^^ act y ^^ act z) (bit x ^^ bit y ^^ bit z)

theorem p3_malcev : MalcevLaw p3 := by
  constructor <;> intro x y <;> cases x <;> cases y <;> decide

theorem p3_act (x y z : Three) : act (p3 x y z) = (act x ^^ act y ^^ act z) := by
  cases x <;> cases y <;> cases z <;> decide

theorem p3_bit (x y z : Three) : bit (p3 x y z) = ((act x ^^ act y ^^ act z) && (bit x ^^ bit y ^^ bit z)) := by
  cases x <;> cases y <;> cases z <;> decide

/-- Uniform active bits stay uniform; in the analytic count this is the odd parity condition. -/
theorem p3_uniform (a b c t : Bool) :
    p3 (pack a t) (pack b t) (pack c t) = pack (a ^^ b ^^ c) t := by
  cases a <;> cases b <;> cases c <;> cases t <;> decide

/-- Transfer a difference between two operations of the same activity to a new activity. -/
theorem p3_transfer (x y z : Three) (h : act x = act y) :
    act (p3 x y z) = act z ∧ (bit (p3 x y z) ^^ bit z) = (act z && (bit x ^^ bit y)) := by
  cases x <;> cases y <;> cases z <;> simp_all [p3, pack, act, bit]

/-- With two active and one inactive input the displayed term pair realizes the even difference. -/
theorem p3_pair_witness (x y z : Three) (hx : act x = true) (hy : act y = true) (hz : act z = false) :
    act (p3 (p3 x y z) z x) = act y ∧
    (bit (p3 (p3 x y z) z x) ^^ bit y) = (bit x ^^ bit y) := by
  cases x <;> cases y <;> cases z <;> simp_all [p3, pack, act, bit]

inductive T (n : Nat) where
  | var : Fin n → T n
  | node : T n → T n → T n → T n

def T.eval {n : Nat} (x : Fin n → Three) : T n → Three
  | .var i => x i
  | .node a b c => p3 (a.eval x) (b.eval x) (c.eval x)

def T.parity {n : Nat} (x : Fin n → Bool) : T n → Bool
  | .var i => x i
  | .node a b c => a.parity x ^^ b.parity x ^^ c.parity x

/-- The quotient activity of every term is its Boolean linear parity tree. -/
theorem T.eval_act {n : Nat} (x : Fin n → Three) (t : T n) :
    act (t.eval x) = t.parity (fun i => act (x i)) := by
  induction t with
  | var i => rfl
  | node a b c ha hb hc => simp [T.eval, T.parity, p3_act, ha, hb, hc]

/-- All parity trees have odd total coefficient parity, hence never the zero linear form. -/
theorem T.parity_ones {n : Nat} (t : T n) : t.parity (fun _ => true) = true := by
  induction t with
  | var i => rfl
  | node a b c ha hb hc => simp [T.parity, ha, hb, hc]

/-- On uniform active bits every term is forced; at the all-active row no gating occurs. -/
theorem T.eval_uniform {n : Nat} (x : Fin n → Bool) (b : Bool) (t : T n) :
    t.eval (fun i => pack (x i) b) = pack (t.parity x) b := by
  induction t with
  | var i => rfl
  | node a c d ha hc hd => simp [T.eval, T.parity, ha, hc, hd, p3_uniform]

theorem T.eval_all_active {n : Nat} (x : Fin n → Bool) (t : T n) :
    t.eval (fun i => pack true (x i)) = pack true (t.parity x) := by
  induction t with
  | var i => rfl
  | node a b c ha hb hc =>
    change p3 (a.eval (fun i => pack true (x i))) (b.eval (fun i => pack true (x i))) (c.eval (fun i => pack true (x i))) = pack true (a.parity x ^^ b.parity x ^^ c.parity x)
    rw [ha, hb, hc]
    cases a.parity x <;> cases b.parity x <;> cases c.parity x <;> decide

#print axioms image_lift
#print axioms image_cong
#print axioms commute
#print axioms compose_cong
#print axioms image_compose
#print axioms modular_law
#print axioms private_fork_replace
#print axioms private_forks_patch
#print axioms restrict_fork
#print axioms p3_malcev
#print axioms p3_act
#print axioms p3_bit
#print axioms p3_uniform
#print axioms p3_transfer
#print axioms p3_pair_witness
#print axioms T.eval_act
#print axioms T.parity_ones
#print axioms T.eval_uniform
#print axioms T.eval_all_active

end MaltsevSpectrumAgent43
