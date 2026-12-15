import Std

namespace AffineDefense21

-- A finite game semantics with no appeal to minimax search or hashing.
structure Game (S : Type) where
  lost : S → Prop
  maker : S → Prop
  move : S → S → Prop

def Safe {S : Type} (G : Game S) : Nat → S → Prop
  | 0, s => ¬ G.lost s
  | n+1, s => ¬ G.lost s ∧
      (G.maker s → ∀ t, G.move s t → Safe G n t) ∧
      (¬ G.maker s → (¬ ∃ t, G.move s t) ∨ ∃ t, G.move s t ∧ Safe G n t)

structure Simulation {S : Type} (G : Game S) (R : S → S → Prop) : Prop where
  lost : ∀ {s c}, R s c → (G.lost s ↔ G.lost c)
  maker : ∀ {s c}, R s c → (G.maker s ↔ G.maker c)
  forth : ∀ {s c t}, R s c → G.move s t → ∃ d, G.move c d ∧ R t d
  back : ∀ {s c d}, R s c → G.move c d → ∃ t, G.move s t ∧ R t d

theorem safe_transport {S : Type} (G : Game S) (R : S → S → Prop)
    (H : Simulation G R) (n : Nat) : ∀ {s c}, R s c → Safe G n c → Safe G n s := by
  induction n with
  | zero =>
    intro s c h hc
    exact fun hl => hc ((H.lost h).mp hl)
  | succ n ih =>
    intro s c h hc
    refine ⟨fun hl => hc.1 ((H.lost h).mp hl), ?_, ?_⟩
    · intro hm t ht
      obtain ⟨d, hd, htd⟩ := H.forth h ht
      exact ih htd (hc.2.1 ((H.maker h).mp hm) d hd)
    · intro hm
      have hmc : ¬ G.maker c := fun hc' => hm ((H.maker h).mpr hc')
      rcases hc.2.2 hmc with hnone | ⟨d, hd, hsafe⟩
      · left
        rintro ⟨t, ht⟩
        obtain ⟨d, hd, _⟩ := H.forth h ht
        exact hnone ⟨d, hd⟩
      · right
        obtain ⟨t, ht, htd⟩ := H.back h hd
        exact ⟨t, ht, ih htd hsafe⟩

-- A terminal set that is closed under arbitrary legal play cannot lose.
theorem safe_terminal {S : Type} (G : Game S) (T : S → Prop)
    (noLoss : ∀ s, T s → ¬ G.lost s)
    (closed : ∀ s t, T s → G.move s t → T t) (n : Nat) :
    ∀ s, T s → Safe G n s := by
  classical
  induction n with
  | zero => exact noLoss
  | succ n ih =>
    intro s hs
    refine ⟨noLoss s hs, ?_, ?_⟩
    · intro _ t ht
      exact ih t (closed s t hs ht)
    · intro _
      by_cases h : ∃ t, G.move s t
      · obtain ⟨t, ht⟩ := h
        exact Or.inr ⟨t, ht, ih t (closed s t hs ht)⟩
      · exact Or.inl h

-- Certificate nodes may use arbitrary representatives of equivalent states.
-- All Maker moves are universal and Breaker supplies one legal reply.
theorem certificate_safe {S : Type} (G : Game S) (R : S → S → Prop)
    (H : Simulation G R) (C T : S → Prop)
    (terminalSafe : ∀ n s, T s → Safe G n s)
    (valid : ∀ s, C s → ¬ G.lost s ∧ (T s ∨
      (G.maker s ∧ ∀ t, G.move s t → ∃ c, C c ∧ R t c) ∨
      (¬ G.maker s ∧ ∃ t c, G.move s t ∧ C c ∧ R t c)))
    (n : Nat) : ∀ s, C s → Safe G n s := by
  induction n with
  | zero => intro s hs; exact (valid s hs).1
  | succ n ih =>
    intro s hs
    obtain ⟨hn, hv⟩ := valid s hs
    rcases hv with ht | ⟨hm, hall⟩ | ⟨hnm, t, c, ht, hc, hr⟩
    · exact terminalSafe (n+1) s ht
    · refine ⟨hn, ?_, ?_⟩
      · intro _ t ht
        obtain ⟨c, hc, hr⟩ := hall t ht
        exact safe_transport G R H n hr (ih c hc)
      · intro hn'; exact False.elim (hn' hm)
    · refine ⟨hn, ?_, ?_⟩
      · intro hm; exact False.elim (hnm hm)
      · intro _; exact Or.inr ⟨t, ht, safe_transport G R H n hr (ih c hc)⟩

-- Literal list model. Lists record move histories; membership is ownership.
structure Position (P : Type) where
  a : List P
  b : List P

def MakerTurn {P : Type} (s : Position P) : Prop := s.a.length = s.b.length

def Legal {P : Type} (s : Position P) : Prop :=
  (s.a ++ s.b).Nodup ∧ (s.a.length = s.b.length ∨ s.a.length = s.b.length+1)

def Win {P : Type} (flat : List P → Prop) (s : Position P) : Prop :=
  ∃ f, flat f ∧ f ⊆ s.a

inductive Move {P : Type} : Position P → Position P → Prop where
  | maker (s : Position P) (p : P) (h : MakerTurn s) (ha : p ∉ s.a) (hb : p ∉ s.b) :
      Move s ⟨p::s.a, s.b⟩
  | breaker (s : Position P) (p : P) (h : s.a.length = s.b.length+1)
      (ha : p ∉ s.a) (hb : p ∉ s.b) : Move s ⟨s.a, p::s.b⟩

def literalGame {P : Type} (flat : List P → Prop) : Game (Position P) :=
  ⟨Win flat, MakerTurn, Move⟩

theorem legal_move {P : Type} {s t : Position P} (hs : Legal s) (h : Move s t) : Legal t := by
  cases h with
  | maker p hm ha hb =>
    refine ⟨?_, ?_⟩
    · simp [List.nodup_cons, List.mem_append, ha, hb, hs.1]
    · right; simpa [MakerTurn] using hm
  | breaker p hm ha hb =>
    obtain ⟨ha', hb', hab⟩ := List.nodup_append.mp hs.1
    refine ⟨List.nodup_append.mpr ⟨ha', List.nodup_cons.mpr ⟨hb,hb'⟩, ?_⟩, ?_⟩
    · intro x hx y hy
      rcases List.mem_cons.mp hy with hyp | hy
      · intro hxy; exact ha ((hxy.trans hyp) ▸ hx)
      · exact hab x hx y hy
    · left; simpa using hm

theorem maker_capacity {P : Type} (board : List P) (full : ∀ p : P, p ∈ board)
    (hboard : board.length = 32) {s : Position P} (hs : Legal s) : s.a.length ≤ 16 := by
  have hlen := hs.1.length_le_of_subset (show s.a ++ s.b ⊆ board from fun {p} _ => full p)
  simp only [List.length_append, hboard] at hlen
  rcases hs.2 with h | h <;> omega

def Missing {P : Type} [DecidableEq P] (f a : List P) : Nat :=
  (f.filter (fun x => decide (x ∉ a))).length

private theorem exclude_one {P : Type} [DecidableEq P] (xs : List P) (p : P) (h : xs.Nodup) :
    xs.length ≤ (xs.filter (fun x => decide (x ≠ p))).length + 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx, hxs⟩ := List.nodup_cons.mp h
    by_cases hxp : x = p
    · subst p
      have hself : xs.filter (fun y => !decide (y = x)) = xs := by
        apply List.filter_eq_self.mpr
        intro y hy
        simp only [Bool.not_eq_true', decide_eq_false_iff_not]
        intro hyx; exact hx (hyx ▸ hy)
      simp only [List.filter_cons, decide_not, decide_true, Bool.not_true, List.length_cons, Bool.false_eq_true, ite_false, hself, Nat.le_refl]
    · have h' := ih hxs
      simp [hxp]
      omega

theorem missing_cons_le {P : Type} [DecidableEq P] (f a : List P) (p : P) (hn : f.Nodup) :
    Missing f a ≤ Missing f (p::a) + 1 := by
  let xs := f.filter (fun x => decide (x ∉ a))
  have heq : xs.filter (fun x => decide (x ≠ p)) = f.filter (fun x => decide (x ∉ p::a)) := by
    simp only [xs, List.filter_filter]
    congr 1
    funext x
    by_cases hp : x = p <;> by_cases ha : x ∈ a <;> simp [hp,ha]
  have h := exclude_one xs p (hn.filter _)
  rw [heq] at h
  exact h

-- Terminal budget is the actual remaining number of Maker moves, not an
-- unrestricted counting proxy. Blocked flats remain blocked forever.
def Terminal {P : Type} [DecidableEq P] (flat : List P → Prop) (s : Position P) : Prop :=
  Legal s ∧ ∀ f, flat f → (∃ p, p ∈ f ∧ p ∈ s.b) ∨ 16-s.a.length < Missing f s.a

theorem terminal_no_loss {P : Type} [DecidableEq P] (flat : List P → Prop)
    {s : Position P} (hs : Terminal flat s) : ¬ Win flat s := by
  rintro ⟨f, hf, hsub⟩
  rcases hs.2 f hf with ⟨p, hp, hb⟩ | hmissing
  · exact (List.nodup_append.mp hs.1.1).2.2 p (hsub hp) p hb rfl
  · have hnil : f.filter (fun x => decide (x ∉ s.a)) = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro p hp
      simp [hsub hp]
    unfold Missing at hmissing
    rw [hnil] at hmissing
    simp at hmissing

theorem terminal_closed {P : Type} [DecidableEq P] (flat : List P → Prop)
    (nd : ∀ f, flat f → f.Nodup) (board : List P) (full : ∀ p : P, p ∈ board)
    (hboard : board.length = 32) {s t : Position P} (hs : Terminal flat s)
    (h : Move s t) : Terminal flat t := by
  have ht := legal_move hs.1 h
  refine ⟨ht, ?_⟩
  intro f hf
  rcases hs.2 f hf with ⟨p, hp, hb⟩ | hmissing
  · cases h with
    | maker q _ _ _ => exact Or.inl ⟨p, hp, hb⟩
    | breaker q _ _ _ => exact Or.inl ⟨p,hp,List.mem_cons_of_mem q hb⟩
  · cases h with
    | maker q _ _ _ =>
      right
      have hcap := maker_capacity board full hboard ht
      have hle := missing_cons_le f s.a q (nd f hf)
      change 16 - (s.a.length+1) < Missing f (q::s.a)
      change s.a.length + 1 ≤ 16 at hcap
      omega
    | breaker q _ _ _ => exact Or.inr hmissing

theorem literal_terminal_safe {P : Type} [DecidableEq P] (flat : List P → Prop)
    (nd : ∀ f, flat f → f.Nodup) (board : List P) (full : ∀ p : P, p ∈ board)
    (hboard : board.length = 32) (n : Nat) (s : Position P) (hs : Terminal flat s) :
    Safe (literalGame flat) n s :=
  safe_terminal (literalGame flat) (Terminal flat)
    (fun _ h => terminal_no_loss flat h)
    (fun _ _ h hmove => terminal_closed flat nd board full hboard h hmove) n s hs

-- An affine map is used only through its bijection and preservation of the
-- literal winning-set predicate. The map need not be a canonicalizer.
structure GeometryMap {P : Type} (flat : List P → Prop) where
  f : P → P
  g : P → P
  left : ∀ p, g (f p) = p
  right : ∀ p, f (g p) = p
  image : ∀ xs, flat xs → flat (xs.map f)
  preimage : ∀ xs, flat xs → flat (xs.map g)

def Related {P : Type} (flat : List P → Prop) (s c : Position P) : Prop :=
  ∃ e : GeometryMap flat,
    s.a.length = c.a.length ∧ s.b.length = c.b.length ∧
    (∀ p, p ∈ s.a ↔ e.f p ∈ c.a) ∧ (∀ p, p ∈ s.b ↔ e.f p ∈ c.b)

private theorem map_inj {P : Type} {flat : List P → Prop} (e : GeometryMap flat)
    {x y : P} (h : e.f x = e.f y) : x = y := by
  have h' := congrArg e.g h
  simpa only [e.left] using h'

theorem related_lost {P : Type} {flat : List P → Prop} {s c : Position P}
    (hr : Related flat s c) : Win flat s ↔ Win flat c := by
  obtain ⟨e, _, _, ha, _⟩ := hr
  constructor
  · rintro ⟨xs, hx, hsub⟩
    refine ⟨xs.map e.f, e.image xs hx, ?_⟩
    intro q hq
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
    exact (ha p).mp (hsub hp)
  · rintro ⟨xs, hx, hsub⟩
    refine ⟨xs.map e.g, e.preimage xs hx, ?_⟩
    intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    apply (ha (e.g q)).mpr
    rw [e.right]
    exact hsub hq

theorem related_turn {P : Type} {flat : List P → Prop} {s c : Position P}
    (hr : Related flat s c) : MakerTurn s ↔ MakerTurn c := by
  obtain ⟨_, ha, hb, _, _⟩ := hr
  unfold MakerTurn
  rw [ha,hb]

private theorem mem_cons_transport {P : Type} {flat : List P → Prop} (e : GeometryMap flat)
    {a b : List P} (h : ∀ p, p ∈ a ↔ e.f p ∈ b) (p x : P) :
    x ∈ p::a ↔ e.f x ∈ e.f p::b := by
  simp only [List.mem_cons, ← h x]
  constructor
  · rintro (rfl | hxa)
    · exact Or.inl rfl
    · exact Or.inr hxa
  · rintro (hxp | hxa)
    · exact Or.inl (map_inj e hxp)
    · exact Or.inr hxa

theorem related_forth {P : Type} {flat : List P → Prop} {s c t : Position P}
    (hr : Related flat s c) (hm : Move s t) : ∃ d, Move c d ∧ Related flat t d := by
  obtain ⟨e, hla, hlb, ha, hb⟩ := hr
  cases hm with
  | maker p hturn hna hnb =>
    have ht : MakerTurn c := by unfold MakerTurn at *; omega
    have hna' : e.f p ∉ c.a := fun h => hna ((ha p).mpr h)
    have hnb' : e.f p ∉ c.b := fun h => hnb ((hb p).mpr h)
    refine ⟨⟨e.f p::c.a,c.b⟩, Move.maker c (e.f p) ht hna' hnb', e, ?_, hlb, ?_, hb⟩
    · simp [hla]
    · exact mem_cons_transport e ha p
  | breaker p hturn hna hnb =>
    have ht : c.a.length = c.b.length + 1 := by omega
    have hna' : e.f p ∉ c.a := fun h => hna ((ha p).mpr h)
    have hnb' : e.f p ∉ c.b := fun h => hnb ((hb p).mpr h)
    refine ⟨⟨c.a,e.f p::c.b⟩, Move.breaker c (e.f p) ht hna' hnb', e, hla, ?_, ha, ?_⟩
    · simp [hlb]
    · exact mem_cons_transport e hb p

private theorem related_symm {P : Type} {flat : List P → Prop} {s c : Position P}
    (hr : Related flat s c) : Related flat c s := by
  obtain ⟨e, hla, hlb, ha, hb⟩ := hr
  let e' : GeometryMap flat := ⟨e.g,e.f,e.right,e.left,e.preimage,e.image⟩
  refine ⟨e', hla.symm, hlb.symm, ?_, ?_⟩
  · intro p
    have h := (ha (e.g p)).symm
    rwa [e.right] at h
  · intro p
    have h := (hb (e.g p)).symm
    rwa [e.right] at h

theorem literal_simulation {P : Type} (flat : List P → Prop) :
    Simulation (literalGame flat) (Related flat) := by
  refine ⟨fun h => related_lost h, fun h => related_turn h, fun h m => related_forth h m, ?_⟩
  intro s c d h m
  obtain ⟨t, ht, hdt⟩ := related_forth (related_symm h) m
  exact ⟨t,ht,related_symm hdt⟩

-- Exact geometry: a list represents an eight-element set closed under
-- ternary XOR. Nonempty such sets are precisely affine F_2-subspaces of
-- cardinality 8 (dimension 3). The map formula matches the packed witness.
abbrev Point := BitVec 5

def Flat3 (xs : List Point) : Prop :=
  xs.Nodup ∧ xs.length = 8 ∧
  ∀ x ∈ xs, ∀ y ∈ xs, ∀ z ∈ xs, (x ^^^ y ^^^ z) ∈ xs

def chooseXor (b : Bool) (x : Point) : Point := if b then x else 0

theorem choose_xor (b c : Bool) (x : Point) :
    chooseXor (b ^^ c) x = chooseXor b x ^^^ chooseXor c x := by
  cases b <;> cases c <;> simp [chooseXor]

def linear (d0 d1 d2 d3 d4 x : Point) : Point :=
  chooseXor (x.getLsbD 0) d0 ^^^ chooseXor (x.getLsbD 1) d1 ^^^
  chooseXor (x.getLsbD 2) d2 ^^^ chooseXor (x.getLsbD 3) d3 ^^^
  chooseXor (x.getLsbD 4) d4

theorem linear_xor (d0 d1 d2 d3 d4 x y : Point) :
    linear d0 d1 d2 d3 d4 (x ^^^ y) =
      linear d0 d1 d2 d3 d4 x ^^^ linear d0 d1 d2 d3 d4 y := by
  simp only [linear, BitVec.getLsbD_xor, choose_xor]
  ac_rfl

def affine (o d0 d1 d2 d3 d4 x : Point) : Point := o ^^^ linear d0 d1 d2 d3 d4 x

private theorem affine_cancel (o u v w : Point) :
    (o ^^^ u) ^^^ (o ^^^ v) ^^^ (o ^^^ w) = o ^^^ (u ^^^ v ^^^ w) := by
  calc
    _ = (o ^^^ o) ^^^ (o ^^^ (u ^^^ v ^^^ w)) := by ac_rfl
    _ = _ := by simp

theorem affine_ternary (o d0 d1 d2 d3 d4 x y z : Point) :
    affine o d0 d1 d2 d3 d4 (x ^^^ y ^^^ z) =
      affine o d0 d1 d2 d3 d4 x ^^^ affine o d0 d1 d2 d3 d4 y ^^^
      affine o d0 d1 d2 d3 d4 z := by
  simp only [affine, linear_xor]
  exact (affine_cancel _ _ _ _).symm

-- A ternary-XOR-preserving injection maps any flat to a flat.
theorem flat_image (f : Point → Point)
    (inj : ∀ {x y}, f x = f y → x = y)
    (pres : ∀ x y z, f (x ^^^ y ^^^ z) = f x ^^^ f y ^^^ f z)
    {xs : List Point} (h : Flat3 xs) : Flat3 (xs.map f) := by
  refine ⟨?_, by simpa using h.2.1, ?_⟩
  · exact List.Pairwise.map f (fun _ _ hne he => hne (inj he)) h.1
  · intro x hx y hy z hz
    obtain ⟨x',hx',rfl⟩ := List.mem_map.mp hx
    obtain ⟨y',hy',rfl⟩ := List.mem_map.mp hy
    obtain ⟨z',hz',rfl⟩ := List.mem_map.mp hz
    rw [← pres]
    exact List.mem_map.mpr ⟨_, h.2.2 x' hx' y' hy' z' hz', rfl⟩

theorem inverse_ternary (f g : Point → Point)
    (left : ∀ x, g (f x) = x) (right : ∀ x, f (g x) = x)
    (pres : ∀ x y z, f (x ^^^ y ^^^ z) = f x ^^^ f y ^^^ f z) :
    ∀ x y z, g (x ^^^ y ^^^ z) = g x ^^^ g y ^^^ g z := by
  intro x y z
  have h := pres (g x) (g y) (g z)
  rw [right, right, right] at h
  have h' := congrArg g h
  rw [left] at h'
  exact h'.symm

def affineGeometry (o d0 d1 d2 d3 d4 : Point) (g : Point → Point)
    (left : ∀ x, g (affine o d0 d1 d2 d3 d4 x) = x)
    (right : ∀ x, affine o d0 d1 d2 d3 d4 (g x) = x) : GeometryMap Flat3 := by
  let f := affine o d0 d1 d2 d3 d4
  have pf : ∀ x y z, f (x ^^^ y ^^^ z) = f x ^^^ f y ^^^ f z :=
    affine_ternary o d0 d1 d2 d3 d4
  refine ⟨f,g,left,right,?_,?_⟩
  · intro xs hx
    apply flat_image f _ pf hx
    intro x y h
    have h' := congrArg g h
    change g (affine o d0 d1 d2 d3 d4 x) = g (affine o d0 d1 d2 d3 d4 y) at h'
    simpa only [left] using h'
  · intro xs hx
    apply flat_image g _ (inverse_ternary f g left right pf) hx
    intro x y h
    have h' := congrArg f h
    change affine o d0 d1 d2 d3 d4 (g x) = affine o d0 d1 d2 d3 d4 (g y) at h'
    simpa only [right] using h'

-- A 32-point board, with all points represented exactly once.
def board : List Point := (List.range 32).map (BitVec.ofNat 5)

theorem board_length : board.length = 32 := by simp [board]

theorem board_full (p : Point) : p ∈ board := by
  apply List.mem_map.mpr
  refine ⟨p.toNat, List.mem_range.mpr p.isLt, ?_⟩
  apply BitVec.eq_of_toNat_eq
  simp

-- Final literal certificate theorem. To apply this theorem to the 124543
-- node certificate, its local obligations must still be established by the
-- finite checker. No claim that this file kernel-evaluates that large DAG.
theorem literal_affine_certificate (C : Position Point → Prop)
    (valid : ∀ s, C s → ¬ Win Flat3 s ∧ (Terminal Flat3 s ∨
      (MakerTurn s ∧ ∀ t, Move s t → ∃ c, C c ∧ Related Flat3 t c) ∨
      (¬ MakerTurn s ∧ ∃ t c, Move s t ∧ C c ∧ Related Flat3 t c)))
    (root : C ⟨[],[]⟩) : Safe (literalGame Flat3) 32 ⟨[],[]⟩ :=
  certificate_safe (literalGame Flat3) (Related Flat3) (literal_simulation Flat3)
    C (Terminal Flat3) (literal_terminal_safe Flat3 (fun _ h => h.1) board board_full board_length)
    valid 32 _ root

#print axioms related_lost
#print axioms literal_simulation
#print axioms affine_ternary
#print axioms affineGeometry
#print axioms literal_affine_certificate

#print axioms safe_transport
#print axioms certificate_safe
#print axioms maker_capacity
#print axioms terminal_closed
#print axioms literal_terminal_safe

end AffineDefense21
