import TwoOddRepeated36

namespace SmallOddPrimeRepeated36

def rankTarget (r P Q : Int) : Int := min (r*P+Q-1) (P+r*Q-1)

-- A,B are top totients; the elementary prime-size inequalities
-- (r+1)A>=rP and (r+1)B>=rQ hold for underlying primes >r.
theorem common_top (r P Q A B : Int) (hr : 1≤r) (hA : 2*(r+1)≤A)
    (hB : 2*(r+1)≤B) (ha : r*P≤(r+1)*A) (hb : r*Q≤(r+1)*B)
    (hQ : 0≤Q) : rankTarget r P Q ≤ A*B := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show r+1≤B-(r+1) by omega) (show 0≤A-(r+1) by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show r+1≤A-(r+1) by omega) (show 0≤r+1 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right hr hQ
  have he : A*B-(r+1)*(A+B)=(A-(r+1))*(B-(r+1))-(r+1)*(r+1) := by grind
  have he' : (r+1)*(A+B)=(r+1)*A+(r+1)*B := by grind
  exact Int.le_trans (Int.min_le_left _ _) (by omega)

theorem separate_tops (r P Q A B u v : Int) (hr : 1≤r) (hA : 0≤A) (hB : 0≤B)
    (ha : r*P≤(r+1)*A) (hb : r*Q≤(r+1)*B) (hQ : 0≤Q)
    (hu : r+1≤u) (hv : r+1≤v) : rankTarget r P Q ≤ A*u+B*v := by
  have h1 := Int.mul_le_mul_of_nonneg_left hu hA
  have h2 := Int.mul_le_mul_of_nonneg_left hv hB
  have h3 := Int.mul_le_mul_of_nonneg_right hr hQ
  have h4 : A*(r+1)=(r+1)*A := Int.mul_comm _ _
  have h5 : B*(r+1)=(r+1)*B := Int.mul_comm _ _
  exact Int.le_trans (Int.min_le_left _ _) (by omega)

-- H=pL, phi(H)=(p-1)L. A mixed block at the last collapsed level
-- pays even for all r characters of every restored axis frequency.
theorem lift_excess (r p L t : Int) (hr : 3≤r) (hp : r+2≤p) (hL : 1≤L)
    (ht : r+1≤t) : r*(p*L-1) ≤ ((p-1)*L-1)*t := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show 1≤p-1 by omega) (show 0≤L by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left ht (show 0≤(p-1)*L-1 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right (show 1≤p-r-1 by omega) (show 0≤L by omega)
  have he : (r+1)*((p-1)*L-1)-r*(p*L-1)=(p-r-1)*L-1 := by grind
  have hc : ((p-1)*L-1)*(r+1)=(r+1)*((p-1)*L-1) := Int.mul_comm _ _
  omega

theorem lift_budget (r E H F u v extra means : Int) (hu : u≤r)
    (hH : 1≤H) (hx : r*(H-1)≤extra) :
    u*(E-1)+v*(F-1)+means≤u*(E-H)+v*(F-1)+means+extra := by
  have h := Int.mul_le_mul_of_nonneg_right hu (show 0≤H-1 by omega)
  have he : u*(E-1)=u*(E-H)+u*(H-1) := by grind
  omega

theorem mixed_both (r P Q : Int) (hr : 3≤r) (hP : 3≤P) (hQ : 3≤Q)
    (hp : P%2=1) (hq : Q%2=1) (hne : P≠Q) :
    rankTarget r P Q ≤ (r-1)*(P-1)+(r-1)*(Q-1)+1 := by
  by_cases h : P≤Q
  · have hm := Int.mul_le_mul_of_nonneg_right (show 1≤r-2 by omega) (show 0≤Q-2 by omega)
    have he : (r-1)*(P-1)+(r-1)*(Q-1)+1-(r*P+Q-1)=(r-2)*(Q-2)-P := by grind
    exact Int.le_trans (Int.min_le_left _ _) (by omega)
  · have hm := Int.mul_le_mul_of_nonneg_right (show 1≤r-2 by omega) (show 0≤P-2 by omega)
    have he : (r-1)*(P-1)+(r-1)*(Q-1)+1-(P+r*Q-1)=(r-2)*(P-2)-Q := by grind
    exact Int.le_trans (Int.min_le_right _ _) (by omega)

theorem extra_axis (r phi : Int) (hr : 3≤r) (hp : 2≤phi) : r-1≤(r-2)*phi := by
  have h := Int.mul_le_mul_of_nonneg_left hp (show 0≤r-2 by omega)
  omega

theorem full_one (r P Q extra means : Int) (hm : r≤extra+means) :
    rankTarget r P Q≤r*(P-1)+(Q-1)+extra+means := by
  have he : r*(P-1)=r*P-r := by grind
  exact Int.le_trans (Int.min_le_left _ _) (by omega)

theorem one_full (r P Q extra means : Int) (hm : r≤extra+means) :
    rankTarget r P Q≤(P-1)+r*(Q-1)+extra+means := by
  have he : r*(Q-1)=r*Q-r := by grind
  exact Int.le_trans (Int.min_le_right _ _) (by omega)

-- A reversal-invariant nonzero conductor coefficient in a pure-only
-- axis fixes the cross-affine multiplier. Its opposite axis then must
-- have both the pure and the mixed simple-prime sector at every conductor.
theorem pure_forces_multiplier (a0 a1 a2 k : Rat) (h0 : a0≠0)
    (h1 : a1=a0) (h2 : a2=a0) (hk : a2=k*a1) : k=1 := by grind

theorem opposite_both (a0 a1 a2 : Rat) (pure mixed : Bool) (h0 : a0≠0)
    (hrel : a2 = -a1) (hpure : mixed=false → a1=a0 ∧ a2=a0)
    (hmixed : pure=false → a0+a1+a2=0) : pure=true ∧ mixed=true := by
  have hp : pure=true := by
    by_cases h : pure=true
    · exact h
    · have hf : pure=false := by grind
      have hs := hmixed hf
      grind
  have hm : mixed=true := by
    by_cases h : mixed=true
    · exact h
    · have hf : mixed=false := by grind
      obtain ⟨h1,h2⟩ := hpure hf
      grind
  exact ⟨hp,hm⟩

-- The inverse pairs partition all nonzero slices of an odd prime.
-- This is the exact finite addition step, without a three-slice assumption.
theorem pair_sum_zero (pairs : List (Rat × Rat))
    (h : ∀ p ∈ pairs, p.1+p.2=0) : (pairs.map fun p => p.1+p.2).sum=0 := by
  induction pairs with
  | nil => rfl
  | cons p ps ih =>
    have hp := h p (List.mem_cons_self)
    have hs := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    simp only [List.map_cons, List.sum_cons, hp, hs, Rat.zero_add]

theorem opposite_both_general (a0 : Rat) (pairs : List (Rat × Rat)) (pure mixed : Bool)
    (h0 : a0≠0) (hne : pairs≠[])
    (hrel : ∀ p ∈ pairs, p.1+p.2=0)
    (hpure : mixed=false → ∀ p ∈ pairs, p.1=a0 ∧ p.2=a0)
    (hmixed : pure=false → a0+(pairs.map fun p => p.1+p.2).sum=0) :
    pure=true ∧ mixed=true := by
  have hp : pure=true := by
    by_cases h : pure=true
    · exact h
    · have hf : pure=false := by grind
      have hs := hmixed hf
      rw [pair_sum_zero pairs hrel] at hs
      grind
  have hm : mixed=true := by
    by_cases h : mixed=true
    · exact h
    · have hf : mixed=false := by grind
      cases pairs with
      | nil => contradiction
      | cons p ps =>
        obtain ⟨h1,h2⟩ := hpure hf p List.mem_cons_self
        have hs := hrel p List.mem_cons_self
        grind
  exact ⟨hp,hm⟩

-- A product vanishing at two distinct values forces their sum to
-- equal minus the sum of the two offsets.
theorem two_roots (u v c d : Rat) (hne : u≠v)
    (h1 : (u+c)*(u+d)=0) (h2 : (v+c)*(v+d)=0) : c+d= -(u+v) := by
  rcases Rat.mul_eq_zero.mp h1 with h | h <;>
    rcases Rat.mul_eq_zero.mp h2 with h' | h' <;> grind

-- When the common pure axis is a skew selector, the origin and a
-- nontrivial inverse pair force both offsets to the same constant.
theorem skew_roots (m c d : Rat) (h0 : (m+c)*(m+d)=0)
    (h1 : (m+c)*(m-1+d)=0) (h2 : (m-1+c)*(m+d)=0) :
    c= -m ∧ d= -m := by
  rcases Rat.mul_eq_zero.mp h0 with h | h
  · rcases Rat.mul_eq_zero.mp h2 with h' | h' <;> grind
  · rcases Rat.mul_eq_zero.mp h1 with h' | h' <;> grind

-- Opposite-slice sums determine the total mean for any odd prime r.
-- Here k=(r-1)/2, alpha=1/P and mu=(Q-1)/(2Q).
theorem delta_means_general (k alpha mu total : Rat) (hk : 1 ≤ k)
    (ha5 : alpha≤1/3) (hm : 0<mu) (hm' : mu<1/2)
    (ht : total=k*(2*alpha-1)) :
    alpha-mu+total≠0 ∧ 2*(alpha-mu)≠2*alpha-1 := by
  have h := Rat.mul_nonneg (show 0≤k-1 by grind) (show 0≤1-2*alpha by grind)
  have h' : (k-1)*(2*alpha-1)= -((k-1)*(1-2*alpha)) := by grind
  have he : k*(2*alpha-1)=(k-1)*(2*alpha-1)+(2*alpha-1) := by grind
  constructor <;> intro hh <;> grind

theorem skew_means_general (r alpha mu : Rat) (hr : 3≤r) (ha : 0<alpha)
    (ha5 : alpha≤1/3) (hm : 1/3≤mu) : alpha-r*mu≠0 ∧ alpha-mu≠ -mu := by
  have h := Rat.mul_le_mul_of_nonneg_right hr (show 0≤mu by grind)
  constructor <;> intro hh <;> grind

#print axioms common_top
#print axioms separate_tops
#print axioms lift_excess
#print axioms lift_budget
#print axioms mixed_both
#print axioms extra_axis
#print axioms full_one
#print axioms one_full
#print axioms pure_forces_multiplier
#print axioms opposite_both
#print axioms pair_sum_zero
#print axioms opposite_both_general
#print axioms two_roots
#print axioms skew_roots
#print axioms delta_means_general
#print axioms skew_means_general
end SmallOddPrimeRepeated36
