import Std

namespace BinaryDisplacement68

abbrev Tok := Nat × Bool
abbrev Pair := Nat × Nat

structure Scan where
  pending : List Nat := []
  orphan : List Nat := []
  pairs : List Pair := []
  deriving Repr

def step (s : Scan) (t : Tok) : Scan :=
  if t.2 then {s with pending := t.1 :: s.pending}
  else match s.pending with
  | [] => {s with orphan := t.1 :: s.orphan}
  | a :: as => {s with pending := as, pairs := (a,t.1) :: s.pairs}

def scan (w : List Tok) (s : Scan) : Scan := w.foldl step s

theorem scan_append (x y : List Tok) (s : Scan) :
    scan (x ++ y) s = scan y (scan x s) := by
  simp [scan, List.foldl_append]

inductive Dyck : List Tok → Prop where
  | nil : Dyck []
  | pair (a b : Nat) {inner tail : List Tok} : Dyck inner → Dyck tail →
      Dyck ((a,true) :: inner ++ (b,false) :: tail)

def Extends (a b : Scan) : Prop :=
  a.pending = b.pending ∧ a.orphan = b.orphan ∧
  ∀ p, p ∈ a.pairs → p ∈ b.pairs

theorem extends_refl (s : Scan) : Extends s s := ⟨rfl,rfl,fun _ h => h⟩

theorem extends_trans {a b c : Scan} (h : Extends a b) (g : Extends b c) : Extends a c :=
  ⟨h.1.trans g.1,h.2.1.trans g.2.1,fun p hp => g.2.2 p (h.2.2 p hp)⟩

theorem step_extends {a b : Scan} (h : Extends a b) (t : Tok) : Extends (step a t) (step b t) := by
  rcases a with ⟨ap,ao,am⟩
  rcases b with ⟨bp,bo,bm⟩
  simp [Extends] at h
  rcases h with ⟨rfl,rfl,h⟩
  rcases t with ⟨i,bit⟩
  cases bit <;> cases ap <;> simp [step, Extends] <;> grind

-- A balanced chunk neither touches the inherited stack nor creates an orphan.
-- The old pair list is a literal suffix, not merely a set inclusion.
theorem dyck_suffix {w : List Tok} (h : Dyck w) : ∀ s : Scan,
    ∃ ps : List Pair, scan w s = {s with pairs := ps ++ s.pairs} := by
  induction h with
  | nil =>
      intro s
      exact ⟨[],rfl⟩
  | @pair a b inner tail hi ht ii it =>
      intro s
      obtain ⟨pi, ei⟩ := ii ({s with pending := a :: s.pending})
      let mid : Scan := {s with pairs := (a,b) :: pi ++ s.pairs}
      obtain ⟨pt, et⟩ := it mid
      refine ⟨pt ++ (a,b) :: pi, ?_⟩
      change scan ((a,true) :: (inner ++ (b,false) :: tail)) s = _
      rw [show scan ((a,true) :: (inner ++ (b,false) :: tail)) s =
        scan (inner ++ (b,false) :: tail) {s with pending := a :: s.pending} by rfl]
      rw [scan_append, ei]
      have hm : scan ((b,false) :: tail) {s with pending := a :: s.pending, pairs := pi ++ s.pairs} = scan tail mid := by rfl
      rw [hm,et]
      simp [mid,List.append_assoc]

theorem dyck_extends {w : List Tok} (h : Dyck w) (s : Scan) : Extends s (scan w s) := by
  obtain ⟨ps,e⟩ := dyck_suffix h s
  rw [e]
  exact ⟨rfl,rfl,fun p hp => List.mem_append.mpr (Or.inr hp)⟩

-- Insert balanced words in the gaps of the skeleton, never across its tokens.
inductive Insertion : List Tok → List Tok → Prop where
  | nil {chunk : List Tok} : Dyck chunk → Insertion [] chunk
  | cons (t : Tok) {chunk sk full : List Tok} : Dyck chunk → Insertion sk full →
      Insertion (t :: sk) (chunk ++ t :: full)

theorem scan_insertion {sk full : List Tok} (h : Insertion sk full) :
    ∀ a b : Scan, Extends a b → Extends (scan sk a) (scan full b) := by
  induction h with
  | nil hd =>
      intro a b hab
      exact extends_trans hab (dyck_extends hd b)
  | @cons t chunk sk full hd hi ih =>
      intro a b hab
      rw [scan_append]
      change Extends (scan sk (step a t)) (scan full (step (scan chunk b) t))
      exact ih _ _ (step_extends (extends_trans hab (dyck_extends hd b)) t)

def Seen (s : Scan) (i : Nat) : Prop :=
  i ∈ s.pending ∨ i ∈ s.orphan ∨ ∃ p ∈ s.pairs, i = p.1 ∨ i = p.2

theorem seen_step (s : Scan) (t : Tok) (i : Nat) :
    Seen (step s t) i ↔ Seen s i ∨ i = t.1 := by
  rcases s with ⟨sp,so,sm⟩
  rcases t with ⟨a,bit⟩
  cases bit <;> cases sp <;> simp [step,Seen]
  all_goals grind

theorem seen_scan (w : List Tok) (s : Scan) (i : Nat) :
    Seen (scan w s) i ↔ Seen s i ∨ ∃ t ∈ w, i = t.1 := by
  induction w generalizing s with
  | nil => simp [scan]
  | cons t w ih =>
      change Seen (scan w (step s t)) i ↔ _
      rw [ih,seen_step]
      simp only [List.mem_cons]
      grind

def empty : Scan := {}

-- The surviving skeleton positions are determined by the surviving pairs:
-- unmatched positions are invariant under all permitted insertions.
theorem retained_positions {sk₁ sk₂ full : List Tok}
    (h₁ : Insertion sk₁ full) (h₂ : Insertion sk₂ full)
    (hp : ∀ p, p ∈ (scan sk₁ empty).pairs ↔ p ∈ (scan sk₂ empty).pairs) (i : Nat) :
    (∃ t ∈ sk₁, i = t.1) ↔ (∃ t ∈ sk₂, i = t.1) := by
  have e₁ := scan_insertion h₁ empty empty (extends_refl empty)
  have e₂ := scan_insertion h₂ empty empty (extends_refl empty)
  have hpend := e₁.1.trans e₂.1.symm
  have horph := e₁.2.1.trans e₂.2.1.symm
  have hs : Seen (scan sk₁ empty) i ↔ Seen (scan sk₂ empty) i := by
    simp only [Seen,hpend,horph,hp]
  have hh : ¬ Seen empty i := by simp [Seen,empty]
  rw [seen_scan,seen_scan] at hs
  simpa [hh] using hs

-- Numeric capacity of a binary-tail state.
def nextCarry (q x : Nat) : Nat := q + x - 1

def UnitCarry : Nat → List Nat → Prop
  | q, [] => q ≤ 1
  | q, x :: xs => q ≤ 1 ∧ x ≤ 2 ∧ UnitCarry (nextCarry q x) xs

theorem unit_head {q : Nat} {xs : List Nat} (h : UnitCarry q xs) : q ≤ 1 := by
  cases xs <;> simp [UnitCarry] at h <;> omega

theorem count_twos_capacity (xs : List Nat) (q : Nat) (h : UnitCarry q xs) :
    xs.count 2 + q ≤ xs.count 0 + 1 := by
  induction xs generalizing q with
  | nil => simpa [UnitCarry] using h
  | cons x xs ih =>
      rcases h with ⟨hq,hx,ht⟩
      have hn := unit_head ht
      have hi := ih (nextCarry q x) ht
      have hcases : x = 0 ∨ x = 1 ∨ x = 2 := by omega
      rcases hcases with rfl | rfl | rfl <;> simp [nextCarry] at hi hn ⊢ <;> omega

theorem binary_budget (n m r z s : Nat) (hn : n = m + r + z)
    (hz : m ≤ z + 1) (hs : 2*s ≤ r) : 2*(m+s) ≤ n+1 := by omega

theorem binary_budget_floor (n m r z s : Nat) (hn : n = m + r + z)
    (hz : m ≤ z + 1) (hs : 2*s ≤ r) : m+s ≤ (n+1)/2 := by omega

-- A gap of one cannot reduce a carry cell that was >=2.
theorem gap_one_height (q x : Nat) (hx : x ≤ 2)
    (hpos : 0 < q) (hzero : nextCarry q x = 0) : q = 1 := by
  unfold nextCarry at hzero
  omega

#print axioms dyck_suffix
#print axioms scan_insertion
#print axioms retained_positions
#print axioms count_twos_capacity
#print axioms binary_budget_floor
#print axioms gap_one_height

end BinaryDisplacement68
