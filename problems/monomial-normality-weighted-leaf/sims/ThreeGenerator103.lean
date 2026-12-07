import Std

/-! Three-generator integral-closedness implies normality.
The rounding core works in arbitrary coordinate types, with integer weights
and arbitrary common positive denominator, using only degree-one midpoint
and centroid conditions. -/
namespace ThreeGenerator103

abbrev Vec (ι : Type) := ι → Int

def Near (a b : Vec ι) : Prop := ∀ i, a i ≤ b i + 1
def Mid (a b c : Vec ι) : Prop := ∀ i, 2*c i ≤ a i+b i+1
def Center (a b c : Vec ι) : Prop := ∀ i, 3*a i ≤ a i+b i+c i+2

def Fits (a b u : Vec ι) : Prop := ∀ i, a i + b i ≤ u i

def Good (a b c u : Vec ι) : Prop :=
  Fits a a u ∨ Fits a b u ∨ Fits a c u ∨ Fits b b u ∨ Fits b c u ∨ Fits c c u

def Feas (a b c u : Vec ι) (D A B C : Int) : Prop :=
  ∀ i, A*a i+B*b i+C*c i ≤ D*u i

def Weights (D A B C : Int) : Prop :=
  0 < D ∧ 0 ≤ A ∧ A < D ∧ 0 ≤ B ∧ B < D ∧ 0 ≤ C ∧ C < D ∧ A+B+C = 2*D

-- The strict integer deficit < D is enough to round a pair.
theorem pair_of_difference (D A B C a b c u r s : Int)
    (hW : Weights D A B C) (hF : A*a+B*b+C*c ≤ D*u)
    (ha : a-c ≤ r) (hb : b-c ≤ s)
    (hR : (D-A)*r+(D-B)*s < D) : a+b ≤ u := by
  rcases hW with ⟨hD,hA,hAD,hB,hBD,hC,hCD,hsum⟩
  have h1 := Int.mul_le_mul_of_nonneg_left ha (show 0 ≤ D-A by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ D-B by omega)
  have he := congrArg (fun x : Int => x*c) (show (D-A)+(D-B)=C by omega)
  simp only [Int.mul_sub, Int.sub_mul, Int.add_mul] at h1 h2 he hR
  have hd : D*(a+b) < D*(u+1) := by
    simp only [Int.mul_add,Int.mul_one]
    omega
  have hh := (Int.mul_lt_mul_left hD).mp hd
  omega

theorem self_of_difference (D A B C a b c u : Int)
    (hW : Weights D A B C) (hF : A*a+B*b+C*c ≤ D*u)
    (hR : -D < A*(a-b)+C*(c-b)) : b+b ≤ u := by
  rcases hW with ⟨hD,hA,hAD,hB,hBD,hC,hCD,hsum⟩
  have he := congrArg (fun x : Int => x*b) (show A+B+C=D+D by omega)
  simp only [Int.add_mul] at he
  simp only [Int.mul_sub] at hR
  have hd : D*(b+b) < D*(u+1) := by
    simp only [Int.mul_add,Int.mul_one]
    omega
  have hh := (Int.mul_lt_mul_left hD).mp hd
  omega

-- Common target: round the two near predecessors.
theorem target (a b c u : Vec ι) (D A B C : Int)
    (hW : Weights D A B C) (hF : Feas a b c u D A B C)
    (ha : Near a c) (hb : Near b c) : Fits a b u := by
  intro i
  apply pair_of_difference D A B C (a i) (b i) (c i) (u i) 1 1 hW (hF i)
  · have := ha i; omega
  · have := hb i; omega
  · simp only [Int.mul_one]
    unfold Weights at hW
    omega

-- Common source plus the missing-endpoint midpoint: round the source twice.
theorem source (a b c u : Vec ι) (D A B C : Int)
    (hW : Weights D A B C) (hF : Feas a b c u D A B C)
    (ha : Near b a) (hc : Near b c) (hm : Mid a c b) : Fits b b u := by
  intro i
  apply self_of_difference D A B C (a i) (b i) (c i) (u i) hW (hF i)
  have ha' := ha i
  have hc' := hc i
  have hm' := hm i
  rcases hW with ⟨hD,hA,hAD,hB,hBD,hC,hCD,hsum⟩
  by_cases h : b i ≤ a i
  · have h1 := Int.mul_nonneg hA (show 0 ≤ a i-b i by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left (show -1 ≤ c i-b i by omega) hC
    simp at h2
    omega
  · have h1 := Int.mul_nonneg hC (show 0 ≤ c i-b i by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left (show -1 ≤ a i-b i by omega) hA
    simp at h2
    omega

-- The only remaining shape is a directed path with no close edge between its ends.
theorem path (a b c u : Vec ι) (D A B C : Int)
    (hW : Weights D A B C) (hF : Feas a b c u D A B C)
    (ha : Near a b) (hc : Near b c) (hm : Mid a c b) : Fits b b u ∨ Fits a b u := by
  have hW' := hW
  rcases hW' with ⟨hD,hA,hAD,hB,hBD,hC,hCD,hsum⟩
  by_cases h : A ≤ C
  · left
    intro i
    apply self_of_difference D A B C (a i) (b i) (c i) (u i) hW (hF i)
    have hc' := hc i
    have hm' := hm i
    by_cases hab : b i ≤ a i
    · have h1 := Int.mul_nonneg hA (show 0 ≤ a i-b i by omega)
      have h2 := Int.mul_le_mul_of_nonneg_left (show -1 ≤ c i-b i by omega) hC
      simp at h2
      omega
    · have h1 := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ c i-b i by omega)
      have h2 := Int.mul_le_mul_of_nonneg_left (show -1 ≤ (a i-b i)+(c i-b i) by omega) hA
      simp only [Int.mul_add,Int.mul_neg,Int.mul_one] at h2
      omega
  · right
    intro i
    apply pair_of_difference D A B C (a i) (b i) (c i) (u i) 2 1 hW (hF i)
    · have := ha i; have := hc i; omega
    · have := hc i; omega
    · simp only [Int.mul_one]
      omega

-- Two missing unordered pairs force one of them to be close after all.
theorem two_mid (a b c : Vec ι) (hab : Mid a c b) (hba : Mid b c a) : Near a c ∧ Near b c := by
  constructor <;> intro i <;> have h1 := hab i <;> have h2 := hba i <;> omega

-- In a directed 3-cycle, a centroid witness forces another near edge.
theorem center_cycle (a b c : Vec ι) (hab : Near a b) (hbc : Near b c)
    (hcenter : Center a b c) : Near a c := by
  intro i
  have h1 := hab i
  have h2 := hbc i
  have h3 := hcenter i
  omega

-- Symmetry bookkeeping for the six possible pairs and three weights.
theorem near_target_A (a b c u : Vec ι) (D A B C : Int)
    (hW : Weights D A B C) (hF : Feas a b c u D A B C)
    (hba : Near b a) (hca : Near c a) : Good a b c u := by
  have hw : Weights D B C A := by unfold Weights at *; omega
  have hf : Feas b c a u D B C A := by intro i; have := hF i; omega
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (target b c a u D B C A hw hf hba hca)))))

theorem good_swap (a b c u : Vec ι) : Good b a c u → Good a b c u := by
  unfold Good Fits
  intro h
  rcases h with h | h | h | h | h | h
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inl (by intro i; have := h i; omega))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))

theorem good_rotate (a b c u : Vec ι) : Good b c a u → Good a b c u := by
  unfold Good Fits
  intro h
  rcases h with h | h | h | h | h | h
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
  · exact Or.inr (Or.inl (by intro i; have := h i; omega))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))
  · exact Or.inr (Or.inr (Or.inl (by intro i; have := h i; omega)))
  · exact Or.inl h

theorem mid_swap (a b c : Vec ι) : Mid a b c → Mid b a c := by
  intro h i; have := h i; omega

theorem weights_rot {D A B C : Int} (h : Weights D A B C) : Weights D B C A := by
  unfold Weights at *; omega

theorem weights_swap {D A B C : Int} (h : Weights D A B C) : Weights D B A C := by
  unfold Weights at *; omega

theorem feas_rot {a b c u : Vec ι} {D A B C : Int} (h : Feas a b c u D A B C) : Feas b c a u D B C A := by
  intro i; have := h i; omega

theorem feas_swap {a b c u : Vec ι} {D A B C : Int} (h : Feas a b c u D A B C) : Feas b a c u D B A C := by
  intro i; have := h i; omega

-- All three midpoint covers and one centroid cover suffice.
def Cover (a b c : Vec ι) : Prop :=
  (Near a b ∨ Near b a ∨ Mid a b c) ∧
  (Near a c ∨ Near c a ∨ Mid a c b) ∧
  (Near b c ∨ Near c b ∨ Mid b c a) ∧
  (Center a b c ∨ Center b c a ∨ Center c a b)

-- If the ends are not close, the midpoint hypothesis supplies the missing shape.
theorem local_shape (a b c u : Vec ι) (D A B C : Int)
    (hW : Weights D A B C) (hF : Feas a b c u D A B C)
    (hAB : Near a b ∨ Near b a) (hBC : Near b c ∨ Near c b)
    (hm : Mid a c b) : Good a b c u := by
  rcases hAB with hab | hba <;> rcases hBC with hbc | hcb
  · rcases path a b c u D A B C hW hF hab hbc hm with hh | hh
    · exact Or.inr (Or.inr (Or.inr (Or.inl hh)))
    · exact Or.inr (Or.inl hh)
  · have hw : Weights D A C B := weights_rot (weights_swap hW)
    have hf : Feas a c b u D A C B := feas_rot (feas_swap hF)
    exact Or.inr (Or.inr (Or.inl (target a c b u D A C B hw hf hab hcb)))
  · exact Or.inr (Or.inr (Or.inr (Or.inl (source a b c u D A B C hW hF hba hbc hm))))
  · have hw : Weights D C B A := weights_swap (weights_rot hW)
    have hf : Feas c b a u D C B A := feas_swap (feas_rot hF)
    rcases path c b a u D C B A hw hf hcb hba (mid_swap a c b hm) with hh | hh
    · exact Or.inr (Or.inr (Or.inr (Or.inl hh)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by intro i; have := hh i; omega)))))

-- If every pair is close, either it has a common target or the centroid breaks a cycle.
theorem all_close (a b c u : Vec ι) (D A B C : Int)
    (hW : Weights D A B C) (hF : Feas a b c u D A B C)
    (hAB : Near a b ∨ Near b a) (hAC : Near a c ∨ Near c a)
    (hBC : Near b c ∨ Near c b)
    (hcent : Center a b c ∨ Center b c a ∨ Center c a b) : Good a b c u := by
  have htargetC : Near a c → Near b c → Good a b c u :=
    fun h1 h2 => Or.inr (Or.inl (target a b c u D A B C hW hF h1 h2))
  have htargetA : Near b a → Near c a → Good a b c u := near_target_A a b c u D A B C hW hF
  have htargetB : Near a b → Near c b → Good a b c u := by
    intro h1 h2
    exact Or.inr (Or.inr (Or.inl (target a c b u D A C B (weights_rot (weights_swap hW)) (feas_rot (feas_swap hF)) h1 h2)))
  have cyc1 : Near a b → Near b c → Center a b c → Near a c := center_cycle a b c
  have cyc2 : Near b c → Near c a → Center b c a → Near b a := center_cycle b c a
  have cyc3 : Near c a → Near a b → Center c a b → Near c b := center_cycle c a b
  have cyc4 : Near a c → Near c b → Center a b c → Near a b := by
    intro h1 h2 h3
    apply center_cycle a c b h1 h2
    intro i; have := h3 i; omega
  have cyc5 : Near c b → Near b a → Center c a b → Near c a := by
    intro h1 h2 h3
    apply center_cycle c b a h1 h2
    intro i; have := h3 i; omega
  have cyc6 : Near b a → Near a c → Center b c a → Near b c := by
    intro h1 h2 h3
    apply center_cycle b a c h1 h2
    intro i; have := h3 i; omega
  grind

-- The degree-two residual rounding theorem, in arbitrary dimension.
theorem round_two (a b c u : Vec ι) (D A B C : Int)
    (hW : Weights D A B C) (hF : Feas a b c u D A B C)
    (cover : Cover a b c) : Good a b c u := by
  rcases cover with ⟨hab,hac,hbc,hcent⟩
  by_cases hAB : Near a b ∨ Near b a
  · by_cases hAC : Near a c ∨ Near c a
    · by_cases hBC : Near b c ∨ Near c b
      · exact all_close a b c u D A B C hW hF hAB hAC hBC hcent
      · have hm : Mid b c a := by grind
        apply good_swap a b c u
        exact local_shape b a c u D B A C (weights_swap hW) (feas_swap hF) (by grind) hAC hm
    · have hm : Mid a c b := by grind
      have hBC : Near b c ∨ Near c b := by
        rcases hbc with h | h | hm2
        · exact Or.inl h
        · exact Or.inr h
        · have hs := two_mid a b c hm hm2
          exact Or.inl hs.2
      exact local_shape a b c u D A B C hW hF hAB hBC hm
  · have hm : Mid a b c := by grind
    have hAC : Near a c ∨ Near c a := by
      rcases hac with h | h | hm2
      · exact Or.inl h
      · exact Or.inr h
      · have hs := two_mid b c a (mid_swap a b c hm) (mid_swap a c b hm2)
        exact Or.inr hs.2
    have hBC : Near b c ∨ Near c b := by
      rcases hbc with h | h | hm2
      · exact Or.inl h
      · exact Or.inr h
      · have hs := two_mid a c b hm (mid_swap b c a hm2)
        exact Or.inr hs.2
    apply good_rotate a b c u
    exact local_shape b c a u D B C A (weights_rot hW) (feas_rot hF) hBC (by grind) (mid_swap a b c hm)

-- Exponent-vector power membership with three (possibly repeated) generators.
def Below (a u : Vec ι) : Prop := ∀ i, a i ≤ u i

def One (a b c u : Vec ι) : Prop := Below a u ∨ Below b u ∨ Below c u

def Member (a b c u : Vec ι) (k : Int) : Prop :=
  ∃ A B C : Int, 0 ≤ A ∧ 0 ≤ B ∧ 0 ≤ C ∧ A+B+C=k ∧
    ∀ i, A*a i+B*b i+C*c i ≤ u i

def RootMember (a b c u : Vec ι) (k : Int) : Prop :=
  ∃ D : Int, 0 < D ∧ Member a b c (fun i => D*u i) (D*k)

def ClosedOne (a b c : Vec ι) : Prop :=
  ∀ (u : Vec ι) (D A B C : Int), 0 < D → 0 ≤ A → 0 ≤ B → 0 ≤ C →
    A+B+C=D → Feas a b c u D A B C → One a b c u

theorem one_member (a b c u : Vec ι) (h : One a b c u) : Member a b c u 1 := by
  rcases h with ha | hb | hc
  · exact ⟨1,0,0,by decide,by decide,by decide,by decide,by intro i; simpa using ha i⟩
  · exact ⟨0,1,0,by decide,by decide,by decide,by decide,by intro i; simpa using hb i⟩
  · exact ⟨0,0,1,by decide,by decide,by decide,by decide,by intro i; simpa using hc i⟩

theorem member_one (a b c u : Vec ι) (h : Member a b c u 1) : One a b c u := by
  rcases h with ⟨A,B,C,hA,hB,hC,hs,h⟩
  have hh : (A=1 ∧ B=0 ∧ C=0) ∨ (A=0 ∧ B=1 ∧ C=0) ∨ (A=0 ∧ B=0 ∧ C=1) := by omega
  rcases hh with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩
  · exact Or.inl (by intro i; simpa using h i)
  · exact Or.inr (Or.inl (by intro i; simpa using h i))
  · exact Or.inr (Or.inr (by intro i; simpa using h i))

theorem good_member (a b c u : Vec ι) (h : Good a b c u) : Member a b c u 2 := by
  rcases h with ha | hab | hac | hb | hbc | hc
  · refine ⟨2,0,0,by decide,by decide,by decide,by decide,?_⟩
    intro i; have := ha i; omega
  · exact ⟨1,1,0,by decide,by decide,by decide,by decide,by intro i; simpa using hab i⟩
  · exact ⟨1,0,1,by decide,by decide,by decide,by decide,by intro i; simpa using hac i⟩
  · refine ⟨0,2,0,by decide,by decide,by decide,by decide,?_⟩
    intro i; have := hb i; omega
  · exact ⟨0,1,1,by decide,by decide,by decide,by decide,by intro i; simpa using hbc i⟩
  · refine ⟨0,0,2,by decide,by decide,by decide,by decide,?_⟩
    intro i; have := hc i; omega

-- The degree-one condition implies the three pairwise and one centroid tests.
theorem midpoint_from_closed (a b c : Vec ι) (h : ClosedOne a b c) : Near a b ∨ Near b a ∨ Mid a b c := by
  let u : Vec ι := fun i => (a i+b i+1)/2
  have hf : Feas a b c u 2 1 1 0 := by
    intro i; dsimp [u]; omega
  have hh := h u 2 1 1 0 (by decide) (by decide) (by decide) (by decide) (by decide) hf
  rcases hh with ha | hb | hc
  · exact Or.inl (by intro i; have h' := ha i; dsimp [u] at h'; omega)
  · exact Or.inr (Or.inl (by intro i; have h' := hb i; dsimp [u] at h'; omega))
  · exact Or.inr (Or.inr (by intro i; have h' := hc i; dsimp [u] at h'; omega))

theorem closed_swap (a b c : Vec ι) (h : ClosedOne a b c) : ClosedOne b a c := by
  intro u D A B C hD hA hB hC hs hf
  have hf' : Feas a b c u D B A C := by intro i; have := hf i; omega
  have hh := h u D B A C hD hB hA hC (by omega) hf'
  unfold One at *; grind

theorem closed_rot (a b c : Vec ι) (h : ClosedOne a b c) : ClosedOne b c a := by
  intro u D A B C hD hA hB hC hs hf
  have hf' : Feas a b c u D C A B := by intro i; have := hf i; omega
  have hh := h u D C A B hD hC hA hB (by omega) hf'
  unfold One at *; grind

theorem cover_from_closed (a b c : Vec ι) (h : ClosedOne a b c) : Cover a b c := by
  refine ⟨midpoint_from_closed a b c h,midpoint_from_closed a c b (closed_rot b a c (closed_swap a b c h)),midpoint_from_closed b c a (closed_rot a b c h),?_⟩
  let u : Vec ι := fun i => (a i+b i+c i+2)/3
  have hf : Feas a b c u 3 1 1 1 := by intro i; dsimp [u]; omega
  have hh := h u 3 1 1 1 (by decide) (by decide) (by decide) (by decide) (by decide) hf
  rcases hh with ha | hb | hc
  · exact Or.inl (by intro i; have h' := ha i; dsimp [u] at h'; omega)
  · exact Or.inr (Or.inl (by intro i; have h' := hb i; dsimp [u] at h'; omega))
  · exact Or.inr (Or.inr (by intro i; have h' := hc i; dsimp [u] at h'; omega))

-- All degrees: divide the root multiplicities by D and round the degree 0,1,2 residue.
theorem all_degrees (a b c u : Vec ι) (k D A B C : Int)
    (hclosed : ClosedOne a b c)
    (hD : 0 < D) (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hs : A+B+C=D*k) (hf : Feas a b c u D A B C) : Member a b c u k := by
  let p := A/D
  let q := B/D
  let r := C/D
  let X := A%D
  let Y := B%D
  let Z := C%D
  let m := k-p-q-r
  let v : Vec ι := fun i => u i-p*a i-q*b i-r*c i
  have hp : 0 ≤ p := Int.ediv_nonneg hA (by omega)
  have hq : 0 ≤ q := Int.ediv_nonneg hB (by omega)
  have hr : 0 ≤ r := Int.ediv_nonneg hC (by omega)
  have eA : D*p+X=A := Int.mul_ediv_add_emod A D
  have eB : D*q+Y=B := Int.mul_ediv_add_emod B D
  have eC : D*r+Z=C := Int.mul_ediv_add_emod C D
  have hX0 : 0 ≤ X := Int.emod_nonneg A (by omega)
  have hY0 : 0 ≤ Y := Int.emod_nonneg B (by omega)
  have hZ0 : 0 ≤ Z := Int.emod_nonneg C (by omega)
  have hXD : X < D := Int.emod_lt_of_pos A hD
  have hYD : Y < D := Int.emod_lt_of_pos B hD
  have hZD : Z < D := Int.emod_lt_of_pos C hD
  have hsum : X+Y+Z=D*m := by
    change X+Y+Z=D*(k-p-q-r)
    simp only [Int.mul_sub]
    omega
  have hm0 : 0 ≤ m := by
    apply Int.le_of_mul_le_mul_left (a:=D) (b:=0) (c:=m) _ hD
    simp only [Int.mul_zero]
    omega
  have hm3 : m < 3 := by
    apply (Int.mul_lt_mul_left hD).mp
    have hh : D*3=D+D+D := by omega
    omega
  have hfv : Feas a b c v D X Y Z := by
    intro i
    have h := hf i
    have ea := congrArg (fun t : Int => t*a i) eA
    have eb := congrArg (fun t : Int => t*b i) eB
    have ec := congrArg (fun t : Int => t*c i) eC
    simp only [Int.add_mul,Int.mul_assoc] at ea eb ec
    change X*a i+Y*b i+Z*c i ≤ D*(u i-p*a i-q*b i-r*c i)
    simp only [Int.mul_sub]
    omega
  have hm : m=0 ∨ m=1 ∨ m=2 := by omega
  have res : Member a b c v m := by
    rcases hm with hm | hm | hm
    · have hzero : X+Y+Z=0 := by rw [hm,Int.mul_zero] at hsum; exact hsum
      have hx : X=0 := by omega
      have hy : Y=0 := by omega
      have hz : Z=0 := by omega
      refine ⟨0,0,0,by decide,by decide,by decide,by omega,?_⟩
      intro i
      have hh := hfv i
      rw [hx,hy,hz] at hh
      simp only [Int.zero_mul,Int.zero_add] at hh ⊢
      apply Int.le_of_mul_le_mul_left (a:=D) (b:=0) (c:=v i) _ hD
      simpa using hh
    · have ho : One a b c v := hclosed v D X Y Z hD hX0 hY0 hZ0 (by simpa [hm] using hsum) hfv
      rw [hm]
      exact one_member a b c v ho
    · have hW : Weights D X Y Z := ⟨hD,hX0,hXD,hY0,hYD,hZ0,hZD,by rw [hm] at hsum; omega⟩
      rw [hm]
      exact good_member a b c v (round_two a b c v D X Y Z hW hfv (cover_from_closed a b c hclosed))
  rcases res with ⟨x,y,z,hx,hy,hz,hxyz,hv⟩
  refine ⟨p+x,q+y,r+z,by omega,by omega,by omega,by change p+x+(q+y)+(r+z)=k; dsimp [m] at hxyz; omega,?_⟩
  intro i
  have h := hv i
  change x*a i+y*b i+z*c i ≤ u i-p*a i-q*b i-r*c i at h
  simp only [Int.add_mul]
  omega

-- Literal root criterion model: integral closedness in degree one implies
-- saturation in every degree, for any three generator vectors.
theorem normal_three (a b c : Vec ι)
    (closed : ∀ u : Vec ι, RootMember a b c u 1 → Member a b c u 1)
    (u : Vec ι) (k : Int) (root : RootMember a b c u k) : Member a b c u k := by
  have hclosed : ClosedOne a b c := by
    intro v D A B C hD hA hB hC hs hf
    apply member_one a b c v
    apply closed v
    exact ⟨D,hD,A,B,C,hA,hB,hC,by simpa using hs,hf⟩
  rcases root with ⟨D,hD,A,B,C,hA,hB,hC,hs,hf⟩
  exact all_degrees a b c u k D A B C hclosed hD hA hB hC hs hf

-- Nonnegative monomial generators imply any root witness lies in the
-- nonnegative orthant, so extending the coordinate type to Int introduces
-- no extra closure assumption.
theorem root_nonnegative (a b c u : Vec ι) (k : Int)
    (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i) (hc : ∀ i, 0 ≤ c i)
    (root : RootMember a b c u k) : ∀ i, 0 ≤ u i := by
  rcases root with ⟨D,hD,A,B,C,hA,hB,hC,hs,hf⟩
  intro i
  have h1 := Int.mul_nonneg hA (ha i)
  have h2 := Int.mul_nonneg hB (hb i)
  have h3 := Int.mul_nonneg hC (hc i)
  have h4 := hf i
  change A*a i+B*b i+C*c i ≤ D*u i at h4
  apply Int.le_of_mul_le_mul_left (a:=D) (b:=0) (c:=u i) _ hD
  simp only [Int.mul_zero]
  omega

#print axioms round_two
#print axioms cover_from_closed
#print axioms all_degrees
#print axioms normal_three
#print axioms root_nonnegative
end ThreeGenerator103
