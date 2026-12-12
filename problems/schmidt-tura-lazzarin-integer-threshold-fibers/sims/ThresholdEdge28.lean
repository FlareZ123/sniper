import Std

namespace ThresholdEdge28

theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -x := by grind
    have := Rat.mul_nonneg hn hn
    grind

-- Exact telescoping identity, with divisions cleared. For p'=1+q,
-- i*a/K = i/p - (i+1)/p' + (p'-i-1)/(p'(p'-1)).
theorem edge_local (i p q A K : Rat) (hp : 0 < p) (hq : 0 < q)
    (hk : 0 < K) (h : A*p*q=K*(q-p)) :
    i*A/K = i/p - (i+1)/(q+1) + (q-i)/(q*(q+1)) := by
  have hpn := Rat.ne_of_gt hp
  have hqn := Rat.ne_of_gt hq
  have hkn := Rat.ne_of_gt hk
  have hq1 : 0 < q+1 := by grind
  have hq1n := Rat.ne_of_gt hq1
  have hpq := Rat.mul_pos hp hq
  have hd := Rat.mul_pos (Rat.mul_pos hk hpq) hq1
  let d := K*(p*q)*(q+1)
  have he1 : (i*A/K)*K = i*A := Rat.div_mul_cancel hkn
  have he2 : (i/p)*p=i := Rat.div_mul_cancel hpn
  have he3 : ((i+1)/(q+1))*(q+1)=i+1 := Rat.div_mul_cancel hq1n
  have he4 : ((q-i)/(q*(q+1)))*(q*(q+1))=q-i :=
    Rat.div_mul_cancel (Rat.ne_of_gt (Rat.mul_pos hq hq1))
  have h1 : (i*A/K)*d = i*A*p*q*(q+1) := by dsimp [d]; grind
  have h2 : (i/p)*d=i*K*q*(q+1) := by dsimp [d]; grind
  have h3 : ((i+1)/(q+1))*d=(i+1)*K*p*q := by dsimp [d]; grind
  have h4 : ((q-i)/(q*(q+1)))*d=(q-i)*K*p := by dsimp [d]; grind
  have he : (i*A/K)*d=(i/p-(i+1)/(q+1)+(q-i)/(q*(q+1)))*d := by grind
  apply Rat.le_antisymm
  · apply Rat.le_of_mul_le_mul_right (c:=d) _ hd
    grind
  · apply Rat.le_of_mul_le_mul_right (c:=d) _ hd
    grind

-- A sharp uniform scalar bound on each telescoping summand.
theorem quarter_bound (j p : Rat) (hj : 1 < j) (hp : j <= p) :
    (p-j)/(p*(p-1)) <= 1/(4*(j-1)) := by
  have hp0 : 0 < p := by grind
  have hp1 : 0 < p-1 := by grind
  have hj1 : 0 < j-1 := by grind
  have hD := Rat.mul_pos hp0 hp1
  have hE : 0 < 4*(j-1) := by grind
  have h1 := sq_nonneg (p-2*j+1)
  have h2 := Rat.mul_nonneg (show 0 <= p-j by grind) (show 0 <= p-1 by grind)
  have h3 := Rat.mul_nonneg (show 0 <= p-1 by grind) (show 0 <= (1:Rat) by grind)
  have hcross : (p-j)*(4*(j-1)) <= p*(p-1) := by grind
  have hcancel1 : ((p-j)/(p*(p-1)))*(p*(p-1))=p-j := Rat.div_mul_cancel (Rat.ne_of_gt hD)
  have hcancel2 : (1/(4*(j-1)))*(4*(j-1))=1 := Rat.div_mul_cancel (Rat.ne_of_gt hE)
  apply Rat.le_of_mul_le_mul_right (c:=(p*(p-1))*(4*(j-1))) _ (Rat.mul_pos hD hE)
  have hL : (p-j)/(p*(p-1))*((p*(p-1))*(4*(j-1)))=(p-j)*(4*(j-1)) := by grind
  have hR : 1/(4*(j-1))*((p*(p-1))*(4*(j-1)))=p*(p-1) := by grind
  grind

-- Monotonicity comparison for p'=1+K*p/(K-a*p).
-- Form cross-multiplied denominators, both positive.
theorem step_monotone (K a b p P : Rat) (hk : 0 < K)
    (_ha : 0 <= a) (hab : a <= b) (hp : 0 <= p) (hP : p <= P)
    (hd : 0 < K-a*p) (hD : 0 < K-b*P) :
    1+K*p/(K-a*p) <= 1+K*P/(K-b*P) := by
  have h1 := Rat.mul_nonneg (Rat.le_of_lt hk) (show 0 <= P-p by grind)
  have h2 := Rat.mul_nonneg (show 0 <= b-a by grind) (Rat.mul_nonneg hp (show 0 <= P by grind))
  have h3 : 0 <= K*(P-p)+(b-a)*p*P := by grind
  have h4 := Rat.mul_nonneg (Rat.le_of_lt hk) h3
  have hcross : K*p*(K-b*P)<=K*P*(K-a*p) := by grind
  have hcan1 : (K*p/(K-a*p))*(K-a*p)=K*p := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hcan2 : (K*P/(K-b*P))*(K-b*P)=K*P := Rat.div_mul_cancel (Rat.ne_of_gt hD)
  apply Rat.add_le_add_left.mpr
  apply Rat.le_of_mul_le_mul_right (c:=(K-a*p)*(K-b*P)) _ (Rat.mul_pos hd hD)
  have hL : (K*p/(K-a*p))*((K-a*p)*(K-b*P)) = K*p*(K-b*P) := by
    rw [← Rat.mul_assoc, hcan1]
  have hR : (K*P/(K-b*P))*((K-a*p)*(K-b*P)) = K*P*(K-a*p) := by
    rw [Rat.mul_comm (K-a*p) (K-b*P), ← Rat.mul_assoc, hcan2]
  rw [hL, hR]
  exact hcross

-- Target p_i=2i-1, a_i=K/((2i-1)*2i) gives p_{i+1}=2i+1.
theorem target_step (K i a : Rat) (hk : 0 < K) (hi : 1 <= i)
    (ha : a*(2*i-1)*(2*i)=K) :
    0 < K-a*(2*i-1) /\ 1+K*(2*i-1)/(K-a*(2*i-1))=2*i+1 := by
  have h2i : 0 < 2*i := by grind
  have hpos : 0 < 2*i-1 := by grind
  have h1 : 0 < K*(2*i-1) := Rat.mul_pos hk hpos
  have hEq : (K-a*(2*i-1))*(2*i)=K*(2*i-1) := by grind
  have hd : 0 < K-a*(2*i-1) := by
    apply Rat.lt_of_mul_lt_mul_right (c:=2*i) _ (Rat.le_of_lt h2i)
    grind
  have hcan : (K*(2*i-1)/(K-a*(2*i-1)))*(K-a*(2*i-1))=K*(2*i-1) :=
    Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hE : (1+K*(2*i-1)/(K-a*(2*i-1)))*(K-a*(2*i-1))=(2*i+1)*(K-a*(2*i-1)) := by grind
  constructor
  · exact hd
  · apply Rat.le_antisymm
    · apply Rat.le_of_mul_le_mul_right (c:=K-a*(2*i-1)) _ hd
      grind
    · apply Rat.le_of_mul_le_mul_right (c:=K-a*(2*i-1)) _ hd
      grind

#print axioms edge_local
#print axioms quarter_bound
#print axioms step_monotone
#print axioms target_step
end ThresholdEdge28
