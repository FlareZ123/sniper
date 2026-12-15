import Std

namespace FanoHodge70
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Sheet := Fin 7
abbrev Mat := Sheet → Sheet → Int
inductive Gen where | a | b | t | x deriving DecidableEq, BEq
open Gen

def perm (side : Bool) (g : Gen) (i : Sheet) : Sheet :=
  match side, g with
  | false, a => (#[0,3,4,5,6,1,2] : Array Sheet)[i.val]!
  | true, a => (#[0,5,6,1,2,3,4] : Array Sheet)[i.val]!
  | false, b => (#[0,5,6,2,1,4,3] : Array Sheet)[i.val]!
  | true, b => (#[6,3,2,5,0,1,4] : Array Sheet)[i.val]!
  | false, t => (#[1,3,5,2,0,6,4] : Array Sheet)[i.val]!
  | true, t => (#[2,3,6,0,1,4,5] : Array Sheet)[i.val]!
  | _, x => i

def inv (side : Bool) (g : Gen) (i : Sheet) : Sheet :=
  ((List.finRange 7).find? fun j => perm side g j == i).getD 0

def gens : List Gen := [a,b,t,x]
theorem permutations : ∀ (side : Bool) (i : Sheet), gens.all (fun g =>
    inv side g (perm side g i) == i && perm side g (inv side g i) == i) = true := by decide

def dot (i j : Sheet) : Nat :=
  ((i.val+1)%2*((j.val+1)%2) + ((i.val+1)/2)%2*(((j.val+1)/2)%2) +
    ((i.val+1)/4)%2*(((j.val+1)/4)%2))%2

def C (i j : Sheet) : Int := if dot i j = 0 then 1 else 0

theorem dot_preserved : ∀ i j : Sheet, gens.all (fun g =>
    dot (perm true g i) (perm false g j) == dot i j) = true := by decide

theorem incidence_intertwines : ∀ i j : Sheet, gens.all (fun g =>
    C i (perm false g j) == C (inv true g i) j &&
    C i (inv false g j) == C (perm true g i) j) = true := by decide

theorem gram : ∀ i j : Sheet,
    (List.finRange 7).foldl (fun s k => s+C k i*C k j) 0 = if i=j then 3 else 1 := by decide

def torbit (side : Bool) : List Sheet := (List.range 7).map (fun n =>
    (List.range n).foldl (fun i _ => perm side t i) (0 : Sheet))

theorem t_transitive : ∀ side : Bool, (torbit side).eraseDups.length = 7 := by decide

def relation (side : Bool) : Mat := fun i j =>
    (if i=j then 1 else 0) + (if i=perm side a j then 1 else 0) +
      (if i=perm side b j then 1 else 0)

def Z (i j : Sheet) : Int := 3*C i j-1

theorem scaled_inverse : ∀ i j : Sheet,
    ((List.finRange 7).foldl (fun s k => s+C i k*Z k j) 0 = if i=j then 6 else 0) ∧
    ((List.finRange 7).foldl (fun s k => s+Z i k*C k j) 0 = if i=j then 6 else 0) := by decide

-- Inverse-direction bit is true. Count oriented traversals of each lifted
-- generator edge, indexed by its initial sheet in the forward orientation.
def word : List (Gen × Bool) := [(x,false),(a,false),(x,false),(a,true),(b,false),(x,false),(b,true)]
def step (side : Bool) (l : Gen × Bool) (i : Sheet) : Sheet :=
    if l.2 then inv side l.1 i else perm side l.1 i

def travel (side : Bool) (i : Sheet) := word.foldl (fun j l => step side l j) i

def flow (side : Bool) (start target : Sheet) (g : Gen) : Int :=
    (word.foldl (fun (i,c) l =>
      let j := step side l i
      let add := if l.1 == g && (if l.2 then j else i) == target then
        (if l.2 then -1 else 1) else 0
      (j,c+add)) (start,(0 : Int))).2

theorem relator_closes : ∀ (side : Bool) (i : Sheet), travel side i = i := by decide

theorem non_dummy_cancels : ∀ (side : Bool) (i j : Sheet),
    [a,b,t].all (fun g => flow side i j g == 0) = true := by decide

theorem dummy_relation : ∀ (side : Bool) (i j : Sheet), flow side j i x = relation side i j := by decide

-- The actual closed reduced boundary and its five simple sectors. The final
-- cut 19 is the initial cut 1 plus 18, using cyclic indexing.
def bottom : Array (Fin 5) := #[0,3,4,1,0,2,4,1,0,3,4,2,1,0,3,4,1,2]
def cuts : List (Nat × Nat) := [(1,4),(4,7),(7,11),(11,15),(15,19)]
def sector (p : Nat × Nat) : List (Fin 5) :=
    (List.range (p.2-p.1+1)).map (fun n => bottom[(p.1+n)%18]!)

theorem sectors_simple : cuts.all (fun p => (sector p).eraseDups.length == (sector p).length) = true := by decide

theorem counts : (5+cuts.length,8+18+3*cuts.length-3,18+2*cuts.length-2) = (10,38,26) := by decide

inductive Op where
  | rs (i j : Sheet) | cs (i j : Sheet)
  | ra (i j : Sheet) (k : Int) | ca (i j : Sheet) (k : Int)
  | rn (i : Sheet)
open Op

def swap (a b i : Sheet) : Sheet := if i=a then b else if i=b then a else i

def apply (o : Op) (M : Mat) : Mat := match o with
  | rs u v => fun i j => M (swap u v i) j
  | cs u v => fun i j => M i (swap u v j)
  | ra u v k => fun i j => if i=u then M u j+k*M v j else M i j
  | ca u v k => fun i j => if j=u then M i u+k*M i v else M i j
  | rn u => fun i j => if i=u then -M i j else M i j

def validOp : Op → Bool
  | ra u v _ | ca u v _ => u != v
  | _ => true

def inverseOp : Op → Op
  | ra u v k => ra u v (-k)
  | ca u v k => ca u v (-k)
  | o => o

theorem swap_involution (a b i : Sheet) : swap a b (swap a b i) = i := by
  by_cases h : a=b
  · subst b
    by_cases q : i=a <;> simp [swap,q]
  · by_cases q : i=a
    · subst i
      simp [swap, Ne.symm h]
    · by_cases r : i=b
      · subst i
        simp [swap, Ne.symm h]
      · simp [swap,q,r]

theorem elementary_invertible (o : Op) (h : validOp o = true) (M : Mat) (i j : Sheet) :
    apply (inverseOp o) (apply o M) i j = M i j := by
  cases o with
  | rs a b => simp [inverseOp, apply, swap_involution]
  | cs a b => simp [inverseOp, apply, swap_involution]
  | rn a => by_cases q : i=a <;> simp [inverseOp,apply,q]
  | ra a b k =>
    have ab : a≠b := by simpa [validOp] using h
    by_cases q : i=a
    · subst i
      simp [inverseOp,apply,Ne.symm ab,Int.neg_mul]
      omega
    · simp [inverseOp,apply,q]
  | ca a b k =>
    have ab : a≠b := by simpa [validOp] using h
    by_cases q : j=a
    · subst j
      simp [inverseOp,apply,Ne.symm ab,Int.neg_mul]
      omega
    · simp [inverseOp,apply,q]

def ops0 : List Op := [rs 0 1,cs 0 1,ra 3 0 (-1),ra 5 0 (-1),ca 4 0 (-1),ca 5 0 (-1),
  rs 1 2,cs 1 2,ra 4 1 (-1),ra 6 1 (-1),ca 3 1 (-1),ca 6 1 (-1),
  rs 2 3,cs 2 3,ra 4 2 1,ra 5 2 (-1),ra 6 2 1,ca 4 2 1,ca 5 2 1,ca 6 2 (-1),
  rs 3 5,cs 3 5,ra 6 3 1,ca 6 3 1,rs 4 5,cs 4 5]

def ops1 : List Op := [cs 0 4,ra 2 0 (-1),ra 4 0 (-1),ca 4 0 (-2),ra 3 1 (-1),ra 5 1 (-1),
  ca 3 1 (-1),ca 5 1 (-1),rs 2 6,ra 6 2 (-2),ca 4 2 (-1),ca 6 2 (-1),rs 3 4,cs 3 4,
  ra 6 3 (-2),ca 6 3 1,rn 3,rs 4 6,cs 4 6,rn 4]

def ops (side : Bool) := if side then ops1 else ops0

def diagonal (side : Bool) (i : Sheet) : Int :=
  if side then #[1,1,1,2,6,0,0][i.val]! else #[1,1,1,1,3,0,0][i.val]!

def D (side : Bool) : Mat := fun i j => if i=j then diagonal side i else 0

def run (ops : List Op) (M : Mat) : Mat := ops.foldl (fun m o => apply o m) M

theorem legal_operations : ∀ side : Bool, (ops side).all validOp = true := by decide

-- Use materialized matrices after every operation: the certificate is small
-- even in kernel reduction, and the operations are the exact integer ones.
abbrev Tab := List (List Int)
def tabulate (M : Mat) : Tab := (List.finRange 7).map (fun i => (List.finRange 7).map (M i))
def fromTab (M : Tab) : Mat := fun i j => M[i.val]![j.val]!
def runTab (os : List Op) (M : Mat) : Tab := os.foldl (fun m o => tabulate (apply o (fromTab m))) (tabulate M)
theorem tabulate_correct (M : Mat) (i j : Sheet) : fromTab (tabulate M) i j = M i j := by
  -- This identity follows by the index law for finRange.
  simp [fromTab,tabulate]

theorem from_tabulate (M : Mat) : fromTab (tabulate M) = M := by
  funext i j
  exact tabulate_correct M i j

theorem fold_tab_correct (os : List Op) (M : Tab) :
    fromTab (os.foldl (fun m o => tabulate (apply o (fromTab m))) M) = run os (fromTab M) := by
  induction os generalizing M with
  | nil => rfl
  | cons o os ih =>
    simp only [List.foldl_cons, run]
    rw [ih, from_tabulate]
    rfl

theorem run_tab_correct (os : List Op) (M : Mat) : fromTab (runTab os M) = run os M := by
  unfold runTab
  rw [fold_tab_correct, from_tabulate]

-- Literal materialized equality. Generic invertibility above covers every
-- elementary move; run_tab_correct connects the implementation to Mat.
theorem point_smith : ∀ i j : Sheet, fromTab (runTab ops0 (relation false)) i j = D false i j := by decide
theorem line_smith : ∀ i j : Sheet, fromTab (runTab ops1 (relation true)) i j = D true i j := by decide

theorem point_smith_exact : ∀ i j : Sheet, run ops0 (relation false) i j = D false i j := by
  intro i j
  rw [← run_tab_correct]
  exact point_smith i j

theorem line_smith_exact : ∀ i j : Sheet, run ops1 (relation true) i j = D true i j := by
  intro i j
  rw [← run_tab_correct]
  exact line_smith i j

#print axioms permutations
#print axioms dot_preserved
#print axioms incidence_intertwines
#print axioms gram
#print axioms scaled_inverse
#print axioms relator_closes
#print axioms non_dummy_cancels
#print axioms dummy_relation
#print axioms sectors_simple
#print axioms counts
#print axioms t_transitive
#print axioms swap_involution
#print axioms elementary_invertible
#print axioms legal_operations
#print axioms tabulate_correct
#print axioms from_tabulate
#print axioms fold_tab_correct
#print axioms run_tab_correct
#print axioms point_smith
#print axioms line_smith
#print axioms point_smith_exact
#print axioms line_smith_exact
end FanoHodge70
