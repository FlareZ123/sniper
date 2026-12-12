import Std

namespace Quotient42

def Feasible {I : Type} (C : I → I → Int → Prop) (x : I → Int) : Prop :=
  ∀ i j c, C i j c → x i - x j ≤ c

theorem shift_feasible {I : Type} {C : I → I → Int → Prop}
    {x : I → Int} (hx : Feasible C x) (t : Int) :
    Feasible C (fun i => x i + t) := by
  intro i j c hc
  have h := hx i j c hc
  dsimp
  omega

theorem meet_feasible {I : Type} {C : I → I → Int → Prop}
    {x y : I → Int} (hx : Feasible C x) (hy : Feasible C y) :
    Feasible C (fun i => min (x i) (y i)) := by
  intro i j c hc
  have h1 := hx i j c hc
  have h2 := hy i j c hc
  dsimp
  omega

theorem join_feasible {I : Type} {C : I → I → Int → Prop}
    {x y : I → Int} (hx : Feasible C x) (hy : Feasible C y) :
    Feasible C (fun i => max (x i) (y i)) := by
  intro i j c hc
  have h1 := hx i j c hc
  have h2 := hy i j c hc
  dsimp
  omega

theorem balance {I : Type} {C : I → I → Int → Prop}
    {x y : I → Int} (hx : Feasible C x) (hy : Feasible C y)
    (s t : I) (a b : Int) (hab : a + 1 ≤ b)
    (hxs : x s = 0) (hys : y s = 0) (hxt : x t = a) (hyt : y t = b) :
    let p := fun i => min (x i + 1) (y i)
    let q := fun i => max (x i + 1) (y i) - 1
    Feasible C p ∧ Feasible C q ∧
    p s = 0 ∧ q s = 0 ∧ p t = a + 1 ∧ q t = b - 1 ∧
    (∀ i, p i + q i = x i + y i) := by
  dsimp
  refine ⟨meet_feasible (shift_feasible hx 1) hy, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have hh := shift_feasible (join_feasible (shift_feasible hx 1) hy) (-1)
    intro i j c hc
    have h := hh i j c hc
    dsimp at h
    dsimp
    omega
  · omega
  · omega
  · omega
  · omega
  · intro i
    omega

#print axioms shift_feasible
#print axioms meet_feasible
#print axioms join_feasible
#print axioms balance
end Quotient42
