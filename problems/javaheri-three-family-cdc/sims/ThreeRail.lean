import Std

namespace ThreeRail

abbrev C := Fin 3

def Distinct (a b c : C) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c

def Even (a b c : Bool) : Prop := (a ^^ b ^^ c) = false

-- A finite enumeration of the three colors; the only unused color is unique.
theorem third_unique (a b c d : C) (h : Distinct a b c)
    (ha : d ≠ a) (hb : d ≠ b) : d = c := by
  simp [Distinct] at h
  apply Fin.ext
  have ha' : d.val ≠ a.val := fun e => ha (Fin.ext e)
  have hb' : d.val ≠ b.val := fun e => hb (Fin.ext e)
  have hab : a.val ≠ b.val := fun e => h.1 (Fin.ext e)
  have hac : a.val ≠ c.val := fun e => h.2.1 (Fin.ext e)
  have hbc : b.val ≠ c.val := fun e => h.2.2 (Fin.ext e)
  omega

-- All cyclic local cases use the same three-port rule.
theorem rung_swap (a b c r a' b' : C)
    (h : Distinct a b c) (h1 : Distinct a r a')
    (h2 : Distinct b r b') : r = c ∧ a' = b ∧ b' = a := by
  simp [Distinct] at h1 h2
  have hr := third_unique a b c r h (Ne.symm h1.1) (Ne.symm h2.1)
  subst r
  have h' : Distinct a c b := by
    simp [Distinct] at h ⊢
    exact ⟨h.2.1, h.1, (Ne.symm h.2.2)⟩
  have h'' : Distinct b c a := by
    simp [Distinct] at h ⊢
    exact ⟨h.2.2, (Ne.symm h.1), (Ne.symm h.2.1)⟩
  exact ⟨rfl, third_unique a c b a' h' (Ne.symm h1.2.1) (Ne.symm h1.2.2),
    third_unique b c a b' h'' (Ne.symm h2.2.1) (Ne.symm h2.2.2)⟩

-- If the rung and both incoming rails occur, no color can be omitted.
theorem three_not_avoid (a b r missing : C) (h : Distinct a b r)
    (ha : a ≠ missing) (hb : b ≠ missing) (hr : r ≠ missing) : False := by
  have e := third_unique a b r missing h (Ne.symm ha) (Ne.symm hb)
  exact hr e.symm

-- The three local incidence masks of a CDC give a proper edge-coloring.
-- An edge mask is true exactly when the corresponding family contains it.
def Cover2 (a b c : Bool) : Prop :=
  a.toNat + b.toNat + c.toNat = 2

def omitted (a b _c : Bool) : C := if !a then 0 else if !b then 1 else 2

theorem omitted_avoid (a b c : Bool) (k : C) (h : Cover2 a b c)
    (hp : (if k = 0 then a else if k = 1 then b else c) = true) :
    omitted a b c ≠ k := by
  have hk : k = 0 ∨ k = 1 ∨ k = 2 := by
    have hh : k.val = 0 ∨ k.val = 1 ∨ k.val = 2 := by omega
    rcases hh with hh | hh | hh
    · exact Or.inl (Fin.ext hh)
    · exact Or.inr (Or.inl (Fin.ext hh))
    · exact Or.inr (Or.inr (Fin.ext hh))
  rcases hk with rfl | rfl | rfl <;> cases a <;> cases b <;> cases c <;> simp_all [Cover2, omitted]

theorem local_proper (a0 a1 a2 b0 b1 b2 c0 c1 c2 : Bool)
    (ha : Cover2 a0 a1 a2) (hb : Cover2 b0 b1 b2) (hc : Cover2 c0 c1 c2)
    (h0 : Even a0 b0 c0) (h1 : Even a1 b1 c1) (h2 : Even a2 b2 c2) :
    Distinct (omitted a0 a1 a2) (omitted b0 b1 b2) (omitted c0 c1 c2) := by
  cases a0 <;> cases a1 <;> cases a2 <;> cases b0 <;> cases b1 <;> cases b2 <;>
    cases c0 <;> cases c1 <;> cases c2 <;> simp_all [Cover2, Even, Distinct, omitted]


-- Concrete edge and vertex types. A positive stage has two vertices.
-- At the next cut the active rail pair rotates by one position.
inductive Edge where
  | cap (opposite : C)
  | initial (rail : C)
  | rung (n : Nat)
  | outA (n : Nat)
  | outB (n : Nat)
  deriving DecidableEq, Repr

inductive Vertex where
  | cap (rail : C)
  | left (n : Nat)
  | right (n : Nat)
  deriving DecidableEq, Repr

structure Ports (α : Type) where
  a : α
  b : α
  c : α
  deriving Repr

def frontier : Nat → Ports Edge
  | 0 => ⟨.initial 0, .initial 1, .initial 2⟩
  | n+1 => ⟨.outB n, (frontier n).c, .outA n⟩

-- Each cap edge has the two endpoints other than its index.
-- Each subsequent rung joins the left and right active vertex.
def incident : Vertex → Ports Edge
  | .cap i => if i = 0 then ⟨.cap 1, .cap 2, .initial 0⟩
    else if i = 1 then ⟨.cap 0, .cap 2, .initial 1⟩
    else ⟨.cap 0, .cap 1, .initial 2⟩
  | .left n => ⟨(frontier n).a, .rung n, .outA n⟩
  | .right n => ⟨(frontier n).b, .rung n, .outB n⟩

def Proper (col : Edge → C) : Prop := ∀ v : Vertex,
  let p := incident v
  Distinct (col p.a) (col p.b) (col p.c)

def EvenSet (m : Edge → Bool) : Prop := ∀ v : Vertex,
  let p := incident v
  Even (m p.a) (m p.b) (m p.c)

def Avoids (col : Edge → C) (m : Edge → Bool) (k : C) : Prop :=
  ∀ e, m e = true → col e ≠ k

def height : Edge → Nat
  | .cap _ => 0
  | .initial _ => 0
  | .rung n => n+1
  | .outA n => n+1
  | .outB n => n+1

def Bounded (m : Edge → Bool) : Prop := ∃ N : Nat,
  ∀ e, m e = true → height e ≤ N

-- No loss of generality: every finite edge list gives bounded height.
theorem list_bounded (l : List Edge) : Bounded (fun e => l.contains e) := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons hd tl ih =>
    obtain ⟨N, hN⟩ := ih
    refine ⟨max (height hd) N, ?_⟩
    intro e he
    simp only [List.contains_cons, Bool.or_eq_true] at he
    rcases he with he | he
    · have h : e = hd := by first | exact (beq_iff_eq.mp he).symm | exact beq_iff_eq.mp he
      subst e
      exact Nat.le_max_left _ _
    · exact Nat.le_trans (hN e he) (Nat.le_max_right _ _)

-- Proper coloring at the three cap vertices forces all three crossing colors.
theorem cap_distinct (col : Edge → C) (hp : Proper col) :
    Distinct (col (.cap 0)) (col (.cap 1)) (col (.cap 2)) ∧
    Distinct (col (.initial 0)) (col (.initial 1)) (col (.initial 2)) := by
  have h0 := hp (.cap 0)
  have h1 := hp (.cap 1)
  have h2 := hp (.cap 2)
  change Distinct (col (.cap 1)) (col (.cap 2)) (col (.initial 0)) at h0
  change Distinct (col (.cap 0)) (col (.cap 2)) (col (.initial 1)) at h1
  change Distinct (col (.cap 0)) (col (.cap 1)) (col (.initial 2)) at h2
  have hc : Distinct (col (.cap 0)) (col (.cap 1)) (col (.cap 2)) :=
    ⟨h2.1, h1.1, h0.1⟩
  have e0 := third_unique (col (.cap 1)) (col (.cap 2)) (col (.cap 0))
    (col (.initial 0)) ⟨hc.2.2, Ne.symm hc.1, Ne.symm hc.2.1⟩
    (Ne.symm h0.2.1) (Ne.symm h0.2.2)
  have e1 := third_unique (col (.cap 0)) (col (.cap 2)) (col (.cap 1))
    (col (.initial 1)) ⟨hc.2.1, hc.1, Ne.symm hc.2.2⟩
    (Ne.symm h1.2.1) (Ne.symm h1.2.2)
  have e2 := third_unique (col (.cap 0)) (col (.cap 1)) (col (.cap 2))
    (col (.initial 2)) hc (Ne.symm h2.2.1) (Ne.symm h2.2.2)
  exact ⟨hc, by rwa [e0, e1, e2]⟩

theorem frontier_distinct (col : Edge → C) (hp : Proper col) (n : Nat) :
    let p := frontier n
    Distinct (col p.a) (col p.b) (col p.c) := by
  induction n with
  | zero => exact (cap_distinct col hp).2
  | succ n ih =>
    have h1 := hp (.left n)
    have h2 := hp (.right n)
    change Distinct (col (frontier n).a) (col (.rung n)) (col (.outA n)) at h1
    change Distinct (col (frontier n).b) (col (.rung n)) (col (.outB n)) at h2
    obtain ⟨_, e1, e2⟩ := rung_swap (col (frontier n).a) (col (frontier n).b)
      (col (frontier n).c) (col (.rung n)) (col (.outA n)) (col (.outB n)) ih h1 h2
    change Distinct (col (.outB n)) (col (frontier n).c) (col (.outA n))
    rw [e1, e2]
    exact ⟨ih.2.1, ih.1, Ne.symm ih.2.2⟩

def EmptyCut (m : Edge → Bool) (n : Nat) : Prop :=
  let p := frontier n
  m p.a = false ∧ m p.b = false ∧ m p.c = false

-- An empty future cut of a bichromatic even edge set forces the preceding
-- cut and the intervening rung to be empty. This is the infinite argument.
theorem empty_back (col : Edge → C) (m : Edge → Bool) (k : C)
    (hp : Proper col) (he : EvenSet m) (ha : Avoids col m k) (n : Nat)
    (hn : EmptyCut m (n+1)) : EmptyCut m n ∧ m (.rung n) = false := by
  change m (.outB n) = false ∧ m (frontier n).c = false ∧ m (.outA n) = false at hn
  have h1 := he (.left n)
  have h2 := he (.right n)
  change Even (m (frontier n).a) (m (.rung n)) (m (.outA n)) at h1
  change Even (m (frontier n).b) (m (.rung n)) (m (.outB n)) at h2
  rw [hn.2.2] at h1
  rw [hn.1] at h2
  have h1' : m (frontier n).a = m (.rung n) := by
    unfold Even at h1
    cases h : m (frontier n).a <;> cases g : m (.rung n) <;> simp_all
  have h2' : m (frontier n).b = m (.rung n) := by
    unfold Even at h2
    cases h : m (frontier n).b <;> cases g : m (.rung n) <;> simp_all
  have hr : m (.rung n) = false := by
    cases h : m (.rung n) with
    | false => rfl
    | true =>
      have hd := frontier_distinct col hp n
      have hl := hp (.left n)
      have hh := hp (.right n)
      change Distinct (col (frontier n).a) (col (.rung n)) (col (.outA n)) at hl
      change Distinct (col (frontier n).b) (col (.rung n)) (col (.outB n)) at hh
      exact False.elim (three_not_avoid _ _ _ k ⟨hd.1, hl.1, hh.1⟩
        (ha _ (h1'.trans h)) (ha _ (h2'.trans h)) (ha _ h))
  exact ⟨⟨h1'.trans hr, h2'.trans hr, hn.2.1⟩, hr⟩

-- Bounded support gives an empty cut strictly beyond all supported edges.
theorem bounded_empty_cut (m : Edge → Bool) (N n : Nat)
    (hb : ∀ e, m e = true → height e ≤ N) (hn : N+2 ≤ n) : EmptyCut m n := by
  have hfalse : ∀ e, N < height e → m e = false := by
    intro e h
    cases hm : m e with
    | false => rfl
    | true => exact False.elim (Nat.not_lt_of_ge (hb e hm) h)
  cases n with
  | zero => omega
  | succ n =>
    cases n with
    | zero => omega
    | succ n =>
      change m (.outB (n+1)) = false ∧ m (.outA n) = false ∧ m (.outA (n+1)) = false
      exact ⟨hfalse _ (by simp [height]; omega), hfalse _ (by simp [height]; omega),
        hfalse _ (by simp [height]; omega)⟩

theorem all_empty_cuts (col : Edge → C) (m : Edge → Bool) (k : C)
    (hp : Proper col) (he : EvenSet m) (ha : Avoids col m k) (hb : Bounded m) :
    ∀ n, EmptyCut m n := by
  obtain ⟨N, hN⟩ := hb
  have back : ∀ d n, EmptyCut m (n+d) → EmptyCut m n := by
    intro d
    induction d with
    | zero => intro n h; exact h
    | succ d ih =>
      intro n h
      exact ih n (empty_back col m k hp he ha (n+d) h).1
  intro n
  exact back (N+2) n (bounded_empty_cut m N (n+(N+2)) hN (by omega))

-- A nonempty finite even edge subset must use ALL three colors in every
-- proper coloring of this graph. No cycle decomposition can evade this.
theorem bounded_bichromatic_even_empty (col : Edge → C) (m : Edge → Bool) (k : C)
    (hp : Proper col) (he : EvenSet m) (ha : Avoids col m k) (hb : Bounded m) :
    ∀ e, m e = false := by
  have hc := all_empty_cuts col m k hp he ha hb
  have h0 : m (.initial 0) = false ∧ m (.initial 1) = false ∧ m (.initial 2) = false := hc 0
  have hcap0 := he (.cap 0)
  have hcap1 := he (.cap 1)
  change Even (m (.cap 1)) (m (.cap 2)) (m (.initial 0)) at hcap0
  change Even (m (.cap 0)) (m (.cap 2)) (m (.initial 1)) at hcap1
  rw [h0.1] at hcap0
  rw [h0.2.1] at hcap1
  have e1 : m (.cap 1) = m (.cap 2) := by
    unfold Even at hcap0
    cases h : m (.cap 1) <;> cases g : m (.cap 2) <;> simp_all
  have e0 : m (.cap 0) = m (.cap 2) := by
    unfold Even at hcap1
    cases h : m (.cap 0) <;> cases g : m (.cap 2) <;> simp_all
  have f2 : m (.cap 2) = false := by
    cases h : m (.cap 2) with
    | false => rfl
    | true => exact False.elim (three_not_avoid _ _ _ k (cap_distinct col hp).1
        (ha _ (e0.trans h)) (ha _ (e1.trans h)) (ha _ h))
  have fin3 : ∀ i : C, i = 0 ∨ i = 1 ∨ i = 2 := by
    intro i
    have hh : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
    rcases hh with hh | hh | hh
    · exact Or.inl (Fin.ext hh)
    · exact Or.inr (Or.inl (Fin.ext hh))
    · exact Or.inr (Or.inr (Fin.ext hh))
  intro e
  cases e with
  | cap i =>
    rcases fin3 i with rfl | rfl | rfl
    · exact e0.trans f2
    · exact e1.trans f2
    · exact f2
  | initial i =>
    rcases fin3 i with rfl | rfl | rfl
    · exact h0.1
    · exact h0.2.1
    · exact h0.2.2
  | rung n => exact (empty_back col m k hp he ha n (hc (n+1))).2
  | outA n => exact (hc (n+1)).2.2
  | outB n => exact (hc (n+1)).1


-- Family indexed by finite edge lists; a cycle is an even edge set.
-- We allow disconnected even sets as well, so the impossibility is stronger.
abbrev Family := List Edge → Prop

def Has (F : Family) (e : Edge) : Prop := ∃ l, F l ∧ l.contains e = true

noncomputable def familyMask (F : Family) (e : Edge) : Bool :=
  @ite Bool (Has F e) (Classical.propDecidable _) true false

theorem mask_iff (F : Family) (e : Edge) : familyMask F e = true ↔ Has F e := by
  classical
  simp [familyMask]

def EdgeDisjoint (F : Family) : Prop := ∀ l₁ l₂, F l₁ → F l₂ → l₁ ≠ l₂ →
  ∀ e, l₁.contains e = true → l₂.contains e = false

-- At a cubic vertex the union of pairwise edge-disjoint even sets is even.
theorem union_even_at (F : Family) (a b c : Edge)
    (he : ∀ l, F l → Even (l.contains a) (l.contains b) (l.contains c))
    (hd : EdgeDisjoint F) : Even (familyMask F a) (familyMask F b) (familyMask F c) := by
  classical
  -- A family member meeting a port cannot be isolated at that vertex.
  have two : ∀ l, F l → l.contains a = true →
      (l.contains b = true ∧ l.contains c = false) ∨
      (l.contains b = false ∧ l.contains c = true) := by
    intro l hl ha
    have h := he l hl
    unfold Even at h
    rw [ha] at h
    cases hb : l.contains b <;> cases hc : l.contains c <;> simp_all
  have twoB : ∀ l, F l → l.contains b = true →
      (l.contains a = true ∧ l.contains c = false) ∨
      (l.contains a = false ∧ l.contains c = true) := by
    intro l hl hb
    have h := he l hl
    unfold Even at h
    rw [hb] at h
    cases ha : l.contains a <;> cases hc : l.contains c <;> simp_all
  have twoC : ∀ l, F l → l.contains c = true →
      (l.contains a = true ∧ l.contains b = false) ∨
      (l.contains a = false ∧ l.contains b = true) := by
    intro l hl hc
    have h := he l hl
    unfold Even at h
    rw [hc] at h
    cases ha : l.contains a <;> cases hb : l.contains b <;> simp_all
  by_cases ha : Has F a
  · obtain ⟨l, hl, hla⟩ := ha
    have fa : familyMask F a = true := (mask_iff F a).2 ⟨l, hl, hla⟩
    rcases two l hl hla with ⟨hlb, hlc⟩ | ⟨hlb, hlc⟩
    · have fb : familyMask F b = true := (mask_iff F b).2 ⟨l, hl, hlb⟩
      have fc : familyMask F c = false := by
        cases h : familyMask F c with
        | false => rfl
        | true =>
          obtain ⟨l', hl', hl'c⟩ := (mask_iff F c).1 h
          have ne : l ≠ l' := by intro e; subst l'; simp_all
          have x := hd l l' hl hl' ne a hla
          have y := hd l l' hl hl' ne b hlb
          have z := he l' hl'
          unfold Even at z
          rw [x, y, hl'c] at z
          contradiction
      simp [Even, fa, fb, fc]
    · have fc : familyMask F c = true := (mask_iff F c).2 ⟨l, hl, hlc⟩
      have fb : familyMask F b = false := by
        cases h : familyMask F b with
        | false => rfl
        | true =>
          obtain ⟨l', hl', hl'b⟩ := (mask_iff F b).1 h
          have ne : l ≠ l' := by intro e; subst l'; simp_all
          have x := hd l l' hl hl' ne a hla
          have y := hd l l' hl hl' ne c hlc
          have z := he l' hl'
          unfold Even at z
          rw [x, hl'b, y] at z
          contradiction
      simp [Even, fa, fb, fc]
  · have fa : familyMask F a = false := by
      cases h : familyMask F a with
      | false => rfl
      | true => exact False.elim (ha ((mask_iff F a).1 h))
    by_cases hb : Has F b
    · obtain ⟨l, hl, hlb⟩ := hb
      have fb := (mask_iff F b).2 ⟨l, hl, hlb⟩
      rcases twoB l hl hlb with ⟨hla, _⟩ | ⟨_, hlc⟩
      · exact False.elim (ha ⟨l, hl, hla⟩)
      · have fc := (mask_iff F c).2 ⟨l, hl, hlc⟩
        simp [Even, fa, fb, fc]
    · have fb : familyMask F b = false := by
        cases h : familyMask F b with
        | false => rfl
        | true => exact False.elim (hb ((mask_iff F b).1 h))
      have fc : familyMask F c = false := by
        cases h : familyMask F c with
        | false => rfl
        | true =>
          obtain ⟨l, hl, hlc⟩ := (mask_iff F c).1 h
          rcases twoC l hl hlc with ⟨hla, _⟩ | ⟨_, hlb⟩
          · exact False.elim (ha ⟨l, hl, hla⟩)
          · exact False.elim (hb ⟨l, hl, hlb⟩)
      simp [Even, fa, fb, fc]

theorem union_even (F : Family)
    (he : ∀ l, F l → EvenSet (fun e => l.contains e))
    (hd : EdgeDisjoint F) : EvenSet (familyMask F) := by
  intro v
  exact union_even_at F _ _ _ (fun l hl => he l hl v) hd

-- End-to-end combinatorial statement: three families of pairwise
-- edge-disjoint finite even sets cannot cover each edge exactly twice.
theorem no_three_family_cover (F : C → Family)
    (he : ∀ k l, F k l → EvenSet (fun e => l.contains e))
    (hd : ∀ k, EdgeDisjoint (F k))
    (hcover : ∀ e, Cover2 (familyMask (F 0) e) (familyMask (F 1) e) (familyMask (F 2) e)) :
    False := by
  let col : Edge → C := fun e => omitted (familyMask (F 0) e) (familyMask (F 1) e) (familyMask (F 2) e)
  have hu : ∀ k, EvenSet (familyMask (F k)) := fun k => union_even (F k) (he k) (hd k)
  have hp : Proper col := by
    intro v
    let p := incident v
    exact local_proper _ _ _ _ _ _ _ _ _ (hcover p.a) (hcover p.b) (hcover p.c)
      (hu 0 v) (hu 1 v) (hu 2 v)
  have empty : ∀ k l, F k l → ∀ e, l.contains e = false := by
    intro k l hl
    apply bounded_bichromatic_even_empty col (fun e => l.contains e) k hp (he k l hl) _ (list_bounded l)
    intro e h
    have hm := (mask_iff (F k) e).2 ⟨l, hl, h⟩
    apply omitted_avoid _ _ _ k (hcover e)
    have hk : k = 0 ∨ k = 1 ∨ k = 2 := by
      have hh : k.val = 0 ∨ k.val = 1 ∨ k.val = 2 := by omega
      rcases hh with hh | hh | hh
      · exact Or.inl (Fin.ext hh)
      · exact Or.inr (Or.inl (Fin.ext hh))
      · exact Or.inr (Or.inr (Fin.ext hh))
    rcases hk with rfl | rfl | rfl <;> simpa using hm
  have zero : ∀ k e, familyMask (F k) e = false := by
    intro k e
    cases h : familyMask (F k) e with
    | false => rfl
    | true =>
      obtain ⟨l, hl, hl'⟩ := (mask_iff (F k) e).1 h
      rw [empty k l hl e] at hl'
      contradiction
  have h := hcover (.cap 0)
  rw [zero 0 _, zero 1 _, zero 2 _] at h
  simp [Cover2] at h

#print axioms no_three_family_cover
#print axioms bounded_bichromatic_even_empty
#print axioms list_bounded

end ThreeRail
