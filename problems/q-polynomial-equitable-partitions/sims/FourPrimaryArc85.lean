import Std

/-! Four-primary retained-order model.  States 2i-1 and 2i mean C_i
(i,i) and M_i (i,i+1).  A domain contains every still possible state
of a nonzero frequency.  The certificate only deletes states with
no compatible neighbor, so no complete assignment is ever discarded. -/
namespace FourPrimaryArc85

abbrev Part := List Nat
abbrev Domains := List (List Nat)
def low (s : Nat) : Nat := (s+1)/2
def top (s : Nat) : Nat := (s+2)/2
def color (s : Nat) : Nat := if s % 2 = 0 then 0 else if low s % 2 = 1 then 1 else 2
def states (d : Nat) : List Nat := (List.range (2*d-1)).map (·+1)
def cells : List Nat := (List.range 24).filter (· != 0)
def label (f : Part) (i : Nat) : Nat := f[i]?.getD 0
def alt (d : Nat) : Part := (List.range d).map (· % 2)
def coarser (d : Nat) (f g : Part) : Bool :=
  (List.range d).all fun i => (List.range i).all fun j =>
    label g i != label g j || label f i == label f j
-- Cut threshold on the state code (not the sum l+h).
def cut (d : Nat) (f : Part) : Nat :=
  let isA := label f 0 == label f 1
  let t := (List.range (d-2)).find? fun j =>
    if isA then label f (j+2) != label f 0 else label f (j+2) != label f j
  match t with
  | none => 0
  | some j => if isA then 2*(j+2) else 2*(j+2)-1

def permit (d a : Nat) (f g h : Part) : Bool :=
  let fs := [alt d, f, g, h]
  cut d f != 0 && cut d g != 0 && cut d h != 0 &&
    (a != 1 || label f 0 == label f 2) &&
    fs.all (fun r => fs.any (fun t => !(coarser d r t)))

def paired (f : Part) (s t : Nat) : Bool :=
  let a := label f (low s - 1); let b := label f (top s - 1)
  let c := label f (low t - 1); let e := label f (top t - 1)
  (a == c && b == e) || (a == e && b == c)
def qRel (d : Nat) (f : Part) (s t : Nat) : Bool :=
  paired f s t && decide (low s <= low t + 1) && decide (low t <= low s + 1) &&
    decide (top s <= top t + 1) && decide (top t <= top s + 1) &&
    (decide (cut d f <= s) == decide (cut d f <= t))
def pRel (s t : Nat) : Bool := color s == color t && decide (low s <= low t + 1)

structure Edge where
  x : Nat
  y : Nat
  k : Nat -- 0 repeated primary; 1,2,3 thin axes
  deriving Repr, DecidableEq

def edges : List Edge :=
  ((List.range 3).flatMap fun k => (List.range 3).flatMap fun r =>
    ((List.range 8).filter fun b => !b.testBit k && (r != 0 || b != 0)).map fun b =>
      ⟨8*r+b, 8*r+b+2^k, k+1⟩) ++
  ((List.range 3).flatMap fun r => ((List.range 3).filter (fun t => decide (r<t))).flatMap fun t =>
    ((List.range 8).filter (· != 0)).map fun b => ⟨8*r+b,8*t+b,0⟩)

def eRel (d : Nat) (f g h : Part) (e : Edge) : Nat → Nat → Bool :=
  match e.k with
  | 0 => pRel
  | 1 => qRel d f
  | 2 => qRel d g
  | _ => qRel d h

def pop3 (b : Nat) : Nat := (List.range 3).countP (fun k => b.testBit k)
def outside (b a : Nat) : Nat := (List.range 3).countP (fun k => b.testBit k && !a.testBit k)
def subset3 (a b : Nat) : Bool := (List.range 3).all (fun k => !a.testBit k || b.testBit k)
def initAllowed (a x s : Nat) : Bool :=
  let r := x/8; let b := x%8
  let bound := if r == 2 && subset3 a b then 1+outside b a else 2+outside b a
  x != 0 && decide (low s <= bound) &&
  (r != 0 || decide (low s <= pop3 b)) &&
  (x != 1 && x != 2 && x != 4 || s == 2) &&
  (b != 0 || s == 2 || s == 4) &&
  (x != 16 || s == 4) && (x != 16+a || s == 2) &&
  (x != 23 || decide (2 <= low s)) &&
  (r != 2 || b == 0 || s != 1)
def initial (d a : Nat) : Domains :=
  (List.range 24).map fun x => (states d).filter (initAllowed a x)
def atD (D : Domains) (x : Nat) : List Nat := D[x]?.getD []
def prune (D : Domains) (x y : Nat) (R : Nat → Nat → Bool) : Domains :=
  let X := atD D x; let Y := atD D y
  (D.set x (X.filter fun s => Y.any (R s))).set y (Y.filter fun t => X.any (fun s => R s t))
def runEdges (d : Nat) (f g h : Part) (D : Domains) (es : List Edge) : Domains :=
  match es with
  | [] => D
  | e :: rest =>
    let D' := prune D e.x e.y (eRel d f g h e)
    if (atD D' e.x).isEmpty || (atD D' e.y).isEmpty then D'
    else runEdges d f g h D' rest
def finalDomains (d a : Nat) (f g h : Part) : Domains :=
  runEdges d f g h (initial d a) (edges ++ edges ++ edges)
def failed (d : Nat) (D : Domains) : Bool :=
  cells.any (fun x => (atD D x).isEmpty) ||
    !(cells.any (fun x => (atD D x).any (fun s => top s == d)))
def verify (d a : Nat) (f g h : Part) : Bool :=
  if permit d a f g h then failed d (finalDomains d a f g h) else true

-- Semantic soundness of the entire pruning procedure, independently of
-- the finite numerical evaluations below.
def Realizes (D : Domains) (z : Nat → Nat) : Prop := ∀ x ∈ cells, z x ∈ atD D x

theorem index_of_mem {D : Domains} {x s : Nat} (h : s ∈ atD D x) : x < D.length := by
  by_cases hx : x < D.length
  · exact hx
  · have h' : D.length ≤ x := by omega
    simp [atD, List.getElem?_eq_none h'] at h

theorem prune_preserves {D : Domains} {z : Nat → Nat} {x y : Nat} {R : Nat → Nat → Bool}
    (hD : Realizes D z) (hx : x ∈ cells) (hy : y ∈ cells) (hne : x ≠ y)
    (hR : R (z x) (z y) = true) : Realizes (prune D x y R) z := by
  have hxlt := index_of_mem (hD x hx)
  have hylt := index_of_mem (hD y hy)
  have hX : z x ∈ (atD D x).filter (fun s => (atD D y).any (R s)) :=
    List.mem_filter.mpr ⟨hD x hx, List.any_eq_true.mpr ⟨z y, hD y hy, hR⟩⟩
  have hY : z y ∈ (atD D y).filter (fun t => (atD D x).any (fun s => R s t)) :=
    List.mem_filter.mpr ⟨hD y hy, List.any_eq_true.mpr ⟨z x, hD x hx, hR⟩⟩
  intro i hi
  by_cases hix : i = x
  · subst i
    simpa [prune, atD, List.getElem?_set, hne, Ne.symm hne, hxlt] using hX
  by_cases hiy : i = y
  · subst i
    simpa [prune, atD, List.getElem?_set, hylt, List.length_set] using hY
  · simpa [prune, atD, List.getElem?_set, Ne.symm hix, Ne.symm hiy] using hD i hi

def edgeOK (e : Edge) : Bool := cells.contains e.x && cells.contains e.y && e.x != e.y

theorem edge_checked : edges.all edgeOK = true := by decide

theorem edge_valid (e : Edge) (he : e ∈ edges) : e.x ∈ cells ∧ e.y ∈ cells ∧ e.x ≠ e.y := by
  have h := List.all_eq_true.mp edge_checked e he
  simpa [edgeOK, Bool.and_eq_true, and_assoc] using h

theorem run_preserves (d : Nat) (f g h : Part) (es : List Edge) (D : Domains) (z : Nat → Nat)
    (hD : Realizes D z) (he : ∀ e ∈ es, e ∈ edges)
    (hr : ∀ e ∈ es, eRel d f g h e (z e.x) (z e.y) = true) :
    Realizes (runEdges d f g h D es) z := by
  induction es generalizing D with
  | nil => exact hD
  | cons e es ih =>
    have he' := edge_valid e (he e (by simp))
    have hD' := prune_preserves hD he'.1 he'.2.1 he'.2.2 (hr e (by simp))
    simp only [runEdges]
    split
    · exact hD'
    · apply ih (prune D e.x e.y (eRel d f g h e)) hD'
      · intro v hv; exact he v (by simp [hv])
      · intro v hv; exact hr v (by simp [hv])

theorem final_preserves (d a : Nat) (f g h : Part) (z : Nat → Nat)
    (hD : Realizes (initial d a) z)
    (hr : ∀ e ∈ edges, eRel d f g h e (z e.x) (z e.y) = true) :
    Realizes (finalDomains d a f g h) z := by
  apply run_preserves d f g h _ _ z hD
  · intro e he; simpa using he
  · intro e he; exact hr e (by simpa using he)

theorem no_failure {d : Nat} {D : Domains} {z : Nat → Nat}
    (hD : Realizes D z) (hm : ∃ x ∈ cells, top (z x) = d) : failed d D = false := by
  have hn : cells.any (fun x => (atD D x).isEmpty) = false := by
    apply Bool.eq_false_iff.mpr
    intro hx
    obtain ⟨x, hxc, he⟩ := List.any_eq_true.mp hx
    have hz := hD x hxc
    cases hx' : atD D x with
    | nil => simp [hx'] at hz
    | cons a as => simp [hx'] at he
  obtain ⟨x, hx, ht⟩ := hm
  have hmax : cells.any (fun x => (atD D x).any (fun s => top s == d)) = true :=
    List.any_eq_true.mpr ⟨x, hx, List.any_eq_true.mpr ⟨z x, hD x hx, by simp [ht]⟩⟩
  simp [failed, hn, hmax]

theorem exclusion {d a : Nat} {f g h : Part} {z : Nat → Nat}
    (hv : verify d a f g h = true) (hp : permit d a f g h = true)
    (hD : Realizes (initial d a) z)
    (hr : ∀ e ∈ edges, eRel d f g h e (z e.x) (z e.y) = true)
    (hm : ∃ x ∈ cells, top (z x) = d) : False := by
  have h0 := no_failure (final_preserves d a f g h z hD hr) hm
  simp [verify, hp, h0] at hv

-- Restricted-growth representatives of all equality partitions.
def parts : Nat → List Part
  | 0 => [[]]
  | n+1 => (parts n).flatMap fun t =>
    (List.range (if t.isEmpty then 1 else t.foldl max 0 + 2)).map (fun i => t ++ [i])

-- Certificate tables split at the first two thin residue partitions.
def rowCheck (d : Nat) (f g : Part) : Bool :=
  (parts d).all fun h => verify d 1 f g h && verify d 3 f g h

def blockCheck (d : Nat) (f : Part) : Bool := (parts d).all (rowCheck d f)

def tableCheck (d : Nat) : Bool := (parts d).all (blockCheck d)

-- The large finite table is evaluated by the independent exact bit-mask
-- program.  The implication from its success to exclusion is kernel checked.
theorem part_counts : (parts 4).length = 15 ∧ (parts 5).length = 52 := by decide

theorem no_four_primary_table (d a : Nat) (f g h : Part) (z : Nat → Nat)
    (ht : tableCheck d = true) (ha : a = 1 ∨ a = 3)
    (hf : f ∈ parts d) (hg : g ∈ parts d) (hh : h ∈ parts d)
    (hp : permit d a f g h = true)
    (hD : Realizes (initial d a) z)
    (hr : ∀ e ∈ edges, eRel d f g h e (z e.x) (z e.y) = true)
    (hm : ∃ x ∈ cells, top (z x) = d) : False := by
  have h1 : blockCheck d f = true := List.all_eq_true.mp ht f hf
  have h2 : rowCheck d f g = true := List.all_eq_true.mp h1 g hg
  have h3 := List.all_eq_true.mp h2 h hh
  rw [Bool.and_eq_true] at h3
  have hv : verify d a f g h = true := by
    rcases ha with ha | ha <;> subst a
    · exact h3.1
    · exact h3.2
  exact exclusion hv hp hD hr hm

#print axioms edge_checked
#print axioms prune_preserves
#print axioms final_preserves
#print axioms exclusion
#print axioms part_counts
#print axioms no_four_primary_table
end FourPrimaryArc85
