import Std

namespace Circle28

theorem exactFloor (q n t f rho : Int) (hq : 1 < q) (hr0 : 0 ≤ rho)
    (hrq : rho < q) (h : q * (t - f) = (q - 1) * (n - 1) + rho) :
    t - f = ((q - 1) * n) / q := by
  have hpos : 0 < q := by omega
  have hb : (q - 1) * (n - 1) = (q - 1) * n - (q - 1) := by grind
  have hl : q * (t - f) ≤ (q - 1) * n := by omega
  have hu : (q - 1) * n < q * (t - f + 1) := by
    rw [Int.mul_add, Int.mul_one]
    omega
  have h1 : t-f ≤ ((q-1)*n)/q := Int.le_ediv_of_mul_le hpos (by simpa [Int.mul_comm] using hl)
  have h2 : ((q-1)*n)/q < t-f+1 := Int.ediv_lt_of_lt_mul hpos (by simpa [Int.mul_comm] using hu)
  omega

theorem balancingIdentity (p q a b s m D u v v' rho t f : Int)
    (hpa : p*a = q*u+1) (hpb : p*b = q*v+(q-1))
    (hpb' : p*(b+D) = q*v'+rho)
    (hbalance : a*s = b*(m-1)+(b+D))
    (ht : t = s*(u+1)) (hf : f = (m-1)*v+v') :
    q*(t-f) = (q-1)*(s+m-1)+rho := by
  have h1 : q*t = p*(a*s)+(q-1)*s := by
    rw [ht]
    have hp : q*(u+1) = p*a+(q-1) := by
      rw [Int.mul_add, Int.mul_one]
      omega
    calc
      q*(s*(u+1)) = (q*(u+1))*s := by grind
      _ = (p*a+(q-1))*s := by rw [hp]
      _ = p*(a*s)+(q-1)*s := by grind
  have h2 : q*f = p*(b*(m-1)+(b+D))-(q-1)*(m-1)-rho := by
    rw [hf]
    have hp : q*v = p*b-(q-1) := by omega
    have hp' : q*v' = p*(b+D)-rho := by omega
    calc
      q*((m-1)*v+v') = (q*v)*(m-1)+q*v' := by grind
      _ = (p*b-(q-1))*(m-1)+(p*(b+D)-rho) := by rw [hp,hp']
      _ = p*(b*(m-1)+(b+D))-(q-1)*(m-1)-rho := by grind
  rw [← hbalance] at h2
  rw [Int.mul_sub]
  have h3 : (q-1)*(s+m-1) = (q-1)*s+(q-1)*(m-1) := by grind
  omega

theorem exactArcLower (p q a b s m D u v v' rho t f : Int)
    (hq : 1 < q) (hr0 : 0 ≤ rho) (hrq : rho < q)
    (hpa : p*a = q*u+1) (hpb : p*b = q*v+(q-1))
    (hpb' : p*(b+D) = q*v'+rho)
    (hbalance : a*s = b*(m-1)+(b+D))
    (ht : t = s*(u+1)) (hf : f = (m-1)*v+v') :
    t-f = ((q-1)*(s+m))/q := by
  apply exactFloor q (s+m) t f rho hq hr0 hrq
  exact balancingIdentity p q a b s m D u v v' rho t f hpa hpb hpb' hbalance ht hf

def isum : List Int → Int
  | [] => 0
  | a::as => a + isum as

inductive Charged : List Int → List Int → Prop
  | nil : Charged [] []
  | cons {x y : Int} {xs ys : List Int} : x ≤ y+1 → Charged xs ys → Charged (x::xs) (y::ys)

theorem arcCharge (xs ys : List Int) (h : Charged xs ys) :
    isum xs ≤ isum ys + (xs.length : Int) := by
  induction h with
  | nil => simp [isum]
  | cons h ht ih => simp [isum]; omega

#print axioms exactFloor
#print axioms balancingIdentity
#print axioms exactArcLower
#print axioms arcCharge
end Circle28
