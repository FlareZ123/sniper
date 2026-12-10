import TorusGapGeometry46

namespace TightTorus46

/-- At maximum deficit K=a(b-1)+1, complement b-1 complete windows. -/
theorem maximal_gap_lower (g : Nat → Nat) (a b K L n s i : Nat)
    (_ha : 1 ≤ a) (hb : 1 ≤ b) (hK : K = a*(b-1)+1)
    (hs : n+s=b*L) (total : ∀ i, span g i K=n)
    (cap : ∀ i, span g i a≤L) : L ≤ g i+s := by
  have h := total i
  have h1 := span_add g i 1 (a*(b-1))
  rw [show 1+a*(b-1)=K by omega] at h1
  have h2 := span_blocks g (i+1) a (b-1) L cap
  have eb : b*L=(b-1)*L+L := by
    calc b*L = ((b-1)+1)*L := congrArg (fun z=>z*L) (by omega)
      _ = _ := by simp [Nat.add_mul]
  simp only [span, Nat.add_zero, Nat.zero_add] at h1
  omega

/-- Complement b-2 complete windows to see that every (a+1)-span
    exceeds L when s<L. This is the vertical isolation condition. -/
theorem maximal_isolation (g : Nat → Nat) (a b K L n s i : Nat)
    (hb : 2 ≤ b) (hK : K=a*(b-1)+1) (hs : n+s=b*L) (hsmall : s<L)
    (total : ∀ i, span g i K=n) (cap : ∀ i, span g i a≤L) :
    L < span g i (a+1) := by
  have e1 : a*(b-1)=a*(b-2)+a := by
    calc a*(b-1)=a*((b-2)+1) := congrArg (fun z=>a*z) (by omega)
      _ = _ := by simp [Nat.mul_add]
  have e2 : b*L=(b-2)*L+2*L := by
    calc b*L=((b-2)+2)*L := congrArg (fun z=>z*L) (by omega)
      _ = _ := by simp [Nat.add_mul]
  have h1 := span_add g i (a+1) (a*(b-2))
  rw [show a+1+a*(b-2)=K by omega,total] at h1
  have h2 := span_blocks g (i+(a+1)) a (b-2) L cap
  omega

/-- A lower bound on every gap also bounds every span from below. -/
theorem span_lower (g : Nat → Nat) (i k D : Nat) (h : ∀ t, t<k → D≤g (i+t)) :
    k*D≤span g i k := by
  induction k with
  | zero => simp [span]
  | succ k ih =>
    have hp := ih (fun t ht=>h t (by omega))
    have hh := h k (by omega)
    simp only [span,Nat.succ_mul]
    omega

/-- The selected residue s=P gives all short arcs of at most a-2 gaps
    vertical span strictly smaller than P. -/
theorem maximal_short (g : Nat → Nat) (a P D i k : Nat)
    (ha : 3≤a) (hk : k≤a-2) (hD : 0<D)
    (lo : ∀ i, D≤g i) (cap : ∀ i, span g i (a-1)≤P) :
    span g i k<P := by
  have h := cap i
  have h' := span_add g i k (a-1-k)
  rw [show k+(a-1-k)=a-1 by omega] at h'
  have hrest := span_lower g (i+k) (a-1-k) D (fun t _=>lo (i+k+t))
  have hprod := Nat.mul_le_mul_right D (show 1≤a-1-k by omega)
  simp only [Nat.one_mul] at hprod
  omega

/-- The flexible peak has at least D+R mass. This is independent of the
    additional exact-residue assumption. -/
theorem flexible_peak_lower (g : Nat → Nat) (a P D R i : Nat)
    (ha : 2≤a) (hi : a≤i) (hR : R+(a-1)*D=P)
    (cap : ∀ i, span g i a≤P+D) (flex : Flexible g a P i) :
    D+R≤g i := by
  have h := flex i (Nat.le_refl _) (by omega)
  have h1 := span_add g i 1 (a-2)
  rw [show 1+(a-2)=a-1 by omega] at h1
  simp only [span, Nat.add_zero, Nat.zero_add] at h1
  have h2 := span_bound g (i+1) (a-2) D (by
    intro t ht
    rw [Nat.add_assoc]
    exact flexible_next_small g a P D i (1+t) ha hi (by omega) (by omega) cap flex)
  have e := plateau_flexible a P D R ha hR
  omega

/-- A flexible peak cannot be followed by another within a-1 indices. -/
theorem flexible_spacing (g : Nat → Nat) (a P D R i t : Nat)
    (ha : 2≤a) (hi : a≤i) (ht : 1≤t) (ht' : t≤a-1)
    (hR : R+(a-1)*D=P) (hpos : 0<R)
    (cap : ∀ i, span g i a≤P+D) (f1 : Flexible g a P i) :
    ¬Flexible g a P (i+t) := by
  intro f2
  have h1 := flexible_next_small g a P D i t ha hi ht ht' cap f1
  have h2 := flexible_peak_lower g a P D R (i+t) ha (by omega) hR cap f2
  omega

/-- Adjacent a-window deficits in [0,D] bound the rate of mass transfer
    along one residue class modulo a. -/
theorem rise_one_period (g : Nat → Nat) (a P D i : Nat)
    (_ha : 1≤a) (lo : ∀ i, P≤span g i a)
    (hi : ∀ i, span g i a≤P+D) : g (i+a)≤g i+D := by
  have h1 := span_add g i a 1
  have h2 := span_add g i 1 a
  rw [Nat.add_comm a 1] at h1
  simp only [span, Nat.add_zero, Nat.zero_add] at h1 h2
  have hl := lo i
  have hu := hi (i+1)
  omega

theorem rise_periods (g : Nat → Nat) (a P D i q : Nat)
    (ha : 1≤a) (lo : ∀ i, P≤span g i a)
    (hi : ∀ i, span g i a≤P+D) : g (i+q*a)≤g i+q*D := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.succ_mul,←Nat.add_assoc,Nat.succ_mul]
    have hh := rise_one_period g a P D (i+q*a) ha lo hi
    omega

/-- Crossing between residue classes of flexible peaks costs at least R
    in successive a-step mass transfer, so qD≥R. -/
theorem flex_nonmultiple_spacing (g : Nat → Nat) (a P D R i q r : Nat)
    (ha : 2≤a) (hi : a≤i) (hr : 1≤r) (hr' : r<a)
    (hR : R+(a-1)*D=P)
    (lo : ∀ i, P≤span g i a) (cap : ∀ i, span g i a≤P+D)
    (f1 : Flexible g a P i) (f2 : Flexible g a P (i+r+q*a)) : R≤q*D := by
  have h1 := flexible_next_small g a P D i r ha hi hr (by omega) cap f1
  have h2 := flexible_peak_lower g a P D R (i+r+q*a) ha (by omega) hR cap f2
  have h3 := rise_periods g a P D (i+r) q (by omega) lo cap
  omega

/-- Total cycle length and a single nonmultiple long separation force
    the sharp flexible-peak capacity t+C≤b. -/
theorem peak_count_bound (a b t C K : Nat)
    (ha : 0<a) (hb : 1≤b) (ht : 1≤t)
    (hK : K=a*(b-1)+1) (h : a*(t-1)+a*C+1≤K) : t+C≤b := by
  have e : a*(t-1)+a*C=a*((t-1)+C) := (Nat.mul_add ..).symm
  rw [e,hK] at h
  have hp : a*((t-1)+C)≤a*(b-1) := by omega
  have hh : (t-1)+C≤b-1 := Nat.le_of_mul_le_mul_left hp ha
  omega

/-- If a signed horizontal correction near the first grid spacing is
    negative, the actual torus radius-P-1 test is violated. -/
theorem shift_at_first_nonneg (m P : Nat) (u : Int)
    (hl : -(P:Int)<u) (h : ¬Close m (P-1) 0 ((P:Int)+u)) : 0≤u := by
  apply Classical.byContradiction
  intro hn
  apply h
  refine ⟨0, ?_, ?_⟩ <;> simp <;> omega

/-- The analogous reverse separation forces a nonpositive correction. -/
theorem shift_at_last_nonpos (m P : Nat) (u : Int)
    (hu : u<(P:Int)) (h : ¬Close m (P-1) 0 ((m:Int)-(P:Int)+u)) : u≤0 := by
  apply Classical.byContradiction
  intro hn
  apply h
  refine ⟨-1, ?_, ?_⟩ <;> simp <;> omega

theorem shift_both_zero (m P : Nat) (u : Int)
    (hl : -(P:Int)<u) (hu : u<(P:Int))
    (h1 : ¬Close m (P-1) 0 ((P:Int)+u))
    (h2 : ¬Close m (P-1) 0 ((m:Int)-(P:Int)+u)) : u=0 := by
  have h := shift_at_first_nonneg m P u hl h1
  have h' := shift_at_last_nonpos m P u hu h2
  omega

/-- For step one in the horizontal cyclic order, the total nonnegative
    correction of K=a(b-1)+1 consecutive advances must be at least (a-1)P. -/
theorem maximal_winding (a b K P U w : Nat)
    (ha : 2≤a) (hb : 1≤b) (hp : 0<P)
    (hK : K=a*(b-1)+1) (hwind : K*P+U=w*(a*P)) : (a-1)*P≤U := by
  have e1 : K*P=(b-1)*(a*P)+P := by
    rw [hK,Nat.add_mul,Nat.one_mul,Nat.mul_comm a (b-1),Nat.mul_assoc]
  rw [e1] at hwind
  have hw : b≤w := by
    apply Classical.byContradiction
    intro hn
    have hl := Nat.mul_le_mul_right (a*P) (show w≤b-1 by omega)
    omega
  have hmul := Nat.mul_le_mul_right (a*P) hw
  have e2 : b*(a*P)=(b-1)*(a*P)+a*P := by
    calc b*(a*P)=((b-1)+1)*(a*P) := congrArg (fun z=>z*(a*P)) (by omega)
      _ = _ := by simp [Nat.add_mul]
  have e3 : a*P=(a-1)*P+P := by
    calc a*P=((a-1)+1)*P := congrArg (fun z=>z*P) (by omega)
      _ = _ := by simp [Nat.add_mul]
  omega

/-- All arithmetic of the necessary sharp threshold, given the slot-order
    geometry and flexible-support upper bound proved in the manuscript. -/
theorem maximal_threshold (a b P D C Q t U : Nat)
    (hcap : U≤t*D) (hwind : (a-1)*P≤U)
    (ht : t+C≤b) (hQ : ∀ z, (a-1)*P≤z*D → Q≤z) : C+Q≤b := by
  have hq := hQ t (by omega)
  omega

end TightTorus46

#print axioms TightTorus46.maximal_gap_lower
#print axioms TightTorus46.maximal_isolation
#print axioms TightTorus46.maximal_short
#print axioms TightTorus46.flexible_peak_lower
#print axioms TightTorus46.flexible_spacing
#print axioms TightTorus46.rise_one_period
#print axioms TightTorus46.rise_periods
#print axioms TightTorus46.flex_nonmultiple_spacing
#print axioms TightTorus46.peak_count_bound
#print axioms TightTorus46.shift_at_first_nonneg
#print axioms TightTorus46.shift_at_last_nonpos
#print axioms TightTorus46.shift_both_zero
#print axioms TightTorus46.maximal_winding
#print axioms TightTorus46.maximal_threshold
