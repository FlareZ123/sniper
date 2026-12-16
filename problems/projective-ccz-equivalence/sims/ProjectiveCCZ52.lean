import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ProjectiveCCZ52
def f (x : Fin 7) : Fin 7 :=
  match x.val with
  | 0 => 0 | 1 => 1 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 2 | _ => 4
def h (x : Fin 7) : Fin 7 :=
  match x.val with
  | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 6 | 4 => 2 | 5 => 2 | _ => 4
theorem origins : f 0 = 0 ∧ h 0 = 0 := by decide
theorem swapYZ_forward : ∀ x : Fin 7, x ≠ 0 →
    ∃ u : Fin 7, u ≠ 0 ∧ u * f x = x ∧ h u * f x = 1 := by decide
theorem swapYZ_reverse : ∀ u : Fin 7, u ≠ 0 →
    ∃ x : Fin 7, x ≠ 0 ∧ u * f x = x ∧ h u * f x = 1 := by decide
def lin (a b e x : Fin 7) : Fin 7 := a*x + b*f x + e
def interp (i j k x : Fin 7) : Fin 7 :=
  i + (2*x-f x)*(j-i) + (4*(f x-x))*(k-i)
theorem interpIdentity : ∀ a b e x : Fin 7,
    lin a b e x = interp (lin a b e 0) (lin a b e 1) (lin a b e 2) x := by decide
theorem noCandidate : ∀ i j k : Fin 7,
    ¬ ((∀ x : Fin 7, h (interp i j k x) = interp (h i) (h j) (h k) x) ∧
       (∀ u : Fin 7, ∃ x : Fin 7, interp i j k x = u)) := by decide
theorem notAffine : ¬ ∃ a b c d e k : Fin 7,
    (∀ x : Fin 7, h (lin a b e x) = lin c d k x) ∧
    (∀ u : Fin 7, ∃ x : Fin 7, lin a b e x = u) := by
  intro hex
  rcases hex with ⟨a,b,c,d,e,k,hgraph,hsurj⟩
  let i := lin a b e 0
  let j := lin a b e 1
  let l := lin a b e 2
  apply noCandidate i j l
  constructor
  · intro x
    have hx := interpIdentity a b e x
    have hy := interpIdentity c d k x
    change lin a b e x = interp i j l x at hx
    rw [← hx, hgraph x]
    rw [hy, ← hgraph 0, ← hgraph 1, ← hgraph 2]
  · intro u
    obtain ⟨x,hx⟩ := hsurj u
    exact ⟨x,(interpIdentity a b e x).symm.trans hx⟩
#print axioms origins
#print axioms swapYZ_forward
#print axioms swapYZ_reverse
#print axioms interpIdentity
#print axioms noCandidate
#print axioms notAffine
end ProjectiveCCZ52
