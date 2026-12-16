import Std

namespace RootTree106

def cross (a b c : Nat) : Nat := a*b+b*c+c*a

def countTripod (a b c : Nat) : Nat :=
  (a+1)*(b+1)+(b+1)*(c+1)+(c+1)*(a+1)-2

theorem pair_square (a b : Nat) : 2*a*b ≤ a*a+b*b := by
  rw [Nat.mul_assoc]
  by_cases h : a ≤ b
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
    subst b
    simp only [Nat.mul_add, Nat.add_mul]
    rw [Nat.mul_comm d a]
    omega
  · have h' : b ≤ a := by omega
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h'
    subst a
    simp only [Nat.mul_add, Nat.add_mul]
    rw [Nat.mul_comm d b]
    omega

theorem cross_le (a b c : Nat) : 3 * cross a b c ≤ (a+b+c)^2 := by
  have hab := pair_square a b
  have hbc := pair_square b c
  have hca := pair_square c a
  simp only [Nat.mul_assoc] at hab hbc hca
  simp only [cross, Nat.pow_succ, Nat.pow_zero, Nat.one_mul,
    Nat.mul_add, Nat.add_mul]
  rw [Nat.mul_comm b a, Nat.mul_comm c b, Nat.mul_comm a c]
  omega

theorem cross_div_le (a b c : Nat) : cross a b c ≤ (a+b+c)^2 / 3 := by
  have h := cross_le a b c
  omega

theorem tripod_identity (a b c : Nat) :
    countTripod a b c = 1+2*(a+b+c)+cross a b c := by
  simp only [countTripod, cross, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  omega

theorem tripod_upper (a b c : Nat) :
    countTripod a b c ≤ 1+2*(a+b+c)+(a+b+c)^2/3 := by
  rw [tripod_identity]
  exact Nat.add_le_add_left (cross_div_le a b c) _

/-- Balanced arm counts realize the integer upper bound for every x. -/
theorem balanced_cross (x : Nat) :
    ∃ a b c : Nat, a+b+c=x ∧ cross a b c=x^2/3 := by
  let q := x/3
  have h := Nat.div_add_mod x 3
  have hlt : x%3 < 3 := Nat.mod_lt x (by decide)
  have he : x%3=0 ∨ x%3=1 ∨ x%3=2 := by omega
  rcases he with he | he | he
  · have hx : x=3*q := by dsimp [q]; omega
    refine ⟨q,q,q,by omega,?_⟩
    have hp : (3*q)^2 = 9*(q*q) := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
      calc
        (3*q)*(3*q) = (3*3)*(q*q) := by ac_rfl
        _ = 9*(q*q) := rfl
    rw [hx,hp]
    symm
    apply (Nat.div_eq_iff (by decide : 0<3)).2
    simp only [cross]
    omega
  · have hx : x=3*q+1 := by dsimp [q]; omega
    refine ⟨q+1,q,q,by omega,?_⟩
    have hp : (3*q+1)^2 = 9*(q*q)+6*q+1 := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_add, Nat.add_mul, Nat.mul_one]
      rw [show (3*q)*(3*q)=9*(q*q) by calc
        _ = (3*3)*(q*q) := by ac_rfl
        _ = _ := rfl]
      omega
    rw [hx,hp]
    symm
    apply (Nat.div_eq_iff (by decide : 0<3)).2
    simp only [cross, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
    omega
  · have hx : x=3*q+2 := by dsimp [q]; omega
    refine ⟨q+1,q+1,q,by omega,?_⟩
    have hp : (3*q+2)^2 = 9*(q*q)+12*q+4 := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_add, Nat.add_mul]
      rw [show (3*q)*(3*q)=9*(q*q) by calc
        _ = (3*3)*(q*q) := by ac_rfl
        _ = _ := rfl]
      rw [show (3*q)*2=6*q by calc
        _ = (3*2)*q := by ac_rfl
        _ = _ := rfl]
      rw [show 2*(3*q)=6*q by rw [← Nat.mul_assoc]]
      omega
    rw [hx,hp]
    symm
    apply (Nat.div_eq_iff (by decide : 0<3)).2
    simp only [cross, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
    omega

theorem tripod_attain (x : Nat) :
    ∃ a b c : Nat, a+b+c=x ∧ countTripod a b c=1+2*x+x^2/3 := by
  obtain ⟨a,b,c,hs,hc⟩ := balanced_cross x
  exact ⟨a,b,c,hs,by rw [tripod_identity,hs,hc]⟩

#print axioms pair_square
#print axioms cross_le
#print axioms cross_div_le
#print axioms tripod_identity
#print axioms tripod_upper
#print axioms balanced_cross
#print axioms tripod_attain
end RootTree106
