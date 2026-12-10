import Std

namespace CycleFiveGraph110

abbrev Mask := Nat
abbrev Cols := Nat × Nat × Nat
abbrev Row := Nat × Nat × Nat × Nat × Nat

def Q : List Nat := [0,1,2,3,4]
def triIndices : List Cols := [(0,1,2),(0,1,3),(0,1,4),(0,2,3),(0,2,4),(0,3,4),(1,2,3),(1,2,4),(1,3,4),(2,3,4)]
def pairIndices : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def bit (i : Nat) : Nat := 2^i
def has (m i : Nat) : Bool := m.testBit i
def disj (x y : Nat) : Bool := (x &&& y) == 0
def subset (x y : Nat) : Bool := (x &&& y) == x
def singleton (x : Nat) : Bool := x != 0 && (x &&& (x-1)) == 0
def large (x : Nat) : Bool := (x &&& (x-1)) != 0
def small (x : Nat) : Bool := !large (x &&& (x-1))
def row (R : Row) (i : Nat) : Nat :=
  match i with | 0 => R.1 | 1 => R.2.1 | 2 => R.2.2.1 | 3 => R.2.2.2.1 | _ => R.2.2.2.2

-- Old disjointness graph: clique 012; outside labels 3,4 each have
-- at most one neighbour in 012, indicated by g,h (3 means none).
def edge (g h z w : Nat) : Bool :=
  let a := min z w
  let b := max z w
  a < 3 && (b < 3 || (b == 3 && a == g) || (b == 4 && a == h))

def allowed (g h c m : Nat) : Bool :=
  m < 32 && !has m c && pairIndices.all (fun (z,w) =>
    z == c || w == c || has m z || has m w || edge g h z w)
def choices (g h c : Nat) : List Nat := (List.range 32).filter (allowed g h c)
def isTriple (x y z : Nat) : Bool :=
  x != 0 && y != 0 && z != 0 && disj x y && disj x z && disj y z

def tripleRows (g h : Nat) : List (Cols × Cols) :=
  triIndices.flatMap fun (i,j,k) =>
    (choices g h i).flatMap fun x =>
      (choices g h j).flatMap fun y =>
        if x != 0 && y != 0 && disj x y then
          ((choices g h k).filter (isTriple x y)).map fun z => ((i,j,k),(x,y,z))
        else []

def complement (i j k : Nat) : List Nat := Q.filter fun x => x != i && x != j && x != k

def getCol (i j k x y z u _v a b c : Nat) : Nat :=
  if c == i then x else if c == j then y else if c == k then z else if c == u then a else b

def fullRows (g h : Nat) : List Row :=
  (tripleRows g h).flatMap fun ((i,j,k),(x,y,z)) =>
    match complement i j k with
    | [u,v] => (choices g h u).flatMap fun a =>
        (choices g h v).map fun b =>
          let f := getCol i j k x y z u v a b
          (f 0, f 1, f 2, f 3, f 4)
    | _ => []

-- All 120 permutations, lexicographic.
def perms : List Row := Q.flatMap fun c => Q.flatMap fun e =>
  if c == e then [] else Q.flatMap fun b =>
  if b == c || b == e then [] else Q.flatMap fun d =>
  if d == c || d == e || d == b then [] else
  (Q.filter fun f => f != c && f != e && f != b && f != d).map fun f => (c,e,b,d,f)

def normalAt (R p : Row) : Bool :=
  let c := row p 0; let e := row p 1; let b := row p 2; let d := row p 3; let f := row p 4
  let C := bit c; let E := bit e; let B := bit b; let D := bit d; let F := bit f
  row R c == E && row R e == (B ||| F) && row R b == (C ||| D) &&
  (subset (E ||| B ||| F) (row R d) || subset (C ||| B) (row R d) || subset (C ||| E) (row R d)) &&
  (subset (C ||| B ||| D) (row R f) || subset (E ||| B) (row R f) || subset (C ||| E) (row R f))

def typeIIAt (R : Row) (i j k : Nat) : Bool :=
  isTriple (row R i) (row R j) (row R k) &&
  (row R i ||| row R j ||| row R k) == 31 && small (row R i) && small (row R j) && small (row R k) &&
  (complement i j k).all (fun u => large (row R u) &&
    ((!disj (row R u) (row R i) && !disj (row R u) (row R j)) ||
    (!disj (row R u) (row R i) && !disj (row R u) (row R k)) ||
    (!disj (row R u) (row R j) && !disj (row R u) (row R k)))) &&
  (match complement i j k with | [a,b] => !disj (row R a) (row R b) | _ => false)

def newGood (R : Row) : Bool :=
  triIndices.any (fun (i,j,k) => i < 3 && j == 3 && k == 4 && typeIIAt R i j k) &&
  perms.any (fun p => row p 0 >= 3 && row p 1 >= 3 && normalAt R p)

def tripleGood (g h : Nat) (t : Cols × Cols) : Bool :=
  let ((i,j,k),(x,y,z)) := t
  g < 3 && h < 3 && g != h && i < 3 && j == 3 && k == 4 &&
  (x ||| y ||| z) == 31 && small x && small y && small z

def graphCheck (g h : Nat) : Bool :=
  (tripleRows g h).all (tripleGood g h) && (fullRows g h).all newGood

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem table00 : graphCheck 0 0 = true := by decide +kernel
theorem table01 : graphCheck 0 1 = true := by decide +kernel
theorem table02 : graphCheck 0 2 = true := by decide +kernel
theorem table03 : graphCheck 0 3 = true := by decide +kernel
theorem table10 : graphCheck 1 0 = true := by decide +kernel
theorem table11 : graphCheck 1 1 = true := by decide +kernel
theorem table12 : graphCheck 1 2 = true := by decide +kernel
theorem table13 : graphCheck 1 3 = true := by decide +kernel
theorem table20 : graphCheck 2 0 = true := by decide +kernel
theorem table21 : graphCheck 2 1 = true := by decide +kernel
theorem table22 : graphCheck 2 2 = true := by decide +kernel
theorem table23 : graphCheck 2 3 = true := by decide +kernel
theorem table30 : graphCheck 3 0 = true := by decide +kernel
theorem table31 : graphCheck 3 1 = true := by decide +kernel
theorem table32 : graphCheck 3 2 = true := by decide +kernel
theorem table33 : graphCheck 3 3 = true := by decide +kernel

theorem table (g h : Nat) (hg : g < 4) (hh : h < 4) : graphCheck g h = true := by
  have G : g = 0 ∨ g = 1 ∨ g = 2 ∨ g = 3 := by omega
  have H : h = 0 ∨ h = 1 ∨ h = 2 ∨ h = 3 := by omega
  rcases G with rfl | rfl | rfl | rfl
  · rcases H with rfl | rfl | rfl | rfl
    · exact table00
    · exact table01
    · exact table02
    · exact table03
  · rcases H with rfl | rfl | rfl | rfl
    · exact table10
    · exact table11
    · exact table12
    · exact table13
  · rcases H with rfl | rfl | rfl | rfl
    · exact table20
    · exact table21
    · exact table22
    · exact table23
  · rcases H with rfl | rfl | rfl | rfl
    · exact table30
    · exact table31
    · exact table32
    · exact table33

theorem mem_choices {g h c m : Nat} (hm : allowed g h c m = true) : m ∈ choices g h c := by
  have hm32 : m < 32 := by
    simp only [allowed, Bool.and_eq_true, decide_eq_true_eq] at hm
    exact hm.1.1
  simp [choices, hm, hm32]

theorem mem_tripleRows {g h i j k x y z : Nat}
    (ht : (i,j,k) ∈ triIndices) (hx : x ∈ choices g h i) (hy : y ∈ choices g h j)
    (hz : z ∈ choices g h k) (htri : isTriple x y z = true) :
    ((i,j,k),(x,y,z)) ∈ tripleRows g h := by
  unfold tripleRows
  apply List.mem_flatMap.mpr
  refine ⟨(i,j,k), ht, ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨x, hx, ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨y, hy, ?_⟩
  have hxy : (x != 0 && y != 0 && disj x y) = true := by
    simp only [isTriple, Bool.and_eq_true] at htri
    simp [htri.1.1.1.1.1, htri.1.1.1.1.2, htri.1.1.2]
  simp [hxy, hz, htri]

theorem fullRows_mem {g h : Nat} (R : Row)
    (hall : ∀ c ∈ Q, allowed g h c (row R c) = true)
    (ht : ∃ i j k : Nat, (i,j,k) ∈ triIndices ∧ isTriple (row R i) (row R j) (row R k) = true) :
    R ∈ fullRows g h := by
  rcases ht with ⟨i,j,k,hi,ht⟩
  have iQ : i ∈ Q := by
    simp [triIndices] at hi
    rcases hi with h|h|h|h|h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;> decide
  have jQ : j ∈ Q := by
    simp [triIndices] at hi
    rcases hi with h|h|h|h|h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;> decide
  have kQ : k ∈ Q := by
    simp [triIndices] at hi
    rcases hi with h|h|h|h|h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;> decide
  have hrow := mem_tripleRows hi (mem_choices (hall i iQ)) (mem_choices (hall j jQ)) (mem_choices (hall k kQ)) ht
  unfold fullRows
  apply List.mem_flatMap.mpr
  refine ⟨((i,j,k),(row R i,row R j,row R k)), hrow, ?_⟩
  simp [triIndices] at hi
  rcases hi with h|h|h|h|h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;>
    simp [complement, Q]
  all_goals
    first
    | refine ⟨row R 0, mem_choices (hall 0 (by decide)), ?_⟩
    | refine ⟨row R 1, mem_choices (hall 1 (by decide)), ?_⟩
    | refine ⟨row R 2, mem_choices (hall 2 (by decide)), ?_⟩
    | refine ⟨row R 3, mem_choices (hall 3 (by decide)), ?_⟩
  all_goals
    first
    | refine ⟨row R 1, mem_choices (hall 1 (by decide)), ?_⟩
    | refine ⟨row R 2, mem_choices (hall 2 (by decide)), ?_⟩
    | refine ⟨row R 3, mem_choices (hall 3 (by decide)), ?_⟩
    | refine ⟨row R 4, mem_choices (hall 4 (by decide)), ?_⟩
  all_goals cases R <;> rfl

theorem canonical_step (g h : Nat) (hg : g < 4) (hh : h < 4) (R : Row)
    (hall : ∀ c ∈ Q, allowed g h c (row R c) = true)
    (ht : ∃ i j k : Nat, (i,j,k) ∈ triIndices ∧ isTriple (row R i) (row R j) (row R k) = true) :
    newGood R = true := by
  have hc := table g h hg hh
  simp only [graphCheck, Bool.and_eq_true] at hc
  exact List.all_eq_true.mp hc.2 R (fullRows_mem R hall ht)

-- Exact two-sided compatibility, using the stronger normal form.
def maskSup (m c : Nat) : List Nat := (List.range 32).filter fun x => !has x c && subset m x

def strongForms : List Row :=
  (([22,5,3].flatMap fun a => [13,6,3].flatMap fun b =>
    (maskSup a 3).flatMap fun x => (maskSup b 4).map fun y => (2,20,9,x,y))).eraseDups

def renameMask (p : Row) (m : Nat) : Nat :=
  Q.foldl (fun x u => x ||| (if has m u then bit (row p u) else 0)) 0

def rename (R p : Row) : Row :=
  let f := fun c => Q.foldl (fun v j => if row p j == c then renameMask p (row R j) else v) 0
  (f 0,f 1,f 2,f 3,f 4)

def compat (R S : Row) : Bool := Q.all fun c => Q.all fun u => !(has (row R c) u && has (row S u) c)
def weakPartial : Row := (2,20,9,0,0)

def compatPerm (R S p : Row) : Bool := Q.all fun c => Q.all fun u =>
  !(has (row S c) u && has (row R (row p u)) (row p c))

def partialCompat (R p : Row) : Bool :=
  !has (row R (row p 1)) (row p 0) &&
  !has (row R (row p 2)) (row p 1) &&
  !has (row R (row p 4)) (row p 1) &&
  !has (row R (row p 0)) (row p 2) &&
  !has (row R (row p 3)) (row p 2)

def jointFor (R : Row) : List Row :=
  perms.flatMap fun p =>
    if partialCompat R p then
      (strongForms.filter fun S => compatPerm R S p).map fun S => rename S p
    else []

def jointStates : List (Row × Row) := strongForms.flatMap fun R => (jointFor R).map fun S => (R,S)

def literalJoint : List (Row × Row) := [
  ((2,20,9,22,13),(10,20,1,3,5)),
  ((2,20,9,22,3),(10,4,17,3,5)),
  ((2,20,9,22,3),(10,4,17,19,5)),
  ((2,20,9,22,11),(10,4,17,3,5)),
  ((2,20,9,5,6),(18,12,1,19,5)),
  ((2,20,9,5,6),(18,12,1,19,13)),
  ((2,20,9,21,6),(18,12,1,19,5)),
  ((2,20,9,5,3),(2,12,17,3,5)),
  ((2,20,9,5,3),(2,12,17,19,5)),
  ((2,20,9,5,3),(2,12,17,3,13)),
  ((2,20,9,5,3),(2,12,17,19,13)),
  ((2,20,9,5,11),(2,12,17,3,5)),
  ((2,20,9,5,11),(2,12,17,3,13)),
  ((2,20,9,21,3),(2,12,17,3,5)),
  ((2,20,9,21,3),(2,12,17,19,5)),
  ((2,20,9,21,11),(2,12,17,3,5)),
  ((2,20,9,3,13),(2,20,9,3,13)),
  ((2,20,9,3,6),(18,4,9,19,13))]

def sameTripleOrientation (R S : Row) : Bool :=
  isTriple (row R 0) (row R 1) (row R 2) &&
  isTriple (row S 0) (row S 1) (row S 2) &&
  -- In both relations the predecessor-to-current map on 012
  -- sends 1 to 0, 2 to 1, 0 to 2.
  has (row R 0) 1 && has (row R 1) 2 && has (row R 2) 0 &&
  has (row S 0) 1 && has (row S 1) 2 && has (row S 2) 0

theorem jointTable : jointStates = literalJoint := by decide +kernel

theorem jointCount : jointStates.length = 18 := by rw [jointTable]; decide

theorem jointOrientation : (literalJoint.all fun (R,S) => sameTripleOrientation R S) = true := by decide +kernel

def initialTypeI : Row := (4,1,2,6,5)
def initialSync (S : Row) : Bool := isTriple (row S 0) (row S 1) (row S 2) &&
  has (row S 0) 2 && has (row S 1) 0 && has (row S 2) 1

theorem typeISync : ((jointFor initialTypeI).all initialSync) = true := by decide +kernel

-- Coverage and renaming bridges: these are symbolic theorems, not tests.
def permOK (p : Row) : Bool :=
  Q.all (fun c => Q.contains (row p c)) &&
  Q.all (fun c => Q.all (fun u => ((row p c == row p u) == (c == u))))

theorem permOK_all : perms.all permOK = true := by decide +kernel

theorem perm_values {p : Row} (hp : p ∈ perms) {c : Nat} (hc : c ∈ Q) : row p c ∈ Q := by
  have h := List.all_eq_true.mp permOK_all p hp
  simp only [permOK, Bool.and_eq_true] at h
  exact List.contains_iff_mem.mp (List.all_eq_true.mp h.1 c hc)

theorem perm_beq {p : Row} (hp : p ∈ perms) {c u : Nat} (hc : c ∈ Q) (hu : u ∈ Q) :
    (row p c == row p u) = (c == u) := by
  have h := List.all_eq_true.mp permOK_all p hp
  simp only [permOK, Bool.and_eq_true] at h
  exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp h.2 c hc) u hu)

theorem row_tuple (f : Nat → Nat) (c : Nat) (hc : c ∈ Q) :
    row (f 0,f 1,f 2,f 3,f 4) c = f c := by
  simp [Q] at hc
  rcases hc with rfl | rfl | rfl | rfl | rfl <;> rfl

theorem rename_row (R p : Row) (hp : p ∈ perms) (c : Nat) (hc : c ∈ Q) :
    row (rename R p) (row p c) = renameMask p (row R c) := by
  let f := fun x => Q.foldl (fun v j => if row p j == x then renameMask p (row R j) else v) 0
  change row (f 0,f 1,f 2,f 3,f 4) (row p c) = _
  rw [row_tuple f _ (perm_values hp hc)]
  unfold f
  have he (u : Nat) (hu : u ∈ Q) := perm_beq hp hu hc
  simp only [Q, List.foldl_cons, List.foldl_nil]
  rw [he 0 (by decide),he 1 (by decide),he 2 (by decide),he 3 (by decide),he 4 (by decide)]
  simp [Q] at hc
  rcases hc with rfl | rfl | rfl | rfl | rfl <;> rfl

theorem rename_mask_has (p : Row) (m u : Nat) (hp : p ∈ perms) (hu : u ∈ Q) :
    has (renameMask p m) (row p u) = has m u := by
  have hb (c : Nat) (hc : c ∈ Q) :
      (if has m c then bit (row p c) else 0).testBit (row p u) =
        (has m c && (c == u)) := by
    have H := perm_beq hp hc hu
    have H' : decide (row p c = row p u) = (c == u) := by
      apply Bool.eq_iff_iff.mpr
      rw [decide_eq_true_eq, ← beq_iff_eq, H]
    cases e : has m c <;> simp [bit, Nat.testBit_two_pow, H']
  simp only [renameMask,has,Q,List.foldl_cons,List.foldl_nil,Nat.testBit_or,Nat.zero_testBit]
  -- keep has in the condition for the five helper rewrites
  change (false || (if has m 0 then bit (row p 0) else 0).testBit (row p u) ||
    (if has m 1 then bit (row p 1) else 0).testBit (row p u) ||
    (if has m 2 then bit (row p 2) else 0).testBit (row p u) ||
    (if has m 3 then bit (row p 3) else 0).testBit (row p u) ||
    (if has m 4 then bit (row p 4) else 0).testBit (row p u)) = has m u
  rw [hb 0 (by decide),hb 1 (by decide),hb 2 (by decide),hb 3 (by decide),hb 4 (by decide)]
  simp [Q] at hu
  rcases hu with rfl | rfl | rfl | rfl | rfl <;> simp

theorem rename_has (S p : Row) (hp : p ∈ perms) (c u : Nat) (hc : c ∈ Q) (hu : u ∈ Q) :
    has (row (rename S p) (row p c)) (row p u) = has (row S c) u := by
  rw [rename_row S p hp c hc, rename_mask_has p _ u hp hu]

theorem compatPerm_of {R S p : Row} (hp : p ∈ perms) (h : compat R (rename S p) = true) :
    compatPerm R S p = true := by
  apply List.all_eq_true.mpr
  intro c hc
  apply List.all_eq_true.mpr
  intro u hu
  have H := List.all_eq_true.mp (List.all_eq_true.mp h (row p u) (perm_values hp hu))
    (row p c) (perm_values hp hc)
  rw [rename_has S p hp c u hc hu] at H
  simpa [Bool.and_comm] using H

theorem strong_shape_all : strongForms.all (fun S => row S 0 == 2 && row S 1 == 20 && row S 2 == 9) = true := by decide +kernel

theorem strong_shape {S : Row} (hs : S ∈ strongForms) :
    row S 0 = 2 ∧ row S 1 = 20 ∧ row S 2 = 9 := by
  have h := List.all_eq_true.mp strong_shape_all S hs
  simp [Bool.and_eq_true] at h
  exact ⟨h.1.1,h.1.2,h.2⟩

theorem normalized_strong_mem (a b : Nat) (ha : a < 32) (hb : b < 32)
    (hla : has a 3 = false) (hlb : has b 4 = false)
    (hsa : ∃ v ∈ ([22,5,3] : List Nat), subset v a = true)
    (hsb : ∃ v ∈ ([13,6,3] : List Nat), subset v b = true) :
    (2,20,9,a,b) ∈ strongForms := by
  rcases hsa with ⟨u,hu,hsu⟩
  rcases hsb with ⟨v,hv,hsv⟩
  have hmA : a ∈ maskSup u 3 := by simp [maskSup,ha,hla,hsu]
  have hmB : b ∈ maskSup v 4 := by simp [maskSup,hb,hlb,hsv]
  simp only [strongForms,List.mem_eraseDups,List.mem_flatMap,List.mem_map]
  exact ⟨u,hu,v,hv,a,hmA,b,hmB,rfl⟩

theorem partial_of {R S p : Row} (hs : S ∈ strongForms) (hc : compatPerm R S p = true) :
    partialCompat R p = true := by
  have ⟨h0,h1,h2⟩ := strong_shape hs
  have hp (c u : Nat) (hc1 : c ∈ Q) (hu : u ∈ Q) (hh : has (row S c) u = true) :
      has (row R (row p u)) (row p c) = false := by
    have H := List.all_eq_true.mp (List.all_eq_true.mp hc c hc1) u hu
    simpa [hh] using H
  have e01 := hp 0 1 (by decide) (by decide) (by rw [h0]; decide)
  have e12 := hp 1 2 (by decide) (by decide) (by rw [h1]; decide)
  have e14 := hp 1 4 (by decide) (by decide) (by rw [h1]; decide)
  have e20 := hp 2 0 (by decide) (by decide) (by rw [h2]; decide)
  have e23 := hp 2 3 (by decide) (by decide) (by rw [h2]; decide)
  simp [partialCompat,e01,e12,e14,e20,e23]

theorem jointFor_mem {R S p : Row} (hs : S ∈ strongForms) (hp : p ∈ perms)
    (hc : compat R (rename S p) = true) : rename S p ∈ jointFor R := by
  have hcp := compatPerm_of hp hc
  have hp0 := partial_of hs hcp
  unfold jointFor
  apply List.mem_flatMap.mpr
  refine ⟨p,hp,?_⟩
  rw [ite_eq_left hp0]
  exact List.mem_map.mpr ⟨S,List.mem_filter.mpr ⟨hs,hcp⟩,rfl⟩

theorem joint_classification {R S p : Row} (hr : R ∈ strongForms) (hs : S ∈ strongForms)
    (hp : p ∈ perms) (hc : compat R (rename S p) = true) :
    (R,rename S p) ∈ literalJoint := by
  rw [← jointTable]
  unfold jointStates
  apply List.mem_flatMap.mpr
  exact ⟨R,hr,List.mem_map.mpr ⟨rename S p,jointFor_mem hs hp hc,rfl⟩⟩

theorem two_sided_sync {R S p : Row} (hr : R ∈ strongForms) (hs : S ∈ strongForms)
    (hp : p ∈ perms) (hc : compat R (rename S p) = true) :
    sameTripleOrientation R (rename S p) = true :=
  List.all_eq_true.mp jointOrientation _ (joint_classification hr hs hp hc)

theorem initial_sync {S p : Row} (hs : S ∈ strongForms) (hp : p ∈ perms)
    (hc : compat initialTypeI (rename S p) = true) : initialSync (rename S p) = true :=
  List.all_eq_true.mp typeISync _ (jointFor_mem hs hp hc)

#print axioms table
#print axioms canonical_step
#print axioms jointTable
#print axioms jointCount
#print axioms joint_classification
#print axioms two_sided_sync
#print axioms initial_sync
#print axioms normalized_strong_mem
#eval (strongForms.length, jointStates.length, (jointFor initialTypeI).length)
end CycleFiveGraph110
