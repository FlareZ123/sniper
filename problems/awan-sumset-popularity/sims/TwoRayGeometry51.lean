import Lean

/-! Literal five-coordinate relations and composition edges for Awan Q1.
    Integer heights and weights are used to avoid truncating subtraction.
    No Mathlib or external axioms. The analytic counting theorems are not
    asserted here. -/
namespace TwoRayGeometry51

structure V where
  x1 : Int
  x2 : Int
  x3 : Int
  x4 : Int
  x5 : Int
  deriving DecidableEq, Repr

def zero : V := ⟨0,0,0,0,0⟩
def add (u v : V) : V := ⟨u.x1+v.x1,u.x2+v.x2,u.x3+v.x3,u.x4+v.x4,u.x5+v.x5⟩
def sub (u v : V) : V := ⟨u.x1-v.x1,u.x2-v.x2,u.x3-v.x3,u.x4-v.x4,u.x5-v.x5⟩
def smul (k : Int) (u : V) : V := ⟨k*u.x1,k*u.x2,k*u.x3,k*u.x4,k*u.x5⟩
def total (u : V) : Int := u.x1+u.x2+u.x3+u.x4+u.x5
def dot (u v : V) : Int := u.x1*v.x1+u.x2*v.x2+u.x3*v.x3+u.x4*v.x4+u.x5*v.x5
def pos (x : Int) : Int := if 0 ≤ x then x else 0
def wt (u : V) : Int := pos u.x1+pos u.x2+pos u.x3+pos u.x4+pos u.x5
def negativePart (u : V) : V := ⟨pos (-u.x1),pos (-u.x2),pos (-u.x3),pos (-u.x4),pos (-u.x5)⟩
def nonnegative (u : V) : Prop := 0 ≤ u.x1 ∧ 0 ≤ u.x2 ∧ 0 ≤ u.x3 ∧ 0 ≤ u.x4 ∧ 0 ≤ u.x5
def positive (u : V) : Prop := 0 < u.x1 ∧ 0 < u.x2 ∧ 0 < u.x3 ∧ 0 < u.x4 ∧ 0 < u.x5
def comp (h : Int) (u : V) : Prop := nonnegative u ∧ total u = h
def rel (A z : V) : Prop := total z = 0 ∧ dot z A = 0
def active (h : Int) (A z : V) : Prop := z ≠ zero ∧ rel A z ∧ wt z ≤ h
def distinct (A : V) : Prop := A.x1 ≠ A.x2 ∧ A.x1 ≠ A.x3 ∧ A.x1 ≠ A.x4 ∧ A.x1 ≠ A.x5 ∧
  A.x2 ≠ A.x3 ∧ A.x2 ≠ A.x4 ∧ A.x2 ≠ A.x5 ∧ A.x3 ≠ A.x4 ∧ A.x3 ≠ A.x5 ∧ A.x4 ≠ A.x5

@[simp] theorem pos_nonneg (x : Int) : 0 ≤ pos x := by unfold pos; split <;> omega

theorem le_pos (x : Int) : x ≤ pos x := by unfold pos; split <;> omega

theorem pos_sub_neg (x : Int) : pos x - pos (-x) = x := by unfold pos; split <;> split <;> omega

theorem weight_negative (z : V) (hz : total z = 0) : total (negativePart z) = wt z := by
  have p1 := pos_sub_neg z.x1
  have p2 := pos_sub_neg z.x2
  have p3 := pos_sub_neg z.x3
  have p4 := pos_sub_neg z.x4
  have p5 := pos_sub_neg z.x5
  simp only [total, negativePart, wt] at *
  omega

theorem pos_sub_le (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) : pos (y-x) ≤ y := by unfold pos; split <;> omega

-- Literal differences of degree-h compositions have positive mass at most h.
theorem difference_weight (h : Int) (x y : V) (hx : comp h x) (hy : comp h y) :
    wt (sub y x) ≤ h := by
  obtain ⟨⟨hx1,hx2,hx3,hx4,hx5⟩,hxt⟩ := hx
  obtain ⟨⟨hy1,hy2,hy3,hy4,hy5⟩,hyt⟩ := hy
  have p1 := pos_sub_le x.x1 y.x1 hx1 hy1
  have p2 := pos_sub_le x.x2 y.x2 hx2 hy2
  have p3 := pos_sub_le x.x3 y.x3 hx3 hy3
  have p4 := pos_sub_le x.x4 y.x4 hx4 hy4
  have p5 := pos_sub_le x.x5 y.x5 hx5 hy5
  simp only [wt,sub,total] at *
  omega

theorem difference_relation (A x y : V) (h : Int) (hx : comp h x) (hy : comp h y)
    (heq : dot x A = dot y A) : rel A (sub y x) := by
  have hx' := hx.2
  have hy' := hy.2
  simp only [rel,total,sub,dot] at *
  constructor <;> grind

theorem edge_coordinate (x z : Int) :
    (0 ≤ x ∧ 0 ≤ x+z) ↔ 0 ≤ x-pos (-z) := by
  unfold pos; split <;> omega

-- Exact coordinatewise bijection for oriented primitive (or other) steps.
-- The inverse is add w (negativePart z); the two translations are inverse.
theorem edge_start_iff (h : Int) (x z : V) (hz : total z=0) :
    (comp h x ∧ comp h (add x z)) ↔ comp (h-wt z) (sub x (negativePart z)) := by
  have hn := weight_negative z hz
  have e1 := edge_coordinate x.x1 z.x1
  have e2 := edge_coordinate x.x2 z.x2
  have e3 := edge_coordinate x.x3 z.x3
  have e4 := edge_coordinate x.x4 z.x4
  have e5 := edge_coordinate x.x5 z.x5
  simp only [comp,nonnegative,total,add,sub,negativePart] at *
  omega

theorem translate_inverse (x z : V) : add (sub x z) z = x ∧ sub (add x z) z = x := by
  cases x; cases z; simp [add,sub]

-- Conversely every integer relation of weight <= h is a literal difference.
theorem relation_realized (A z : V) (h : Int) (hz : rel A z) (hw : wt z ≤ h) :
    ∃ x y : V, comp h x ∧ comp h y ∧ dot x A = dot y A ∧ sub y x = z := by
  let w : V := ⟨h-wt z,0,0,0,0⟩
  let x := add w (negativePart z)
  let y := add x z
  have hwc : comp (h-wt z) w := by simp [comp,nonnegative,total,w]; omega
  have hinv := (translate_inverse w (negativePart z)).2
  have hc : comp h x ∧ comp h y := by
    apply (edge_start_iff h x z hz.1).2
    change comp (h-wt z) (sub (add w (negativePart z)) (negativePart z))
    rw [hinv]; exact hwc
  refine ⟨x,y,hc.1,hc.2,?_,?_⟩
  · have hd := hz.2
    simp only [y,dot,add] at *
    grind
  · change sub (add x z) x = z
    cases x; cases z; simp [sub,add] <;> omega

-- The literal collision condition (not merely an auxiliary polynomial).
theorem literal_collision_iff (A z : V) (h : Int) :
    active h A z ↔ ∃ x y : V, comp h x ∧ comp h y ∧ dot x A = dot y A ∧ sub y x = z ∧ z ≠ zero := by
  constructor
  · rintro ⟨hn,hr,hw⟩
    obtain ⟨x,y,hx,hy,he,hd⟩ := relation_realized A z h hr hw
    exact ⟨x,y,hx,hy,he,hd,hn⟩
  · rintro ⟨x,y,hx,hy,he,hd,hn⟩
    refine ⟨hn,?_,?_⟩
    · rw [←hd]; exact difference_relation A x y h hx hy he
    · rw [←hd]; exact difference_weight h x y hx hy

-- A weighted two-coordinate bound, using positive and negative mass separately.
theorem two_coordinate_bound (h a b x y : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hah : a ≤ h) (hbh : b ≤ h) (hh : 0 ≤ h)
    (hp : pos x + pos y ≤ h) (hn : pos (-x) + pos (-y) ≤ h) :
    -(h*h) ≤ a*x+b*y ∧ a*x+b*y ≤ h*h := by
  have px := le_pos x
  have py := le_pos y
  have nx := le_pos (-x)
  have ny := le_pos (-y)
  have ap := Int.mul_le_mul_of_nonneg_left px ha
  have bp := Int.mul_le_mul_of_nonneg_left py hb
  have an := Int.mul_le_mul_of_nonneg_left nx ha
  have bn := Int.mul_le_mul_of_nonneg_left ny hb
  have ap' := Int.mul_le_mul_of_nonneg_right hah (pos_nonneg x)
  have bp' := Int.mul_le_mul_of_nonneg_right hbh (pos_nonneg y)
  have an' := Int.mul_le_mul_of_nonneg_right hah (pos_nonneg (-x))
  have bn' := Int.mul_le_mul_of_nonneg_right hbh (pos_nonneg (-y))
  have ph := Int.mul_le_mul_of_nonneg_left hp hh
  have nh := Int.mul_le_mul_of_nonneg_left hn hh
  rw [Int.mul_add] at ph nh
  rw [Int.mul_neg] at an bn
  omega

-- Consecutive coefficients separate the two projected relations.
theorem consecutive_separate (U p q : Int) (hU : 0 < U)
    (hq1 : -U < q) (hq2 : q < U) (he : U*p+(U+1)*q=0) : p=0 ∧ q=0 := by
  have he' : U*(p+q)+q=0 := by grind
  have hpq : p+q=0 := by
    by_cases hz : p+q=0
    · exact hz
    · have hc : p+q ≤ -1 ∨ 1 ≤ p+q := by omega
      rcases hc with hneg|hpos
      · have hmul := Int.mul_le_mul_of_nonneg_left hneg (Int.le_of_lt hU)
        simp at hmul
        omega
      · have hmul := Int.mul_le_mul_of_nonneg_left hpos (Int.le_of_lt hU)
        simp at hmul
        omega
  rw [hpq,Int.mul_zero] at he'
  omega

-- Critic's explicit two-ray construction, with arbitrary admissible s,t,h.
def d (s : Int) : V := ⟨s-1,-s,1,0,0⟩
def e (t : Int) : V := ⟨0,0,1,t-1,-t⟩
def U (h : Int) : Int := h*h+1
def W (h : Int) : Int := h*h+2
def A (h s t : Int) : V :=
  let c := s*U h+1
  ⟨c-s*U h,c-(s-1)*U h,c,c+t*W h,c+(t-1)*W h⟩

theorem construction_distinct (h s t : Int) (hh : 2 ≤ h) (hs : 2 ≤ s) (ht : 2 ≤ t) :
    distinct (A h s t) ∧ positive (A h s t) := by
  have hh0 : 0 ≤ h*h := Int.mul_nonneg (by omega) (by omega)
  have hu : 0 < U h := by unfold U; omega
  have hv : 0 < W h := by unfold W; omega
  have su : 0 < s*U h := Int.mul_pos (by omega) hu
  have su' : 0 < (s-1)*U h := Int.mul_pos (by omega) hu
  have tv : 0 < t*W h := Int.mul_pos (by omega) hv
  have tv' : 0 < (t-1)*W h := Int.mul_pos (by omega) hv
  have du : s*U h-(s-1)*U h=U h := by grind
  have dv : t*W h-(t-1)*W h=W h := by grind
  constructor
  · simp only [distinct,A]
    omega
  · simp only [positive,A]; omega

theorem construction_generators (h s t : Int) (hs : 2 ≤ s) (ht : 2 ≤ t) :
    rel (A h s t) (d s) ∧ rel (A h s t) (e t) ∧ wt (d s)=s ∧ wt (e t)=t := by
  have hs' : 0 ≤ s-1 := by omega
  have hs'' : ¬0 ≤ -s := by omega
  have ht' : 0 ≤ t-1 := by omega
  have ht'' : ¬0 ≤ -t := by omega
  constructor
  · simp [rel,total,dot,d,A] <;> grind
  constructor
  · simp [rel,total,dot,e,A] <;> grind
  constructor
  · simp [wt,d,pos]; omega
  · simp [wt,e,pos]; omega

-- Every active literal relation of the constructed tuple lies in the
-- integer span (not only the rational span) of the two generators.
theorem construction_span (h s t : Int) (hh : 2 ≤ h) (hs : 2 ≤ s) (hst : s ≤ t) (ht : t ≤ h)
    (z : V) (hz : rel (A h s t) z) (hw : wt z ≤ h) :
    ∃ l n : Int, z = add (smul l (d s)) (smul n (e t)) := by
  have hn := weight_negative z hz.1
  have n1 := pos_nonneg z.x1; have n2 := pos_nonneg z.x2; have n3 := pos_nonneg z.x3
  have n4 := pos_nonneg z.x4; have n5 := pos_nonneg z.x5
  have m1 := pos_nonneg (-z.x1); have m2 := pos_nonneg (-z.x2); have m3 := pos_nonneg (-z.x3)
  have m4 := pos_nonneg (-z.x4); have m5 := pos_nonneg (-z.x5)
  simp only [total,negativePart,wt] at hn hw
  have bound := two_coordinate_bound h t (t-1) z.x4 z.x5 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  let p := -s*z.x1-(s-1)*z.x2
  let q := t*z.x4+(t-1)*z.x5
  have dotzero := hz.2
  have sumzero := hz.1
  simp only [dot,A,total] at dotzero sumzero
  have he : U h*p+(U h+1)*q=0 := by
    simp only [p,q,U,W] at *
    grind
  have hu0 : 0 ≤ h*h := Int.mul_nonneg (by omega) (by omega)
  have hu : 0 < U h := by unfold U; omega
  have pq := consecutive_separate (U h) p q hu (by simp only [U,q]; omega) (by simp only [U,q]; omega) he
  have hp := pq.1; have hq := pq.2
  simp only [p,q] at hp hq
  refine ⟨-(z.x1+z.x2),-(z.x4+z.x5),?_⟩
  cases z with
  | mk z1 z2 z3 z4 z5 =>
    simp only [add,smul,d,e] at *
    congr 1 <;> grind

-- A mixed integer combination has weight at least s+t-1.
theorem mixed_weight (s t l n : Int) (hs : 2 ≤ s) (ht : 2 ≤ t) (hl : l ≠ 0) (hn : n ≠ 0) :
    s+t-1 ≤ wt (add (smul l (d s)) (smul n (e t))) := by
  have hs' : 0 ≤ s-1 := by omega
  have ht' : 0 ≤ t-1 := by omega
  have pl : l ≥ 1 ∨ l ≤ -1 := by omega
  have pn : n ≥ 1 ∨ n ≤ -1 := by omega
  simp only [wt,add,smul,d,e,Int.mul_zero,Int.mul_one,Int.zero_add,Int.add_zero]
  rcases pl with lp|lm <;> rcases pn with np|nm
  · have p1 := Int.mul_le_mul_of_nonneg_right lp hs'
    have p4 := Int.mul_le_mul_of_nonneg_right np ht'
    have a1 := le_pos (l*(s-1)); have a3 := le_pos (l+n); have a4 := le_pos (n*(t-1))
    have a2 := pos_nonneg (l*(-s)); have a5 := pos_nonneg (n*(-t))
    simp at p1 p4
    omega
  · have p1 := Int.mul_le_mul_of_nonneg_right lp hs'
    have p5 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ -n by omega) (show 0 ≤ t by omega)
    have a1 := le_pos (l*(s-1)); have a5 := le_pos (n*(-t))
    have a2 := pos_nonneg (l*(-s)); have a3 := pos_nonneg (l+n); have a4 := pos_nonneg (n*(t-1))
    simp at p1 p5
    rw [Int.neg_mul] at p5
    simp only [Int.mul_neg] at a2 a5 ⊢
    omega
  · have p2 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ -l by omega) (show 0 ≤ s by omega)
    have p4 := Int.mul_le_mul_of_nonneg_right np ht'
    have a2 := le_pos (l*(-s)); have a4 := le_pos (n*(t-1))
    have a1 := pos_nonneg (l*(s-1)); have a3 := pos_nonneg (l+n); have a5 := pos_nonneg (n*(-t))
    simp at p2 p4
    rw [Int.neg_mul] at p2
    simp only [Int.mul_neg] at a2 a5 ⊢
    omega
  · have p2 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ -l by omega) (show 0 ≤ s by omega)
    have p5 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ -n by omega) (show 0 ≤ t by omega)
    have a2 := le_pos (l*(-s)); have a5 := le_pos (n*(-t))
    have a1 := pos_nonneg (l*(s-1)); have a3 := pos_nonneg (l+n); have a4 := pos_nonneg (n*(t-1))
    simp at p2 p5
    rw [Int.neg_mul] at p2 p5
    simp only [Int.mul_neg] at a2 a5 ⊢
    omega

-- Literal construction theorem: both generators are active and every
-- nonzero degree-h collision vector is an integral multiple of one of them.
theorem construction_exact (h s t : Int) (hh : 2 ≤ h) (hs : 2 ≤ s) (hst : s ≤ t) (ht : t ≤ h)
    (hg : h+2 ≤ s+t) :
    distinct (A h s t) ∧ positive (A h s t) ∧ active h (A h s t) (d s) ∧ active h (A h s t) (e t) ∧
    wt (d s)=s ∧ wt (e t)=t ∧
    (∀ z : V, active h (A h s t) z → (∃ l : Int, z=smul l (d s)) ∨ (∃ n : Int, z=smul n (e t))) := by
  obtain ⟨hd,he,hwd,hwe⟩ := construction_generators h s t hs (by omega)
  have hdne : d s ≠ zero := by
    intro H; have H3 := congrArg V.x3 H; simp [d,zero] at H3
  have hene : e t ≠ zero := by
    intro H; have H3 := congrArg V.x3 H; simp [e,zero] at H3
  obtain ⟨ha,hapos⟩ := construction_distinct h s t hh hs (by omega)
  refine ⟨ha,hapos,⟨hdne,hd,by omega⟩,⟨hene,he,by omega⟩,hwd,hwe,?_⟩
  intro z hz
  obtain ⟨l,n,hz'⟩ := construction_span h s t hh hs hst ht z hz.2.1 hz.2.2
  by_cases hl : l=0
  · right; refine ⟨n,?_⟩; rw [hz',hl]; cases (e t); simp [add,smul]
  by_cases hn : n=0
  · left; refine ⟨l,?_⟩; rw [hz',hn]; cases (d s); simp [add,smul]
  have hmix := mixed_weight s t l n hs (by omega) hl hn
  have hw := hz.2.2; rw [hz'] at hw
  omega

-- No nontrivial integer relation between the two displayed directions;
-- coordinate 3 = 1 also makes each of them primitive.
theorem construction_independent (s t l n : Int) (hs : 2 ≤ s) (ht : 2 ≤ t)
    (hz : add (smul l (d s)) (smul n (e t)) = zero) : l=0 ∧ n=0 := by
  have h2 := congrArg V.x2 hz
  have h5 := congrArg V.x5 hz
  simp [add,smul,d,e,zero] at h2 h5
  constructor
  · rcases Int.mul_eq_zero.mp h2 with h|h <;> omega
  · rcases Int.mul_eq_zero.mp h5 with h|h <;> omega

theorem unit_coordinate_primitive (s t : Int) : (d s).x3=1 ∧ (e t).x3=1 := by exact ⟨rfl,rfl⟩

-- Necessary side: distinct coordinates rule out a nonzero relation with
-- support <= 2. Thus two such relations overlap among the five coordinates.
def nz (x : Int) : Int := if x=0 then 0 else 1
def support (u : V) : Int := nz u.x1+nz u.x2+nz u.x3+nz u.x4+nz u.x5

theorem pair_no_relation (a b x y : Int) (hab : a ≠ b)
    (hs : x+y=0) (hd : x*a+y*b=0) : x=0 ∧ y=0 := by
  have hz : x*(a-b)=0 := by grind
  rcases Int.mul_eq_zero.mp hz with hx|hx <;> omega

theorem support_ge_three (A z : V) (ha : distinct A) (hn : z ≠ zero) (hr : rel A z) :
    3 ≤ support z := by
  cases A with
  | mk a1 a2 a3 a4 a5 =>
    cases z with
    | mk z1 z2 z3 z4 z5 =>
      simp only [distinct,zero,rel,total,dot,support] at *
      obtain ⟨h12,h13,h14,h15,h23,h24,h25,h34,h35,h45⟩ := ha
      obtain ⟨hs,hd⟩ := hr
      by_cases h1 : z1=0 <;> by_cases h2 : z2=0 <;> by_cases h3 : z3=0 <;>
        by_cases h4 : z4=0 <;> by_cases h5 : z5=0 <;>
        simp [nz,h1,h2,h3,h4,h5] at hs hd hn ⊢ <;> try omega
      all_goals first
        | have p := pair_no_relation a1 a2 z1 z2 h12 hs hd; omega
        | have p := pair_no_relation a1 a3 z1 z3 h13 hs hd; omega
        | have p := pair_no_relation a1 a4 z1 z4 h14 hs hd; omega
        | have p := pair_no_relation a1 a5 z1 z5 h15 hs hd; omega
        | have p := pair_no_relation a2 a3 z2 z3 h23 hs hd; omega
        | have p := pair_no_relation a2 a4 z2 z4 h24 hs hd; omega
        | have p := pair_no_relation a2 a5 z2 z5 h25 hs hd; omega
        | have p := pair_no_relation a3 a4 z3 z4 h34 hs hd; omega
        | have p := pair_no_relation a3 a5 z3 z5 h35 hs hd; omega
        | have p := pair_no_relation a4 a5 z4 z5 h45 hs hd; omega

def absI (x : Int) : Int := if 0 ≤ x then x else -x
def absSum (u : V) : Int := absI u.x1+absI u.x2+absI u.x3+absI u.x4+absI u.x5
def overlap (u v : V) : Int := min (absI u.x1) (absI v.x1) + min (absI u.x2) (absI v.x2) +
  min (absI u.x3) (absI v.x3) + min (absI u.x4) (absI v.x4) + min (absI u.x5) (absI v.x5)

theorem abs_pos (x : Int) : absI x = pos x+pos (-x) := by
  unfold absI pos; split <;> split <;> omega

theorem abs_weight (z : V) (hz : total z=0) : absSum z=2*wt z := by
  have hn := weight_negative z hz
  have a1 := abs_pos z.x1; have a2 := abs_pos z.x2; have a3 := abs_pos z.x3
  have a4 := abs_pos z.x4; have a5 := abs_pos z.x5
  simp only [absSum,negativePart,total,wt] at *
  omega

theorem scalar_support (x : Int) : nz x ≤ absI x := by
  unfold nz absI; split <;> split <;> omega

theorem scalar_shared (x y : Int) : nz x+nz y ≤ 1+min (absI x) (absI y) := by
  unfold nz absI; simp only [Int.min_def]; split <;> split <;> split <;> split <;> split <;> omega

theorem scalar_overlap (x y : Int) :
    absI (x+y)+absI (x-y)=2*(absI x+absI y-min (absI x) (absI y)) := by
  unfold absI
  split <;> split <;> split <;> split <;> simp only [Int.min_def] <;> split <;> omega

theorem shared_support (u v : V) (hu : 3≤support u) (hv : 3≤support v) : 1≤overlap u v := by
  have h1 := scalar_shared u.x1 v.x1; have h2 := scalar_shared u.x2 v.x2
  have h3 := scalar_shared u.x3 v.x3; have h4 := scalar_shared u.x4 v.x4
  have h5 := scalar_shared u.x5 v.x5
  simp only [support,overlap] at *
  omega

theorem weight_ge_two (z : V) (hz : total z=0) (hs : 3≤support z) : 2≤wt z := by
  have ha := abs_weight z hz
  have h1 := scalar_support z.x1; have h2 := scalar_support z.x2
  have h3 := scalar_support z.x3; have h4 := scalar_support z.x4; have h5 := scalar_support z.x5
  simp only [support,absSum] at *
  omega

theorem join_identity (u v : V) (hu : total u=0) (hv : total v=0) :
    wt (add u v)+wt (sub u v)=2*(wt u+wt v)-overlap u v := by
  have hplus : total (add u v)=0 := by simp only [total,add] at *; omega
  have hminus : total (sub u v)=0 := by simp only [total,sub] at *; omega
  have a := abs_weight u hu; have b := abs_weight v hv
  have c := abs_weight (add u v) hplus; have d' := abs_weight (sub u v) hminus
  have h1 := scalar_overlap u.x1 v.x1; have h2 := scalar_overlap u.x2 v.x2
  have h3 := scalar_overlap u.x3 v.x3; have h4 := scalar_overlap u.x4 v.x4
  have h5 := scalar_overlap u.x5 v.x5
  simp only [absSum,add,sub,overlap] at *
  omega

def independent (u v : V) : Prop := ∀ l n : Int, add (smul l u) (smul n v)=zero → l=0 ∧ n=0

def cover (h : Int) (A u v : V) : Prop :=
  ∀ z : V, active h A z → (∃ l : Int, z=smul l u) ∨ (∃ n : Int, z=smul n v)

theorem mix_not_line (u v : V) (hi : independent u v) (l n : Int) (hl : l≠0) (hn : n≠0) :
    (add (smul l u) (smul n v)) ≠ zero ∧
    (∀ k : Int, add (smul l u) (smul n v) ≠ smul k u) ∧
    (∀ k : Int, add (smul l u) (smul n v) ≠ smul k v) := by
  constructor
  · intro he; exact hn (hi l n he).2
  constructor
  · intro k he
    have he' : add (smul (l-k) u) (smul n v)=zero := by
      cases u; cases v; simp [add,smul,zero] at *; repeat' constructor <;> grind
    exact hn (hi (l-k) n he').2
  · intro k he
    have he' : add (smul l u) (smul (n-k) v)=zero := by
      cases u; cases v; simp [add,smul,zero] at *; repeat' constructor <;> grind
    exact hl (hi l (n-k) he').1

theorem mix_relation (A u v : V) (hu : rel A u) (hv : rel A v) (l n : Int) :
    rel A (add (smul l u) (smul n v)) := by
  simp only [rel,total,dot,add,smul] at *
  constructor <;> grind

theorem mixed_inactive (h : Int) (A u v : V) (hu : rel A u) (hv : rel A v)
    (hi : independent u v) (hc : cover h A u v) (l n : Int) (hl : l≠0) (hn : n≠0) :
    h < wt (add (smul l u) (smul n v)) := by
  obtain ⟨hne,hnotu,hnotv⟩ := mix_not_line u v hi l n hl hn
  by_cases hw : wt (add (smul l u) (smul n v))≤h
  · rcases hc _ ⟨hne,mix_relation A u v hu hv l n,hw⟩ with ⟨k,hk⟩|⟨k,hk⟩
    · exact False.elim (hnotu k hk)
    · exact False.elim (hnotv k hk)
  · omega

theorem join_forms (u v : V) : add (smul 1 u) (smul 1 v)=add u v ∧
    add (smul 1 u) (smul (-1) v)=sub u v := by
  cases u; cases v; simp [add,sub,smul] <;> grind

-- Exact-domain necessity, with literal integer-linear independence and a
-- cover of every nonzero active relation by the two integer directions.
theorem two_ray_necessity (h : Int) (A u v : V) (ha : distinct A)
    (hu : active h A u) (hv : active h A v) (hi : independent u v) (hc : cover h A u v) :
    2≤wt u ∧ 2≤wt v ∧ h+2≤wt u+wt v := by
  have su := support_ge_three A u ha hu.1 hu.2.1
  have sv := support_ge_three A v ha hv.1 hv.2.1
  have uu := weight_ge_two u hu.2.1.1 su
  have vv := weight_ge_two v hv.2.1.1 sv
  have ov := shared_support u v su sv
  have id := join_identity u v hu.2.1.1 hv.2.1.1
  have hp := mixed_inactive h A u v hu.2.1 hv.2.1 hi hc 1 1 (by decide) (by decide)
  have hm := mixed_inactive h A u v hu.2.1 hv.2.1 hi hc 1 (-1) (by decide) (by decide)
  rw [(join_forms u v).1] at hp
  rw [(join_forms u v).2] at hm
  omega

-- A unit coordinate gives actual primitive integer content.
def primitive (v : V) : Prop := ∀ k : Int, ∀ u : V, v=smul k u → k=1 ∨ k=-1

theorem primitive_unit (v : V) (hv : v.x3=1) : primitive v := by
  intro k u he
  have he3 := congrArg V.x3 he
  simp only [smul,hv] at he3
  by_cases hk : 0≤k
  · left; exact Int.eq_one_of_mul_eq_one_right hk he3.symm
  · right
    have hh : (-k)*(-u.x3)=1 := by grind
    have hk' : 0≤-k := by omega
    have h := Int.eq_one_of_mul_eq_one_right hk' hh
    omega

-- A complete formal realizability equivalence in the literal five-vector model.
theorem exact_domain (h s t : Int) (hh : 2≤h) (hst : s≤t) (ht : t≤h) :
    (∃ A u v : V, distinct A ∧ positive A ∧ active h A u ∧ active h A v ∧
      wt u=s ∧ wt v=t ∧ primitive u ∧ primitive v ∧ independent u v ∧ cover h A u v) ↔
    2≤s ∧ h+2≤s+t := by
  constructor
  · rintro ⟨A,u,v,ha,hpos,hu,hv,hsw,htw,hpu,hpv,hi,hc⟩
    have h := two_ray_necessity h A u v ha hu hv hi hc
    omega
  · rintro ⟨hs,hg⟩
    obtain ⟨ha,hpos,hu,hv,hsw,htw,hc⟩ := construction_exact h s t hh hs hst ht hg
    refine ⟨A h s t,d s,e t,ha,hpos,hu,hv,hsw,htw,primitive_unit _ rfl,primitive_unit _ rfl,?_,hc⟩
    intro l n he
    exact construction_independent s t l n hs (by omega) he

-- A collision fiber cannot contain nonzero displacements on both lines.
theorem fiber_no_mixed (h : Int) (A u v x y z : V)
    (hu : rel A u) (hv : rel A v) (hi : independent u v) (hc : cover h A u v)
    (hy : comp h y) (hz : comp h z) (l n : Int) (hl : l≠0) (hn : n≠0)
    (hxy : sub y x=smul l u) (hxz : sub z x=smul n v) : False := by
  have hh : sub z y=add (smul (-l) u) (smul n v) := by
    cases x; cases y; cases z; cases u; cases v
    simp [sub,add,smul] at *
    repeat' constructor <;> grind
  have hw := difference_weight h y z hy hz
  rw [hh] at hw
  have hm := mixed_inactive h A u v hu hv hi hc (-l) n (by omega) hn
  omega

-- All intermediate integer steps between nonnegative endpoints are nonnegative.
theorem interpolate_coordinate (x d j k : Int) (hx : 0≤x) (hxk : 0≤x+k*d)
    (hj : 0≤j) (hjk : j≤k) : 0≤x+j*d := by
  by_cases hd : 0≤d
  · have hm := Int.mul_nonneg hj hd; omega
  · have hm := Int.mul_le_mul_of_nonneg_right hjk (show 0≤-d by omega)
    simp only [Int.mul_neg] at hm
    omega

theorem fiber_interpolate (h : Int) (A x d : V) (hr : rel A d)
    (j k : Int) (hj : 0≤j) (hjk : j≤k)
    (hx : comp h x) (hk : comp h (add x (smul k d))) :
    comp h (add x (smul j d)) ∧ dot (add x (smul j d)) A = dot x A := by
  have hxt := hx.2; have hdt := hr.1; have hdd := hr.2
  obtain ⟨hx1,hx2,hx3,hx4,hx5⟩ := hx.1
  obtain ⟨hk1,hk2,hk3,hk4,hk5⟩ := hk.1
  constructor
  · constructor
    · exact ⟨interpolate_coordinate _ _ _ _ hx1 hk1 hj hjk,
        interpolate_coordinate _ _ _ _ hx2 hk2 hj hjk,
        interpolate_coordinate _ _ _ _ hx3 hk3 hj hjk,
        interpolate_coordinate _ _ _ _ hx4 hk4 hj hjk,
        interpolate_coordinate _ _ _ _ hx5 hk5 hj hjk⟩
    · simp only [total,add,smul] at *; grind
  · simp only [dot,add,smul] at *; grind

#print axioms literal_collision_iff
#print axioms edge_start_iff
#print axioms construction_exact
#print axioms construction_independent
#print axioms unit_coordinate_primitive
#print axioms support_ge_three
#print axioms two_ray_necessity
#print axioms exact_domain
#print axioms fiber_no_mixed
#print axioms fiber_interpolate

end TwoRayGeometry51
