import Lean
import Std
open Lean.Grind

section Algebra
variable {R : Type} [CommRing R]

theorem rankOneDet (a b c d u v x y : R) :
  (a*u+c*x)*(b*v+d*y)-(a*v+c*y)*(b*u+d*x) =
  (a*d-b*c)*(u*y-v*x) := by grind

theorem nullPairSquare (i a b : R) (hi : i*i = -1) :
  (a+b)^2 + (i*(a-b))^2 = 4*a*b := by grind

theorem scaledRotation (i c d : R) (hi : i*i = -1) :
  (2*c-2*i*d,2*d+2*i*c) = (2*(c-i*d),2*(c-i*d)*i) := by
  apply Prod.ext <;> grind

theorem liftPair (s px py pz qx qy qz : R) :
  2*((s*px)*(s*qx)+(s*py)*(s*qy)+(s*pz)*(s*qz)) -
  s^2*(px^2+py^2+pz^2) - s^2*(qx^2+qy^2+qz^2) =
  -s^2*((px-qx)^2+(py-qy)^2+(pz-qz)^2) := by grind

theorem pentagonThird (i h : R) (hi : i*i = -1) (hh : h*h = -8) :
  (-1)^2+(h-2*i)^2+(-i)^2 = -12-4*i*h := by grind

theorem pentagonOther (i h : R) (hi : i*i = -1) (hh : h*h = -8) :
  (4^2+(2*i)^2+(2*i)^2 = 8) ∧ ((-6)^2+(-2*i)^2 = 32) ∧
  ((-1)^2+(-h+2*i)^2+(-i)^2 = -12-4*i*h) := by
  constructor
  · grind
  constructor <;> grind

theorem pentagonNonzero (i h : R) (hi : i*i = -1) (hh : h*h = -8)
    (hc : (1 : R) ≠ 0) (hzero : ∀ x : R, 4*x=0 → x=0) :
    -12-4*i*h ≠ 0 := by
  intro hz
  have hz' : 4*(3+i*h)=0 := by grind
  have hz'' := hzero _ hz'
  have he : i*h = -3 := by grind
  have hs : (i*h)*(i*h)=8 := by grind
  grind
end Algebra

-- Exact finite check of the grid-membership argument for a reduced 8-cycle.
def bit (x i : Nat) : Bool := x.testBit i
def rowOK (g r : Nat) : Bool :=
  (List.range 4).all fun i => !(bit r i) ||
    (bit g i && bit g ((i+1)%4) && !(bit r ((i+1)%4)))
def rowCount (r : Nat) : Nat := (List.range 4).countP (bit r)
theorem fewerGridPoints (g r : Fin 16) :
    rowOK g.val r.val = true → g.val ≠ 15 → rowCount r.val ≤ 1 := by decide +revert

-- No injection from a strictly larger finite set to a smaller one.
theorem finPigeon (a b : Nat) (f : Fin a → Fin b) (hf : Function.Injective f) : a ≤ b := by
  induction b generalizing a with
  | zero =>
    by_cases h : a = 0
    · omega
    · have hlt := (f ⟨0, by omega⟩).isLt
      omega
  | succ b ih =>
    cases a with
    | zero => omega
    | succ a =>
      let z := (f ⟨a, by omega⟩).val
      let y (i : Fin a) := (f ⟨i.val, by omega⟩).val
      have neq (i : Fin a) : y i ≠ z := by
        intro h
        have e := hf (Fin.ext h)
        have hv := congrArg Fin.val e
        change i.val = a at hv
        omega
      let g (i : Fin a) : Fin b := ⟨if y i < z then y i else y i - 1, by
        have hy : y i < b+1 := (f ⟨i.val, by omega⟩).isLt
        have hz : z < b+1 := (f ⟨a, by omega⟩).isLt
        have hne := neq i
        split <;> omega⟩
      have hg : Function.Injective g := by
        intro i j h
        have he := congrArg Fin.val h
        change (if y i < z then y i else y i-1) = (if y j < z then y j else y j-1) at he
        have hi := neq i
        have hj := neq j
        have hy : y i = y j := by
          split at he <;> split at he <;> omega
        have h' := hf (Fin.ext hy)
        apply Fin.ext
        exact congrArg (fun z : Fin (a+1) => z.val) h'
      have := ih a g hg
      omega

-- A factorization of adjacent differences through k bits needs at least m bits.
-- This is the rank m of the (m+1)-vertex path difference map; it is a
-- restriction of the cyclic difference matrix on m+1 vertices.
theorem differenceFactorBound (m k : Nat) (f : BitVec (m+1) → BitVec k)
    (g : BitVec k → BitVec (m+1))
    (h : ∀ x i, i < m → (g (f x)).getLsbD i =
      (x.getLsbD i ^^ x.getLsbD (i+1))) : m ≤ k := by
  let j (x : BitVec m) := x ++ (0#1)
  have inj : Function.Injective (fun x : BitVec m => f (j x)) := by
    intro x y he
    change f (j x) = f (j y) at he
    have hb (i : Nat) (hi : i ≤ m) : (j x).getLsbD i = (j y).getLsbD i := by
      induction i with
      | zero =>
        change (x ++ (0#1)).getLsbD 0 = (y ++ (0#1)).getLsbD 0
        rw [BitVec.getLsbD_append, BitVec.getLsbD_append]
        rfl
      | succ i ih =>
        have h1 := h (j x) i (by omega)
        have h2 := h (j y) i (by omega)
        rw [he, h2, ih (by omega)] at h1
        exact Bool.xor_right_inj.mp h1.symm
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    have hi' := hb (i+1) (by omega)
    change (x ++ (0#1)).getLsbD (i+1) = (y ++ (0#1)).getLsbD (i+1) at hi'
    rw [BitVec.getLsbD_append, BitVec.getLsbD_append] at hi'
    simpa using hi'
  have p := finPigeon (2^m) (2^k) (fun x => (f (j (BitVec.ofFin x))).toFin) (by
    intro x y he
    have q : f (j (BitVec.ofFin x)) = f (j (BitVec.ofFin y)) := by
      cases h1 : f (j (BitVec.ofFin x))
      cases h2 : f (j (BitVec.ofFin y))
      simp_all
    have r := inj q
    exact congrArg BitVec.toFin r)
  by_cases hn : m ≤ k
  · exact hn
  · have hlt : 2^k < 2^m := Nat.pow_lt_pow_right (by decide) (by omega)
    omega

#print axioms rankOneDet
#print axioms nullPairSquare
#print axioms scaledRotation
#print axioms liftPair
#print axioms pentagonThird
#print axioms pentagonOther
#print axioms pentagonNonzero
#print axioms fewerGridPoints
#print axioms finPigeon
#print axioms differenceFactorBound
