import Lean

/-! Finite counting core of the nonclique-parent witness argument.
The graph semantics supply the explicit local hypotheses; this file does not
claim a full formalization of graph saturation or the exterior rank theorem. -/
namespace NoncliqueWitness141

structure Obs where
  sources : Nat      -- number of nonfirst sources
  components : Nat   -- number of components minus one
  witnesses : Nat    -- number of distinct witnessed redundant sources
  deriving DecidableEq

def disc (o : Obs) : Nat := if o.components = 0 then 0 else 1

def totalSources (xs : List Obs) : Nat := (xs.map Obs.sources).sum
def totalDisc (xs : List Obs) : Nat := (xs.map disc).sum
def totalWitness (xs : List Obs) : Nat := (xs.map Obs.witnesses).sum

theorem localWitness (o : Obs)
    (h : o.components + o.witnesses <= o.sources) :
    disc o + o.witnesses <= o.sources := by
  unfold disc
  split <;> omega

theorem sumWitness (xs : List Obs)
    (h : forall o, o ∈ xs -> o.components + o.witnesses <= o.sources) :
    totalDisc xs + totalWitness xs <= totalSources xs := by
  induction xs with
  | nil => simp [totalDisc, totalWitness, totalSources]
  | cons o os ih =>
    have ho := localWitness o (h o (by simp))
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [totalDisc, totalWitness, totalSources] at ht ⊢
    omega

theorem pathTotal (ys : List Obs)
    (h : forall o, o ∈ ys -> disc o = o.sources) :
    totalSources ys = totalDisc ys := by
  induction ys with
  | nil => simp [totalSources, totalDisc]
  | cons o os ih =>
    have ho := h o (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [totalSources, totalDisc] at ht
    simp [totalSources, totalDisc, ho, ht]

theorem upperTail (xs ys : List Obs)
    (hx : forall o, o ∈ xs -> o.components + o.witnesses <= o.sources)
    (hy : forall o, o ∈ ys -> disc o = o.sources)
    (heq : totalSources xs = totalSources ys) :
    totalDisc xs + totalWitness xs <= totalDisc ys := by
  have h := sumWitness xs hx
  rw [heq, pathTotal ys hy] at h
  exact h

/-! Refined inequality at the next boundary. `h` and `l` refer to two
specified, distinct nonfirst-source positions. The witness has h present,
l absent, and the h-source redundant. -/
structure Obs2 where
  src : Nat
  disconnected : Bool
  h : Bool
  l : Bool
  witness : Bool
  deriving DecidableEq

def bit (b : Bool) : Nat := if b then 1 else 0

def ex (o : Obs2) : Nat := o.src - bit o.h - 1

def pair (o : Obs2) : Nat := bit (o.h && o.l)

def valid (o : Obs2) : Prop :=
  bit o.h + bit o.l <= o.src /\
  bit o.disconnected <= o.src /\
  (o.witness = true -> o.h = true /\ o.l = false /\
     bit o.disconnected + 1 <= o.src)

theorem localRefined (o : Obs2) (hv : valid o) :
    bit o.disconnected + ex o + pair o + bit o.witness <= o.src := by
  cases o with
  | mk s d h l w =>
    cases d <;> cases h <;> cases l <;> cases w <;>
      simp [valid, bit, ex, pair] at hv ⊢ <;> omega

def sumSrc (xs : List Obs2) : Nat := (xs.map Obs2.src).sum
def sumDisc (xs : List Obs2) : Nat := (xs.map (fun o => bit o.disconnected)).sum
def sumEx (xs : List Obs2) : Nat := (xs.map ex).sum
def sumPair (xs : List Obs2) : Nat := (xs.map pair).sum
def sumWit (xs : List Obs2) : Nat := (xs.map (fun o => bit o.witness)).sum

theorem sumRefined (xs : List Obs2) (hv : forall o, o ∈ xs -> valid o) :
    sumDisc xs + sumEx xs + sumPair xs + sumWit xs <= sumSrc xs := by
  induction xs with
  | nil => simp [sumDisc, sumEx, sumPair, sumWit, sumSrc]
  | cons o os ih =>
    have ho := localRefined o (hv o (by simp))
    have ht := ih (fun q hq => hv q (by simp [hq]))
    simp [sumDisc, sumEx, sumPair, sumWit, sumSrc] at ht ⊢
    omega

/- The two marked-source comparisons are hypotheses, proved in the existing
A88 linear-rank and joint-event theorems; b is the path redundancy penalty. -/
theorem boundaryGap (xs : List Obs2) (pathDisc b e p : Nat)
    (hv : forall o, o ∈ xs -> valid o)
    (hsrc : sumSrc xs = pathDisc + b)
    (hex : e <= sumEx xs) (hp : p <= sumPair xs) :
    sumDisc xs + sumWit xs + e + p <= pathDisc + b := by
  have h := sumRefined xs hv
  omega

#print axioms upperTail
#print axioms localRefined
#print axioms boundaryGap
end NoncliqueWitness141
