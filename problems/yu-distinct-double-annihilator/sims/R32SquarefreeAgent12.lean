import CompleteR32Agent12
open Lean.Grind
namespace Agent12
attribute [local instance] Semiring.natCast
set_option linter.unusedSimpArgs false

-- The coefficient multiplication of A_{n+1}=A_n[X]/(X^2), written as
-- f=f0+X f1, g=g0+X g1. The unit is the empty monomial.
def sqMul {R : Type} [CommRing R] : {n : Nat} → Vec R n → Vec R n → Vec R n
  | 0, f,g, _ => f () * g ()
  | n+1, f,g, (false,s) => sqMul (fun t : Mask n => f (false,t)) (fun t => g (false,t)) s
  | n+1, f,g, (true,s) => sqMul (fun t : Mask n => f (false,t)) (fun t => g (true,t)) s +
                          sqMul (fun t : Mask n => f (true,t)) (fun t => g (false,t)) s

def sqOne {R : Type} [CommRing R] : {n : Nat} → Vec R n
  | 0, _ => 1
  | n+1, (false,s) => sqOne (n:=n) s
  | _+1, (true,_) => 0

def linearForm {R : Type} [CommRing R] (w : Nat → R) : {n : Nat} → Vec R n
  | 0, _ => 0
  | n+1, (false,s) => linearForm (fun i => w (i+1)) (n:=n) s
  | n+1, (true,s) => w 0 * sqOne (n:=n) s

theorem sqMul_add_left {R : Type} [CommRing R] (n : Nat) (f g h : Vec R n) (s : Mask n) :
    sqMul (fun t => f t+g t) h s=sqMul f h s+sqMul g h s := by
  induction n with
  | zero => simp [sqMul]; grind
  | succ n ih => rcases s with ⟨b,s⟩; cases b <;> simp [sqMul,ih] <;> grind

theorem sqMul_add_right {R : Type} [CommRing R] (n : Nat) (f g h : Vec R n) (s : Mask n) :
    sqMul f (fun t => g t+h t) s=sqMul f g s+sqMul f h s := by
  induction n with
  | zero => simp [sqMul]; grind
  | succ n ih => rcases s with ⟨b,s⟩; cases b <;> simp [sqMul,ih] <;> grind

theorem sqMul_comm {R : Type} [CommRing R] (n : Nat) (f g : Vec R n) (s : Mask n) :
    sqMul f g s=sqMul g f s := by
  induction n with
  | zero => simp [sqMul]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b
    · exact ih _ _ _
    · change sqMul (fun t => f (false,t)) (fun t => g (true,t)) s + sqMul (fun t => f (true,t)) (fun t => g (false,t)) s =
        sqMul (fun t => g (false,t)) (fun t => f (true,t)) s + sqMul (fun t => g (true,t)) (fun t => f (false,t)) s
      rw [ih (fun t => f (false,t)) (fun t => g (true,t)),ih (fun t => f (true,t)) (fun t => g (false,t))]
      grind

theorem sqMul_assoc {R : Type} [CommRing R] (n : Nat) (f g h : Vec R n) (s : Mask n) :
    sqMul (sqMul f g) h s=sqMul f (sqMul g h) s := by
  induction n with
  | zero => simp [sqMul]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b
    · exact ih _ _ _ _
    · simp [sqMul,sqMul_add_left,sqMul_add_right,ih]; grind

theorem sqMul_smul_left {R : Type} [CommRing R] (n : Nat) (a : R) (f g : Vec R n) (s : Mask n) :
    sqMul (fun t => a*f t) g s=a*sqMul f g s := by
  induction n with
  | zero => simp [sqMul]; grind
  | succ n ih => rcases s with ⟨b,s⟩; cases b <;> simp [sqMul,ih] <;> grind

theorem sqMul_zero_left {R : Type} [CommRing R] (n : Nat) (f : Vec R n) (s : Mask n) :
    sqMul (fun _ => 0) f s=0 := by
  induction n with
  | zero => simp [sqMul]; grind
  | succ n ih => rcases s with ⟨b,s⟩; cases b <;> simp [sqMul,ih] <;> grind

theorem sqMul_one_left {R : Type} [CommRing R] (n : Nat) (f : Vec R n) (s : Mask n) :
    sqMul sqOne f s=f s := by
  induction n with
  | zero => cases s; simp [sqMul,sqOne]; grind
  | succ n ih => rcases s with ⟨b,s⟩; cases b <;> simp [sqMul,sqOne,sqMul_zero_left,ih] <;> grind

theorem Ew_is_sqMul {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (s : Mask n) :
    Ew w f s=sqMul (linearForm w) f s := by
  induction n generalizing w with
  | zero => simp [Ew,sqMul,linearForm]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b
    · simp [Ew,sqMul,linearForm,ih]; grind
    · simp [Ew,sqMul,linearForm,ih,sqMul_smul_left,sqMul_one_left]

theorem E_is_sqMul {R : Type} [CommRing R] (n : Nat) (f : Vec R n) (s : Mask n) :
    E f s=sqMul (linearForm (fun _ => 1)) f s := by rw [E_eq_Ew,Ew_is_sqMul]

-- Literal source formulation: f is in degree k and is annihilated by
-- multiplication with u^2*e and u*e^2 in the commutative squarefree algebra.
theorem Yu_R32_original {R : Type} [Field R] [IsCharP R 0] (k : Nat) (hk : k≥1) (w : Nat → R)
    (hwd : ∀ i j, i<2*(k+1)+1 → j<2*(k+1)+1 → i≠j → w i≠w j)
    (f : Vec R (2*(k+1)+1)) (hf : homogeneous k f)
    (h1 : sqMul (sqMul (sqMul (linearForm w) (linearForm w)) (linearForm (fun _ => 1))) f=fun _ => 0)
    (h2 : sqMul (sqMul (linearForm w) (sqMul (linearForm (fun _ => 1)) (linearForm (fun _ => 1)))) f=fun _ => 0) :
    f=fun _ => 0 := by
  have ha (a b c : Vec R (2*(k+1)+1)) : sqMul (sqMul a b) c=sqMul a (sqMul b c) := funext (sqMul_assoc _ a b c)
  have hU (a : Vec R (2*(k+1)+1)) : Ew w a=sqMul (linearForm w) a := funext (Ew_is_sqMul w _ a)
  have hE (a : Vec R (2*(k+1)+1)) : E a=sqMul (linearForm (fun _ => 1)) a := funext (E_is_sqMul _ a)
  apply R32_distinct_char0 w (k+1) (by omega) hwd f
  refine ⟨?_,?_,?_⟩
  · simpa using hf
  · rw [ha,ha] at h1
    rw [hU,hU,hE]
    exact h1
  · rw [ha,ha] at h2
    rw [hU,hE,hE]
    exact h2

#print axioms sqMul_assoc
#print axioms Ew_is_sqMul
#print axioms Yu_R32_original
end Agent12
