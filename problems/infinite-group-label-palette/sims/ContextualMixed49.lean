import Std

/- Abstract all-order proof of the contextual certificate and the exact
   representative selection, with no bound on graph order or multiplicity. -/
namespace ContextualMixed49

universe u v w
variable {L : Type u} {R : Type v} {D : Type w}

def Cover (le : R → R → Prop) (F : R → Prop) (r : R) : Prop :=
  ∃ a, F a ∧ le a r

inductive Net (base : L → R → Prop) (allowed : L → L → L → D → Prop)
    (par : R → R → R) (ser : D → R → R → R) : Bool → L → R → Prop where
  | baseNet {i r} : base i r → Net base allowed par ser false i r
  | join {i r s} : Net base allowed par ser false i r →
      Net base allowed par ser true i s → Net base allowed par ser false i (par r s)
  | ear {i j k r s d} : allowed i j k d → Net base allowed par ser false j r →
      Net base allowed par ser false k s → Net base allowed par ser true i (ser d r s)

structure Certificate (le : R → R → Prop)
    (base : L → R → Prop) (allowed : L → L → L → D → Prop)
    (par : R → R → R) (ser : D → R → R → R) (E P : L → R → Prop) : Prop where
  trans : ∀ {a b c}, le a b → le b c → le a c
  parMono : ∀ {a b x y}, le a x → le b y → le (par a b) (par x y)
  serMono : ∀ d {a b x y}, le a x → le b y → le (ser d a b) (ser d x y)
  baseCov : ∀ i r, base i r → Cover le (E i) r
  joinCov : ∀ i a b, E i a → P i b → Cover le (E i) (par a b)
  earCov : ∀ i j k d a b, allowed i j k d → E j a → E k b → Cover le (P i) (ser d a b)

variable {le : R → R → Prop} {base : L → R → Prop}
variable {allowed : L → L → L → D → Prop}
variable {par : R → R → R} {ser : D → R → R → R}
variable {E P : L → R → Prop}

theorem cover_of_cover (trans : ∀ {a b c : R}, le a b → le b c → le a c)
    {F : R → Prop} {x y : R} (h : Cover le F x) (hxy : le x y) : Cover le F y := by
  obtain ⟨a, ha, hax⟩ := h
  exact ⟨a, ha, trans hax hxy⟩

/-- The two families cover all well-formed networks, not merely a bounded census. -/
theorem grammar_cover (C : Certificate le base allowed par ser E P)
    {k i r} (g : Net base allowed par ser k i r) :
    Cover le (if k then P i else E i) r := by
  induction g with
  | baseNet hb => exact C.baseCov _ _ hb
  | @join i r s gr gs ihr ihs =>
    obtain ⟨a, ha, har⟩ := ihr
    obtain ⟨b, hb, hbs⟩ := ihs
    exact cover_of_cover (le := le) C.trans (C.joinCov i a b ha hb) (C.parMono har hbs)
  | @ear i j k r s d hd gr gs ihr ihs =>
    obtain ⟨a, ha, har⟩ := ihr
    obtain ⟨b, hb, hbs⟩ := ihs
    exact cover_of_cover (le := le) C.trans (C.earCov i j k d a b hd ha hb) (C.serMono d har hbs)

/-- Preserve a distinguished base with any finite number of attachments. -/
theorem marked_base_cover (C : Certificate le base allowed par ser E P)
    {i : L} {T : R → Prop} {r : R} (hbase : Cover le T r)
    (hattach : ∀ a b, T a → P i b → Cover le T (par a b))
    (ps : List R) (hp : ∀ p ∈ ps, Net base allowed par ser true i p) :
    Cover le T (ps.foldl par r) := by
  induction ps generalizing r with
  | nil => simpa using hbase
  | cons p ps ih =>
    obtain ⟨a, ha, har⟩ := hbase
    obtain ⟨b, hb, hbp⟩ := grammar_cover C (hp p (by simp))
    have hc : Cover le T (par r p) :=
      cover_of_cover (le := le) C.trans (hattach a b ha hb) (C.parMono har hbp)
    exact ih hc (by intro x hx; exact hp x (by simp [hx]))

/-- Direct root closure needs no clipping of the last boundary sum. -/
theorem root_accept (C : Certificate le base allowed par ser E P)
    {i : L} {T : R → Prop} {x y : R} (ok : R → R → Prop)
    (mono : ∀ {a b x y}, le a x → le b y → ok a b → ok x y)
    (hx : Cover le T x) (hy : Net base allowed par ser true i y)
    (hclose : ∀ a b, T a → P i b → ok a b) : ok x y := by
  obtain ⟨a, ha, hax⟩ := hx
  obtain ⟨b, hb, hby⟩ := grammar_cover C hy
  exact mono hax hby (hclose a b ha hb)

def exceptional (m n : Nat) (d : Bool) : Prop :=
  (m = 1 ∧ n = 0) ∨ (m = 1 ∧ n = 1 ∧ d = false) ∨ (m = 2 ∧ n = 0 ∧ d = false)

def markedBase (m n : Nat) (d : Bool) : Prop :=
  ((1 ≤ m ∧ m ≤ 5 ∧ n ≤ 6) ∨
    (m = 6 ∧ n = 0 ∧ d = false) ∨ (m = 1 ∧ n = 7 ∧ d = false)) ∧
  ¬ exceptional m n d

/-- Every actual nonexceptional bundle has one of the tested marked bases,
    removable only by neutral groups of four eligible and six ordinary paths. -/
theorem marked_representative (m n : Nat) (d : Bool) (hm : 1 ≤ m)
    (h : ¬ exceptional m n d) :
    ∃ a b, markedBase a b d ∧ a ≤ m ∧ b ≤ n ∧ (m-a)%4 = 0 ∧ (n-b)%6 = 0 := by
  let a := if m = 1 then 1 else 2+(m-2)%4
  let b := if n = 0 then 0 else 1+(n-1)%6
  have ha : 1 ≤ a ∧ a ≤ 5 ∧ a ≤ m ∧ (m-a)%4 = 0 := by
    dsimp [a]; split <;> omega
  have hb : b ≤ 6 ∧ b ≤ n ∧ (n-b)%6 = 0 := by
    dsimp [b]; split <;> omega
  have h1 : a = 1 → m = 1 := by dsimp [a]; split <;> omega
  have h0 : b = 0 → n = 0 := by dsimp [b]; split <;> omega
  by_cases he : exceptional a b d
  · rcases he with hS | hA | hB
    · exact False.elim (h (Or.inl ⟨h1 hS.1,h0 hS.2⟩))
    · have hM : m = 1 := h1 hA.1
      have hN : n ≠ 1 := by intro hn; exact h (Or.inr (Or.inl ⟨hM,hn,hA.2.2⟩))
      have hn7 : 7 ≤ n ∧ (n-7)%6 = 0 := by omega
      refine ⟨1,7,?_,by omega,hn7.1,by omega,hn7.2⟩
      exact ⟨Or.inr (Or.inr ⟨rfl,rfl,hA.2.2⟩), by simp [exceptional]⟩
    · have hN : n = 0 := h0 hB.2.1
      have hM : m ≠ 2 := by intro hm2; exact h (Or.inr (Or.inr ⟨hm2,hN,hB.2.2⟩))
      have hm6 : 6 ≤ m ∧ (m-6)%4 = 0 := by omega
      refine ⟨6,0,?_,hm6.1,by omega,hm6.2,by omega⟩
      exact ⟨Or.inr (Or.inl ⟨rfl,rfl,hB.2.2⟩), by simp [exceptional]⟩
  · exact ⟨a,b,⟨Or.inl ⟨ha.1,ha.2.1,hb.1⟩,he⟩,ha.2.2.1,hb.2.1,ha.2.2.2,hb.2.2⟩

#print axioms grammar_cover
#print axioms marked_base_cover
#print axioms root_accept
#print axioms marked_representative
end ContextualMixed49
