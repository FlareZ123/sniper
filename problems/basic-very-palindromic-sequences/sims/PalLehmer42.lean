import Std
set_option maxHeartbeats 0
namespace PalLehmer42

theorem unit_norm (q k e : Int) (he : e^2 = 1) :
 (2*q*k^2-e)^2 - (q*(q*k^2-e))*(2*k)^2 = 1 := by
  grind

theorem seed_norm (q k e : Int) :
 (q*k)^2 - q*(q*k^2-e) = q*e := by
  grind

theorem norm_step (D u v x t : Int) (hu : u^2-D*v^2=1) :
 (u*x+D*v*t)^2-D*(v*x+u*t)^2=x^2-D*t^2 := by
  grind

def orbit (D u v x t : Int) : Nat → Int × Int
 | 0 => (x,t)
 | n+1 =>
   let p := orbit D u v x t n
   (u*p.1+D*v*p.2, v*p.1+u*p.2)

theorem orbit_norm (D u v x t : Int) (hu : u^2-D*v^2=1) (n : Nat) :
 (orbit D u v x t n).1^2-D*(orbit D u v x t n).2^2=x^2-D*t^2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [orbit]
    exact (norm_step D u v (orbit D u v x t n).1 (orbit D u v x t n).2 hu).trans ih

theorem orbit_real_multiple (q R u v k : Int) (t : Int) (n : Nat) :
 q ∣ (orbit (q*R) u v (q*k) t n).1 := by
  induction n with
  | zero => exact ⟨k, rfl⟩
  | succ n ih =>
    obtain ⟨w, hw⟩ := ih
    refine ⟨u*w+R*v*(orbit (q*R) u v (q*k) t n).2, ?_⟩
    rw [orbit]
    change u*(orbit (q*R) u v (q*k) t n).1+q*R*v*(orbit (q*R) u v (q*k) t n).2 = _
    rw [hw]
    grind

theorem orbit_imag_multiple (D u d w x s : Int) (n : Nat) :
 d ∣ (orbit D u (d*w) x (d*s) n).2 := by
  induction n with
  | zero => exact ⟨s,rfl⟩
  | succ n ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨w*(orbit D u (d*w) x (d*s) n).1+u*z, ?_⟩
    rw [orbit]
    change d*w*(orbit D u (d*w) x (d*s) n).1+u*(orbit D u (d*w) x (d*s) n).2 = _
    rw [hz]
    grind

theorem quadratic_bridge (A B a : Int) :
 (2*A*a+B)^2-4*A*(A*a^2+B*a+A)=B^2-4*A^2 := by
  grind

theorem norm_to_value (A B a L t : Int) (hA : A ≠ 0)
 (h : (2*A*a+B)^2-(4*A*L)*t^2=B^2-4*A^2) :
 A*a^2+B*a+A=L*t^2 := by
  have hmul : (4*A)*(A*a^2+B*a+A)=(4*A)*(L*t^2) := by grind
  have hn : 4*A ≠ 0 := by omega
  exact Int.eq_of_mul_eq_mul_left hn hmul

#print axioms unit_norm
#print axioms seed_norm
#print axioms norm_step
#print axioms orbit_norm
#print axioms orbit_real_multiple
#print axioms orbit_imag_multiple
#print axioms quadratic_bridge
#print axioms norm_to_value
end PalLehmer42
