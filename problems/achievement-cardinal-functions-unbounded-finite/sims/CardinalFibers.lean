import Std

namespace CardinalFibers

-- A difference between two binary assignments lies in {-1,0,1}.
def Unit (x : Int) : Prop := -1 <= x ∧ x <= 1

def PairBound (d : Nat -> Int) : Prop :=
  (forall i, Unit (d i)) /\
  (forall i j, i ≠ j -> Unit (d i + d j))

def BlockBound (b : Nat -> Nat) (d : Nat -> Int) : Prop :=
  PairBound d /\ (forall i j, b i ≠ b j -> Unit (d i - d j))

theorem binary_difference (a b : Int) (ha : a = 0 \/ a = 1)
    (hb : b = 0 \/ b = 1) : Unit (a-b) := by
  simp [Unit]
  omega

theorem at_most_one_positive (d : Nat -> Int) (h : PairBound d)
    (i j : Nat) (hi : d i = 1) (hj : d j = 1) : i = j := by
  by_cases heq : i = j
  · exact heq
  have hne := heq
  have hh := h.2 i j hne
  simp [Unit, hi, hj] at hh

theorem at_most_one_negative (d : Nat -> Int) (h : PairBound d)
    (i j : Nat) (hi : d i = -1) (hj : d j = -1) : i = j := by
  by_cases heq : i = j
  · exact heq
  have hne := heq
  have hh := h.2 i j hne
  simp [Unit, hi, hj] at hh

theorem cross_support (b : Nat -> Nat) (d : Nat -> Int)
    (h : BlockBound b d) (i j : Nat) (hne : b i ≠ b j) : d i = 0 \/ d j = 0 := by
  have hij : i ≠ j := by intro e; exact hne (congrArg b e)
  have h1 := h.1.1 i
  have h2 := h.1.1 j
  have hp := h.1.2 i j hij
  have hm := h.2 i j hne
  simp [Unit] at h1 h2 hp hm
  omega

theorem common_block (b : Nat -> Nat) (d e : Nat -> Int)
    (hd : BlockBound b d) (he : BlockBound b e)
    (hde : BlockBound b (fun k => d k - e k))
    (i j : Nat) (hi : d i ≠ 0) (hj : e j ≠ 0) : b i = b j := by
  by_cases heq : b i = b j
  · exact heq
  have hne := heq
  have hdj : d j = 0 := (cross_support b d hd i j hne).resolve_left hi
  have hei : e i = 0 := (cross_support b e he i j hne).resolve_right hj
  have h := cross_support b (fun k => d k - e k) hde i j hne
  simp [hei, hdj] at h
  omega

theorem at_most_two_changes (d : Nat -> Int) (h : PairBound d)
    (i j k : Nat) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    d i = 0 \/ d j = 0 \/ d k = 0 := by
  have hi := h.1.1 i
  have hj := h.1.1 j
  have hk := h.1.1 k
  have hij' := h.2 i j hij
  have hik' := h.2 i k hik
  have hjk' := h.2 j k hjk
  simp [Unit] at hi hj hk hij' hik' hjk'
  omega

#print axioms binary_difference
#print axioms at_most_one_positive
#print axioms at_most_one_negative
#print axioms cross_support
#print axioms common_block
#print axioms at_most_two_changes
end CardinalFibers
