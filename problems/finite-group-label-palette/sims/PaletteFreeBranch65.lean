import Std

/- Exact local response for both four-original virtual-branch shapes.
   No proper-middle restriction on any interior odd--odd edge. -/
namespace PaletteFreeBranch65

def label (b : Bool) : Nat := if b then 3 else 1

def plus4 (b : Bool) : Nat := if b then 4 else 0

def oddWeight (a : Fin 4) : Nat := 1 + 2 * a.val

def sums (same leftPrivate rightPrivate center z0 z1 : Bool)
    (mask : Nat) : Nat × Nat × Nat × Nat :=
  let p := label (mask.testBit 0)
  let q := label (mask.testBit 1)
  let r := label (mask.testBit 2)
  let a := label (mask.testBit 3)
  let b := label (mask.testBit 4)
  if same then
    ((label z0 + p + a + plus4 leftPrivate) % 8,
     (label z1 + q + (4-b) + plus4 rightPrivate) % 8,
     (p+q+r+plus4 center) % 8,
     (r+(4-a)+b) % 8)
  else
    ((label z0 + p + a + plus4 leftPrivate) % 8,
     (label z1 + r + (4-b) + plus4 rightPrivate) % 8,
     (p+q+(4-a)+plus4 center) % 8,
     (q+r+b) % 8)

def good (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4) (mask : Nat) : Bool :=
  let (x,y,w,z) := sums same leftPrivate rightPrivate center z0 z1 mask
  (x != oddWeight w0) && (y != oddWeight w1) && (x != w) &&
    (if same then (w != y) && (w != z) else (w != z) && (z != y))

def feasible (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4) : Bool :=
  (List.range 32).any (good same leftPrivate rightPrivate center z0 z1 w0 w1)

def exceptional (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4) : Bool :=
  !center &&
  (if same then
    !leftPrivate && !rightPrivate && (z0 != z1) &&
      (oddWeight w0 == label z0 + 4) && (oddWeight w1 == label z1 + 4)
   else
    (oddWeight w0 == label z0 + plus4 (!leftPrivate)) &&
      (oddWeight w1 == label z1 + plus4 (!rightPrivate)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_response : ∀ (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4),
    feasible same leftPrivate rightPrivate center z0 z1 w0 w1 =
      !(exceptional same leftPrivate rightPrivate center z0 z1 w0 w1) := by
  decide

/-- The extra center triangle permits arbitrary boundary bits and odd sums. -/
theorem center_free (same leftPrivate rightPrivate z0 z1 : Bool) (w0 w1 : Fin 4) :
    feasible same leftPrivate rightPrivate true z0 z1 w0 w1 = true := by
  rw [exact_response]
  rfl

/-- An endpoint whose prescribed terminal bit disagrees with its odd sum modulo four
    is enough, independent of all other parameters. -/
theorem anti_free (same leftPrivate rightPrivate center z0 z1 : Bool) (w0 w1 : Fin 4)
    (h : oddWeight w0 % 4 ≠ label z0 % 4 ∨ oddWeight w1 % 4 ≠ label z1 % 4) :
    feasible same leftPrivate rightPrivate center z0 z1 w0 w1 = true := by
  rw [exact_response]
  cases same <;> cases leftPrivate <;> cases rightPrivate <;> cases center <;>
    cases z0 <;> cases z1 <;>
    simp [exceptional, oddWeight, label, plus4] at * <;> omega

/-- If the two original terminals use the same tree shape and equal boundary bits,
    there is no exception even when both endpoint bits are aligned. -/
theorem same_equal_free (leftPrivate rightPrivate center z : Bool) (w0 w1 : Fin 4) :
    feasible true leftPrivate rightPrivate center z z w0 w1 = true := by
  rw [exact_response]
  simp [exceptional]

/- Literal edge list with fresh degree-two interior vertices. Each paired path
   has outer labels a and 4-a; the shared middle edge is fixed to 1 without
   affecting any odd-original weight or the pair comparison. -/
abbrev Edge := Nat × Nat × Nat

def pairPath (u v a b l : Nat) : List Edge := [(u,a,l),(a,b,1),(b,v,4-l)]

def literalEdges (same leftPrivate rightPrivate center z0 z1 : Bool)
    (mask : Nat) : List Edge :=
  let p := label (mask.testBit 0)
  let q := label (mask.testBit 1)
  let r := label (mask.testBit 2)
  let a := label (mask.testBit 3)
  let b := label (mask.testBit 4)
  [(0,2,label z0),(3,1,label z1),(2,4,p)] ++
  (if same then [(4,3,q),(4,5,r)] ++ pairPath 2 5 6 7 a ++ pairPath 5 3 8 9 b
   else [(4,5,q),(5,3,r)] ++ pairPath 2 4 6 7 a ++ pairPath 5 3 8 9 b) ++
  (if leftPrivate then pairPath 2 2 10 11 1 else []) ++
  (if rightPrivate then pairPath 3 3 12 13 1 else []) ++
  (if center then pairPath 4 4 14 15 1 else [])

def vertexSum (E : List Edge) (u : Nat) : Nat :=
  (E.foldl (fun s (x,y,w) => s + (if x == u then w else 0) +
                                      (if y == u then w else 0)) 0) % 8

def boundarySum (E : List Edge) (w0 w1 : Fin 4) (u : Nat) : Nat :=
  if u = 0 then oddWeight w0 else if u = 1 then oddWeight w1 else vertexSum E u

def literalGood (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4) (mask : Nat) : Bool :=
  let E := literalEdges same leftPrivate rightPrivate center z0 z1 mask
  E.all fun (u,v,_) => boundarySum E w0 w1 u != boundarySum E w0 w1 v

def literalCore (same leftPrivate rightPrivate center z0 z1 : Bool)
    (mask : Nat) : Nat × Nat × Bool :=
  let E := literalEdges same leftPrivate rightPrivate center z0 z1 mask
  (vertexSum E 2, vertexSum E 3,
    (E.drop 2).all fun (u,v,_) => vertexSum E u != vertexSum E v)

def formulaCore (same leftPrivate rightPrivate center z0 z1 : Bool)
    (mask : Nat) : Nat × Nat × Bool :=
  let (x,y,w,z) := sums same leftPrivate rightPrivate center z0 z1 mask
  (x,y,(x != w) && (if same then (w != y) && (w != z) else (w != z) && (z != y)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_core_eq : ∀ (same leftPrivate rightPrivate center z0 z1 : Bool)
    (mask : Fin 32),
    literalCore same leftPrivate rightPrivate center z0 z1 mask.val =
      formulaCore same leftPrivate rightPrivate center z0 z1 mask.val := by
  intro same leftPrivate rightPrivate center
  cases same <;> cases leftPrivate <;> cases rightPrivate <;> cases center <;> decide

theorem interior_no_roots (same leftPrivate rightPrivate center z0 z1 : Bool)
    (mask : Nat) (e : Edge)
    (h : e ∈ (literalEdges same leftPrivate rightPrivate center z0 z1 mask).drop 2) :
    e.1 ≥ 2 ∧ e.2.1 ≥ 2 := by
  cases same <;> cases leftPrivate <;> cases rightPrivate <;> cases center <;>
    simp [literalEdges, pairPath] at h <;>
    repeat' (first | (subst e; simp) | (rcases h with h | h))

theorem literal_good_eq (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4) (mask : Fin 32) :
    literalGood same leftPrivate rightPrivate center z0 z1 w0 w1 mask.val =
      good same leftPrivate rightPrivate center z0 z1 w0 w1 mask.val := by
  let E := literalEdges same leftPrivate rightPrivate center z0 z1 mask.val
  have hi : (E.drop 2).all (fun (u,v,_) => boundarySum E w0 w1 u != boundarySum E w0 w1 v) =
      (E.drop 2).all (fun (u,v,_) => vertexSum E u != vertexSum E v) := by
    apply Bool.eq_iff_iff.mpr
    simp only [List.all_eq_true]
    constructor
    all_goals
      intro H e he
      have hn := interior_no_roots same leftPrivate rightPrivate center z0 z1 mask.val e he
      rcases e with ⟨u,v,l⟩
      simp at hn
      have hu0 : u ≠ 0 := by omega
      have hu1 : u ≠ 1 := by omega
      have hv0 : v ≠ 0 := by omega
      have hv1 : v ≠ 1 := by omega
      simpa [boundarySum, hu0, hu1, hv0, hv1] using H (u,v,l) he
  have hf : literalGood same leftPrivate rightPrivate center z0 z1 w0 w1 mask.val =
      ((vertexSum E 2 != oddWeight w0) && (vertexSum E 3 != oddWeight w1) &&
       (E.drop 2).all fun (u,v,_) => vertexSum E u != vertexSum E v) := by
    rw [← hi]
    unfold literalGood
    change E.all _ = _
    change ((boundarySum E w0 w1 0 != boundarySum E w0 w1 2) &&
      ((boundarySum E w0 w1 3 != boundarySum E w0 w1 1) &&
       (E.drop 2).all (fun (u,v,_) => boundarySum E w0 w1 u != boundarySum E w0 w1 v))) = _
    simp [boundarySum, Bool.and_assoc, bne_comm]
  rw [hf]
  have hc := literal_core_eq same leftPrivate rightPrivate center z0 z1 mask
  have h1 := congrArg Prod.fst hc
  have h2 := congrArg (fun t => t.2.1) hc
  have h3 := congrArg (fun t => t.2.2) hc
  change vertexSum E 2 = _ at h1
  change vertexSum E 3 = _ at h2
  change (E.drop 2).all _ = _ at h3
  rw [h1,h2,h3]
  cases same <;> simp [formulaCore, sums, good, Bool.and_assoc]

/-- The finite witness is literal: every edge comparison is checked
    using the two supplied boundary sums and the actual interior label sums. -/
theorem literal_response (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4) :
    (∃ mask : Fin 32,
      literalGood same leftPrivate rightPrivate center z0 z1 w0 w1 mask.val = true) ↔
    feasible same leftPrivate rightPrivate center z0 z1 w0 w1 = true := by
  unfold feasible
  constructor
  · rintro ⟨m, hm⟩
    rw [literal_good_eq] at hm
    exact List.any_eq_true.mpr ⟨m.val, List.mem_range.mpr m.isLt, hm⟩
  · intro h
    obtain ⟨m, hm, hg⟩ := List.any_eq_true.mp h
    have h32 : m < 32 := List.mem_range.mp hm
    refine ⟨⟨m,h32⟩, ?_⟩
    rw [literal_good_eq]
    exact hg

theorem exact_literal_response (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4) :
    (∃ mask : Fin 32,
      literalGood same leftPrivate rightPrivate center z0 z1 w0 w1 mask.val = true) ↔
    exceptional same leftPrivate rightPrivate center z0 z1 w0 w1 = false := by
  rw [literal_response, exact_response]
  simp

theorem literal_center_free (same leftPrivate rightPrivate z0 z1 : Bool)
    (w0 w1 : Fin 4) :
    ∃ mask : Fin 32,
      literalGood same leftPrivate rightPrivate true z0 z1 w0 w1 mask.val = true :=
  (literal_response _ _ _ _ _ _ _ _).mpr (center_free _ _ _ _ _ _ _)

theorem literal_anti_free (same leftPrivate rightPrivate center z0 z1 : Bool)
    (w0 w1 : Fin 4)
    (h : oddWeight w0 % 4 ≠ label z0 % 4 ∨ oddWeight w1 % 4 ≠ label z1 % 4) :
    ∃ mask : Fin 32,
      literalGood same leftPrivate rightPrivate center z0 z1 w0 w1 mask.val = true :=
  (literal_response _ _ _ _ _ _ _ _).mpr (anti_free _ _ _ _ _ _ _ _ h)

/-- The middle edge of a degree-two pair cancels: opposite outer bits are
    precisely the proper comparison, for either middle bit. -/
theorem paired_outer : ∀ a b c : Bool,
    ((label a + label b) % 8 ≠ (label b + label c) % 8) ↔ a ≠ c := by decide

/-- d_v odd yields 2e+t=2b+n with b=sum (d_v-1)/2. After summing the
    root demands in a genuine bipartite component, anti-terminal prescription
    leaves the defect (n+t)/2 modulo two. -/
theorem component_defect (n t e b : Nat) (h : 2*e+t = 2*b+n) :
    (b+e+t)%2 = ((n+t)/2)%2 := by omega

#print axioms exact_response
#print axioms center_free
#print axioms anti_free
#print axioms same_equal_free
#print axioms literal_core_eq
#print axioms interior_no_roots
#print axioms literal_good_eq
#print axioms literal_center_free
#print axioms literal_anti_free
#print axioms literal_response
#print axioms exact_literal_response
#print axioms paired_outer
#print axioms component_defect
end PaletteFreeBranch65
