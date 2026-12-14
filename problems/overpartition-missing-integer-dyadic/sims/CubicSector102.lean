import Std

namespace CubicSector102

structure M3 where
  a : Fin 3
  b : Fin 3
  c : Fin 3
  d : Fin 3
  deriving DecidableEq

def mul (A B : M3) : M3 :=
  ⟨A.a*B.a+A.b*B.c, A.a*B.b+A.b*B.d,
   A.c*B.a+A.d*B.c, A.c*B.b+A.d*B.d⟩

def det (A : M3) : Fin 3 := A.a*A.d-A.b*A.c

def trace (A : M3) : Fin 3 := A.a+A.d

def scalar (A : M3) : Prop := A.b=0 ∧ A.c=0 ∧ A.a=A.d

instance (A : M3) : Decidable (scalar A) := by unfold scalar; infer_instance

def cube (A : M3) : M3 := mul (mul A A) A

theorem sl2_classification : ∀ a b c d : Fin 3,
    let A : M3 := ⟨a,b,c,d⟩
    det A=1 → ((scalar (cube A) ∧ ¬ scalar A) ↔
      (trace A≠0 ∧ ¬ scalar A)) := by decide

def idealMatrix (a v k : Fin 3) : M3 := ⟨a,0-k*v,v,a+v⟩

theorem scalar_iff_v_zero : ∀ a v k : Fin 3,
    scalar (idealMatrix a v k) ↔ v=0 := by decide

theorem discriminant_identity : ∀ a v k : Fin 3,
    trace (idealMatrix a v k) * trace (idealMatrix a v k)
      - (det (idealMatrix a v k)) = (1-k)*v*v := by decide

theorem nontrivial_unipotent_criterion : ∀ a v k : Fin 3,
    det (idealMatrix a v k)=1 →
      ((scalar (cube (idealMatrix a v k)) ∧ ¬ scalar (idealMatrix a v k)) ↔
        (k=1 ∧ v≠0)) := by decide

theorem ramified_cube_scalar : ∀ a v : Fin 3,
    scalar (cube (idealMatrix a v 1)) := by decide

theorem ramified_square_scalar_iff : ∀ a v : Fin 3,
    det (idealMatrix a v 1)=1 →
    (scalar (mul (idealMatrix a v 1) (idealMatrix a v 1)) ↔ v=0) := by decide

theorem pow_two_ge_succ (n : Nat) : 2^n ≥ n+1 := by
  induction n with
  | zero => decide
  | succ n ih =>
      rw [Nat.pow_succ]
      omega

theorem paired_exponent_ge (s b : Nat) (hs : s≥2) (hb : b≥1) :
    2^(s-1)*b ≥ s := by
  have h := pow_two_ge_succ (s-1)
  have h' : s-1+1=s := by omega
  rw [h'] at h
  have hh : 2^(s-1)*b ≥ 2^(s-1)*1 := Nat.mul_le_mul_left _ hb
  rw [Nat.mul_one] at hh
  exact Nat.le_trans h hh

theorem rank_weight_parity (r : Nat) (hr : r≥2) :
    (2^(r-2))%2 = (if r=2 then 1 else 0) := by
  by_cases h : r=2
  · subst r; decide
  · have hh : r-2=(r-3)+1 := by omega
    rw [hh,Nat.pow_succ]
    simp [h]

#print axioms sl2_classification
#print axioms scalar_iff_v_zero
#print axioms discriminant_identity
#print axioms nontrivial_unipotent_criterion
#print axioms ramified_cube_scalar
#print axioms ramified_square_scalar_iff
#print axioms pow_two_ge_succ
#print axioms paired_exponent_ge
#print axioms rank_weight_parity

end CubicSector102
