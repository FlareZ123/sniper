import Std
namespace StepNoise10

-- On the vector space of finite profiles, P is coarse averaging.
-- We formulate the algebra for an arbitrary index type and any linear
-- idempotent P, so that each coordinate of a finite tensor is included.
def noise {I : Type} (P : (I → Rat) → I → Rat) (s : Rat) (v : I → Rat) : I → Rat :=
  fun i => s * v i + (1-s) * P v i

theorem noise_one {I : Type} (P : (I → Rat) → I → Rat) (v : I → Rat) :
    noise P 1 v = v := by
  funext i
  change _ = _
  simp [noise] <;> grind

theorem noise_zero {I : Type} (P : (I → Rat) → I → Rat) (v : I → Rat) :
    noise P 0 v = P v := by
  funext i
  change _ = _
  simp [noise] <;> grind

theorem projection_of_noise {I : Type} (P : (I → Rat) → I → Rat)
    (lin : ∀ (a b : Rat) (u v : I → Rat) (i : I),
      P (fun j => a*u j+b*v j) i = a*P u i+b*P v i)
    (idem : ∀ v i, P (P v) i=P v i) (s : Rat) (v : I → Rat) :
    P (noise P s v) = P v := by
  funext i
  change P (fun j => s*v j+(1-s)*P v j) i = P v i
  rw [lin, idem]
  grind

theorem noise_semigroup {I : Type} (P : (I → Rat) → I → Rat)
    (lin : ∀ (a b : Rat) (u v : I → Rat) (i : I),
      P (fun j => a*u j+b*v j) i = a*P u i+b*P v i)
    (idem : ∀ v i, P (P v) i=P v i) (s t : Rat) (v : I → Rat) :
    noise P s (noise P t v) = noise P (s*t) v := by
  funext i
  have h := congrFun (projection_of_noise P lin idem t v) i
  change s*(t*v i+(1-t)*P v i)+(1-s)*P (noise P t v) i =
    (s*t)*v i+(1-s*t)*P v i
  rw [h]
  grind

theorem noise_fixes_projection {I : Type} (P : (I → Rat) → I → Rat)
    (idem : ∀ v i, P (P v) i=P v i) (s : Rat) (v : I → Rat) :
    noise P s (P v) = P v := by
  funext i
  change s*P v i+(1-s)*P (P v) i=P v i
  rw [idem]
  grind

theorem noise_injective {I : Type} (P : (I → Rat) → I → Rat)
    (lin : ∀ (a b : Rat) (u v : I → Rat) (i : I),
      P (fun j => a*u j+b*v j) i = a*P u i+b*P v i)
    (idem : ∀ v i, P (P v) i=P v i) (s t : Rat) (hst : t*s=1)
    (u v : I → Rat) (heq : noise P s u = noise P s v) : u=v := by
  have h := congrArg (noise P t) heq
  rw [noise_semigroup P lin idem, noise_semigroup P lin idem, hst,
      noise_one, noise_one] at h
  exact h

-- Bayes relation for redistributing old cells inside a coarse class.
theorem reversible_cell_mass (mi mj p s d : Rat) :
    mi*(s*d+(1-s)*mj/p) - mj*(s*d+(1-s)*mi/p)=s*d*(mi-mj) := by grind

-- The two-value interval move is uniformly small when s is small.
theorem noise_scalar_difference (s u w : Rat) :
    s*w+(1-s)*u-u=s*(w-u) := by grind

#print axioms noise_one
#print axioms noise_zero
#print axioms projection_of_noise
#print axioms noise_semigroup
#print axioms noise_fixes_projection
#print axioms noise_injective
#print axioms reversible_cell_mass
#print axioms noise_scalar_difference
end StepNoise10
