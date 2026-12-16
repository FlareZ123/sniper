import Std

/-! Abstract aligned-state projection lemmas for three-clique cops and robbers.
The only game interface is the safety, initial-state and legal-response
properties of the true nonwinning positions. No finite graph census is
encoded by this file. -/
namespace LocalSupport38

inductive V (A B C : Type) where
  | a : A → V A B C
  | b : B → V A B C
  | c : C → V A B C

inductive P (A B C : Type) where
  | bc : B → C → P A B C
  | ac : A → C → P A B C
  | ab : A → B → P A B C

variable {A B C : Type}

-- Closed adjacency: the intra-clique relation includes staying put.
def adj (ab : A → B → Prop) (ac : A → C → Prop) (bc : B → C → Prop) :
    V A B C → V A B C → Prop
  | .a _, .a _ => True
  | .b _, .b _ => True
  | .c _, .c _ => True
  | .a a, .b b => ab a b
  | .b b, .a a => ab a b
  | .a a, .c c => ac a c
  | .c c, .a a => ac a c
  | .b b, .c c => bc b c
  | .c c, .b b => bc b c

def cop1 : P A B C → V A B C
  | .bc b _ => .b b
  | .ac a _ => .a a
  | .ab a _ => .a a

def cop2 : P A B C → V A B C
  | .bc _ c => .c c
  | .ac _ c => .c c
  | .ab _ b => .b b

def legal (ab : A → B → Prop) (ac : A → C → Prop) (bc : B → C → Prop)
    (p q : P A B C) : Prop :=
  (adj ab ac bc (cop1 p) (cop1 q) ∧ adj ab ac bc (cop2 p) (cop2 q)) ∨
  (adj ab ac bc (cop1 p) (cop2 q) ∧ adj ab ac bc (cop2 p) (cop1 q))

structure Game (A B C : Type) where
  ab : A → B → Prop
  ac : A → C → Prop
  bc : B → C → Prop
  lose : V A B C → P A B C → Prop
  safety : ∀ r p, lose r p →
    ¬ adj ab ac bc (cop1 p) r ∧ ¬ adj ab ac bc (cop2 p) r
  initial : ∀ p, ∃ r, lose r p
  response : ∀ r p q, lose r p → legal ab ac bc p q →
    ∃ r', lose r' q ∧ adj ab ac bc r r'
  b_to_c : ∀ b, ∃ c, bc b c
  c_to_b : ∀ c, ∃ b, bc b c
  a_to_b : ∀ a, ∃ b, ab a b
  a_to_c : ∀ a, ∃ c, ac a c

def X (g : Game A B C) (a : A) (b : B) (c : C) : Prop :=
  g.lose (.a a) (.bc b c)
def Y (g : Game A B C) (a : A) (b : B) : Prop :=
  ∃ c, g.lose (.b b) (.ac a c)
def Z (g : Game A B C) (a : A) (c : C) : Prop :=
  ∃ b, g.lose (.c c) (.ab a b)

-- Safety implies that any aligned losing position is in the vacant clique.
theorem vacantBC (g : Game A B C) (r : V A B C) (b : B) (c : C)
    (h : g.lose r (.bc b c)) : ∃ a, r = .a a := by
  cases r with
  | a a => exact ⟨a, rfl⟩
  | b b' => exact False.elim ((g.safety _ _ h).1 trivial)
  | c c' => exact False.elim ((g.safety _ _ h).2 trivial)

theorem vacantAC (g : Game A B C) (r : V A B C) (a : A) (c : C)
    (h : g.lose r (.ac a c)) : ∃ b, r = .b b := by
  cases r with
  | a a' => exact False.elim ((g.safety _ _ h).1 trivial)
  | b b => exact ⟨b, rfl⟩
  | c c' => exact False.elim ((g.safety _ _ h).2 trivial)

theorem vacantAB (g : Game A B C) (r : V A B C) (a : A) (b : B)
    (h : g.lose r (.ab a b)) : ∃ c, r = .c c := by
  cases r with
  | a a' => exact False.elim ((g.safety _ _ h).1 trivial)
  | b b' => exact False.elim ((g.safety _ _ h).2 trivial)
  | c c => exact ⟨c, rfl⟩

theorem x_safe (g : Game A B C) {a b c} (h : X g a b c) :
    ¬ g.ab a b ∧ ¬ g.ac a c := g.safety _ _ h

theorem y_safe (g : Game A B C) {a b} (h : Y g a b) : ¬ g.ab a b := by
  obtain ⟨c,h⟩ := h
  exact (g.safety _ _ h).1

theorem z_safe (g : Game A B C) {a c} (h : Z g a c) : ¬ g.ac a c := by
  obtain ⟨b,h⟩ := h
  exact (g.safety _ _ h).1

-- Ordinary arrival: the other cop may choose ANY vertex in its own clique.
theorem y_arrival (g : Game A B C) {x r w} (hy : Y g x r) (hw : g.ab x w)
    (c : C) : ∃ a, X g a w c ∧ g.ab a r := by
  obtain ⟨c0, hy⟩ := hy
  have hm : legal g.ab g.ac g.bc (.ac x c0) (.bc w c) := Or.inl ⟨hw,trivial⟩
  obtain ⟨v,hv,hr⟩ := g.response _ _ _ hy hm
  obtain ⟨a,rfl⟩ := vacantBC g v w c hv
  exact ⟨a,hv,hr⟩

theorem z_arrival (g : Game A B C) {x r w} (hz : Z g x r) (hw : g.ac x w)
    (b : B) : ∃ a, X g a b w ∧ g.ac a r := by
  obtain ⟨b0,hz⟩ := hz
  have hm : legal g.ab g.ac g.bc (.ab x b0) (.bc b w) := Or.inr ⟨hw,trivial⟩
  obtain ⟨v,hv,hr⟩ := g.response _ _ _ hz hm
  obtain ⟨a,rfl⟩ := vacantBC g v b w hv
  exact ⟨a,hv,hr⟩

-- Simultaneous rotation: only an existential other guard is justified.
theorem y_rotation (g : Game A B C) {x r c} (hy : Y g x r) (hc : g.ac x c) :
    ∃ b a, X g a b c ∧ g.ab a r := by
  obtain ⟨c0,hy⟩ := hy
  obtain ⟨b,hb⟩ := g.c_to_b c0
  have hm : legal g.ab g.ac g.bc (.ac x c0) (.bc b c) := Or.inr ⟨hc,hb⟩
  obtain ⟨v,hv,hr⟩ := g.response _ _ _ hy hm
  obtain ⟨a,rfl⟩ := vacantBC g v b c hv
  exact ⟨b,a,hv,hr⟩

theorem z_rotation (g : Game A B C) {x r b} (hz : Z g x r) (hb : g.ab x b) :
    ∃ c a, X g a b c ∧ g.ac a r := by
  obtain ⟨b0,hz⟩ := hz
  obtain ⟨c,hc⟩ := g.b_to_c b0
  have hm : legal g.ab g.ac g.bc (.ab x b0) (.bc b c) := Or.inl ⟨hb,hc⟩
  obtain ⟨v,hv,hr⟩ := g.response _ _ _ hz hm
  obtain ⟨a,rfl⟩ := vacantBC g v b c hv
  exact ⟨c,a,hv,hr⟩

-- Rule 4: a reachable A cop position forces responses in BOTH other cliques.
theorem x_to_y (g : Game A B C) {a b c x} (hx : X g a b c)
    (h : g.ab x b ∨ g.ac x c) : ∃ r, Y g x r ∧ g.ab a r := by
  cases h with
  | inl hb =>
    have hm : legal g.ab g.ac g.bc (.bc b c) (.ac x c) := Or.inl ⟨hb,trivial⟩
    obtain ⟨v,hv,hr⟩ := g.response _ _ _ hx hm
    obtain ⟨r,rfl⟩ := vacantAC g v x c hv
    exact ⟨r,⟨c,hv⟩,hr⟩
  | inr hc =>
    obtain ⟨c',hbc⟩ := g.b_to_c b
    have hm : legal g.ab g.ac g.bc (.bc b c) (.ac x c') := Or.inr ⟨hbc,hc⟩
    obtain ⟨v,hv,hr⟩ := g.response _ _ _ hx hm
    obtain ⟨r,rfl⟩ := vacantAC g v x c' hv
    exact ⟨r,⟨c',hv⟩,hr⟩

theorem x_to_z (g : Game A B C) {a b c x} (hx : X g a b c)
    (h : g.ab x b ∨ g.ac x c) : ∃ r, Z g x r ∧ g.ac a r := by
  cases h with
  | inl hb =>
    obtain ⟨b',hbc⟩ := g.c_to_b c
    have hm : legal g.ab g.ac g.bc (.bc b c) (.ab x b') := Or.inl ⟨hb,hbc⟩
    obtain ⟨v,hv,hr⟩ := g.response _ _ _ hx hm
    obtain ⟨r,rfl⟩ := vacantAB g v x b' hv
    exact ⟨r,⟨b',hv⟩,hr⟩
  | inr hc =>
    have hm : legal g.ab g.ac g.bc (.bc b c) (.ab x b) := Or.inr ⟨trivial,hc⟩
    obtain ⟨v,hv,hr⟩ := g.response _ _ _ hx hm
    obtain ⟨r,rfl⟩ := vacantAB g v x b hv
    exact ⟨r,⟨b,hv⟩,hr⟩

-- Each initial core cop pair admits a losing start in the vacant core.
theorem x_initial (g : Game A B C) (b : B) (c : C) : ∃ a, X g a b c := by
  obtain ⟨v,hv⟩ := g.initial (.bc b c)
  obtain ⟨a,rfl⟩ := vacantBC g v b c hv
  exact ⟨a,hv⟩

-- Distinct actual vertices, NOT necessarily distinct neighborhood masks.
theorem y_two (g : Game A B C) [Nonempty C] (x : A) :
    ∃ b1 b2, Y g x b1 ∧ Y g x b2 ∧ b1 ≠ b2 := by
  obtain ⟨c0⟩ := (inferInstance : Nonempty C)
  obtain ⟨v,hv⟩ := g.initial (.ac x c0)
  obtain ⟨b1,rfl⟩ := vacantAC g v x c0 hv
  obtain ⟨c1,hc1⟩ := g.b_to_c b1
  obtain ⟨w,hw⟩ := g.initial (.ac x c1)
  obtain ⟨b2,rfl⟩ := vacantAC g w x c1 hw
  refine ⟨b1,b2,⟨c0,hv⟩,⟨c1,hw⟩,?_⟩
  intro heq
  subst b2
  exact (g.safety _ _ hw).2 hc1

theorem z_two (g : Game A B C) [Nonempty B] (x : A) :
    ∃ c1 c2, Z g x c1 ∧ Z g x c2 ∧ c1 ≠ c2 := by
  obtain ⟨b0⟩ := (inferInstance : Nonempty B)
  obtain ⟨v,hv⟩ := g.initial (.ab x b0)
  obtain ⟨c1,rfl⟩ := vacantAB g v x b0 hv
  obtain ⟨b1,hb1⟩ := g.c_to_b c1
  obtain ⟨w,hw⟩ := g.initial (.ab x b1)
  obtain ⟨c2,rfl⟩ := vacantAB g w x b1 hw
  refine ⟨c1,c2,⟨b0,hv⟩,⟨b1,hw⟩,?_⟩
  intro heq
  subst c2
  exact (g.safety _ _ hw).2 hb1

-- The residual has at least two A vertices, since a remaining C cop can
-- cover any specified singleton. This is the row-witness prefix test.
theorem y_residual_two (g : Game A B C) [Nonempty C] {x r w}
    (hy : Y g x r) (hw : g.ab x w) :
    ∃ a1 a2, g.ab a1 r ∧ ¬ g.ab a1 w ∧
      g.ab a2 r ∧ ¬ g.ab a2 w ∧ a1 ≠ a2 := by
  obtain ⟨c0⟩ := (inferInstance : Nonempty C)
  obtain ⟨a1,h1,hr1⟩ := y_arrival g hy hw c0
  obtain ⟨c1,hc1⟩ := g.a_to_c a1
  obtain ⟨a2,h2,hr2⟩ := y_arrival g hy hw c1
  refine ⟨a1,a2,hr1,(x_safe g h1).1,hr2,(x_safe g h2).1,?_⟩
  intro heq
  subst a2
  exact (x_safe g h2).2 hc1

theorem z_residual_two (g : Game A B C) [Nonempty B] {x r w}
    (hz : Z g x r) (hw : g.ac x w) :
    ∃ a1 a2, g.ac a1 r ∧ ¬ g.ac a1 w ∧
      g.ac a2 r ∧ ¬ g.ac a2 w ∧ a1 ≠ a2 := by
  obtain ⟨b0⟩ := (inferInstance : Nonempty B)
  obtain ⟨a1,h1,hr1⟩ := z_arrival g hz hw b0
  obtain ⟨b1,hb1⟩ := g.a_to_b a1
  obtain ⟨a2,h2,hr2⟩ := z_arrival g hz hw b1
  refine ⟨a1,a2,hr1,(x_safe g h1).2,hr2,(x_safe g h2).2,?_⟩
  intro heq
  subst a2
  exact (x_safe g h2).1 hb1

-- Full-core row witnesses imply cross-incomparability; initial safety
-- supplies a point outside the union. This is the compatibility matrix.
theorem cross_compat (g : Game A B C) (b : B) (c : C)
    (hb : ∃ x, Y g x b) (hc : ∃ x, Z g x c) :
    (∃ a, g.ab a b ∧ ¬ g.ac a c) ∧
    (∃ a, g.ac a c ∧ ¬ g.ab a b) ∧
    (∃ a, ¬ g.ab a b ∧ ¬ g.ac a c) := by
  obtain ⟨x,hx⟩ := hb
  obtain ⟨w,hw⟩ := g.a_to_b x
  obtain ⟨a,ha,hab⟩ := y_arrival g hx hw c
  obtain ⟨x',hx'⟩ := hc
  obtain ⟨w',hw'⟩ := g.a_to_c x'
  obtain ⟨a',ha',hac⟩ := z_arrival g hx' hw' b
  obtain ⟨a'',ha''⟩ := x_initial g b c
  exact ⟨⟨a,hab,(x_safe g ha).2⟩,⟨a',hac,(x_safe g ha').1⟩,
    ⟨a'',x_safe g ha''⟩⟩

-- Any family of optimistic domains containing the true domains must
-- preserve the local arrival and rotation witnesses. This is the generic
-- invariant used by the monotone elimination, even with row multiplicity.
theorem preserve_y (g : Game A B C) (PX : A → B → C → Prop)
    (hX : ∀ a b c, X g a b c → PX a b c) {x r} (hy : Y g x r) :
    (∀ w, g.ab x w → ∀ c, ∃ a, PX a w c ∧ g.ab a r) ∧
    (∀ c, g.ac x c → ∃ b a, PX a b c ∧ g.ab a r) := by
  constructor
  · intro w hw c
    obtain ⟨a,ha,hr⟩ := y_arrival g hy hw c
    exact ⟨a,hX _ _ _ ha,hr⟩
  · intro c hc
    obtain ⟨b,a,ha,hr⟩ := y_rotation g hy hc
    exact ⟨b,a,hX _ _ _ ha,hr⟩

theorem preserve_z (g : Game A B C) (PX : A → B → C → Prop)
    (hX : ∀ a b c, X g a b c → PX a b c) {x r} (hz : Z g x r) :
    (∀ w, g.ac x w → ∀ b, ∃ a, PX a b w ∧ g.ac a r) ∧
    (∀ b, g.ab x b → ∃ c a, PX a b c ∧ g.ac a r) := by
  constructor
  · intro w hw b
    obtain ⟨a,ha,hr⟩ := z_arrival g hz hw b
    exact ⟨a,hX _ _ _ ha,hr⟩
  · intro b hb
    obtain ⟨c,a,ha,hr⟩ := z_rotation g hz hb
    exact ⟨c,a,hX _ _ _ ha,hr⟩

theorem preserve_x (g : Game A B C) (PY : A → B → Prop) (PZ : A → C → Prop)
    (hY : ∀ a b, Y g a b → PY a b) (hZ : ∀ a c, Z g a c → PZ a c)
    {a b c} (hx : X g a b c) : ∀ x, g.ab x b ∨ g.ac x c →
      (∃ r, PY x r ∧ g.ab a r) ∧ (∃ r, PZ x r ∧ g.ac a r) := by
  intro x h
  obtain ⟨r,hr,ha⟩ := x_to_y g hx h
  obtain ⟨s,hs,hb⟩ := x_to_z g hx h
  exact ⟨⟨r,hY _ _ hr,ha⟩,⟨s,hZ _ _ hs,hb⟩⟩

-- An unbounded multiplicity pool that meets each row obligation can supply
-- two copies of a witnessing row for every obligation simultaneously.
-- No choice of a particular cardinality cap is made.
theorem unbounded_pool {R : Type} (pool : List R) (p : R → Bool)
    (h : ∃ r ∈ pool, p r = true) : 2 ≤ (pool ++ pool).countP p := by
  obtain ⟨r,hm,hp⟩ := h
  have hpos : 0 < pool.countP p := List.countP_pos_iff.mpr ⟨r, hm, hp⟩
  rw [List.countP_append]
  omega

#print axioms y_arrival
#print axioms y_rotation
#print axioms x_to_y
#print axioms x_to_z
#print axioms y_two
#print axioms z_two
#print axioms y_residual_two
#print axioms z_residual_two
#print axioms cross_compat
#print axioms preserve_y
#print axioms preserve_z
#print axioms preserve_x
#print axioms unbounded_pool
end LocalSupport38
