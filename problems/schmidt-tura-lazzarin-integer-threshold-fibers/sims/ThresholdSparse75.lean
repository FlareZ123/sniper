import Std

namespace ThresholdSparse75

/-- Cross-multiplied reciprocal Perron step. `p` and `p'` are integral
    reciprocal states, and `a` is the preceding zero block. -/
def Step (K p a p' : Nat) : Prop :=
  0 < p ∧ p < p' ∧ a*p < K ∧ K*p + a*p*(p'-1) = K*(p'-1)

/-- Entire legal finite block path, including the exact terminal equation.
    All reciprocal states in this restricted certificate are positive integers. -/
inductive Valid (K k : Nat) : Nat → List Nat → Prop
  | terminal {p a : Nat} : 0 < p → p ≤ k → 0 < a → K = p*(k+a) → Valid K k p [a]
  | extend {p a p' : Nat} {xs : List Nat} :
      p ≤ k → Step K p a p' → Valid K k p' xs → Valid K k p (a::xs)

def edgeWeight (i : Nat) : List Nat → Nat
  | [] => 0
  | a::xs => i*a + edgeWeight (i+1) xs

/-- Zero blocks just advance the reciprocal state by one. -/
theorem zeroStep (K p : Nat) (hK : 0 < K) (hp : 0 < p) : Step K p 0 (p+1) := by
  simp [Step, hK, hp]

/-- Divisor endpoints: write K=p*(v+a)=q*v. -/
theorem jumpStep (K p q v a : Nat) (hp : 0 < p) (hv : 0 < v) (hpq : p < q)
    (h1 : K = p*(v+a)) (h2 : K = q*v) : Step K p a (q+1) := by
  have hpos : 0 < p*v := Nat.mul_pos hp hv
  constructor
  · exact hp
  constructor
  · omega
  constructor
  · rw [h1, Nat.mul_add]
    rw [Nat.mul_comm a p]
    omega
  · simp only [Nat.add_sub_cancel]
    calc
      K*p + a*p*q = (q*v)*p + a*p*q := by rw [h2]
      _ = p*(v+a)*q := by grind
      _ = K*q := by rw [← h1]

/-- Every legal step really satisfies the rational Perron recursion. -/
theorem stepRat (K p a p' : Nat) (h : Step K p a p') :
    (p' : Rat) = 1 + (K : Rat)*(p : Rat)/((K : Rat)-(a : Rat)*(p : Rat)) := by
  rcases h with ⟨hp,hpp,ha,he⟩
  have hd : (K : Rat)-(a : Rat)*(p : Rat) ≠ 0 := by
    have hs : ((a*p : Nat) : Rat) < (K : Rat) := by exact_mod_cast ha
    grind
  have hpp1 : 1 ≤ p' := by omega
  have hsub : ((p'-1 : Nat) : Rat) = (p' : Rat)-1 := by
    have h : ((p'-1 : Nat) : Rat) + 1 = (p' : Rat) := by
      exact_mod_cast (Nat.sub_add_cancel hpp1)
    grind
  have he' : (K : Rat)*(p : Rat)+(a : Rat)*(p : Rat)*((p' : Rat)-1) = (K : Rat)*((p' : Rat)-1) := by
    have hq : ((K*p+a*p*(p'-1) : Nat) : Rat) = ((K*(p'-1) : Nat) : Rat) := by rw [he]
    simpa [hsub] using hq
  grind [Rat.div_def, Rat.mul_inv_cancel]

theorem zeroPrefix (K k p n : Nat) (xs : List Nat) (hK : 0 < K)
    (hp : 0 < p) (hpk : p+n ≤ k) (hx : Valid K k (p+n) xs) :
    Valid K k p (List.replicate n 0 ++ xs) := by
  induction n generalizing p with
  | zero => simpa using hx
  | succ n ih =>
    have he : p+1+n = p+(n+1) := by omega
    have hxn : Valid K k (p+1+n) xs := by simpa [he] using hx
    have hh := ih (p+1) (by omega) (by omega) hxn
    simp only [List.replicate_succ, List.cons_append]
    exact Valid.extend (by omega) (zeroStep K p hK hp) hh

/-- A jump followed by the necessary zeros reaches the next divisor `s`. -/
theorem jumpPrefix (K k p q s v a : Nat) (xs : List Nat)
    (hp : 0 < p) (hv : 0 < v) (hpq : p < q) (hqs : q < s) (hsk : s ≤ k)
    (h1 : K = p*(v+a)) (h2 : K = q*v) (hx : Valid K k s xs) :
    Valid K k p (a::(List.replicate (s-q-1) 0 ++ xs)) := by
  have hK : 0 < K := by rw [h1]; exact Nat.mul_pos hp (by omega)
  have he : q+1+(s-q-1) = s := by omega
  have h := zeroPrefix K k (q+1) (s-q-1) xs hK (by omega) (by omega) (by simpa [he] using hx)
  exact Valid.extend (by omega) (jumpStep K p q v a hp hv hpq h1 h2) h

/-- Count shift after an initial run of zero blocks. -/
theorem zeroWeight (i n : Nat) (xs : List Nat) :
    edgeWeight i (List.replicate n 0 ++ xs) = edgeWeight (i+n) xs := by
  induction n generalizing i with
  | zero => simp
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, edgeWeight, Nat.mul_zero, Nat.zero_add]
    rw [ih]
    congr 1
    omega

theorem jumpWeight (i q s a : Nat) (xs : List Nat) (hqs : q < s) :
    edgeWeight i (a::(List.replicate (s-q-1) 0 ++ xs)) = i*a+edgeWeight (i+s-q) xs := by
  simp only [edgeWeight, zeroWeight]
  congr 2
  omega

/-- Midpoint choice preserves the crucial index/state inequality. -/
theorem indexInvariant (i p q s : Nat) (hi : p ≤ 2*i) (hmid : 2*q ≤ p+s) (hqs : q ≤ s) :
    s ≤ 2*(i+s-q) := by omega

/-- Exact edge lower bound from a single divisor jump, without real division. -/
theorem jumpContribution (K i p q v a : Nat) (hi : p ≤ 2*i) (hpq : p ≤ q)
    (h1 : K = p*(v+a)) (h2 : K = q*v) :
    K*(q-p) ≤ 2*q*(i*a) := by
  have h : p+ (q-p) = q := by omega
  have he : K*p+ p*q*a = K*q := by
    calc
      K*p + p*q*a = (q*v)*p + p*q*a := by rw [h2]
      _ = p*(v+a)*q := by grind
      _ = K*q := by rw [← h1]
  have he' : K*p + K*(q-p) = K*q := by rw [← Nat.mul_add, h]
  have hh : K*(q-p) = p*q*a := by omega
  rw [hh]
  calc
    p*q*a ≤ (2*i)*q*a := Nat.mul_le_mul_right a (Nat.mul_le_mul_right q hi)
    _ = 2*q*(i*a) := by grind

/-- Actual natural block count supplied by divisor endpoints. -/
theorem divisorWitness (K p q : Nat) (hK : 0 < K) (hp : 0 < p) (hq : p < q)
    (hdp : p ∣ K) (hdq : q ∣ K) :
    ∃ v a : Nat, 0 < v ∧ K = p*(v+a) ∧ K = q*v := by
  obtain ⟨u, hu⟩ := hdp
  obtain ⟨v, hv⟩ := hdq
  have hvp : 0 < v := by
    by_cases h : 0 < v
    · exact h
    · have : v = 0 := by omega
      simp [this] at hv
      omega
  have huv : v ≤ u := by
    by_cases h : v ≤ u
    · exact h
    · have hlt : u < v := by omega
      have hpu : p*u < p*v := Nat.mul_lt_mul_of_pos_left hlt hp
      have hpqv : p*v ≤ q*v := Nat.mul_le_mul_right v (by omega)
      omega
  refine ⟨v,u-v,hvp,?_,hv⟩
  rw [Nat.add_sub_of_le huv, ← hu]

/-- A sparse plan chooses divisor endpoints and midpoint-bounded jumps. -/
inductive Plan (K k : Nat) : Nat → List (Nat × Nat) → Prop
  | done {p : Nat} : 0 < p → p ≤ k → p ∣ K → Plan K k p []
  | jump {p q s : Nat} {rest : List (Nat × Nat)} :
      0 < p → p < q → q < s → s ≤ k → p ∣ K → q ∣ K →
      2*q ≤ p+s → Plan K k s rest → Plan K k p ((q,s)::rest)

def gain (p : Nat) : List (Nat × Nat) → Rat
  | [] => 0
  | (q,s)::rest => ((q-p : Nat) : Rat)/(2*(q : Rat)) + gain s rest

/-- The terminal block exists at every positive divisor state p <= k. -/
theorem terminalWitness (k p : Nat) (hp : 0 < p) (hpk : p ≤ k)
    (hd : p ∣ k*(k+1)) : ∃ a : Nat, 0 < a ∧ k*(k+1)=p*(k+a) := by
  obtain ⟨u,hu⟩ := hd
  have hk : 0 < k := by omega
  have hku : k < u := by
    by_cases h : k < u
    · exact h
    · have h1 : p*u ≤ k*u := Nat.mul_le_mul_right u hpk
      have h2 : k*u ≤ k*k := Nat.mul_le_mul_left k (by omega)
      rw [Nat.mul_add, Nat.mul_one] at hu
      omega
  refine ⟨u-k,by omega,?_⟩
  rw [Nat.add_sub_of_le (by omega), ← hu]

/-- The entire construction, including the weighted-edge lower bound. -/
theorem planRealizes (k p i : Nat) (steps : List (Nat × Nat))
    (h : Plan (k*(k+1)) k p steps) (hi : p ≤ 2*i) :
    ∃ xs : List Nat, Valid (k*(k+1)) k p xs ∧
      (k*(k+1) : Nat) * gain p steps ≤ (edgeWeight i xs : Rat) := by
  induction h generalizing i with
  | @done p hp hpk hd =>
    obtain ⟨a,ha,he⟩ := terminalWitness k p hp hpk hd
    refine ⟨[a],Valid.terminal hp hpk ha he,?_⟩
    simp [gain,edgeWeight]
    exact Rat.mul_nonneg Rat.natCast_nonneg Rat.natCast_nonneg
  | @jump p q s rest hp hpq hqs hsk hdp hdq hmid hrest ih =>
    let K := k*(k+1)
    have hK : 0 < K := Nat.mul_pos (by omega) (by omega)
    obtain ⟨v,a,hv,h1,h2⟩ := divisorWitness K p q hK hp hpq hdp hdq
    obtain ⟨xs,hvxs,hgain⟩ := ih (i+s-q) (indexInvariant i p q s hi hmid (by omega))
    refine ⟨a::(List.replicate (s-q-1) 0 ++ xs),jumpPrefix K k p q s v a xs hp hv hpq hqs hsk h1 h2 hvxs,?_⟩
    rw [jumpWeight i q s a xs hqs]
    have hj := jumpContribution K i p q v a hi (by omega) h1 h2
    have hjr : (K : Rat)*((q-p : Nat) : Rat) ≤ 2*(q : Rat)*((i : Rat)*(a : Rat)) := by
      exact_mod_cast hj
    have hpos : (0 : Rat) < 2*(q : Rat) := by
      have hq : (0 : Rat) < (q : Rat) := by exact_mod_cast (show 0 < q by omega)
      exact Rat.mul_pos (by decide) hq
    have hinv : (0 : Rat) < (2*(q : Rat))⁻¹ := Rat.inv_pos.mpr hpos
    have hj' := Rat.mul_le_mul_of_nonneg_right hjr (Rat.le_of_lt hinv)
    have hn : (2*(q : Rat)) ≠ 0 := by grind
    have hbound : (K : Rat)*(((q-p : Nat) : Rat)/(2*(q : Rat))) ≤ (i : Rat)*(a : Rat) := by
      rw [Rat.div_def]
      have hleft : (K : Rat)*(((q-p : Nat) : Rat)*(2*(q : Rat))⁻¹) = ((K : Rat)*((q-p : Nat) : Rat))*(2*(q : Rat))⁻¹ := by grind
      rw [hleft]
      have hright : (2*(q : Rat)*((i : Rat)*(a : Rat)))*(2*(q : Rat))⁻¹ = (i : Rat)*(a : Rat) := by
        have hc := Rat.mul_inv_cancel (2*(q : Rat)) hn
        grind
      rw [hright] at hj'
      exact hj'
    change (K : Rat)*((((q-p : Nat) : Rat)/(2*(q : Rat)))+gain s rest) ≤ ((i*a+edgeWeight (i+s-q) xs : Nat) : Rat)
    simp only [Rat.natCast_add, Rat.natCast_mul]
    rw [Rat.mul_add]
    grind only

/-- Initial zero blocks from p_1=1 complete a graph certificate. -/
theorem fullPlanRealizes (k p : Nat) (steps : List (Nat × Nat)) (hp : 0 < p) (hpk : p ≤ k)
    (h : Plan (k*(k+1)) k p steps) :
    ∃ xs : List Nat, Valid (k*(k+1)) k 1 xs ∧
      (k*(k+1) : Nat) * gain p steps ≤ (edgeWeight 1 xs : Rat) := by
  obtain ⟨ys,hy,hg⟩ := planRealizes k p p steps h (by omega)
  have he : 1+(p-1) = p := by omega
  have hk : 0 < k*(k+1) := Nat.mul_pos (by omega) (by omega)
  refine ⟨List.replicate (p-1) 0 ++ ys,zeroPrefix (k*(k+1)) k 1 (p-1) ys hk (by decide) (by omega) (by simpa [he] using hy),?_⟩
  rw [zeroWeight,he]
  exact hg

#print axioms terminalWitness
#print axioms planRealizes
#print axioms fullPlanRealizes
#print axioms zeroStep
#print axioms jumpStep
#print axioms stepRat
#print axioms zeroPrefix
#print axioms jumpPrefix
#print axioms zeroWeight
#print axioms jumpWeight
#print axioms indexInvariant
#print axioms jumpContribution
#print axioms divisorWitness

end ThresholdSparse75
