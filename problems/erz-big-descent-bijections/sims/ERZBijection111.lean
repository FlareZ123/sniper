-- Arithmetic and reversibility certificate for the local flat-step labels.
-- Positive lengths are represented by their predecessor.
import Std
inductive FlatSrc where
  | h0 (u d : Nat)
  | h1 (u dPred : Nat)
  deriving DecidableEq, Repr
inductive FlatDst where
  | a (optional : Nat)
  | c (dPred optional : Nat)
  | bb (pPred qPred : Nat)
  deriving DecidableEq, Repr

def enc : FlatSrc → FlatDst
  | .h0 0 d => .a d
  | .h0 (u+1) d => .bb d u
  | .h1 u d => .c d u

def dec : FlatDst → FlatSrc
  | .a d => .h0 0 d
  | .bb d u => .h0 (u+1) d
  | .c d u => .h1 u d

def present (n : Nat) := if n=0 then 0 else 1

def srcSize : FlatSrc → Nat
  | .h0 u d => 1+u+d
  | .h1 u d => 1+u+(d+1)

def srcMarks : FlatSrc → Nat
  | .h0 u d => present u+present d+(if u>0 ∧ d=0 then 1 else 0)
  | .h1 u _ => present u+1

def dstSize : FlatDst → Nat
  | .a o => 1+o
  | .c d o => 1+(d+1)+o
  | .bb p q => (p+1)+(q+1)

def dstMarks : FlatDst → Nat
  | .a o => present o
  | .c _ o => 1+present o
  | .bb _ _ => 2

theorem dec_enc (s : FlatSrc) : dec (enc s)=s := by
  cases s with
  | h0 u d => cases u <;> rfl
  | h1 u d => rfl

theorem enc_dec (d : FlatDst) : enc (dec d)=d := by cases d <;> rfl

theorem size_preserved (s : FlatSrc) : dstSize (enc s)=srcSize s := by
  cases s with
  | h0 u d => cases u <;> simp [enc,srcSize,dstSize] <;> omega
  | h1 u d => simp [enc,srcSize,dstSize]; omega

theorem marks_preserved (s : FlatSrc) : dstMarks (enc s)=srcMarks s := by
  cases s with
  | h0 u d => cases u <;> cases d <;> simp [enc,srcMarks,dstMarks,present]
  | h1 u d => simp [enc,srcMarks,dstMarks]; omega

def downMarks (u d : Nat) := present u + (if d=0 then 1 else present d)
theorem down_label_marks (u d : Nat) : downMarks u d = 1+present u := by
  cases d <;> simp [downMarks,present] <;> omega
#print axioms dec_enc
#print axioms enc_dec
#print axioms size_preserved
#print axioms marks_preserved
#print axioms down_label_marks
