import Std

/- Four matrices I,R,T,RT, row-major as four bits. -/
def matSpan (a b c d : Bool) : UInt8 :=
  (if a then 9 else 0) ^^^ (if b then 7 else 0) ^^^
  (if c then 6 else 0) ^^^ (if d then 11 else 0)

theorem matrixSpanAll : forall n : Fin 16,
    exists a b c d : Bool, matSpan a b c d = UInt8.ofNat n.val := by decide

theorem matrixSpanIndependent : forall a b c d : Bool,
    matSpan a b c d = 0 -> a = false /\ b = false /\ c = false /\ d = false := by decide

def delta6 (x y : Fin 6) : Bool := x == y

theorem equalityMixedDifference :
    (delta6 0 0 ^^ delta6 0 2 ^^ delta6 1 0 ^^ delta6 1 2) = true := by decide

theorem twistedConstantObstruction {A : Type} (z tau : A -> A)
    (w : A) (fixedImpliesTau : forall a, z (z a) = a -> tau a = a)
    (moved : tau w ≠ w) : z (z w) ≠ w := by
  intro h
  exact moved (fixedImpliesTau w h)

theorem extensionInjectiveAtZero {L M N : Type} [Zero L] [Zero M] [Zero N]
    (i : L -> M) (q : M -> L) (j : L -> N) (r : N -> L)
    (f : M -> N) (a : L -> L)
    (commute : forall x, r (f x) = a (q x))
    (r0 : r 0 = 0) (a0 : forall l, a l = 0 -> l = 0)
    (exactM : forall x, q x = 0 -> exists l, i l = x)
    (onSub : forall l, f (i l) = j (a l))
    (j0 : forall l, j l = 0 -> l = 0) (i0 : i 0 = 0) :
    forall x, f x = 0 -> x = 0 := by
  intro x hx
  have hq : q x = 0 := a0 (q x) (by rw [← commute x, hx, r0])
  obtain ⟨l, hl⟩ := exactM x hq
  have hja : j (a l) = 0 := by rw [← onSub l, hl, hx]
  have hl0 : l = 0 := a0 l (j0 (a l) hja)
  rw [← hl, hl0, i0]

#print axioms matrixSpanAll
#print axioms matrixSpanIndependent
#print axioms equalityMixedDifference
#print axioms twistedConstantObstruction
#print axioms extensionInjectiveAtZero
