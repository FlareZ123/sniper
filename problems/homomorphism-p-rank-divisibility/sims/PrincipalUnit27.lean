import Std

namespace PrincipalUnit27

-- The integer expansion is constructive and needs no finite group library.
theorem principal_power (p u : Int) (k : Nat) :
    Exists fun w : Int => (1+p*u)^k = 1+p*w := by
  induction k with
  | zero => exact Exists.intro 0 (by simp)
  | succ k ih =>
    obtain ⟨w, hw⟩ := ih
    refine Exists.intro (w+u+p*w*u) ?_
    rw [Int.pow_succ, hw]
    grind

theorem power_step (p q0 u t : Int) (k : Nat) :
    let x := 1+p*u
    let q := p*q0
    Exists fun w : Int => (x+q*t)^k = x^k+q*(k:Int)*t+p*q*w := by
  dsimp
  induction k with
  | zero => exact Exists.intro 0 (by simp)
  | succ k ih =>
    obtain ⟨w, hw⟩ := ih
    obtain ⟨v, hv⟩ := principal_power p u k
    refine Exists.intro (v*t+(k:Int)*t*u+q0*(k:Int)*t*t+w*(1+p*u+p*q0*t)) ?_
    rw [Int.pow_succ, hw, Int.pow_succ, Int.natCast_succ]
    -- Keep x^k symbolic on the two sides except in the cross term.
    grind

-- The count has simple unit slope modulo the next p-power.
-- p is any integer at least two; primality is needed only by the group model.
theorem count_step (p : Nat) (q0 u v t : Int) :
    (2 <= p) ->
    let x := 1+(p:Int)*u
    let q := (p:Int)*q0
    let b := (p:Int)*v-1
    Exists fun w : Int =>
      1+b*(x+q*t)^(p-1) = 1+b*x^(p-1)+q*t+(p:Int)*q*w := by
  intro hp
  dsimp
  obtain ⟨w,hw⟩ := power_step (p:Int) q0 u t (p-1)
  have hk : ((p-1:Nat):Int) = (p:Int)-1 := by omega
  rw [hk] at hw
  refine Exists.intro (((p:Int)*v-1)*w+(v*((p:Int)-1)-1)*t) ?_
  rw [hw]
  grind

-- Every multiple of p is hit to every p-adic precision, constructively.
theorem residue_exists (p : Nat) (hp : 2 <= p) (v z : Int) (a : Nat) :
    Exists fun u : Int => Exists fun w : Int =>
      1+((p:Int)*v-1)*(1+(p:Int)*u)^(p-1) = (p:Int)*z+(p:Int)^(a+1)*w := by
  induction a with
  | zero =>
    refine Exists.intro 0 (Exists.intro (v-z) ?_)
    simp
    grind
  | succ a ih =>
    obtain ⟨u,w,hw⟩ := ih
    let q0 := (p:Int)^a
    obtain ⟨w',hw'⟩ := count_step p q0 u v (-w) hp
    refine Exists.intro (u+q0*(-w)) (Exists.intro w' ?_)
    have he : 1+(p:Int)*(u+q0*(-w)) = 1+(p:Int)*u+(p:Int)*q0*(-w) := by grind
    rw [he, hw', hw]
    simp only [q0, Int.pow_succ]
    grind

-- At precision a+2, choose the residue p^(a+1).
theorem exact_valuation (p : Nat) (hp : 2 <= p) (v : Int) (a : Nat) :
    Exists fun u : Int =>
      And (Dvd.dvd ((p:Int)^(a+1)) (1+((p:Int)*v-1)*(1+(p:Int)*u)^(p-1)))
      (Not (Dvd.dvd ((p:Int)^(a+2)) (1+((p:Int)*v-1)*(1+(p:Int)*u)^(p-1)))) := by
  obtain ⟨u,w,hw⟩ := residue_exists p hp v ((p:Int)^a) (a+1)
  have he : 1+((p:Int)*v-1)*(1+(p:Int)*u)^(p-1) = (p:Int)^(a+1)*(1+(p:Int)*w) := by
    rw [hw]
    simp only [Int.pow_succ]
    grind
  refine Exists.intro u (And.intro (Exists.intro (1+(p:Int)*w) he) ?_)
  intro hd
  obtain ⟨t,ht⟩ := hd
  rw [he] at ht
  have hn : (p:Int)^(a+1) ≠ 0 := Int.pow_ne_zero (by omega)
  have hcancel : 1+(p:Int)*w = (p:Int)*t := by
    have heq : (p:Int)^(a+1)*(1+(p:Int)*w-(p:Int)*t)=0 := by
      rw [show (p:Int)^(a+2) = (p:Int)^(a+1)*(p:Int) from Int.pow_succ ..] at ht
      grind
    have hz := (Int.mul_eq_zero.mp heq).resolve_left hn
    omega
  have hm : (1+(p:Int)*w)%(p:Int)=1 := by
    rw [Int.add_mul_emod_self_left]
    exact Int.emod_eq_of_lt (by omega) (by omega)
  rw [hcancel] at hm
  simp at hm

#print axioms principal_power
#print axioms power_step
#print axioms count_step
#print axioms residue_exists
#print axioms exact_valuation
end PrincipalUnit27
