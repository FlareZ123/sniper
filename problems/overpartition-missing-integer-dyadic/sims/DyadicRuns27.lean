import Std

namespace DyadicRuns27

structure Form where
  u : Int
  a : Int
  b : Int
  deriving DecidableEq, Repr

def N (f : Form) : Int := f.u * f.u + f.a * f.b
def positive (f : Form) : Prop := 0 < f.a ∧ 0 < f.b
def primitive (f : Form) : Prop := f.a % 2 = 1 ∨ f.b % 2 = 1
def odd (f : Form) : Prop := f.a % 2 = 1 ∧ f.b % 2 = 1
def A (f : Form) : Prop := f.a % 2 = 1 ∧ f.b % 2 = 0
def B (f : Form) : Prop := f.a % 2 = 0 ∧ f.b % 2 = 1
def L (f : Form) : Form := ⟨f.u + f.a, f.a, f.b - f.a - 2 * f.u⟩
def R (f : Form) : Form := ⟨f.u - f.b, f.a + 2 * f.u - f.b, f.b⟩
def Li (f : Form) : Form := ⟨f.u - f.a, f.a, f.b + 2 * f.u - f.a⟩
def Ri (f : Form) : Form := ⟨f.u + f.b, f.a - 2 * f.u - f.b, f.b⟩
def scaleA (f : Form) : Form := ⟨2*f.u, f.a, 4*f.b⟩
def scaleB (f : Form) : Form := ⟨2*f.u, 4*f.a, f.b⟩

theorem L_norm (f : Form) : N (L f) = N f := by
  rcases f with ⟨u,a,b⟩
  simp [N,L]
  grind

theorem R_norm (f : Form) : N (R f) = N f := by
  rcases f with ⟨u,a,b⟩
  simp [N,R]
  grind

theorem Li_L (f : Form) : Li (L f) = f := by
  rcases f with ⟨u,a,b⟩
  simp [Li,L]
  congr 1 <;> omega

theorem L_Li (f : Form) : L (Li f) = f := by
  rcases f with ⟨u,a,b⟩
  simp [Li,L]
  congr 1 <;> omega

theorem Ri_R (f : Form) : Ri (R f) = f := by
  rcases f with ⟨u,a,b⟩
  simp [Ri,R]
  congr 1 <;> omega

theorem R_Ri (f : Form) : R (Ri f) = f := by
  rcases f with ⟨u,a,b⟩
  simp [Ri,R]
  congr 1 <;> omega

theorem scaleA_norm (f : Form) : N (scaleA f) = 4 * N f := by
  rcases f with ⟨u,a,b⟩
  simp [N,scaleA]
  grind

theorem scaleB_norm (f : Form) : N (scaleB f) = 4 * N f := by
  rcases f with ⟨u,a,b⟩
  simp [N,scaleB]
  grind


theorem parity (f : Form) (h : N f % 2 = 0) :
    f.u % 2 = (f.a % 2) * (f.b % 2) := by
  rcases f with ⟨u,a,b⟩
  simp [N] at h
  have hh : ((u % 2)*(u % 2)+(a % 2)*(b % 2)) % 2 = 0 := by
    rw [Int.add_emod, Int.mul_emod u u 2, Int.mul_emod a b 2, Int.emod_add_emod, Int.add_emod_emod] at h
    exact h
  have hu : u % 2 = 0 ∨ u % 2 = 1 := by omega
  have ha : a % 2 = 0 ∨ a % 2 = 1 := by omega
  have hb : b % 2 = 0 ∨ b % 2 = 1 := by omega
  rcases hu with hu|hu <;> rcases ha with ha|ha <;> rcases hb with hb|hb <;>
    simp_all

theorem primitive_parity (f : Form) (h : N f % 2 = 0) (hp : primitive f) :
    (odd f ∧ f.u % 2 = 1) ∨ (A f ∧ f.u % 2 = 0) ∨ (B f ∧ f.u % 2 = 0) := by
  have hpar := parity f h
  unfold primitive at hp
  unfold odd A B
  have ha : f.a % 2 = 0 ∨ f.a % 2 = 1 := by omega
  have hb : f.b % 2 = 0 ∨ f.b % 2 = 1 := by omega
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> simp_all

theorem A_divisibility (f : Form) (h : N f % 4 = 0) (ha : A f) :
    f.u % 2 = 0 ∧ f.b % 4 = 0 := by
  have hp : N f % 2 = 0 := by omega
  have hpar := parity f hp
  unfold A at ha
  have hu : f.u % 2 = 0 := by simp_all
  refine ⟨hu, ?_⟩
  have hq : (f.u % 4 * (f.u % 4) + f.a % 4 * (f.b % 4)) % 4 = 0 := by
    unfold N at h
    rw [Int.add_emod, Int.mul_emod f.u f.u 4, Int.mul_emod f.a f.b 4, Int.emod_add_emod, Int.add_emod_emod] at h
    exact h
  have hu4 : f.u % 4 = 0 ∨ f.u % 4 = 2 := by omega
  have ha4 : f.a % 4 = 1 ∨ f.a % 4 = 3 := by omega
  have hb4 : f.b % 4 = 0 ∨ f.b % 4 = 2 := by omega
  rcases hu4 with hu4|hu4 <;> rcases ha4 with ha4|ha4 <;> rcases hb4 with hb4|hb4 <;>
    simp_all

theorem B_divisibility (f : Form) (h : N f % 4 = 0) (hb : B f) :
    f.u % 2 = 0 ∧ f.a % 4 = 0 := by
  have hp : N f % 2 = 0 := by omega
  have hpar := parity f hp
  unfold B at hb
  have hu : f.u % 2 = 0 := by simp_all
  refine ⟨hu, ?_⟩
  have hq : (f.u % 4 * (f.u % 4) + f.a % 4 * (f.b % 4)) % 4 = 0 := by
    unfold N at h
    rw [Int.add_emod, Int.mul_emod f.u f.u 4, Int.mul_emod f.a f.b 4, Int.emod_add_emod, Int.add_emod_emod] at h
    exact h
  have hu4 : f.u % 4 = 0 ∨ f.u % 4 = 2 := by omega
  have ha4 : f.a % 4 = 0 ∨ f.a % 4 = 2 := by omega
  have hb4 : f.b % 4 = 1 ∨ f.b % 4 = 3 := by omega
  rcases hu4 with hu4|hu4 <;> rcases ha4 with ha4|ha4 <;> rcases hb4 with hb4|hb4 <;>
    simp_all

def unscaleA (f : Form) : Form := ⟨f.u / 2, f.a, f.b / 4⟩
def unscaleB (f : Form) : Form := ⟨f.u / 2, f.a / 4, f.b⟩

theorem A_scale_inverse (f : Form) (h : N f % 4 = 0) (ha : A f) :
    scaleA (unscaleA f) = f := by
  obtain ⟨hu,hb⟩ := A_divisibility f h ha
  rcases f with ⟨u,a,b⟩
  simp [scaleA,unscaleA] at *
  congr 1 <;> omega

theorem B_scale_inverse (f : Form) (h : N f % 4 = 0) (hb : B f) :
    scaleB (unscaleB f) = f := by
  obtain ⟨hu,ha⟩ := B_divisibility f h hb
  rcases f with ⟨u,a,b⟩
  simp [scaleB,unscaleB] at *
  congr 1 <;> omega

theorem scaleA_left_inverse (f : Form) : unscaleA (scaleA f) = f := by
  rcases f with ⟨u,a,b⟩
  simp [unscaleA,scaleA]

theorem scaleB_left_inverse (f : Form) : unscaleB (scaleB f) = f := by
  rcases f with ⟨u,a,b⟩
  simp [unscaleB,scaleB]

theorem O_predecessor_A (f : Form) (h : N f % 2 = 0) (ho : odd f) :
    A (Li f) := by
  have hpar := parity f h
  obtain ⟨ha,hb⟩ := ho
  simp [ha,hb] at hpar
  simp [A,Li]
  omega

theorem O_predecessor_B (f : Form) (h : N f % 2 = 0) (ho : odd f) :
    B (Ri f) := by
  have hpar := parity f h
  obtain ⟨ha,hb⟩ := ho
  simp [ha,hb] at hpar
  simp [B,Ri]
  omega

theorem predecessor_split (f : Form) (hp : positive f) :
    (positive (Li f) ∧ ¬positive (Ri f)) ∨
    (positive (Ri f) ∧ ¬positive (Li f)) ∨
    (f.a - 2*f.u - f.b = 0 ∧ ¬positive (Li f) ∧ ¬positive (Ri f)) := by
  simp [positive,Li,Ri] at *
  omega

theorem successor_split (f : Form) (hp : positive f) :
    (positive (L f) ∧ ¬positive (R f)) ∨
    (positive (R f) ∧ ¬positive (L f)) ∨
    (f.a + 2*f.u - f.b = 0 ∧ ¬positive (L f) ∧ ¬positive (R f)) := by
  simp [positive,L,R] at *
  omega

theorem source_square (f : Form) (hs : f.a - 2*f.u - f.b = 0) :
    4 * N f = (f.a + f.b) * (f.a + f.b) := by
  rcases f with ⟨u,a,b⟩
  simp [N] at *
  grind

theorem sink_square (f : Form) (hs : f.a + 2*f.u - f.b = 0) :
    4 * N f = (f.a + f.b) * (f.a + f.b) := by
  rcases f with ⟨u,a,b⟩
  simp [N] at *
  grind


theorem A_scale_type (f : Form) (ha : f.a % 2 = 1) : A (scaleA f) := by
  simp [A,scaleA,ha]
  omega

theorem B_scale_type (f : Form) (hb : f.b % 2 = 1) : B (scaleB f) := by
  simp [B,scaleB,hb]
  omega

theorem A_to_O (f : Form) (ha : A f) : odd (L f) := by
  obtain ⟨ha,hb⟩ := ha
  simp [odd,L]
  omega

theorem B_to_O (f : Form) (hb : B f) : odd (R f) := by
  obtain ⟨ha,hb⟩ := hb
  simp [odd,R]
  omega

theorem A_stays_A (f : Form) (ha : A f) : A (R f) := by
  obtain ⟨ha,hb⟩ := ha
  simp [A,R]
  omega

theorem B_stays_B (f : Form) (hb : B f) : B (L f) := by
  obtain ⟨ha,hb⟩ := hb
  simp [B,L]
  omega

theorem O_to_A (f : Form) (ho : odd f) : A (L f) := by
  obtain ⟨ha,hb⟩ := ho
  simp [A,L]
  omega

theorem O_to_B (f : Form) (ho : odd f) : B (R f) := by
  obtain ⟨ha,hb⟩ := ho
  simp [B,R]
  omega

theorem lift_A_RR (f : Form) : R (scaleA f) = scaleA (R (R f)) := by
  rcases f with ⟨u,a,b⟩
  simp [R,scaleA]
  congr 1 <;> omega

theorem lift_A_LL (f : Form) : L (L (scaleA f)) = scaleA (L f) := by
  rcases f with ⟨u,a,b⟩
  simp [L,scaleA]
  congr 1 <;> omega

theorem lift_A_RL (f : Form) : R (L (scaleA f)) = scaleB (L (R f)) := by
  rcases f with ⟨u,a,b⟩
  simp [L,R,scaleA,scaleB]
  congr 1 <;> omega

theorem lift_B_LL (f : Form) : L (scaleB f) = scaleB (L (L f)) := by
  rcases f with ⟨u,a,b⟩
  simp [L,scaleB]
  congr 1 <;> omega

theorem lift_B_RR (f : Form) : R (R (scaleB f)) = scaleB (R f) := by
  rcases f with ⟨u,a,b⟩
  simp [R,scaleB]
  congr 1 <;> omega

theorem lift_B_LR (f : Form) : L (R (scaleB f)) = scaleA (R (L f)) := by
  rcases f with ⟨u,a,b⟩
  simp [L,R,scaleA,scaleB]
  congr 1 <;> omega

theorem RR_first_positive (f : Form) (hp : positive f) :
    positive (R (R f)) → positive (R f) := by
  simp [positive,R] at *
  omega

theorem LL_first_positive (f : Form) (hp : positive f) :
    positive (L (L f)) → positive (L f) := by
  simp [positive,L] at *
  omega

theorem lift_A_R_sign (f : Form) :
    (R (scaleA f)).a = (R (R f)).a := by
  simp [R,scaleA]
  omega

theorem lift_B_L_sign (f : Form) :
    (L (scaleB f)).b = (L (L f)).b := by
  simp [L,scaleB]
  omega

theorem lift_A_after_L_sign (f : Form) :
    (L (scaleA f)).a + 2 * (L (scaleA f)).u - (L (scaleA f)).b =
      4 * (f.a + 2 * f.u - f.b) := by
  simp [L,scaleA]
  omega

theorem lift_B_after_R_sign (f : Form) :
    (R (scaleB f)).a + 2 * (R (scaleB f)).u - (R (scaleB f)).b =
      4 * (f.a + 2 * f.u - f.b) := by
  simp [R,scaleB]
  omega

theorem A_no_boundary (f : Form) (ha : A f) :
    f.a + 2*f.u - f.b ≠ 0 ∧ f.a - 2*f.u - f.b ≠ 0 := by
  obtain ⟨ha,hb⟩ := ha
  omega

theorem B_no_boundary (f : Form) (hb : B f) :
    f.a + 2*f.u - f.b ≠ 0 ∧ f.a - 2*f.u - f.b ≠ 0 := by
  obtain ⟨ha,hb⟩ := hb
  omega

theorem A_R_boundary_impossible (f : Form) (ha : f.a % 2 = 1)
    (hs : (R f).a + 2*(R f).u - (R f).b = 0) : False := by
  simp [R] at hs
  omega

theorem B_L_boundary_impossible (f : Form) (hb : f.b % 2 = 1)
    (hs : (L f).a + 2*(L f).u - (L f).b = 0) : False := by
  simp [L] at hs
  omega

theorem turn_RL_nonO (f : Form) (h : primitive f) :
    f.a % 2 = 1 ↔ ¬ odd (R f) := by
  simp [primitive,odd,R] at *
  omega

theorem turn_LR_nonO (f : Form) (h : primitive f) :
    f.b % 2 = 1 ↔ ¬ odd (L f) := by
  simp [primitive,odd,L] at *
  omega

theorem L_odd_edge (f : Form) :
    f.a % 2 = 1 ↔ odd f ∨ odd (L f) := by
  simp [odd,L] at *
  omega

theorem R_odd_edge (f : Form) :
    f.b % 2 = 1 ↔ odd f ∨ odd (R f) := by
  simp [odd,R] at *
  omega

theorem L_no_two_O (f : Form) : ¬ (odd f ∧ odd (L f)) := by
  simp [odd,L]
  omega

theorem R_no_two_O (f : Form) : ¬ (odd f ∧ odd (R f)) := by
  simp [odd,R]
  omega

theorem source_parameter (f : Form) (hs : f.a - 2*f.u - f.b = 0) :
    f.u = f.a - (f.a+f.b)/2 := by omega

theorem sink_parameter (f : Form) (hs : f.a + 2*f.u - f.b = 0) :
    f.u = (f.a+f.b)/2 - f.a := by omega


def valid (f : Form) (D : Int) : Prop := positive f ∧ primitive f ∧ N f = D

theorem Li_norm (f : Form) : N (Li f) = N f := by
  calc N (Li f) = N (L (Li f)) := (L_norm (Li f)).symm
    _ = N f := by rw [L_Li]

theorem Ri_norm (f : Form) : N (Ri f) = N f := by
  calc N (Ri f) = N (R (Ri f)) := (R_norm (Ri f)).symm
    _ = N f := by rw [R_Ri]

theorem L_primitive (f : Form) : primitive f ↔ primitive (L f) := by
  simp [primitive,L]
  omega

theorem R_primitive (f : Form) : primitive f ↔ primitive (R f) := by
  simp [primitive,R]
  omega

theorem Li_primitive (f : Form) : primitive f ↔ primitive (Li f) := by
  simp [primitive,Li]
  omega

theorem Ri_primitive (f : Form) : primitive f ↔ primitive (Ri f) := by
  simp [primitive,Ri]
  omega

theorem valid_L (f : Form) (D : Int) (h : valid f D)
    (hp : positive (L f)) : valid (L f) D := by
  obtain ⟨_,hprim,hn⟩ := h
  exact ⟨hp,(L_primitive f).mp hprim,(L_norm f).trans hn⟩

theorem valid_R (f : Form) (D : Int) (h : valid f D)
    (hp : positive (R f)) : valid (R f) D := by
  obtain ⟨_,hprim,hn⟩ := h
  exact ⟨hp,(R_primitive f).mp hprim,(R_norm f).trans hn⟩

theorem valid_Li (f : Form) (D : Int) (h : valid f D)
    (hp : positive (Li f)) : valid (Li f) D := by
  obtain ⟨_,hprim,hn⟩ := h
  exact ⟨hp,(Li_primitive f).mp hprim,(Li_norm f).trans hn⟩

theorem valid_Ri (f : Form) (D : Int) (h : valid f D)
    (hp : positive (Ri f)) : valid (Ri f) D := by
  obtain ⟨_,hprim,hn⟩ := h
  exact ⟨hp,(Ri_primitive f).mp hprim,(Ri_norm f).trans hn⟩

theorem valid_scaleA (f : Form) (D : Int) (h : valid f D) (ha : f.a % 2 = 1) :
    valid (scaleA f) (4*D) := by
  obtain ⟨hp,_,hn⟩ := h
  refine ⟨?_,?_,by rw [scaleA_norm,hn]⟩
  · simp [positive,scaleA] at *
    omega
  · simp [primitive,scaleA,ha]

theorem valid_scaleB (f : Form) (D : Int) (h : valid f D) (hb : f.b % 2 = 1) :
    valid (scaleB f) (4*D) := by
  obtain ⟨hp,_,hn⟩ := h
  refine ⟨?_,?_,by rw [scaleB_norm,hn]⟩
  · simp [positive,scaleB] at *
    omega
  · simp [primitive,scaleB,hb]

theorem valid_unscaleA (f : Form) (D : Int) (h : valid f (4*D)) (ha : A f) :
    valid (unscaleA f) D ∧ (unscaleA f).a % 2 = 1 ∧ scaleA (unscaleA f) = f := by
  obtain ⟨hp,hprim,hn⟩ := h
  have h4 : N f % 4 = 0 := by omega
  have hi := A_scale_inverse f h4 ha
  have hh := scaleA_norm (unscaleA f)
  rw [hi,hn] at hh
  have hdiv := A_divisibility f h4 ha
  obtain ⟨ha,hb⟩ := ha
  refine ⟨⟨?_,?_,by omega⟩,?_,hi⟩
  · simp [positive,unscaleA] at *
    omega
  · simp [primitive,unscaleA,ha]
  · simpa [unscaleA] using ha

theorem valid_unscaleB (f : Form) (D : Int) (h : valid f (4*D)) (hb : B f) :
    valid (unscaleB f) D ∧ (unscaleB f).b % 2 = 1 ∧ scaleB (unscaleB f) = f := by
  obtain ⟨hp,hprim,hn⟩ := h
  have h4 : N f % 4 = 0 := by omega
  have hi := B_scale_inverse f h4 hb
  have hh := scaleB_norm (unscaleB f)
  rw [hi,hn] at hh
  have hdiv := B_divisibility f h4 hb
  obtain ⟨ha,hb⟩ := hb
  refine ⟨⟨?_,?_,by omega⟩,?_,hi⟩
  · simp [positive,unscaleB] at *
    omega
  · simp [primitive,unscaleB,hb]
  · simpa [unscaleB] using hb

theorem complete_lift (f : Form) (D : Int) (h : valid f (4*D)) :
    (∃ p : Form, valid p D ∧ p.a % 2 = 1 ∧ f = scaleA p) ∨
    (∃ p : Form, valid p D ∧ p.b % 2 = 1 ∧ f = scaleB p) ∨
    (∃ p : Form, valid p D ∧ p.a % 2 = 1 ∧ f = L (scaleA p)) ∨
    (∃ p : Form, valid p D ∧ p.b % 2 = 1 ∧ f = R (scaleB p)) ∨
    (odd f ∧ f.a - 2*f.u - f.b = 0) := by
  have h2 : N f % 2 = 0 := by have := h.2.2; omega
  rcases primitive_parity f h2 h.2.1 with hO|hA|hB
  · rcases predecessor_split f h.1 with hl|hr|hz
    · obtain ⟨hv,ha,he⟩ := valid_unscaleA (Li f) D (valid_Li f (4*D) h hl.1)
          (O_predecessor_A f h2 hO.1)
      right; right; left
      exact ⟨unscaleA (Li f),hv,ha,by rw [he,L_Li]⟩
    · obtain ⟨hv,hb,he⟩ := valid_unscaleB (Ri f) D (valid_Ri f (4*D) h hr.1)
          (O_predecessor_B f h2 hO.1)
      right; right; right; left
      exact ⟨unscaleB (Ri f),hv,hb,by rw [he,R_Ri]⟩
    · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hO.1,hz.1⟩)))
  · obtain ⟨hv,ha,he⟩ := valid_unscaleA f D h hA.1
    exact Or.inl ⟨unscaleA f,hv,ha,he.symm⟩
  · obtain ⟨hv,hb,he⟩ := valid_unscaleB f D h hB.1
    exact Or.inr (Or.inl ⟨unscaleB f,hv,hb,he.symm⟩)

theorem lift_A_inj (p q : Form) : scaleA p = scaleA q → p = q := by
  intro h
  have := congrArg unscaleA h
  simpa only [scaleA_left_inverse] using this

theorem lift_B_inj (p q : Form) : scaleB p = scaleB q → p = q := by
  intro h
  have := congrArg unscaleB h
  simpa only [scaleB_left_inverse] using this

theorem lift_LA_inj (p q : Form) : L (scaleA p) = L (scaleA q) → p = q := by
  intro h
  apply lift_A_inj
  have := congrArg Li h
  simpa only [Li_L] using this

theorem lift_RB_inj (p q : Form) : R (scaleB p) = R (scaleB q) → p = q := by
  intro h
  apply lift_B_inj
  have := congrArg Ri h
  simpa only [Ri_R] using this

theorem lift_LA_RB_disjoint (p q : Form)
    (hp : positive p) (hq : positive q) :
    L (scaleA p) ≠ R (scaleB q) := by
  intro h
  have h1 := congrArg Li h
  rw [Li_L] at h1
  have h2 : positive (Li (L (scaleA p))) := by
    rw [Li_L]
    simp [positive,scaleA] at *
    omega
  have h3 : positive (Ri (L (scaleA p))) := by
    rw [h,Ri_R]
    simp [positive,scaleB] at *
    omega
  have : positive (L (scaleA p)) := by
    simp [positive,scaleA,L] at *
    have hh := congrArg Form.b h
    simp [L,R,scaleA,scaleB] at hh
    omega
  rcases predecessor_split (L (scaleA p)) this with hh|hh|hh
  · exact hh.2 h3
  · exact hh.2 h2
  · exact hh.2.1 h2

#print axioms complete_lift
#print axioms lift_A_RR
#print axioms lift_A_RL
#print axioms lift_B_LR
#print axioms turn_RL_nonO
#print axioms A_divisibility
#print axioms source_square
#print axioms lift_LA_RB_disjoint
#print axioms L_odd_edge
#print axioms R_no_two_O

end DyadicRuns27
