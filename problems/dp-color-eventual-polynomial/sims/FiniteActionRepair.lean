import Std

/-! Algebraic core of same-cardinality finite-group action repair.
    The graph-to-presentation and quantitative counting arguments remain mathematical. -/
namespace FiniteActionRepair

universe u v
variable {G : Type u} {X : Type v}

def Good (mul : G -> G -> G) (sigma : G -> X -> X) (x : X) : Prop :=
  forall g h, sigma g (sigma h x) = sigma (mul g h) x

theorem good_preserved (mul : G -> G -> G)
    (assoc : forall g h k, mul (mul g h) k = mul g (mul h k))
    (sigma : G -> X -> X) {x : X} (hx : Good mul sigma x) (k : G) :
    Good mul sigma (sigma k x) := by
  intro g h
  calc
    sigma g (sigma h (sigma k x)) = sigma g (sigma (mul h k) x) :=
      congrArg (sigma g) (hx h k)
    _ = sigma (mul g (mul h k)) x := hx g (mul h k)
    _ = sigma (mul (mul g h) k) x := by rw [assoc]
    _ = sigma (mul g h) (sigma k x) := (hx (mul g h) k).symm

noncomputable def repaired (mul : G -> G -> G) (sigma : G -> X -> X)
    (g : G) (x : X) : X := by
  classical
  exact if Good mul sigma x then sigma g x else x

theorem repaired_agrees (mul : G -> G -> G) (sigma : G -> X -> X)
    (g : G) {x : X} (hx : Good mul sigma x) :
    repaired mul sigma g x = sigma g x := by
  classical
  simp [repaired, hx]

theorem repaired_fixes_bad (mul : G -> G -> G) (sigma : G -> X -> X)
    (g : G) {x : X} (hx : Not (Good mul sigma x)) :
    repaired mul sigma g x = x := by
  classical
  simp [repaired, hx]

theorem repaired_mul (mul : G -> G -> G)
    (assoc : forall g h k, mul (mul g h) k = mul g (mul h k))
    (sigma : G -> X -> X) (g h : G) (x : X) :
    repaired mul sigma g (repaired mul sigma h x) =
      repaired mul sigma (mul g h) x := by
  classical
  by_cases hx : Good mul sigma x
  . have hy : Good mul sigma (sigma h x) := good_preserved mul assoc sigma hx h
    rw [repaired_agrees mul sigma h hx, repaired_agrees mul sigma g hy,
        repaired_agrees mul sigma (mul g h) hx]
    exact hx g h
  . rw [repaired_fixes_bad mul sigma h hx, repaired_fixes_bad mul sigma g hx,
        repaired_fixes_bad mul sigma (mul g h) hx]

theorem repaired_one (mul : G -> G -> G) (one : G)
    (sigma : G -> X -> X) (unit : forall x, sigma one x = x) (x : X) :
    repaired mul sigma one x = x := by
  classical
  by_cases hx : Good mul sigma x
  . rw [repaired_agrees mul sigma one hx, unit]
  . exact repaired_fixes_bad mul sigma one hx

theorem repaired_inverse (mul : G -> G -> G) (one : G) (inv : G -> G)
    (assoc : forall g h k, mul (mul g h) k = mul g (mul h k))
    (left : forall g, mul (inv g) g = one)
    (right : forall g, mul g (inv g) = one)
    (sigma : G -> X -> X) (unit : forall x, sigma one x = x) (g : G) :
    Function.LeftInverse (repaired mul sigma (inv g)) (repaired mul sigma g) /\
    Function.RightInverse (repaired mul sigma (inv g)) (repaired mul sigma g) := by
  constructor
  . intro x
    rw [repaired_mul mul assoc sigma (inv g) g x, left, repaired_one mul one sigma unit]
  . intro x
    rw [repaired_mul mul assoc sigma g (inv g) x, right, repaired_one mul one sigma unit]

theorem disagreement_implies_failure (mul : G -> G -> G)
    (sigma : G -> X -> X) (g : G) (x : X)
    (hne : Not (repaired mul sigma g x = sigma g x)) :
    Not (Good mul sigma x) := by
  intro hx
  have he := repaired_agrees mul sigma g hx
  rw [he] at hne
  contradiction

#print axioms good_preserved
#print axioms repaired_mul
#print axioms repaired_inverse
#print axioms disagreement_implies_failure
end FiniteActionRepair
