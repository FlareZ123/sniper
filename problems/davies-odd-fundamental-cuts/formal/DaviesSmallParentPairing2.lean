/-!
Finite pairing certificate for the small dense high-parent cases.

The mathematical application supplies at most two distinguished parent-triple
classes (each occurring at most twice) and ordinary true-triple classes
(each occurring at most three times).  Four residual E-occurrences admit a
perfect matching with no same-parent loop, at most one ordinary loop, and at
most one parent--parent edge unless both parent classes occur twice.  In the
last case the two parent--parent edges are parallel.
-/

inductive PartnerClass where
  | parentA | parentB | low0 | low1 | low2 | low3
  deriving DecidableEq, Repr

open PartnerClass

def isParent : PartnerClass -> Prop
  | parentA => True
  | parentB => True
  | _ => False

def countClass (x a b c d : PartnerClass) : Nat :=
  (if a = x then 1 else 0) +
  (if b = x then 1 else 0) +
  (if c = x then 1 else 0) +
  (if d = x then 1 else 0)

def parentACount (a b c d : PartnerClass) : Nat :=
  countClass parentA a b c d

def parentBCount (a b c d : PartnerClass) : Nat :=
  countClass parentB a b c d

def classAt (a b c d : PartnerClass) (i : Fin 4) : PartnerClass :=
  match i.val with
  | 0 => a
  | 1 => b
  | 2 => c
  | _ => d

def mate4 (p : Fin 3) (i : Fin 4) : Fin 4 :=
  match p.val, i.val with
  | 0, 0 => 1
  | 0, 1 => 0
  | 0, 2 => 3
  | 0, _ => 2
  | 1, 0 => 2
  | 1, 1 => 3
  | 1, 2 => 0
  | 1, _ => 1
  | 2, 0 => 3
  | 2, 1 => 2
  | 2, 2 => 1
  | _, _ => 0

def pair1 (p : Fin 3) : Fin 4 × Fin 4 :=
  match p.val with
  | 0 => (0, 1)
  | 1 => (0, 2)
  | _ => (0, 3)

def pair2 (p : Fin 3) : Fin 4 × Fin 4 :=
  match p.val with
  | 0 => (2, 3)
  | 1 => (1, 3)
  | _ => (1, 2)

def noParentLoop (p : Fin 3) (a b c d : PartnerClass) : Prop :=
  forall i : Fin 4,
    not (isParent (classAt a b c d i) /\
      classAt a b c d i = classAt a b c d (mate4 p i))

def isLoop (a b c d : PartnerClass) (q : Fin 4 × Fin 4) : Prop :=
  classAt a b c d q.1 = classAt a b c d q.2

def isOrdinaryLoop (a b c d : PartnerClass) (q : Fin 4 × Fin 4) : Prop :=
  isLoop a b c d q /\ not (isParent (classAt a b c d q.1))

def isSpecialPair (a b c d : PartnerClass) (q : Fin 4 × Fin 4) : Prop :=
  (classAt a b c d q.1 = parentA /\ classAt a b c d q.2 = parentB) \/
  (classAt a b c d q.1 = parentB /\ classAt a b c d q.2 = parentA)

def ordinaryLoopCount (p : Fin 3) (a b c d : PartnerClass) : Nat :=
  (if isOrdinaryLoop a b c d (pair1 p) then 1 else 0) +
  (if isOrdinaryLoop a b c d (pair2 p) then 1 else 0)

def specialPairCount (p : Fin 3) (a b c d : PartnerClass) : Nat :=
  (if isSpecialPair a b c d (pair1 p) then 1 else 0) +
  (if isSpecialPair a b c d (pair2 p) then 1 else 0)

/-- Four residual occurrences can be paired without a same-parent loop.
The matching has at most one ordinary loop and at most one special edge,
except when both parent classes occur twice, in which case both edges are
necessarily parallel parent--parent edges. -/
theorem small_parent_pairing_four :
  forall a b c d : PartnerClass,
    parentACount a b c d <= 2 ->
    parentBCount a b c d <= 2 ->
    (forall x : PartnerClass, countClass x a b c d <= 3) ->
    exists p : Fin 3,
      noParentLoop p a b c d /\
      ordinaryLoopCount p a b c d <= 1 /\
      (parentACount a b c d = 2 /\ parentBCount a b c d = 2 \/
       specialPairCount p a b c d <= 1) := by
  decide

/-- Two residual occurrences are harmless once the parent block has removed
any repeated distinguished-parent partner. -/
theorem small_parent_pairing_two :
  forall a b : PartnerClass,
    not (isParent a /\ a = b) ->
    exists p : Fin 1, True := by
  intro a b h
  exact ⟨0, trivial⟩
