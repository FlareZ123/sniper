import Std

/-! Agent92: scalar bounds for the no-padding four-stability construction.
The graded module/Koszul bridges are analytic. U=(x^2,z^2), p=x^(2e)y^(2b).
We audit the exact colon membership and monotone chain on literal exponents,
regularity dominance for all powers, and the doubled-exponent v bound. -/
namespace WeightedStability92

def UPow (h X Z : Nat) : Prop := ∃ i j : Nat, i+j=h ∧ 2*i≤X ∧ 2*j≤Z

theorem upow_iff (h X Z : Nat) : UPow h X Z ↔ h≤X/2+Z/2 := by
  constructor
  · rintro ⟨i,j,hij,hi,hj⟩
    have hx : i≤X/2 := (Nat.le_div_iff_mul_le (by omega)).2 (by omega)
    have hz : j≤Z/2 := (Nat.le_div_iff_mul_le (by omega)).2 (by omega)
    omega
  · intro hmem
    refine ⟨min h (X/2), h-min h (X/2), by omega, ?_, ?_⟩
    · have h := (Nat.le_div_iff_mul_le (by omega : 0<2)).1 (show min h (X/2)≤X/2 by omega)
      omega
    · have h := (Nat.le_div_iff_mul_le (by omega : 0<2)).1 (show h-min h (X/2)≤Z/2 by omega)
      omega

theorem colon_upow (h t c X Z : Nat) (hc : 1≤c) :
    UPow (h+t) X (Z+2*(c*t)) ↔ UPow (h-(c-1)*t) X Z := by
  rw [upow_iff,upow_iff]
  have he : (Z+2*(c*t))/2=Z/2+c*t := by omega
  have hc' : c*t=(c-1)*t+t := by
    calc c*t = ((c-1)+1)*t := by congr 1; omega
      _ = _ := by simp [Nat.add_mul]
  rw [he]
  omega

def Shifted (e b h t X Y Z : Nat) : Prop :=
  2*e*(h+t)≤X ∧ 2*b*(h+t)≤Y ∧
  UPow (h-e*t) (X-2*e*(h+t)) Z

-- The t+1 term of the colon sum is contained in the t term.
theorem colon_nested (e b h t X Y Z : Nat) :
    Shifted e b h (t+1) X Y Z → Shifted e b h t X Y Z := by
  rintro ⟨hx,hy,hmem⟩
  have hex : 2*e*(h+(t+1))=2*e*(h+t)+2*e := by rw [← Nat.add_assoc,Nat.mul_add]; simp
  have hey : 2*b*(h+(t+1))=2*b*(h+t)+2*b := by rw [← Nat.add_assoc,Nat.mul_add]; simp
  have het : e*(t+1)=e*t+e := by simp [Nat.mul_add]
  rw [hex] at hx
  rw [hey] at hy
  rw [hex,het,upow_iff] at hmem
  refine ⟨by omega,by omega,?_⟩
  rw [upow_iff]
  have hf : (X-2*e*(h+t))/2 = (X-(2*e*(h+t)+2*e))/2+e := by omega
  rw [hf]
  omega

theorem colon_chain (e b h t X Y Z : Nat) (ht : 1≤t) :
    Shifted e b h t X Y Z → Shifted e b h 1 X Y Z := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases hz : t=0
    · subst t; simp
    · exact fun hm => ih (by omega) (colon_nested e b h t X Y Z hm)

-- A's deficit t>=2 has a bounded Taylor lcm degree; high u weight
-- forces the t=1 top slice to dominate strictly.
theorem ass_padding_dominance (D t M : Nat) (ht : 2≤t)
    (hM : 3*D*(D+1)<2*M) :
    3*D*(t+D-1)<2*M*(t-1) := by
  have htd : t+D-1≤(D+1)*(t-1) := by
    have h := Nat.mul_le_mul_left D (show 1≤t-1 by omega)
    rw [Nat.add_mul]
    simp
    omega
  have h1 := Nat.mul_le_mul_left (3*D) htd
  have h2 := Nat.mul_lt_mul_of_pos_right hM (show 0<t-1 by omega)
  exact Nat.lt_of_le_of_lt (by simpa [Nat.mul_assoc] using h1) h2

-- B's u-highest layer dominates all other layers when q+deg(m)>=P+4.
theorem depth_layer_dominance (Q P k j : Nat) (hQ : P+4≤Q)
    (hP : 2≤P) (hj : j<k) :
    Q*j+(P+2)*(k-j)+P < Q*k+P-1 := by
  have h1 := Nat.mul_le_mul_right (k-j) (show P+2+2≤Q by omega)
  rw [Nat.add_mul] at h1
  have he : Q*k=Q*j+Q*(k-j) := by
    calc Q*k = Q*(j+(k-j)) := by congr 1; omega
      _ = _ := Nat.mul_add ..
  omega

theorem depth_bottom_dominance (Q P k : Nat) (hQ : P+4≤Q)
    (hP : 2≤P) (hk : 1≤k) : (P+2)*k+1 < Q*k+P-1 := by
  have h := Nat.mul_le_mul_right k (show P+2+2≤Q by omega)
  rw [Nat.add_mul] at h
  omega

theorem chosen_depth_weight (c : Nat) (hc : 1≤c) :
    let P := 2*((c-1)+max 1 (c-1))
    2≤P ∧ P+4≤6*c := by
  dsimp
  omega

-- At least two odd coordinate remainders for a prime of height >=2
-- offset the one missing generator degree in the undoubled witness.
theorem even_v_offset (a d h r : Nat) (h1 : a≤d+1)
    (hh : 2≤h) (hr : h≤r) : 2*a≤2*d+r := by omega

#print axioms upow_iff
#print axioms colon_upow
#print axioms colon_nested
#print axioms colon_chain
#print axioms ass_padding_dominance
#print axioms depth_layer_dominance
#print axioms depth_bottom_dominance
#print axioms chosen_depth_weight
#print axioms even_v_offset
end WeightedStability92
