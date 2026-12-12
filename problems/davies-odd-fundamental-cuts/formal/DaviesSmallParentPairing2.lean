/-!
Finite pairing certificate for four residual E-occurrences in the small
dense high-parent cases. The two distinguished parent-triple classes each
have capacity at most two; ordinary true-triple classes have capacity at
most three.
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

def isLoop (a b c d : PartnerClass) (q : Fin 4 × Fin 4) : Prop :=
  classAt a b c d q.1 = classAt a b c d q.2

def isOrdinaryLoop (a b c d : PartnerClass) (q : Fin 4 × Fin 4) : Prop :=
  isLoop a b c d q /\\ not (isParent (classAt a b c d q.1))

def isSpecialPair (a b c d : PartnerClass) (q : Fin 4 × Fin 4) : Prop :=
  (classAt a b c d q.1 = parentA /\\ classAt a b c d q.2 = parentB) \\/
  (classAt a b c d q.1 = parentB /\\ classAt a b c d q.2 = parentA)

def noParentLoop (p : Fin 3) (a b c d : PartnerClass) : Prop :=
  not (isParent (classAt a b c d (pair1 p).1) /\\
    classAt a b c d (pair1 p).1 = classAt a b c d (pair1 p).2) /\\
  not (isParent (classAt a b c d (pair2 p).1) /\\
    classAt a b c d (pair2 p).1 = classAt a b c d (pair2 p).2)

def ordinaryLoopCount (p : Fin 3) (a b c d : PartnerClass) : Nat :=
  (if isOrdinaryLoop a b c d (pair1 p) then 1 else 0) +
  (if isOrdinaryLoop a b c d (pair2 p) then 1 else 0)

def specialPairCount (p : Fin 3) (a b c d : PartnerClass) : Nat :=
  (if isSpecialPair a b c d (pair1 p) then 1 else 0) +
  (if isSpecialPair a b c d (pair2 p) then 1 else 0)

def goodPairing (p : Fin 3) (a b c d : PartnerClass) : Prop :=
  noParentLoop p a b c d /\\
  ordinaryLoopCount p a b c d <= 1 /\\
  (parentACount a b c d = 2 /\\ parentBCount a b c d = 2 \\/
   specialPairCount p a b c d <= 1)

/-- One of the three perfect matchings has no parent loop, at most one
ordinary-triple loop, and at most one parent--parent edge, except when the
four slots are exactly two copies of each parent class. In that exceptional
case both matched edges are parallel parent--parent edges. -/
theorem small_parent_pairing_four :
  forall a b c d : PartnerClass,
    parentACount a b c d <= 2 ->
    parentBCount a b c d <= 2 ->
    countClass low0 a b c d <= 3 ->
    countClass low1 a b c d <= 3 ->
    countClass low2 a b c d <= 3 ->
    countClass low3 a b c d <= 3 ->
    goodPairing 0 a b c d \\/
    goodPairing 1 a b c d \\/
    goodPairing 2 a b c d := by
  decide

/-- Two matched parent--parent edges use exactly two occurrences of each
distinguished parent class, so they are parallel copies of the same edge. -/
theorem two_special_pairs_force_full_parent :
  forall p : Fin 3, forall a b c d : PartnerClass,
    specialPairCount p a b c d = 2 ->
    parentACount a b c d = 2 /\\ parentBCount a b c d = 2 := by
  decide
