import Lean
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace MSTDFiber144

-- A pair of disjoint 0-1 strings, each having the same two-point
-- dilation as its primed counterpart, has no cross-overlap.
def disjointAt (x y : Bool) : Prop := !(x && y) = true

theorem cross_step (x y u v x' y' u' v' : Bool)
    (hxy : disjointAt x y) (huv : disjointAt u v)
    (hxy' : disjointAt x' y') (huv' : disjointAt u' v')
    (hxu : (x || x') = (u || u'))
    (hyv : (y || y') = (v || v'))
    (hxv : disjointAt x v) (huy : disjointAt u y) :
    disjointAt x' v' ∧ disjointAt u' y' := by
  cases x <;> cases y <;> cases u <;> cases v <;>
    cases x' <;> cases y' <;> cases u' <;> cases v' <;>
    simp_all [disjointAt]

theorem cross_disjoint (x y u v : Nat → Bool)
    (hx0 : x 0 = u 0) (hy0 : y 0 = v 0)
    (hd₁ : ∀ i, disjointAt (x i) (y i))
    (hd₂ : ∀ i, disjointAt (u i) (v i))
    (hxu : ∀ i, (x i || x (i+1)) = (u i || u (i+1)))
    (hyv : ∀ i, (y i || y (i+1)) = (v i || v (i+1))) :
    ∀ i, disjointAt (x i) (v i) ∧ disjointAt (u i) (y i) := by
  intro i
  induction i with
  | zero => rw [← hx0, ← hy0]; exact ⟨hd₁ 0, hd₁ 0⟩
  | succ i ih => exact cross_step _ _ _ _ _ _ _ _ (hd₁ i) (hd₂ i) (hd₁ (i+1)) (hd₂ (i+1)) (hxu i) (hyv i) ih.1 ih.2

-- Conservative core surplus bound and a strict fiber budget.
theorem fiber_budget (s m b D r : Nat)
    (_hs : 4 ≤ s) (_hm : m = 2*s*s+4*s+2 ∨ m+1 = 2*s*s+4*s+2)
    (hb : b ≤ 4*s) (hD : 4*s*s ≤ D+3*b)
    (hr : 2*r+12*s < 4*s*s) : 0 < D-2*r := by
  omega

def basis (s : Nat) : List Int :=
  let L : Int := (s*s : Nat)
  (((List.range (2*s+1)).map fun (j : Nat) => -L+(j:Int)*s) ++
   ((List.range s).map fun (j : Nat) => -L+(j:Int)) ++
   ((List.range s).map fun (j : Nat) => L-(j:Int))).eraseDups

def core (s : Nat) (odd : Bool) : List Int :=
  let L : Int := (s*s : Nat)
  let B := if odd then (basis s).filter (· != 0) else basis s
  ((B.map fun b => 4*b) ++ [4*L-2,2-4*L] ++
    ((List.range (2*s*s+1)).map fun (i : Nat) => 4*((i:Int)-L)+1)).eraseDups

def sums (a b : List Int) : List Int :=
  (a.flatMap fun x => b.map fun y => x+y).eraseDups

def diffs (a b : List Int) : List Int :=
  (a.flatMap fun x => b.map fun y => x-y).eraseDups

def symDiffCount (a b : List Int) : Nat :=
  (a.filter fun x => !b.contains x).length + (b.filter fun x => !a.contains x).length

theorem concrete_even_core : (core 2 false).length = 18 ∧
    (sums (core 2 false) (core 2 false)).length = 67 ∧
    (diffs (core 2 false) (core 2 false)).length = 63 ∧
    symDiffCount (sums (core 2 false) [0,2]) (diffs [0,2] (core 2 false)) = 2 := by decide

theorem concrete_odd_core : (core 2 true).length = 17 ∧
    (sums (core 2 true) (core 2 true)).length -
      (diffs (core 2 true) (core 2 true)).length = 4 ∧
    symDiffCount (sums (core 2 true) [0,2]) (diffs [0,2] (core 2 true)) = 2 := by decide

#print axioms cross_step
#print axioms cross_disjoint
#print axioms fiber_budget
#print axioms concrete_even_core
#print axioms concrete_odd_core
end MSTDFiber144
