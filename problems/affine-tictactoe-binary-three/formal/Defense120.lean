import Std

namespace Defense120
abbrev Point := BitVec 5

def Flat (f : List Point) : Prop :=
  f.length = 8 ∧ f.Nodup ∧ ∀ x ∈ f, ∀ y ∈ f, ∀ z ∈ f, x ^^^ y ^^^ z ∈ f

structure Board where
  a : Point → Bool
  b : Point → Bool

def Free (s : Board) (p : Point) : Prop := s.a p = false ∧ s.b p = false

def Disjoint (s : Board) : Prop := ∀ p, s.b p = true → s.a p = false

def maker (s : Board) (p : Point) : Board :=
  ⟨fun x => if x = p then true else s.a x, s.b⟩

def breaker (s : Board) (p : Point) : Board :=
  ⟨s.a, fun x => if x = p then true else s.b x⟩

def Safe (s : Board) : Prop := ∀ f, Flat f → ∃ p ∈ f, s.a p = false

def Blocked (s : Board) (f : List Point) : Prop := ∃ p ∈ f, s.b p = true

def missing (s : Board) (f : List Point) : Nat := f.countP (fun p => !s.a p)

def Terminal (s : Board) (r : Nat) : Prop :=
  ∀ f, Flat f → Blocked s f ∨ r < missing s f

def makerTurns (n : Nat) (m : Bool) : Nat := if m then (n+1)/2 else n/2

-- A finite safety-game strategy: every legal Maker move, one legal Breaker move.
def Defense : Nat → Bool → Board → Prop
  | 0, _, s => Safe s
  | n+1, m, s => Safe s ∧
      if m then ∀ p, Free s p → Defense n false (maker s p)
      else (∀ p, ¬ Free s p) ∨ ∃ p, Free s p ∧ Defense n true (breaker s p)

theorem maker_disjoint {s : Board} {p : Point} (h : Disjoint s) (hf : Free s p) :
    Disjoint (maker s p) := by
  intro x hb
  change s.b x = true at hb
  change (if x = p then true else s.a x) = false
  by_cases hx : x = p
  · subst x
    exact False.elim (by rw [hf.2] at hb; contradiction)
  · simp [hx, h x hb]

theorem breaker_disjoint {s : Board} {p : Point} (h : Disjoint s) (hf : Free s p) :
    Disjoint (breaker s p) := by
  intro x hb
  change (if x = p then true else s.b x) = true at hb
  change s.a x = false
  by_cases hx : x = p
  · subst x; exact hf.1
  · exact h x (by simpa [hx] using hb)

theorem missing_maker_not_mem (s : Board) (p : Point) (f : List Point) (h : p ∉ f) :
    missing (maker s p) f = missing s f := by
  apply List.countP_congr
  intro x hx
  have hn : x ≠ p := by intro he; subst x; exact h hx
  simp [maker, hn]

theorem missing_maker_bound (s : Board) (p : Point) (f : List Point) (h : f.Nodup) :
    missing s f ≤ missing (maker s p) f + 1 := by
  induction f with
  | nil => simp [missing]
  | cons x xs ih =>
    have hd := List.nodup_cons.mp h
    by_cases hx : x = p
    · subst x
      have he := missing_maker_not_mem s p xs hd.1
      simp only [missing, List.countP_cons, maker, ↓reduceIte, Bool.not_true, Bool.false_eq_true] at *
      split <;> omega
    · have htail := ih hd.2
      simp only [missing, List.countP_cons, maker, hx, ite_false] at *
      omega

theorem terminal_safe {s : Board} {r : Nat} (hd : Disjoint s) (ht : Terminal s r) :
    Safe s := by
  intro f hf
  rcases ht f hf with hb | hm
  · obtain ⟨p,hp,hb⟩ := hb
    exact ⟨p,hp,hd p hb⟩
  · apply Classical.byContradiction
    intro hn
    have hz : missing s f = 0 := by
      apply List.countP_eq_zero.mpr
      intro p hp hnot
      have ha : s.a p = false := by simpa using hnot
      exact hn ⟨p,hp,ha⟩
    omega

theorem terminal_maker {s : Board} {p : Point} {r : Nat} (ht : Terminal s (r+1)) :
    Terminal (maker s p) r := by
  intro f hf
  rcases ht f hf with hb | hm
  · exact Or.inl hb
  · exact Or.inr (by have := missing_maker_bound s p f hf.2.1; omega)

theorem terminal_breaker {s : Board} {p : Point} {r : Nat} (ht : Terminal s r) :
    Terminal (breaker s p) r := by
  intro f hf
  rcases ht f hf with hb | hm
  · obtain ⟨x,hx,hb⟩ := hb
    exact Or.inl ⟨x,hx,by simp [breaker, hb]⟩
  · exact Or.inr hm

theorem terminal_defense (n : Nat) (m : Bool) (s : Board)
    (hd : Disjoint s) (ht : Terminal s (makerTurns n m)) : Defense n m s := by
  induction n generalizing m s with
  | zero => exact terminal_safe hd ht
  | succ n ih =>
    refine ⟨terminal_safe hd ht, ?_⟩
    cases m
    · simp only [Bool.false_eq_true, ite_false]
      classical
      by_cases h : ∃ p, Free s p
      · obtain ⟨p,hp⟩ := h
        refine Or.inr ⟨p,hp,ih true (breaker s p) (breaker_disjoint hd hp) ?_⟩
        apply terminal_breaker
        simpa [makerTurns] using ht
      · exact Or.inl (fun p hp => h ⟨p,hp⟩)
    · simp only [ite_true]
      intro p hp
      apply ih false (maker s p) (maker_disjoint hd hp)
      apply terminal_maker
      have he : makerTurns (n+1) true = makerTurns n false + 1 := by
        simp [makerTurns]; omega
      rw [← he]; exact ht

structure AffinePerm where
  toFun : Point → Point
  invFun : Point → Point
  left_inv : ∀ x, invFun (toFun x) = x
  right_inv : ∀ x, toFun (invFun x) = x
  affine : ∀ x y z, toFun (x ^^^ y ^^^ z) = toFun x ^^^ toFun y ^^^ toFun z

theorem AffinePerm.inj (g : AffinePerm) {x y : Point} (h : g.toFun x = g.toFun y) : x = y := by
  have h' := congrArg g.invFun h
  simpa [g.left_inv] using h'

theorem AffinePerm.inv_affine (g : AffinePerm) (x y z : Point) :
    g.invFun (x ^^^ y ^^^ z) = g.invFun x ^^^ g.invFun y ^^^ g.invFun z := by
  apply g.inj
  simp [g.affine, g.right_inv]

def pull (g : AffinePerm) (s : Board) : Board :=
  ⟨fun x => s.a (g.toFun x), fun x => s.b (g.toFun x)⟩

theorem nodup_map_inj (f : Point → Point) (hi : ∀ x y, f x = f y → x = y)
    (l : List Point) (h : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih ht⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    have := hi y x he
    subst y
    exact hn hy

theorem flat_map (f : Point → Point) (hi : ∀ x y, f x = f y → x = y)
    (ha : ∀ x y z, f (x ^^^ y ^^^ z) = f x ^^^ f y ^^^ f z)
    {l : List Point} (h : Flat l) : Flat (l.map f) := by
  refine ⟨by simpa using h.1,nodup_map_inj f hi l h.2.1,?_⟩
  intro x hx y hy z hz
  obtain ⟨x',hx',rfl⟩ := List.mem_map.mp hx
  obtain ⟨y',hy',rfl⟩ := List.mem_map.mp hy
  obtain ⟨z',hz',rfl⟩ := List.mem_map.mp hz
  rw [← ha]
  exact List.mem_map.mpr ⟨_,h.2.2 x' hx' y' hy' z' hz',rfl⟩

theorem safe_unpull (g : AffinePerm) {s : Board} (hs : Safe (pull g s)) : Safe s := by
  intro f hf
  have hi : ∀ x y, g.invFun x = g.invFun y → x = y := by
    intro x y he
    have hh := congrArg g.toFun he
    simpa [g.right_inv] using hh
  obtain ⟨p,hp,ha⟩ := hs (f.map g.invFun) (flat_map _ hi g.inv_affine hf)
  obtain ⟨x,hx,he⟩ := List.mem_map.mp hp
  refine ⟨x,hx,?_⟩
  subst p
  simpa [pull,g.right_inv] using ha

theorem pull_maker (g : AffinePerm) (s : Board) (p : Point) :
    pull g (maker s p) = maker (pull g s) (g.invFun p) := by
  unfold pull maker
  congr 1
  funext x
  have he : (g.toFun x = p) ↔ x = g.invFun p := by
    constructor
    · intro h; rw [← h,g.left_inv]
    · intro h; rw [h,g.right_inv]
  simp [he]

theorem pull_breaker (g : AffinePerm) (s : Board) (p : Point) :
    pull g (breaker s p) = breaker (pull g s) (g.invFun p) := by
  unfold pull breaker
  congr 1
  funext x
  have he : (g.toFun x = p) ↔ x = g.invFun p := by
    constructor
    · intro h; rw [← h,g.left_inv]
    · intro h; rw [h,g.right_inv]
  simp [he]

theorem defense_unpull (n : Nat) (m : Bool) (s : Board) (g : AffinePerm)
    (hd : Defense n m (pull g s)) : Defense n m s := by
  induction n generalizing m s with
  | zero => exact safe_unpull g hd
  | succ n ih =>
    refine ⟨safe_unpull g hd.1,?_⟩
    cases m
    · simp only [Bool.false_eq_true, ite_false] at hd ⊢
      rcases hd.2 with he | he
      · exact Or.inl (fun p hp => he (g.invFun p) (by simpa [Free,pull,g.right_inv] using hp))
      · obtain ⟨q,hq,hnext⟩ := he
        refine Or.inr ⟨g.toFun q,hq,?_⟩
        apply ih true (breaker s (g.toFun q))
        simpa [pull_breaker,g.left_inv] using hnext
    · simp only [ite_true] at hd ⊢
      intro p hp
      apply ih false (maker s p)
      rw [pull_maker]
      exact hd.2 (g.invFun p) (by simpa [Free,pull,g.right_inv] using hp)

-- Certificate nodes are indexed by the remaining move count and current player.
-- Each certificate edge may transport by an independently witnessed affine map.
def LocalOK (C : Nat → Bool → Board → Prop) (n : Nat) (m : Bool) (s : Board) : Prop :=
  Disjoint s ∧ Safe s ∧
  (Terminal s (makerTurns n m) ∨
    match n with
    | 0 => True
    | k+1 => if m then
        ∀ p, Free s p → ∃ g : AffinePerm, C k false (pull g (maker s p))
      else (∀ p, ¬ Free s p) ∨
        ∃ p, Free s p ∧ ∃ g : AffinePerm, C k true (pull g (breaker s p)))

theorem certificate_sound (C : Nat → Bool → Board → Prop)
    (h : ∀ n m s, C n m s → LocalOK C n m s) :
    ∀ n m s, C n m s → Defense n m s := by
  intro n
  induction n with
  | zero => intro m s hc; exact (h 0 m s hc).2.1
  | succ n ih =>
    intro m s hc
    obtain ⟨hdis,hs,ht | he⟩ := h (n+1) m s hc
    · exact terminal_defense (n+1) m s hdis ht
    · refine ⟨hs,?_⟩
      cases m
      · change (∀ p, ¬ Free s p) ∨ ∃ p, Free s p ∧ ∃ g : AffinePerm, C n true (pull g (breaker s p)) at he
        change (∀ p, ¬ Free s p) ∨ ∃ p, Free s p ∧ Defense n true (breaker s p)
        rcases he with he | ⟨p,hp,g,hc⟩
        · exact Or.inl he
        · exact Or.inr ⟨p,hp,defense_unpull n true _ g (ih _ _ hc)⟩
      · change ∀ p, Free s p → ∃ g : AffinePerm, C n false (pull g (maker s p)) at he
        intro p hp
        obtain ⟨g,hc⟩ := he p hp
        exact defense_unpull n false _ g (ih _ _ hc)

def pick (b : Bool) (d : Point) : Point := if b then d else 0

theorem pick_xor (a b : Bool) (d : Point) :
    pick (a ^^ b) d = pick a d ^^^ pick b d := by
  cases a <;> cases b <;> simp [pick]

def linear (d0 d1 d2 d3 d4 x : Point) : Point :=
  pick (x.getLsbD 0) d0 ^^^ pick (x.getLsbD 1) d1 ^^^ pick (x.getLsbD 2) d2 ^^^
  pick (x.getLsbD 3) d3 ^^^ pick (x.getLsbD 4) d4

theorem linear_xor (d0 d1 d2 d3 d4 x y : Point) :
    linear d0 d1 d2 d3 d4 (x ^^^ y) =
    linear d0 d1 d2 d3 d4 x ^^^ linear d0 d1 d2 d3 d4 y := by
  simp only [linear, BitVec.getLsbD_xor, pick_xor]
  ac_rfl

def columns (o d0 d1 d2 d3 d4 x : Point) : Point := o ^^^ linear d0 d1 d2 d3 d4 x

theorem xor_triple (o a b c : Point) : o ^^^ (a ^^^ b ^^^ c) =
    (o ^^^ a) ^^^ (o ^^^ b) ^^^ (o ^^^ c) := by
  calc
    _ = ((o ^^^ o) ^^^ o) ^^^ (a ^^^ b ^^^ c) := by simp
    _ = _ := by ac_rfl

theorem columns_affine (o d0 d1 d2 d3 d4 x y z : Point) :
    columns o d0 d1 d2 d3 d4 (x ^^^ y ^^^ z) =
    columns o d0 d1 d2 d3 d4 x ^^^ columns o d0 d1 d2 d3 d4 y ^^^ columns o d0 d1 d2 d3 d4 z := by
  simp only [columns, linear_xor]
  exact xor_triple _ _ _ _

#print axioms missing_maker_bound
#print axioms terminal_defense
#print axioms flat_map
#print axioms defense_unpull
#print axioms certificate_sound
#print axioms columns_affine
end Defense120
