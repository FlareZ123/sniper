import Std.Tactic

/-! Supporting arithmetic and abstract potential lemmas for Agent46's
    witness-descent companion results. No claim of formalizing the complete
    walk-to-interval or pattern-generation reductions. -/
namespace RecamanPacking

structure LongChain where
  m : Nat
  o : Nat
  c : Nat
  b : Nat
  u : Nat
  nonempty : 1 <= m
  shortOverlap : b <= 1
  downCapacity : 3*m <= 2*o+b+c
  upOverlap : m <= u+1
  singleton : m = 1 -> o = 0

-- All long-chain overlap/unique-down credits pay the interval overhead.
theorem chainCapacity (a : LongChain) : 2*a.m <= a.o+2*a.c+a.u := by
  have hm := a.nonempty
  have hb := a.shortOverlap
  have hk := a.downCapacity
  have hu := a.upOverlap
  by_cases hs : a.m = 1
  · have ho := a.singleton hs
    omega
  · omega

def total (f : LongChain -> Nat) : List LongChain -> Nat
  | [] => 0
  | x :: xs => f x + total f xs

theorem totalChainCapacity (xs : List LongChain) :
    2*total LongChain.m xs <= total LongChain.o xs +
      2*total LongChain.c xs + total LongChain.u xs := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    have h := chainCapacity a
    simp only [total]
    omega

-- Exact cover accounting, including all short/long overlap steps.
theorem coverCompression (s o c b l ul us N D : Nat)
    (hd : D = s+o+c)
    (hn : N+o+b+ul+us = 2*(s+2*o+b+c)+2*(s+l))
    (hs : b <= us)
    (hl : 2*l <= o+2*c+ul) : N <= 4*D := by
  omega

theorem coverCompressionFromChains (xs : List LongChain) (s b us N D : Nat)
    (hd : D = s+total LongChain.o xs+total LongChain.c xs)
    (hn : N+total LongChain.o xs+b+total LongChain.u xs+us =
      2*(s+2*total LongChain.o xs+b+total LongChain.c xs)+
        2*(s+total LongChain.m xs))
    (hs : b <= us) : N <= 4*D :=
  coverCompression s (total LongChain.o xs) (total LongChain.c xs) b
    (total LongChain.m xs) (total LongChain.u xs) us N D hd hn hs
    (totalChainCapacity xs)

-- Shallow record-stage slack pays the preceding label-run grouping.
theorem stageBlock (L : Nat) (h : 1 <= L) :
    L/3 <= (L-1)-((L-1+2)/3) := by omega

theorem labelGroup (n : Nat) : 3*((n+2)/3) <= n+2 := by omega

def packTotal : List Nat -> Nat
  | [] => 0
  | n :: ns => (n+2)/3 + packTotal ns

def sumNat : List Nat -> Nat
  | [] => 0
  | n :: ns => n + sumNat ns

theorem packTotalBound (ns : List Nat) :
    3*packTotal ns <= sumNat ns+2*ns.length := by
  induction ns with
  | nil => simp [packTotal, sumNat]
  | cons n ns ih =>
    have h := labelGroup n
    simp only [packTotal, sumNat, List.length_cons]
    omega

theorem uniqueDipDeficiency (ns : List Nat) (w m z : Nat)
    (hw : w <= packTotal ns)
    (hm : sumNat ns <= m+1)
    (hz : ns.length <= z+1) : 3*w <= m+3+2*z := by
  have h := packTotalBound ns
  omega

-- Universal finite-word certificate lemma, no repetition or boundary loss.
section Potential
variable {State Symbol : Type}

def advance (g : State -> Symbol -> State) (s : State) : List Symbol -> State
  | [] => s
  | a :: xs => advance g (g s a) xs

def weight (g : State -> Symbol -> State) (w : State -> Symbol -> Int)
    (s : State) : List Symbol -> Int
  | [] => 0
  | a :: xs => w s a + weight g w (g s a) xs

theorem potentialPath (g : State -> Symbol -> State) (w : State -> Symbol -> Int)
    (P : State -> Int) (h : forall s a, P (g s a) >= P s+w s a)
    (s : State) (xs : List Symbol) :
    weight g w s xs + P s <= P (advance g s xs) := by
  induction xs generalizing s with
  | nil => simp [weight, advance]
  | cons a xs ih =>
    have h1 := h s a
    have h2 := ih (g s a)
    simp only [weight, advance]
    omega

theorem resetCertificate (g : State -> Symbol -> State) (w : State -> Symbol -> Int)
    (P : State -> Int) (root : State) (cap : Symbol)
    (h : forall s a, P (g s a) >= P s+w s a)
    (reset : forall s, g s cap = root)
    (nonneg : forall s, 0 <= w s cap) (xs : List Symbol) :
    weight g w root xs <= 0 := by
  have hpath := potentialPath g w P h root xs
  have hend := h (advance g root xs) cap
  rw [reset] at hend
  have hnon := nonneg (advance g root xs)
  omega
end Potential

#print axioms chainCapacity
#print axioms coverCompressionFromChains
#print axioms stageBlock
#print axioms uniqueDipDeficiency
#print axioms resetCertificate
end RecamanPacking
