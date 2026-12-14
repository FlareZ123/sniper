import Std

namespace RankTwo48

-- A nonzero rank-two factor row is a covector, represented projectively
-- by its one-dimensional kernel.  The following graph identity is
-- independent of any finite-field implementation: edge equalities
-- propagate along every undirected path.
inductive Walk {V : Type} (E : V → V → Prop) : V → V → Prop
  | refl (a : V) : Walk E a a
  | step {a b c : V} : (E a b ∨ E b a) → Walk E b c → Walk E a c

theorem equal_on_walk {V C : Type} {E : V → V → Prop} (f : V → C)
    (h : ∀ a b, E a b → f a = f b) {a b : V} (w : Walk E a b) : f a = f b := by
  induction w with
  | refl => rfl
  | step hab _ ih =>
    rcases hab with hab | hba
    · exact (h _ _ hab).trans ih
    · exact (h _ _ hba).symm.trans ih

-- Integer polynomial identities that avoid division, used in the
-- nonnegative normalized rank-two formula.
def qnum (t : Int) : Nat → Int
  | 0 => 0
  | n+1 => qnum t n + t^n

theorem qnum_telescopes (t : Int) (n : Nat) : (t-1)*qnum t n = t^n-1 := by
  induction n with
  | zero => simp [qnum]
  | succ n ih =>
    rw [qnum, Int.mul_add, ih, Int.pow_succ]
    grind

theorem no_edge_identity (t : Int) (a b : Nat) :
    t * (t^a-1) * (t^b-1) = t^(a+b+1)-t^(a+1)-t^(b+1)+t := by
  rw [Int.pow_add, Int.pow_succ, Int.pow_succ, Int.pow_succ]
  grind

theorem edge_identity (t : Int) (a b h : Nat) :
    (t^a-1)*(t^b-1)+t^(a+b)*(t^h-1) = t^(a+b+h)-t^a-t^b+1 := by
  rw [Int.pow_add, Int.pow_add]
  grind

theorem normalized_no_edge (t : Int) (a b : Nat) :
    (t-1)*(t*(t-1)*qnum t a*qnum t b) =
      t^(a+b+1)-t^(a+1)-t^(b+1)+t := by
  have ha := qnum_telescopes t a
  have hb := qnum_telescopes t b
  calc
    _ = t*((t-1)*qnum t a)*((t-1)*qnum t b) := by grind
    _ = _ := by rw [ha,hb,no_edge_identity]

theorem normalized_edge (t : Int) (a b h : Nat) :
    (t-1)*(t^(a+b)*qnum t h+(t-1)*qnum t a*qnum t b) =
      t^(a+b+h)-t^a-t^b+1 := by
  have ha := qnum_telescopes t a
  have hb := qnum_telescopes t b
  have hh := qnum_telescopes t h
  calc
    _ = ((t-1)*qnum t a)*((t-1)*qnum t b)+t^(a+b)*((t-1)*qnum t h) := by grind
    _ = _ := by rw [ha,hb,hh,edge_identity]

#print axioms equal_on_walk
#print axioms qnum_telescopes
#print axioms no_edge_identity
#print axioms edge_identity
#print axioms normalized_no_edge
#print axioms normalized_edge

end RankTwo48
