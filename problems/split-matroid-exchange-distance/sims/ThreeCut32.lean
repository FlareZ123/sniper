import Std

/-! Literal mask paths and adversarial certificate soundness for three-row cuts.
    Eleven names suffice after normalization; a set is a mask with exactly
    three set bits.  The proof works with any forbidden predicate satisfying
    the linear triple packing axiom. -/
namespace ThreeCut32

abbrev Row := Nat
structure State where
  a : Row
  b : Row
  c : Row
  deriving DecidableEq, BEq, Repr

def State.rows (s : State) : List Row := [s.a,s.b,s.c]
def pop (a : Nat) : Nat := (List.range 11).countP (fun i => a.testBit i)
def shape (a : Row) : Bool := decide (a < 2048) && pop a == 3
def shapeState (s : State) : Bool := s.rows.all shape
def diff (a b : Row) : Row := a &&& (a ^^^ b)
def one (a : Row) : Bool := pop a == 1

theorem diff_bit (a b i : Nat) : (diff a b).testBit i = (a.testBit i && !b.testBit i) := by
  simp only [diff, Nat.testBit_and, Nat.testBit_xor]
  cases a.testBit i <;> cases b.testBit i <;> decide

def swapPair (a b x y : Row) : Bool :=
  one (diff a x) && one (diff x a) &&
  diff a x == diff y b && diff x a == diff b y

def swapStep (s t : State) : Bool :=
  (s.c == t.c && swapPair s.a s.b t.a t.b) ||
  (s.b == t.b && swapPair s.a s.c t.a t.c) ||
  (s.a == t.a && swapPair s.b s.c t.b t.c)

def repl (a b : Row) : Bool :=
  diff a b == 128 && diff b a == 256

def transferStep (s t : State) : Bool :=
  (s.b == t.b && s.c == t.c && repl s.a t.a) ||
  (s.a == t.a && s.c == t.c && repl s.b t.b) ||
  (s.a == t.a && s.b == t.b && repl s.c t.c)

inductive Mode where
  | ordinary | transfer
  deriving DecidableEq, BEq, Repr

def step (m : Mode) (s t : State) : Bool :=
  swapStep s t || (m == .transfer && transferStep s t)

def pathOK (m : Mode) (s : State) : List State → Bool
  | [] => true
  | t::ts => step m s t && shapeState t && pathOK m t ts

def transferCount : State → List State → Nat
  | _, [] => 0
  | s, t::ts => (if transferStep s t then 1 else 0) + transferCount t ts

def fixed (s t : State) : Nat := (if s.a == t.a then 1 else 0) +
  (if s.b == t.b then 1 else 0) + (if s.c == t.c then 1 else 0)
def agrees (s t : State) : Nat := pop (s.a &&& t.a) + pop (s.b &&& t.b) + pop (s.c &&& t.c)

def startAt (x y : State) (rev : Bool) : State := if rev then y else x
def goalAt (x y : State) (rev : Bool) : State := if rev then x else y

def goalOK (m : Mode) (x y : State) (rev : Bool) (p : List State) : Bool :=
  let s := startAt x y rev
  let t := goalAt x y rev
  let last := p.getLastD s
  match m with
  | .ordinary => (decide (0 < fixed last t) && decide (p.length ≤ 3 * fixed last t)) ||
      decide (p.length + 3 ≤ agrees last t)
  | .transfer => !rev && (last == t) && decide (p.length ≤ 7) && transferCount s p == 2

def visit (p : List State) : List Row := p.flatMap State.rows

def conflict (a b : Row) : Bool := a != b && decide (2 ≤ pop (a &&& b))

def Packing (bad : Row → Prop) : Prop := ∀ a b, bad a → bad b → conflict a b = false

def Good (bad : Row → Prop) (xs : List Row) : Prop := ∀ t, t ∈ xs → ¬ bad t
def Forced (bad : Row → Prop) (xs : List Row) : Prop := ∀ t, t ∈ xs → bad t

def Witness (m : Mode) (x y : State) (bad : Row → Prop) : Prop :=
  ∃ rev p, pathOK m (startAt x y rev) p = true ∧ goalOK m x y rev p = true ∧ Good bad (visit p)

structure Node where
  f : List Row
  rev : Bool
  path : List State
  kids : List (Row × Nat)
  deriving Repr

def childOK (prev : List (List Row)) (f : List Row) (t : Row) (k : Row × Nat) : Bool :=
  k.1 == t && match prev[k.2]? with
  | none => false
  | some g => g.all (fun u => (t::f).contains u)

def cover (known : List Row) (prev : List (List Row)) (n : Node) (t : Row) : Bool :=
  !n.f.contains t && (known.contains t || n.f.any (conflict t) ||
    n.kids.any (childOK prev n.f t))

def checkNode (m : Mode) (x y : State) (prev : List (List Row)) (n : Node) : Bool :=
  pathOK m (startAt x y n.rev) n.path && goalOK m x y n.rev n.path &&
    (visit n.path).all (cover (x.rows ++ y.rows) prev n)

def checkAux (m : Mode) (x y : State) (prev : List (List Row)) : List Node → Bool
  | [] => prev.any List.isEmpty
  | n::ns => checkNode m x y prev n && checkAux m x y (prev ++ [n.f]) ns

def check (m : Mode) (x y : State) (ns : List Node) : Bool :=
  shapeState x && shapeState y && checkAux m x y [] ns

def PrevSound (m : Mode) (x y : State) (bad : Row → Prop) (prev : List (List Row)) : Prop :=
  ∀ f, f ∈ prev → Forced bad f → Witness m x y bad

theorem nodeSound (m : Mode) (x y : State) (bad : Row → Prop)
    (pack : Packing bad) (known : Good bad (x.rows ++ y.rows))
    (prev : List (List Row)) (n : Node)
    (hp : PrevSound m x y bad prev) (hc : checkNode m x y prev n = true)
    (hf : Forced bad n.f) : Witness m x y bad := by
  classical
  simp only [checkNode, Bool.and_eq_true] at hc
  rcases hc with ⟨⟨hpath,hgoal⟩,hcov⟩
  by_cases hg : Good bad (visit n.path)
  · exact ⟨n.rev,n.path,hpath,hgoal,hg⟩
  · have hex : ∃ t, t ∈ visit n.path ∧ bad t := by
      apply Classical.byContradiction
      intro hn
      apply hg
      intro t ht hb
      exact hn ⟨t,ht,hb⟩
    obtain ⟨t,ht,htbad⟩ := hex
    have h := (List.all_eq_true.mp hcov) t ht
    simp only [cover, Bool.and_eq_true, Bool.or_eq_true] at h
    rcases h with ⟨_, (hk | hconf) | hchild⟩
    · exact False.elim (known t (List.contains_iff_mem.mp hk) htbad)
    · obtain ⟨u,hu,hcon⟩ := List.any_eq_true.mp hconf
      exact False.elim (Bool.noConfusion (hcon.symm.trans (pack t u htbad (hf u hu))))
    · obtain ⟨kid,_,hck⟩ := List.any_eq_true.mp hchild
      unfold childOK at hck
      simp only [Bool.and_eq_true] at hck
      cases hg' : prev[kid.2]? with
      | none => simp [hg'] at hck
      | some g =>
        have hgmem : g ∈ prev := by
          obtain ⟨hi,he⟩ := List.getElem?_eq_some_iff.mp hg'
          rw [← he]
          exact List.getElem_mem hi
        have hall : g.all (fun u => (t::n.f).contains u) = true := by simpa [hg'] using hck.2
        apply hp g hgmem
        intro u hu
        have hm := List.contains_iff_mem.mp ((List.all_eq_true.mp hall) u hu)
        rcases List.mem_cons.mp hm with he | hm
        · simpa [he] using htbad
        · exact hf u hm

theorem auxSound (m : Mode) (x y : State) (bad : Row → Prop)
    (pack : Packing bad) (known : Good bad (x.rows ++ y.rows))
    (prev : List (List Row)) (ns : List Node)
    (hp : PrevSound m x y bad prev) (hc : checkAux m x y prev ns = true) :
    Witness m x y bad := by
  induction ns generalizing prev with
  | nil =>
    simp only [checkAux] at hc
    obtain ⟨f,hf,he⟩ := List.any_eq_true.mp hc
    apply hp f hf
    have he' : f = [] := by simpa using he
    simp [he', Forced]
  | cons n ns ih =>
    simp only [checkAux, Bool.and_eq_true] at hc
    apply ih (prev ++ [n.f]) _ hc.2
    intro f hmem hforced
    rcases List.mem_append.mp hmem with hmem | hmem
    · exact hp f hmem hforced
    · have hEq : f = n.f := by simpa using hmem
      exact nodeSound m x y bad pack known prev n hp hc.1 (hEq ▸ hforced)

theorem checkSound (m : Mode) (x y : State) (bad : Row → Prop)
    (pack : Packing bad) (known : Good bad (x.rows ++ y.rows))
    (ns : List Node) (hc : check m x y ns = true) : Witness m x y bad := by
  simp only [check, Bool.and_eq_true] at hc
  apply auxSound m x y bad pack known [] ns _ hc.2
  simp [PrevSound]

-- Local cut sharing: source/target incidence counts are disjoint among 3 indices.
theorem common_count_at_most_one (s t : Nat) (h : s + t ≤ 3) : min s t ≤ 1 := by omega

-- Repeated same-direction transfers: earliest exception pays all later ones.
theorem repeated_exception_budget (n q j e S : Nat)
    (_hj : 1 ≤ j) (_hjq : j ≤ q) (he : e ≤ q-j+1)
    (hS : 2*(q-j+2) ≤ S) (hW : S ≤ 3*n) :
    e + (3*n-S) ≤ 3*(n-1) := by omega

theorem three_cut_ordinary_budget (k q c : Nat) (_hq : 1 ≤ q) (h : q < k)
    (hc : c ≤ 3*q) : c + 3*(k-q-1) ≤ 3*(k-1) := by omega

theorem three_cut_agreement_budget (k c s : Nat) (hs : s ≤ 3*k)
    (h : c+3 ≤ s) : c + (3*k-s) ≤ 3*(k-1) := by omega

theorem three_cut_transfer_budget (k t c e : Nat) (hkt : k=t+3)
    (hc : c ≤ 7) (h : e ≤ 2) (ht : 2 ≤ t) :
    c+2+e+(3*(t-1)-e) ≤ 3*(k-1) := by omega

#print axioms diff_bit
#print axioms nodeSound
#print axioms auxSound
#print axioms checkSound
#print axioms common_count_at_most_one
#print axioms repeated_exception_budget
#print axioms three_cut_ordinary_budget
#print axioms three_cut_agreement_budget
#print axioms three_cut_transfer_budget

end ThreeCut32
