import Std

namespace RunRestrictedTail40

-- The analytic tilted-Kraft argument yields gap 2^(2d+1)/3^(2d+1).
-- The negative-binomial tail bound is 2^j/2^(S+1).
theorem power_gap (d j S : Nat) (hj : j <= d) (hS : 3*d <= S) :
    2^j * 3^(2*d+1) < 2^(S+1) * 2^(2*d+1) := by
  calc
    2^j * 3^(2*d+1) < 2^j * 4^(2*d+1) :=
      Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left (by decide) (by omega)) (Nat.pow_pos (by decide))
    _ = 2^(j + 2*(2*d+1)) := by rw [show 4 = 2^2 by decide, <- Nat.pow_mul, Nat.pow_add]
    _ <= 2^(S+1+(2*d+1)) := Nat.pow_le_pow_right (by decide) (by omega)
    _ = 2^(S+1)*2^(2*d+1) := Nat.pow_add ..

-- Let T = 3^(S+j), scale = 2^j, G the integer coefficient of
-- (1-z)^(-j)/(1-3z), and D the nonnegative deficit T-scale*G.
-- Exact cross-products check that the normalized coefficient dominates
-- the source cost as soon as the analytic tail estimate holds.
theorem cutoff_from_bounds (d j S T G D cost : Nat)
    (hj : j <= d) (hS : 3*d <= S) (hT : 0 < T)
    (hdef : 2^j*G + D = T)
    (htail : 2^(S+1)*D <= 2^j*T)
    (hcost : 3^(2*d+1)*2^j*cost <= (3^(2*d+1)-2^(2*d+1))*T) :
    cost < G := by
  let q := 3^(2*d+1)
  let p := 2^(2*d+1)
  let a := 2^(S+1)
  let b := 2^j
  change b*G+D=T at hdef
  change a*D<=b*T at htail
  change q*b*cost<=(q-p)*T at hcost
  have hgap : b*q<a*p := power_gap d j S hj hS
  have hmul := Nat.mul_le_mul_left q htail
  have hstrict := Nat.mul_lt_mul_of_pos_right hgap hT
  have hD : q*D < p*T := by
    apply Nat.lt_of_mul_lt_mul_left (a := a)
    calc
      a*(q*D) = q*(a*D) := by ac_rfl
      _ <= q*(b*T) := hmul
      _ = (b*q)*T := by ac_rfl
      _ < (a*p)*T := hstrict
      _ = a*(p*T) := by ac_rfl
  have hpq : p <= q := Nat.pow_le_pow_left (by decide) _
  have heq : q*(b*G)+q*D=q*T := by rw [<- Nat.mul_add,hdef]
  have hq : (q-p)*T=q*T-p*T := Nat.sub_mul ..
  rw [hq,Nat.mul_assoc] at hcost
  have hpt : p*T<=q*T := Nat.mul_le_mul_right T hpq
  have hless : q*(b*cost)<q*(b*G) := by
    omega
  exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_mul_lt_mul_left hless)

-- Exact coefficient recurrence, including the j=0 geometric series.
def choose : Nat -> Nat -> Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

def g (j : Nat) : Nat -> Nat
  | 0 => 1
  | s+1 => 3*g j s + if j=0 then 0 else choose (s+j) (j-1)

theorem g_step (j s : Nat) : 3*g j s <= g j (s+1) := by
  simp [g]

def Good (j s : Nat) : Prop :=
  (19683-512)*3^(s+j) < 19683*2^j*g j s

theorem good_step (j s : Nat) (h : Good j s) : Good j (s+1) := by
  unfold Good at *
  have hmul := Nat.mul_lt_mul_of_pos_left h (show 0<3 by decide)
  have hcoeff := Nat.mul_le_mul_left (19683*2^j) (g_step j s)
  have hpow : 3^(s+1+j) = 3*3^(s+j) := by
    rw [show s+1+j=(s+j)+1 by omega,Nat.pow_succ,Nat.mul_comm]
  rw [hpow]
  calc
    (19683-512)*(3*3^(s+j)) = 3*((19683-512)*3^(s+j)) := by ac_rfl
    _ < 3*(19683*2^j*g j s) := hmul
    _ = (19683*2^j)*(3*g j s) := by ac_rfl
    _ <= 19683*2^j*g j (s+1) := hcoeff

theorem good_all (j s : Nat) (h : Good j s) (n : Nat) : Good j (s+n) := by
  induction n with
  | zero => simpa using h
  | succ n ih => exact good_step j (s+n) ih

theorem good_rank4 (j S : Nat) (hj1 : 1<=j) (hj4 : j<=4) (hS : j+2<=S) : Good j S := by
  have hbase : Good j (j+2) := by
    have h : j=1 \/ j=2 \/ j=3 \/ j=4 := by omega
    rcases h with h | h | h | h <;> subst j <;> unfold Good <;> decide
  have h := good_all j (j+2) hbase (S-(j+2))
  rwa [Nat.add_sub_of_le hS] at h

theorem rank4_cost (j S cost : Nat) (hj1 : 1<=j) (hj4 : j<=4) (hS : j+2<=S)
    (hc : 19683*2^j*cost <= (19683-512)*3^(S+j)) : cost < g j S := by
  have h := good_rank4 j S hj1 hj4 hS
  unfold Good at h
  exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_le_of_lt hc h)

#print axioms power_gap
#print axioms cutoff_from_bounds
#print axioms good_rank4
#print axioms rank4_cost

end RunRestrictedTail40
