import Jenkins63

namespace JenkinsFull63
open Jenkins63

-- Elementary rational inequalities needed to connect the algebraic jet to
-- the original integer-lattice statement. No analysis library is required.
private theorem abs_bounds (a : Rat) : -a.abs ≤ a ∧ a ≤ a.abs := by
  by_cases h : 0 ≤ a
  · rw [Rat.abs_of_nonneg h]; grind
  · rw [Rat.abs_of_nonpos (by grind)]; grind

private theorem abs_le_iff (a M : Rat) : a.abs ≤ M ↔ -M ≤ a ∧ a ≤ M := by
  by_cases h : 0 ≤ a
  · rw [Rat.abs_of_nonneg h]; grind
  · rw [Rat.abs_of_nonpos (by grind)]; grind

private theorem abs_mul (a b : Rat) : (a*b).abs = a.abs*b.abs := by
  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b
  · rw [Rat.abs_of_nonneg ha,Rat.abs_of_nonneg hb,Rat.abs_of_nonneg (Rat.mul_nonneg ha hb)]
  · have hb' : b ≤ 0 := by grind
    have h : a*b ≤ 0 := by
      have := Rat.mul_nonneg ha (show 0 ≤ -b by grind)
      grind
    rw [Rat.abs_of_nonneg ha,Rat.abs_of_nonpos hb',Rat.abs_of_nonpos h]; grind
  · have ha' : a ≤ 0 := by grind
    have h : a*b ≤ 0 := by
      have := Rat.mul_nonneg (show 0 ≤ -a by grind) hb
      grind
    rw [Rat.abs_of_nonpos ha',Rat.abs_of_nonneg hb,Rat.abs_of_nonpos h]; grind
  · have ha' : a ≤ 0 := by grind
    have hb' : b ≤ 0 := by grind
    have h : 0 ≤ a*b := by
      have := Rat.mul_nonneg (show 0 ≤ -a by grind) (show 0 ≤ -b by grind)
      grind
    rw [Rat.abs_of_nonpos ha',Rat.abs_of_nonpos hb',Rat.abs_of_nonneg h]; grind

private theorem abs_add_le (a b : Rat) : (a+b).abs ≤ a.abs+b.abs := by
  apply (abs_le_iff _ _).2
  have ha := abs_bounds a
  have hb := abs_bounds b
  grind

private theorem sq_nonneg (a : Rat) : 0 ≤ a^2 := by
  by_cases h : 0 ≤ a
  · simpa [Rat.pow_succ] using Rat.mul_nonneg h h
  · have hn : 0 ≤ -a := by grind
    have h2 := Rat.mul_nonneg hn hn
    grind

private theorem sq_le_sq (a b : Rat) (ha : a.abs ≤ b) : a^2 ≤ b^2 := by
  have h0 := Rat.abs_nonneg (x := a)
  have h1 := Rat.mul_le_mul_of_nonneg_left ha h0
  have h2 := Rat.mul_le_mul_of_nonneg_right ha (show 0 ≤ b by grind)
  have h3 : a.abs^2 = a^2 := by
    by_cases h : 0 ≤ a
    · rw [Rat.abs_of_nonneg h]
    · rw [Rat.abs_of_nonpos (by grind)]; grind
  grind

private theorem pow_add (a : Rat) (m n : Nat) : a^(m+n) = a^m*a^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ,Rat.pow_succ,ih,Rat.pow_succ,Rat.mul_assoc]

private theorem pow_le_pow (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) (n : Nat) : a^n ≤ b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ,Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right ih ha
    have h2 := Rat.mul_le_mul_of_nonneg_left hab (Rat.pow_nonneg (show 0 ≤ b by grind) (n := n))
    grind

private theorem pow_lt_pow (a b : Rat) (ha : 0 ≤ a) (hab : a < b) (n : Nat) (hn : 0 < n) : a^n < b^n := by
  obtain ⟨m,rfl⟩ : ∃ m, n=m+1 := by exact ⟨n-1,by omega⟩
  rw [Rat.pow_succ,Rat.pow_succ]
  have h1 := Rat.mul_le_mul_of_nonneg_right (pow_le_pow a b ha (by grind) m) ha
  have h2 := Rat.mul_lt_mul_of_pos_left hab (Rat.pow_pos (show 0 < b by grind) (n := m))
  grind

private theorem abs_pow (a : Rat) (n : Nat) : (a^n).abs = a.abs^n := by
  induction n with
  | zero => simp [Rat.pow_zero]; decide
  | succ n ih => rw [Rat.pow_succ,abs_mul,ih,Rat.pow_succ]

private theorem mul_eq_one_inv (z : Rat) (hz : z ≠ 0) : z*z⁻¹ = 1 := Rat.mul_inv_cancel _ hz

-- Uniformly bounded functions on the rational unit interval.
def Bounded (f : Rat → Rat) : Prop := ∃ M : Rat, 0 ≤ M ∧ ∀ x : Rat, x.abs ≤ 1 → (f x).abs ≤ M

private theorem bounded_const (c : Rat) : Bounded (fun _ => c) := ⟨c.abs,Rat.abs_nonneg,fun _ _ => Rat.le_refl⟩
private theorem bounded_id : Bounded (fun x => x) := ⟨1,by decide,fun _ h => h⟩
private theorem bounded_add {f g : Rat → Rat} (hf : Bounded f) (hg : Bounded g) : Bounded (fun x => f x+g x) := by
  obtain ⟨A,hA,hf⟩ := hf
  obtain ⟨B,hB,hg⟩ := hg
  refine ⟨A+B,by grind,?_⟩
  intro x hx
  have h1 := hf x hx
  have h2 := hg x hx
  have h3 := abs_add_le (f x) (g x)
  grind
private theorem bounded_mul {f g : Rat → Rat} (hf : Bounded f) (hg : Bounded g) : Bounded (fun x => f x*g x) := by
  obtain ⟨A,hA,hf⟩ := hf
  obtain ⟨B,hB,hg⟩ := hg
  refine ⟨A*B,Rat.mul_nonneg hA hB,?_⟩
  intro x hx
  rw [abs_mul]
  have h1 := Rat.mul_le_mul_of_nonneg_right (hf x hx) (Rat.abs_nonneg (x := g x))
  have h2 := Rat.mul_le_mul_of_nonneg_left (hg x hx) hA
  grind
private theorem bounded_pow (n : Nat) : Bounded (fun x => x^n) := by
  refine ⟨1,by decide,?_⟩
  intro x hx
  rw [abs_pow]
  have h : (1 : Rat)^n = 1 := by induction n with
    | zero => simp
    | succ n ih => rw [Rat.pow_succ,ih]; simp
  simpa [h] using pow_le_pow x.abs 1 Rat.abs_nonneg hx n

-- Jets carry an actual bounded rational remainder, rather than only formal coefficients.
def eval (j : Jet) (x : Rat) : Rat := j.c0+j.c1*x+j.c2*x^2+j.c3*x^3

def HasJet (f : Rat → Rat) (j : Jet) : Prop :=
  ∃ r : Rat → Rat, Bounded r ∧ ∀ x : Rat, f x = eval j x+x^4*r x

private theorem bounded_eval (j : Jet) : Bounded (eval j) := by
  unfold eval
  exact bounded_add (bounded_add (bounded_add (bounded_const _) (bounded_mul (bounded_const _) bounded_id))
    (bounded_mul (bounded_const _) (bounded_pow 2))) (bounded_mul (bounded_const _) (bounded_pow 3))

private theorem jet_mul {f g : Rat → Rat} {a b : Jet} (hf : HasJet f a) (hg : HasJet g b) :
    HasJet (fun x => f x*g x) (mul a b) := by
  obtain ⟨r,hr,hf⟩ := hf
  obtain ⟨s,hs,hg⟩ := hg
  let c4 := a.c1*b.c3+a.c2*b.c2+a.c3*b.c1
  let c5 := a.c2*b.c3+a.c3*b.c2
  let c6 := a.c3*b.c3
  refine ⟨fun x => c4+c5*x+c6*x^2+eval a x*s x+eval b x*r x+x^4*r x*s x,?_,?_⟩
  · exact bounded_add (bounded_add (bounded_add (bounded_add (bounded_add (bounded_const _) (bounded_mul (bounded_const _) bounded_id))
      (bounded_mul (bounded_const _) (bounded_pow 2))) (bounded_mul (bounded_eval _) hs))
      (bounded_mul (bounded_eval _) hr)) (bounded_mul (bounded_mul (bounded_pow 4) hr) hs)
  · intro x
    dsimp only
    rw [hf x,hg x]
    dsimp [c4,c5,c6,eval,mul]
    grind

private theorem jet_one : HasJet (fun _ => 1) one := by
  refine ⟨fun _ => 0,bounded_const _,?_⟩
  intro x; simp [eval,one]; grind

private theorem jet_quad (a b : Rat) : HasJet (fun x => 1+a*x+b*x^2) (quad a b) := by
  refine ⟨fun _ => 0,bounded_const _,?_⟩
  intro x; simp [eval,quad]; grind

private theorem jet_lin (a : Rat) : HasJet (fun x => 1+a*x) (lin a) := by
  refine ⟨fun _ => 0,bounded_const _,?_⟩
  intro x; simp [eval,lin]; grind

private theorem jet_pair (b r : Rat) :
    HasJet (fun x => (1+x+(b-r^2)*x^2)^2-r^2*x^2) (pair b r) := by
  refine ⟨fun _ => (b-r^2)^2,bounded_const _,?_⟩
  intro x; simp [eval,pair]; grind

-- Divide each side by z^(2t), using x=1/z, v=U/z^2.
def pairN (v x r : Rat) : Rat := (v-r^2*x^2)^2-r^2*x^2

def leftN (v x : Rat) : Nat → Rat
  | 0 => 1
  | 1 => v
  | n+2 => leftN v x n * pairN v x (((n : Rat)+1)/2)

def rightN (x : Rat) : Nat → Rat
  | 0 => 1
  | m+1 => rightN x m * (1-((m : Rat)+1)^2*x^2)

def rightAll (x : Rat) (m : Nat) : Rat := (1+((m : Rat)+1)*x)*rightN x m

theorem left_scale (u z x : Rat) (h : z*x=1) (t : Nat) :
    leftProd u z t*x^(2*t)=leftN (u*x^2) x t := by
  match t with
  | 0 => simp [leftProd,leftN]
  | 1 => simp [leftProd,leftN]
  | n+2 =>
    rw [leftProd,leftN]
    have he : 2*(n+2) = 2*n+4 := by omega
    rw [he,pow_add,←left_scale u z x h n]
    unfold pairN
    have hz : z^2*x^2=1 := by grind
    grind

theorem right_scale (z x : Rat) (h : z*x=1) (m : Nat) :
    rightProd z m*x^(2*m)=rightN x m := by
  induction m with
  | zero => simp [rightProd,rightN]
  | succ m ih =>
    rw [rightProd,rightN]
    have he : 2*(m+1)=2*m+2 := by omega
    rw [he,pow_add,←ih]
    have hz : z^2*x^2=1 := by grind
    grind

theorem scale_equation (u z x : Rat) (h : z*x=1) (m : Nat)
    (he : leftProd u z (m+1)=z*(z+((m : Rat)+1))*rightProd z m) :
    leftN (u*x^2) x (m+1)=rightAll x m := by
  rw [←left_scale u z x h,he,rightAll]
  have he2 : 2*(m+1)=2*m+2 := by omega
  rw [he2,pow_add,←right_scale z x h]
  have hz : z^2*x^2=1 := by grind
  grind

def vertex (b x : Rat) : Rat := 1+x+b*x^2

theorem left_has_jet (b : Rat) (t : Nat) : HasJet (fun x => leftN (vertex b x) x t) (leftJet b t) := by
  match t with
  | 0 => exact jet_one
  | 1 =>
    unfold leftJet
    exact (by simpa [leftN,vertex] using jet_quad 1 b)
  | n+2 =>
    rw [leftJet]
    have h := jet_mul (left_has_jet b n) (jet_pair b (((n : Rat)+1)/2))
    have eq : (fun x => leftN (vertex b x) x (n+2)) =
        (fun x => leftN (vertex b x) x n * ( (1+x+(b-(((n : Rat)+1)/2)^2)*x^2)^2-(((n : Rat)+1)/2)^2*x^2)) := by
      funext x; simp [leftN,pairN,vertex]; grind
    rw [eq]; exact h

theorem right_has_jet (m : Nat) : HasJet (fun x => rightN x m) (rightInterior m) := by
  induction m with
  | zero => exact jet_one
  | succ m ih =>
    rw [rightInterior]
    have h := jet_mul ih (jet_quad 0 (-((m : Rat)+1)^2))
    have eq : (fun x => rightN x (m+1)) = (fun x => rightN x m*(1+0*x+(-((m : Rat)+1)^2)*x^2)) := by
      funext x; simp [rightN]; grind
    rw [eq]; exact h

theorem rightAll_has_jet (m : Nat) : HasJet (fun x => rightAll x m) (rightJet m) := by
  unfold rightAll rightJet
  exact jet_mul (jet_lin ((m : Rat)+1)) (right_has_jet m)

-- Difference of two product jets. All high terms are controlled uniformly.
private theorem bounded_neg {f : Rat → Rat} (hf : Bounded f) : Bounded (fun x => -f x) := by
  obtain ⟨A,hA,hf⟩ := hf
  exact ⟨A,hA,fun x hx => by simpa using hf x hx⟩

private theorem remainder_diff {f g : Rat → Rat} {a b : Jet}
    (hf : HasJet f a) (hg : HasJet g b) (h0 : a.c0=b.c0) (h1 : a.c1=b.c1) :
    ∃ r : Rat → Rat, Bounded r ∧ ∀ x : Rat,
    f x-g x=(a.c2-b.c2)*x^2+(a.c3-b.c3)*x^3+x^4*r x := by
  obtain ⟨r,hr,hf⟩ := hf
  obtain ⟨s,hs,hg⟩ := hg
  refine ⟨fun x => r x + -s x,bounded_add hr (bounded_neg hs),?_⟩
  intro x; rw [hf x,hg x]; simp [eval,h0,h1]; grind

-- Main test: at beta, coefficient x^2 cancels and coefficient x^3 is >0.
private theorem main_remainder (m : Nat) :
  ∃ r : Rat → Rat, Bounded r ∧ ∀ x : Rat,
  leftN (vertex (beta ((m : Rat)+1)) x) x (m+1)-rightAll x m =
    momL ((m : Rat)+1)*x^3+x^4*r x := by
  let t : Rat := (m : Rat)+1
  have hl := left_has_jet (beta t) (m+1)
  have hr := rightAll_has_jet m
  rw [leftJet_model] at hl
  have ht : ((m+1 : Nat) : Rat)=t := by simp [t]
  rw [ht] at hl
  rw [rightJet_model] at hr
  change HasJet (fun x => rightAll x m) (modelR t (momR t)) at hr
  obtain ⟨r,hrb,he⟩ := remainder_diff hl hr (by rfl) (by rfl)
  have hc := main_cancellation t
  refine ⟨r,hrb,?_⟩
  intro x
  have hx := he x
  rw [hc.1,hc.2] at hx
  change leftN (vertex (beta t) x) x (m+1)-rightAll x m=momL t*x^3+x^4*r x
  grind

-- A shifted test has nonzero x^2 term t*d.
private theorem shift_remainder (m : Nat) (d : Rat) :
  ∃ r : Rat → Rat, Bounded r ∧ ∀ x : Rat,
  leftN (vertex (beta ((m : Rat)+1)+d) x) x (m+1)-rightAll x m =
    ((m : Rat)+1)*d*x^2+(momL ((m : Rat)+1)+((m : Rat)+1)*(m : Rat)*d)*x^3+x^4*r x := by
  let t : Rat := (m : Rat)+1
  have hl := left_has_jet (beta t+d) (m+1)
  have hr := rightAll_has_jet m
  rw [leftJet_model] at hl
  have ht : ((m+1 : Nat) : Rat)=t := by simp [t]
  rw [ht] at hl
  rw [rightJet_model] at hr
  change HasJet (fun x => rightAll x m) (modelR t (momR t)) at hr
  obtain ⟨r,hrb,he⟩ := remainder_diff hl hr (by rfl) (by rfl)
  refine ⟨r,hrb,?_⟩
  intro x
  have hx := he x
  rw [shifted_c2,shifted_c3] at hx
  change leftN (vertex (beta t+d) x) x (m+1)-rightAll x m=t*d*x^2+(momL t+t*(m : Rat)*d)*x^3+x^4*r x
  have hm : t-1=(m : Rat) := by dsimp [t]; grind
  rw [hm] at hx
  exact hx

-- A punctured rational neighborhood of zero. It is closed under finite intersections.
def Near (P : Rat → Prop) : Prop := ∃ d : Rat, 0 < d ∧ ∀ x : Rat, x ≠ 0 → x.abs ≤ d → P x

private theorem near_and {P Q : Rat → Prop} (hp : Near P) (hq : Near Q) : Near (fun x => P x ∧ Q x) := by
  obtain ⟨a,ha,hp⟩ := hp
  obtain ⟨b,hb,hq⟩ := hq
  by_cases hab : a ≤ b
  · exact ⟨a,ha,fun x hx hd => ⟨hp x hx hd,hq x hx (by grind)⟩⟩
  · exact ⟨b,hb,fun x hx hd => ⟨hp x hx (by grind),hq x hx hd⟩⟩

private theorem near_small (c M : Rat) (hc : 0 < c) (hM : 0 ≤ M) :
    Near (fun x => x.abs ≤ 1 ∧ x.abs*M < c) := by
  let d := c/(c+M+1)
  have hden : 0 < c+M+1 := by grind
  have hd : 0 < d := (Rat.lt_div_iff hden).2 (by grind)
  have hd1 : d ≤ 1 := by
    have hlt : d < 1 := (Rat.div_lt_iff hden).2 (by grind)
    grind
  have he : d*(c+M+1)=c := Rat.div_mul_cancel (by grind)
  have hdm : d*M<c := by
    have hpos := Rat.mul_pos hd (show 0 < c+1 by grind)
    grind
  refine ⟨d,hd,?_⟩
  intro x hx hxd
  have h := Rat.mul_le_mul_of_nonneg_right hxd hM
  exact ⟨by grind,by grind⟩

private theorem sq_pos (x : Rat) (hx : x ≠ 0) : 0 < x^2 := by
  have h := sq_nonneg x
  have hn : x^2 ≠ 0 := by
    rw [Rat.pow_succ,Rat.pow_one]
    simp [Rat.mul_eq_zero,hx]
  grind

private theorem mom_pos (m : Nat) (hm : 1 ≤ m) : 0 < momL ((m : Rat)+1) := by
  have h : (1 : Rat) ≤ (m : Rat) := by exact_mod_cast hm
  have h1 : (1 : Rat) < (m : Rat)+1 := by grind
  have h2 := Rat.mul_lt_mul_of_pos_right h1 (show 0 < (m : Rat)+1 by grind)
  have h3 : 0 < ((m : Rat)+1)^2-1 := by grind
  have h4 := Rat.mul_pos (show 0 < (m : Rat)+1 by grind) h3
  unfold momL
  exact (Rat.lt_div_iff (by decide : (0 : Rat) < 24)).2 (by grind)

private theorem main_sign (m : Nat) (hm : 1 ≤ m) :
    Near (fun x =>
      (0 < x → rightAll x m < leftN (vertex (beta ((m : Rat)+1)) x) x (m+1)) ∧
      (x < 0 → leftN (vertex (beta ((m : Rat)+1)) x) x (m+1) < rightAll x m)) := by
  obtain ⟨r,⟨M,hM,hr⟩,he⟩ := main_remainder m
  let c := momL ((m : Rat)+1)
  have hc : 0 < c := mom_pos m hm
  obtain ⟨d,hd,hs⟩ := near_small c M hc hM
  refine ⟨d,hd,?_⟩
  intro x hx hxd
  obtain ⟨hunit,hsmall⟩ := hs x hx hxd
  have h := Rat.mul_le_mul_of_nonneg_left (hr x hunit) (Rat.abs_nonneg (x := x))
  have hb : (x*r x).abs < c := by rw [abs_mul]; grind
  have hbr := abs_bounds (x*r x)
  have hp : 0 < c+x*r x := by grind
  have hfac : leftN (vertex (beta ((m : Rat)+1)) x) x (m+1)-rightAll x m=x^3*(c+x*r x) := by
    rw [he]; dsimp [c]; grind
  constructor
  · intro hpos
    have hprod := Rat.mul_pos (Rat.pow_pos (n := 3) hpos) hp
    grind
  · intro hneg
    have h3 : x^3 < 0 := by
      have h := (Rat.mul_neg_iff_of_pos_right (sq_pos x hx)).2 hneg
      grind
    have hprod := (Rat.mul_neg_iff_of_pos_right hp).2 h3
    grind

private theorem shift_sign (m : Nat) (d : Rat) (hd : d ≠ 0) :
    Near (fun x =>
      (0 < d → rightAll x m < leftN (vertex (beta ((m : Rat)+1)+d) x) x (m+1)) ∧
      (d < 0 → leftN (vertex (beta ((m : Rat)+1)+d) x) x (m+1) < rightAll x m)) := by
  obtain ⟨r,⟨M,hM,hr⟩,he⟩ := shift_remainder m d
  let t : Rat := (m : Rat)+1
  let c := t*d
  let e := momL t+t*(m : Rat)*d
  have ht : 0 < t := by
    have h : (0 : Rat) ≤ (m : Rat) := by exact_mod_cast (Nat.zero_le m)
    dsimp [t]; grind
  have hc : c ≠ 0 := by simp [c,Rat.mul_eq_zero,hd,show t ≠ 0 by grind]
  have hac : 0 < c.abs := Rat.abs_pos_iff.mpr hc
  obtain ⟨s,hs,hsmall⟩ := near_small c.abs (e.abs+M) hac (by grind [Rat.abs_nonneg (x := e)])
  refine ⟨s,hs,?_⟩
  intro x hx hxs
  obtain ⟨hunit,hb⟩ := hsmall x hx hxs
  have h1 := Rat.mul_le_mul_of_nonneg_right (hr x hunit) (Rat.abs_nonneg (x := x))
  have h2 := Rat.mul_le_mul_of_nonneg_right hunit hM
  have he1 : (e+x*r x).abs ≤ e.abs+M := by
    have h3 := abs_add_le e (x*r x)
    rw [abs_mul] at h3
    grind
  have h3 := Rat.mul_le_mul_of_nonneg_left he1 (Rat.abs_nonneg (x := x))
  have h4 : (x*(e+x*r x)).abs < c.abs := by rw [abs_mul]; grind
  have h5 := abs_bounds (x*(e+x*r x))
  have hfac : leftN (vertex (beta t+d) x) x (m+1)-rightAll x m=x^2*(c+x*(e+x*r x)) := by
    dsimp [t,c,e]; rw [he]; grind
  constructor
  · intro hpos
    have hcpos : 0 < c := Rat.mul_pos ht hpos
    rw [Rat.abs_of_nonneg (by grind : 0 ≤ c)] at h4
    have hp : 0 < c+x*(e+x*r x) := by grind
    have hprod := Rat.mul_pos (sq_pos x hx) hp
    change rightAll x m < leftN (vertex (beta t+d) x) x (m+1)
    grind
  · intro hneg
    have hcneg : c < 0 := (Rat.mul_neg_iff_of_pos_left ht).2 hneg
    rw [Rat.abs_of_nonpos (by grind : c ≤ 0)] at h4
    have hp : c+x*(e+x*r x) < 0 := by grind
    have hprod := (Rat.mul_neg_iff_of_pos_left (sq_pos x hx)).2 hp
    change leftN (vertex (beta t+d) x) x (m+1) < rightAll x m
    grind

private theorem vertex_large (b : Rat) : Near (fun x => 1/2 ≤ vertex b x) := by
  obtain ⟨d,hd,hs⟩ := near_small (1/2) (1+b.abs) (by grind) (by grind [Rat.abs_nonneg (x := b)])
  refine ⟨d,hd,?_⟩
  intro x hx hxd
  obtain ⟨hunit,hsmall⟩ := hs x hx hxd
  have h1 := Rat.mul_le_mul_of_nonneg_left hunit (Rat.abs_nonneg (x := b))
  have h2 := abs_add_le 1 (b*x)
  rw [abs_mul] at h2
  have hone : (1 : Rat).abs = 1 := by decide
  have h3 : (1+b*x).abs ≤ 1+b.abs := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (Rat.abs_nonneg (x := x))
  have h5 : (x*(1+b*x)).abs < 1/2 := by rw [abs_mul]; grind
  have h6 := abs_bounds (x*(1+b*x))
  unfold vertex
  grind

-- Uniform comparison on all possible real branches, not just the positive one.
private theorem scaled_square_small (r T x : Rat) (hr : 0 ≤ r) (hrT : r ≤ T)
    (hT : T*x.abs ≤ 1/4) : 0 ≤ r^2*x^2 ∧ r^2*x^2 ≤ 1/16 := by
  have h := Rat.mul_le_mul_of_nonneg_right hrT (Rat.abs_nonneg (x := x))
  have hab : (r*x).abs ≤ 1/4 := by rw [abs_mul,Rat.abs_of_nonneg hr]; grind
  have h2 := sq_le_sq (r*x) (1/4) hab
  have h0 := sq_nonneg (r*x)
  grind

private theorem pair_small (v x r : Rat) (hv0 : -1/4 ≤ v) (hv1 : v ≤ 1/2)
    (hs0 : 0 ≤ r^2*x^2) (hs1 : r^2*x^2 ≤ 1/16) : (pairN v x r).abs ≤ (1/2)^2 := by
  let s := r^2*x^2
  have hab : (v-s).abs ≤ 1/2 := (abs_le_iff _ _).2 ⟨by grind,by grind⟩
  have hsq := sq_le_sq (v-s) (1/2) hab
  have hsq0 := sq_nonneg (v-s)
  unfold pairN
  apply (abs_le_iff _ _).2
  change -(1/2)^2 ≤ (v-s)^2-s ∧ (v-s)^2-s ≤ (1/2)^2
  grind

private theorem pair_pos (v x r : Rat) (hv : 1/2 ≤ v)
    (_hs0 : 0 ≤ r^2*x^2) (hs1 : r^2*x^2 ≤ 1/16) : 0 < pairN v x r := by
  let s := r^2*x^2
  have h : (7/16 : Rat) ≤ v-s := by grind
  have hh : 0 ≤ v-s := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h (show (0 : Rat) ≤ 7/16 by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_right h hh
  unfold pairN
  change 0 < (v-s)^2-s
  grind

private theorem pair_strict (v w x r : Rat) (hv : 1/2 ≤ v) (hvw : v<w)
    (_hs0 : 0 ≤ r^2*x^2) (hs1 : r^2*x^2 ≤ 1/16) : pairN v x r < pairN w x r := by
  let s := r^2*x^2
  have hp := Rat.mul_pos (show 0<w-v by grind) (show 0<w+v-2*s by grind)
  unfold pairN
  change (v-s)^2-s < (w-s)^2-s
  grind

private theorem left_small (v x : Rat) (hv0 : -1/4 ≤ v) (hv1 : v ≤ 1/2) (t : Nat)
    (hT : (t : Rat)*x.abs ≤ 1/4) : (leftN v x t).abs ≤ (1/2)^t := by
  match t with
  | 0 =>
    simp [leftN]
    have h : (1 : Rat).abs=1 := by decide
    rw [h]; exact Rat.le_refl
  | 1 => simp [leftN]; exact (abs_le_iff _ _).2 ⟨by grind,by grind⟩
  | n+2 =>
    let T : Rat := (n : Rat)+2
    let r : Rat := ((n : Rat)+1)/2
    have hT' : T*x.abs ≤ 1/4 := by simpa [T] using hT
    have hn0 : (0 : Rat) ≤ (n : Rat) := by exact_mod_cast (Nat.zero_le n)
    have hTr : 0 ≤ r ∧ r ≤ T := by dsimp [r,T]; grind
    have hs := scaled_square_small r T x hTr.1 hTr.2 hT'
    have hnt : (n : Rat)*x.abs ≤ 1/4 := by
      have hh := Rat.mul_le_mul_of_nonneg_right (show (n : Rat) ≤ T by dsimp [T]; grind) (Rat.abs_nonneg (x := x))
      grind
    have hi := left_small v x hv0 hv1 n hnt
    have hp := pair_small v x r hv0 hv1 hs.1 hs.2
    have h1 := Rat.mul_le_mul_of_nonneg_right hi (Rat.abs_nonneg (x := pairN v x r))
    have h2 := Rat.mul_le_mul_of_nonneg_left hp (Rat.pow_nonneg (show (0 : Rat) ≤ 1/2 by grind) (n:=n))
    rw [leftN,abs_mul,pow_add]
    change (leftN v x n).abs*(pairN v x r).abs ≤ (1/2)^n*(1/2)^2
    grind

private theorem left_pos (v x : Rat) (hv : 1/2 ≤ v) (t : Nat)
    (hT : (t : Rat)*x.abs ≤ 1/4) : 0 < leftN v x t := by
  match t with
  | 0 => simp [leftN]; decide
  | 1 => simp [leftN]; grind
  | n+2 =>
    let T : Rat := (n : Rat)+2
    let r : Rat := ((n : Rat)+1)/2
    have hT' : T*x.abs ≤ 1/4 := by simpa [T] using hT
    have hn0 : (0 : Rat) ≤ (n : Rat) := by exact_mod_cast (Nat.zero_le n)
    have hTr : 0 ≤ r ∧ r ≤ T := by dsimp [r,T]; grind
    have hs := scaled_square_small r T x hTr.1 hTr.2 hT'
    have hnt : (n : Rat)*x.abs ≤ 1/4 := by
      have hh := Rat.mul_le_mul_of_nonneg_right (show (n : Rat) ≤ T by dsimp [T]; grind) (Rat.abs_nonneg (x := x))
      grind
    have hi := left_pos v x hv n hnt
    have hp := pair_pos v x r hv hs.1 hs.2
    rw [leftN]
    exact Rat.mul_pos hi hp

private theorem left_strict (v w x : Rat) (hv : 1/2 ≤ v) (hvw : v<w) (t : Nat)
    (ht : 0 < t) (hT : (t : Rat)*x.abs ≤ 1/4) : leftN v x t < leftN w x t := by
  match t with
  | 0 => omega
  | 1 => simpa [leftN] using hvw
  | n+2 =>
    let T : Rat := (n : Rat)+2
    let r : Rat := ((n : Rat)+1)/2
    have hT' : T*x.abs ≤ 1/4 := by simpa [T] using hT
    have hn0 : (0 : Rat) ≤ (n : Rat) := by exact_mod_cast (Nat.zero_le n)
    have hTr : 0 ≤ r ∧ r ≤ T := by dsimp [r,T]; grind
    have hs := scaled_square_small r T x hTr.1 hTr.2 hT'
    have hnt : (n : Rat)*x.abs ≤ 1/4 := by
      have hh := Rat.mul_le_mul_of_nonneg_right (show (n : Rat) ≤ T by dsimp [T]; grind) (Rat.abs_nonneg (x := x))
      grind
    have hi : leftN v x n ≤ leftN w x n := by
      by_cases hn : n=0
      · simp [hn,leftN]
      · exact Rat.le_of_lt (left_strict v w x hv hvw n (by omega) hnt)
    have hp := pair_pos v x r hv hs.1 hs.2
    have hpw := left_pos w x (by grind) n hnt
    have hpair := pair_strict v w x r hv hvw hs.1 hs.2
    have h1 := Rat.mul_le_mul_of_nonneg_right hi (Rat.le_of_lt hp)
    have h2 := Rat.mul_lt_mul_of_pos_left hpair hpw
    rw [leftN,leftN]
    change leftN v x n*pairN v x r < leftN w x n*pairN w x r
    grind

private theorem right_lower (x : Rat) (m : Nat) (hT : (m : Rat)*x.abs ≤ 1/4) :
    (3/4)^m ≤ rightN x m := by
  induction m with
  | zero => simp [rightN]
  | succ m ih =>
    let T : Rat := (m : Rat)+1
    have hT' : T*x.abs ≤ 1/4 := by simpa [T] using hT
    have hm0 : (0 : Rat) ≤ (m : Rat) := by exact_mod_cast (Nat.zero_le m)
    have hs := scaled_square_small T T x (by dsimp [T]; grind) (by grind) hT'
    have hnt : (m : Rat)*x.abs ≤ 1/4 := by
      have hh := Rat.mul_le_mul_of_nonneg_right (show (m : Rat) ≤ T by dsimp [T]; grind) (Rat.abs_nonneg (x := x))
      grind
    have hi := ih hnt
    have hf : (3/4 : Rat) ≤ 1-T^2*x^2 := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hi (show 0 ≤ 1-T^2*x^2 by grind)
    have h2 := Rat.mul_le_mul_of_nonneg_left hf (Rat.pow_nonneg (show (0 : Rat) ≤ 3/4 by grind) (n := m))
    rw [rightN,Rat.pow_succ]
    change (3/4)^m*(3/4) ≤ rightN x m*(1-T^2*x^2)
    grind

private theorem right_all_lower (x : Rat) (m : Nat) (hT : ((m : Rat)+1)*x.abs ≤ 1/4) :
    (3/4)^(m+1) ≤ rightAll x m := by
  let T : Rat := (m : Rat)+1
  have hm0 : (0 : Rat) ≤ (m : Rat) := by exact_mod_cast (Nat.zero_le m)
  have hnt : (m : Rat)*x.abs ≤ 1/4 := by
    have hh := Rat.mul_le_mul_of_nonneg_right (show (m : Rat) ≤ T by dsimp [T]; grind) (Rat.abs_nonneg (x := x))
    grind
  have hi := right_lower x m hnt
  have h0 : (3/4 : Rat) ≤ 1+T*x := by
    have hab := abs_bounds x
    have hh := Rat.mul_le_mul_of_nonneg_left hab.1 (show 0 ≤ T by dsimp [T]; grind)
    grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hi (show 0 ≤ 1+T*x by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right h0 (Rat.pow_nonneg (show (0 : Rat) ≤ 3/4 by grind) (n := m))
  rw [rightAll,Rat.pow_succ]
  change (3/4)^m*(3/4) ≤ (1+T*x)*rightN x m
  grind

private theorem root_positive_branch (m : Nat) (v x : Rat) (hv : -1/4 ≤ v)
    (hT : ((m : Rat)+1)*x.abs ≤ 1/4) (he : leftN v x (m+1)=rightAll x m) : 1/2 < v := by
  by_cases h : 1/2 < v
  · exact h
  have hv1 : v ≤ 1/2 := by grind
  have hT' : (((m+1 : Nat) : Rat))*x.abs ≤ 1/4 := by simpa using hT
  have hl := left_small v x hv hv1 (m+1) hT'
  have hr := right_all_lower x m hT
  have hgap := pow_lt_pow (1/2) (3/4) (by grind) (by grind) (m+1) (by omega)
  have hab := (abs_bounds (leftN v x (m+1))).2
  grind

private theorem left_order_reflect (v w x : Rat) (_hv : 1/2 ≤ v) (hw : 1/2 ≤ w) (t : Nat)
    (ht : 0 < t) (hT : (t : Rat)*x.abs ≤ 1/4) (h : leftN v x t < leftN w x t) : v < w := by
  by_cases hlt : v<w
  · exact hlt
  by_cases he : v=w
  · rw [he] at h; grind
  have hrev : w<v := by grind
  have hc := left_strict w v x hw hrev t ht hT
  grind

private theorem near_all (m : Nat) (hm : 1 ≤ m) :
  Near (fun x =>
    let t : Rat := (m : Rat)+1
    let b := beta t
    t*x.abs ≤ 1/4 ∧
    1/2 ≤ vertex b x ∧ 1/2 ≤ vertex (b-1/24) x ∧ 1/2 ≤ vertex (b+1/24) x ∧
    (0<x → rightAll x m < leftN (vertex b x) x (m+1)) ∧
    (x<0 → leftN (vertex b x) x (m+1) < rightAll x m) ∧
    leftN (vertex (b-1/24) x) x (m+1) < rightAll x m ∧
    rightAll x m < leftN (vertex (b+1/24) x) x (m+1)) := by
  let t : Rat := (m : Rat)+1
  let b := beta t
  have ht0 : (0 : Rat) ≤ (m : Rat) := Rat.natCast_nonneg
  have ht : 0 ≤ t := by dsimp [t]; grind
  have h0 := near_small (1/4) t (by grind) ht
  have h1 := vertex_large b
  have h2 := vertex_large (b-1/24)
  have h3 := vertex_large (b+1/24)
  have h4 := main_sign m hm
  have h5 := shift_sign m (-1/24) (by grind)
  have h6 := shift_sign m (1/24) (by grind)
  obtain ⟨d,hd,h⟩ := near_and h0 (near_and h1 (near_and h2 (near_and h3 (near_and h4 (near_and h5 h6)))))
  refine ⟨d,hd,?_⟩
  intro x hx hxd
  obtain ⟨ha,hb,hc,he,hf,hg,hi⟩ := h x hx hxd
  dsimp only
  refine ⟨by grind,hb,hc,he,hf.1,hf.2,?_,?_⟩
  · have hs := hg.2 (by grind : (-1/24 : Rat)<0)
    change leftN (vertex (b-1/24) x) x (m+1) < rightAll x m
    have hb' : b-1/24 = beta ((m : Rat)+1)+(-1/24) := by dsimp [b,t]; grind
    rw [hb']; exact hs
  · exact hi.1 (by grind : (0 : Rat)<1/24)

-- Recover the actual integer lattice from the normalized variable.
private theorem lattice_from_bracket (m : Nat) (n k : Int) (z x : Rat)
    (hz : z=(n : Rat)-(k : Rat)-((m : Rat)+1)) (h : z*x=1)
    (hx : x ≠ 0) :
    let t : Rat := (m : Rat)+1
    let a := (n : Rat)-(t-1)/2
    let b := (k : Rat)+(t+1)/2
    let v := a*b*x^2
    ¬ ((vertex (beta t-1/24) x < v ∧ v < vertex (beta t) x) ∨
       (vertex (beta t) x < v ∧ v < vertex (beta t+1/24) x)) := by
  dsimp only
  let t : Rat := (m : Rat)+1
  let a := (n : Rat)-(t-1)/2
  let b := (k : Rat)+(t+1)/2
  let v := a*b*x^2
  let ti : Int := (m : Int)+1
  let zi : Int := n-k-ti
  have hti : (ti : Rat)=t := by simp [ti,t,Rat.intCast_natCast]
  have hzi : (zi : Rat)=z := by simp [zi,hti,hz,t]
  have hp : (p ti n k : Rat)=24*(a*b) := by
    simp [p,a,b,hti]
    grind
  have hq : (q ti zi : Rat)=24*(z^2+z+beta t) := by
    simp [q,hzi,hti,beta]
    grind
  have hv (d : Rat) : vertex (beta t+d) x=(z^2+z+beta t+d)*x^2 := by
    unfold vertex
    have h2 : z^2*x^2=1 := by grind
    grind
  have h0 : vertex (beta t) x=(z^2+z+beta t)*x^2 := by
    have hh := hv 0; grind
  have hminus : vertex (beta t-1/24) x=(z^2+z+beta t-1/24)*x^2 := by
    have hh := hv (-1/24); grind
  have hplus : vertex (beta t+1/24) x=(z^2+z+beta t+1/24)*x^2 := hv _
  have hxp := sq_pos x hx
  change ¬ ((vertex (beta t-1/24) x < v ∧ v < vertex (beta t) x) ∨
       (vertex (beta t) x < v ∧ v < vertex (beta t+1/24) x))
  intro H
  rcases H with ⟨hl,hu⟩|⟨hl,hu⟩
  · rw [hminus] at hl
    rw [h0] at hu
    have hL : z^2+z+beta t-1/24 < a*b := Rat.lt_of_mul_lt_mul_right hl (Rat.le_of_lt hxp)
    have hU : a*b < z^2+z+beta t := Rat.lt_of_mul_lt_mul_right hu (Rat.le_of_lt hxp)
    have hiL : ((q ti zi-1 : Int) : Rat) < (p ti n k : Rat) := by simp [Rat.intCast_sub,hq,hp]; grind
    have hiU : (p ti n k : Rat) < (q ti zi : Rat) := by grind
    exact basic_lattice_gap (p ti n k) (q ti zi) ⟨Rat.intCast_lt_intCast.mp hiL,Rat.intCast_lt_intCast.mp hiU⟩
  · rw [h0] at hl
    rw [hplus] at hu
    have hL : z^2+z+beta t < a*b := Rat.lt_of_mul_lt_mul_right hl (Rat.le_of_lt hxp)
    have hU : a*b < z^2+z+beta t+1/24 := Rat.lt_of_mul_lt_mul_right hu (Rat.le_of_lt hxp)
    have hiL : (q ti zi : Rat) < (p ti n k : Rat) := by grind
    have hiU : (p ti n k : Rat) < ((q ti zi+1 : Int) : Rat) := by simp [hq,hp]; grind
    exact negative_lattice_gap (p ti n k) (q ti zi) ⟨Rat.intCast_lt_intCast.mp hiL,Rat.intCast_lt_intCast.mp hiU⟩

-- The exact source equation has no integer point at sufficiently large |n-k-t|.
theorem bounded_separation (m : Nat) (hm : 1 ≤ m) :
  ∃ D : Rat, 0 < D ∧ ∀ n k : Int, sourceEq (m+1) (n : Rat) (k : Rat) →
    ((n : Rat)-(k : Rat)-((m : Rat)+1)).abs ≤ D := by
  obtain ⟨d,hd,hn⟩ := near_all m hm
  let D := d⁻¹
  have hD : 0<D := Rat.inv_pos.mpr hd
  have hdD : d*D=1 := Rat.mul_inv_cancel _ (by grind)
  refine ⟨D,hD,?_⟩
  intro n k he
  let t : Rat := (m : Rat)+1
  let z := (n : Rat)-(k : Rat)-t
  let a := (n : Rat)-(t-1)/2
  let b := (k : Rat)+(t+1)/2
  change z.abs ≤ D
  by_cases hzD : z.abs ≤ D
  · exact hzD
  have hz : z ≠ 0 := by intro hh; rw [hh,Rat.abs_zero] at hzD; grind
  let x := z⁻¹
  have hzx : z*x=1 := Rat.mul_inv_cancel _ hz
  have hx : x ≠ 0 := by intro h; rw [h,Rat.mul_zero] at hzx; grind
  have hab : z.abs*x.abs=1 := by
    have hh := congrArg Rat.abs hzx
    rw [abs_mul] at hh
    have hone : (1 : Rat).abs=1 := by decide
    rw [hone] at hh
    exact hh
  have hzpos : 0 < z.abs := Rat.abs_pos_iff.mpr hz
  have hxd : x.abs ≤ d := by
    have hh := Rat.mul_lt_mul_of_pos_left (show D<z.abs by grind) hd
    have hhh : 1<z.abs*d := by grind
    have hhhh : z.abs*x.abs<z.abs*d := by grind
    exact Rat.le_of_lt (Rat.lt_of_mul_lt_mul_left hhhh (Rat.le_of_lt hzpos))
  obtain ⟨hT,hv0,hvm,hvp,hpos,hneg,hmn,hpl⟩ := hn x hx hxd
  change t*x.abs ≤ 1/4 at hT
  let v := a*b*x^2
  have hEq := (exact_source_bridge m (n : Rat) (k : Rat)).mp he
  change leftProd (a*b) z (m+1)=z*(z+t)*rightProd z m at hEq
  have hnorm := scale_equation (a*b) z x hzx m hEq
  change leftN v x (m+1)=rightAll x m at hnorm
  have hzz : a-b=z := by dsimp [a,b,z,t]; grind
  have hvbound : -1/4 ≤ v := by
    have hs := sq_nonneg ((a+b)*x)
    have hh : (a-b)*x=1 := by rw [hzz]; exact hzx
    have hh2 : (a-b)^2*x^2=1 := by grind
    dsimp [v]
    grind
  have hbranch : 1/2 < v := root_positive_branch m v x hvbound hT hnorm
  have hT' : (((m+1 : Nat):Rat))*x.abs ≤ 1/4 := by simpa [t] using hT
  have hroot := lattice_from_bracket m n k z x rfl hzx hx
  change ¬ ((vertex (beta t-1/24) x < v ∧ v < vertex (beta t) x) ∨
       (vertex (beta t) x < v ∧ v < vertex (beta t+1/24) x)) at hroot
  exfalso
  apply hroot
  by_cases hxp : 0 < x
  · left
    have h1 : leftN (vertex (beta t-1/24) x) x (m+1)<leftN v x (m+1) := by grind
    have h2 : leftN v x (m+1)<leftN (vertex (beta t) x) x (m+1) := by have hh := hpos hxp; grind
    exact ⟨left_order_reflect _ _ _ hvm (by grind) (m+1) (by omega) hT' h1,
      left_order_reflect _ _ _ (by grind) hv0 (m+1) (by omega) hT' h2⟩
  · right
    have hxn : x<0 := by grind
    have h1 : leftN (vertex (beta t) x) x (m+1)<leftN v x (m+1) := by have hh := hneg hxn; grind
    have h2 : leftN v x (m+1)<leftN (vertex (beta t+1/24) x) x (m+1) := by grind
    exact ⟨left_order_reflect _ _ _ hv0 (by grind) (m+1) (by omega) hT' h1,
      left_order_reflect _ _ _ (by grind) hvp (m+1) (by omega) hT' h2⟩

-- A bounded separation forces bounded coordinates, by comparison of the
-- literal original factorial products. This avoids an unformalized root count.
private theorem rise_upper (x C : Rat) (hC : 0 ≤ C) (m : Nat)
    (h : ∀ j : Nat, j < m → (x+(j : Rat)).abs ≤ C) : (rise x m).abs ≤ C^m := by
  induction m with
  | zero =>
    rw [rise,Rat.pow_zero]; have h1 : (1 : Rat).abs=1 := by decide
    rw [h1]; exact Rat.le_refl
  | succ m ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hf := h m (by omega)
    have h1 := Rat.mul_le_mul_of_nonneg_right hp (Rat.abs_nonneg (x := x+(m : Rat)))
    have h2 := Rat.mul_le_mul_of_nonneg_left hf (Rat.pow_nonneg hC (n:=m))
    rw [rise,abs_mul,Rat.pow_succ]
    grind

private theorem rise_lower (x C : Rat) (hC : 0 ≤ C) (m : Nat)
    (h : ∀ j : Nat, j < m → C ≤ (x+(j : Rat)).abs) : C^m ≤ (rise x m).abs := by
  induction m with
  | zero =>
    rw [rise,Rat.pow_zero]; have h1 : (1 : Rat).abs=1 := by decide
    rw [h1]; exact Rat.le_refl
  | succ m ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hf := h m (by omega)
    have h1 := Rat.mul_le_mul_of_nonneg_right hp hC
    have h2 := Rat.mul_le_mul_of_nonneg_left hf (Rat.abs_nonneg (x := rise x m))
    rw [rise,abs_mul,Rat.pow_succ]
    grind

private theorem coordinate_bound (t : Nat) (ht : 0<t) (D n k : Rat) (hD : 0<D)
    (hz : (n-k-(t : Rat)).abs ≤ D) (he : sourceEq t n k) :
    n.abs ≤ 5*(D+(t : Rat)+1) ∧ k.abs ≤ 5*(D+(t : Rat)+1) := by
  let T : Rat := (t : Rat)
  let H := D+T+1
  let z := n-k-T
  have hT : 0<T := Rat.natCast_pos.mpr ht
  have hH : 0<H := by dsimp [H]; grind
  have hz' : z.abs ≤ D := hz
  have hNK : (n-k).abs ≤ D+T := by
    have hh := abs_add_le z T
    rw [Rat.abs_of_nonneg (Rat.le_of_lt hT)] at hh
    have heq : z+T=n-k := by dsimp [z]; grind
    rw [heq] at hh
    grind
  have hN : n.abs ≤ 4*H := by
    by_cases h : n.abs ≤ 4*H
    · exact h
    have hK : 3*H < k.abs := by
      have hh := abs_add_le (n-k) k
      have heq : n-k+k=n := by grind
      rw [heq] at hh
      dsimp [H] at h ⊢
      grind
    have hR : (rise (n-k-2*T+1) (2*t)).abs ≤ H^(2*t) := by
      apply rise_upper _ _ (by grind)
      intro j hj
      have hj0 : (0 : Rat) ≤ (j : Rat) := Rat.natCast_nonneg
      have hj1 : (j : Rat)<2*T := by
        have hh := Rat.natCast_lt_natCast.mpr hj
        dsimp [T]; simpa using hh
      have hji : (j : Rat)+1 ≤ 2*T := by
        have hh := Rat.natCast_le_natCast.mpr (show j+1≤2*t by omega)
        dsimp [T]; simpa using hh
      have hoff : (-(T)+1+(j : Rat)).abs ≤ T := (abs_le_iff _ _).2 ⟨by grind,by grind⟩
      have hh := abs_add_le z (-T+1+(j : Rat))
      have heq : z+(-T+1+(j : Rat))=n-k-2*T+1+(j : Rat) := by dsimp [z]; grind
      rw [heq] at hh
      dsimp [H]
      grind
    have hL1 : (2*H)^t ≤ (rise (n-T+1) t).abs := by
      apply rise_lower _ _ (by grind)
      intro j hj
      have hj0 : (0 : Rat) ≤ (j : Rat) := Rat.natCast_nonneg
      have hji : (j : Rat)+1 ≤ T := by
        have hh := Rat.natCast_le_natCast.mpr (show j+1≤t by omega)
        simpa [T] using hh
      have hoff : (T-1-(j : Rat)).abs ≤ T := (abs_le_iff _ _).2 ⟨by grind,by grind⟩
      have hh := abs_add_le (n-T+1+(j : Rat)) (T-1-(j : Rat))
      have heq : n-T+1+(j : Rat)+(T-1-(j : Rat))=n := by grind
      rw [heq] at hh
      dsimp [H] at h ⊢
      grind
    have hL2 : (2*H)^t ≤ (rise (k+1) t).abs := by
      apply rise_lower _ _ (by grind)
      intro j hj
      have hj0 : (0 : Rat) ≤ (j : Rat) := Rat.natCast_nonneg
      have hji : (j : Rat)+1 ≤ T := by
        have hh := Rat.natCast_le_natCast.mpr (show j+1≤t by omega)
        simpa [T] using hh
      have hoff : (-1-(j : Rat)).abs ≤ T := (abs_le_iff _ _).2 ⟨by grind,by grind⟩
      have hh := abs_add_le (k+1+(j : Rat)) (-1-(j : Rat))
      have heq : k+1+(j : Rat)+(-1-(j : Rat))=k := by grind
      rw [heq] at hh
      dsimp [H] at hK ⊢
      grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hL1 (Rat.pow_nonneg (show 0≤2*H by grind) (n:=t))
    have h2 := Rat.mul_le_mul_of_nonneg_left hL2 (Rat.abs_nonneg (x := rise (n-T+1) t))
    have heq := congrArg Rat.abs he
    change (rise (n-T+1) t*rise (k+1) t).abs=(rise (n-k-2*T+1) (2*t)).abs at heq
    rw [abs_mul] at heq
    have hpow : (2*H)^(2*t)=(2*H)^t*(2*H)^t := by
      have hh : 2*t=t+t := by omega
      rw [hh,pow_add]
    have hgap := pow_lt_pow H (2*H) (by grind) (by grind) (2*t) (by omega)
    grind
  have hK : k.abs ≤ 5*H := by
    have hh := abs_add_le n (-(n-k))
    rw [Rat.abs_neg] at hh
    have heq : n+ -(n-k)=k := by grind
    rw [heq] at hh
    dsimp [H] at hN ⊢
    grind
  exact ⟨by dsimp [H] at hN ⊢; grind,hK⟩

/-- The precise full-integer equal-displacement polynomial curve in Jenkins
§4 has a bounded integer rectangle for each fixed integer t≥2. This theorem
includes negative n,k and degenerate zero-product factors. It is not a
statement restricted to natural binomial arguments. -/
theorem jenkins_full_integer_lattice (t : Nat) (ht : 2≤t) :
  ∃ B : Int, 0≤B ∧ ∀ n k : Int, sourceEq t (n : Rat) (k : Rat) →
    -B≤n ∧ n≤B ∧ -B≤k ∧ k≤B := by
  obtain ⟨m,rfl⟩ : ∃ m : Nat, t=m+1 := ⟨t-1,by omega⟩
  obtain ⟨D,hD,hsep⟩ := bounded_separation m (by omega)
  let C := 5*(D+((m+1 : Nat):Rat)+1)
  let B := C.ceil
  have hC : 0≤C := by
    have h := Rat.natCast_nonneg (a := m+1)
    dsimp [C]; grind
  have hCB : C ≤ (B : Rat) := Rat.le_ceil
  have hB : 0≤B := Rat.intCast_nonneg.mp (by grind)
  refine ⟨B,hB,?_⟩
  intro n k he
  have hz := hsep n k he
  have hz' : ((n : Rat)-(k : Rat)-((m+1 : Nat):Rat)).abs ≤ D := by simpa using hz
  obtain ⟨hn,hk⟩ := coordinate_bound (m+1) (by omega) D (n : Rat) (k : Rat) hD hz' he
  change (n : Rat).abs ≤ C at hn
  change (k : Rat).abs ≤ C at hk
  have hn' := (abs_le_iff (n : Rat) (B : Rat)).1 (show (n : Rat).abs≤(B : Rat) by grind)
  have hk' := (abs_le_iff (k : Rat) (B : Rat)).1 (show (k : Rat).abs≤(B : Rat) by grind)
  have hnb : ((-B : Int):Rat)≤(n : Rat) := by simpa using hn'.1
  have hkb : ((-B : Int):Rat)≤(k : Rat) := by simpa using hk'.1
  exact ⟨Rat.intCast_le_intCast.mp hnb,Rat.intCast_le_intCast.mp hn'.2,
    Rat.intCast_le_intCast.mp hkb,Rat.intCast_le_intCast.mp hk'.2⟩

#print axioms jenkins_full_integer_lattice
#print axioms bounded_separation

-- The source as a polynomial over the integers, with a literal finite list of
-- all solution pairs. The Rat model above is linked by injective casting.
def riseInt (x : Int) : Nat → Int
  | 0 => 1
  | j+1 => riseInt x j*(x+(j : Int))

theorem riseInt_cast (x : Int) (j : Nat) : (riseInt x j : Rat)=rise (x : Rat) j := by
  induction j with
  | zero => simp [riseInt,rise]
  | succ j ih => rw [riseInt,rise]; simp [ih,Rat.intCast_natCast]

def sourceIntEq (t : Nat) (n k : Int) : Prop :=
  riseInt (n-(t : Int)+1) t*riseInt (k+1) t =
  riseInt (n-k-2*(t : Int)+1) (2*t)

instance (t : Nat) (n k : Int) : Decidable (sourceIntEq t n k) :=
  inferInstanceAs (Decidable (_ = _))

theorem integer_source_equiv (t : Nat) (n k : Int) :
  sourceIntEq t n k ↔ sourceEq t (n : Rat) (k : Rat) := by
  unfold sourceIntEq sourceEq
  rw [←Rat.intCast_inj (a:=riseInt (n-(t : Int)+1) t*riseInt (k+1) t)]
  simp [riseInt_cast,Rat.intCast_natCast]

private def rectangle (B : Int) : List (Int × Int) :=
  (List.range (2*B.toNat+1)).flatMap fun (i : Nat) =>
    (List.range (2*B.toNat+1)).map fun (j : Nat) => ((i : Int)-B,(j : Int)-B)

private theorem in_rectangle (B n k : Int) (hB : 0≤B)
    (hn0 : -B≤n) (hn1 : n≤B) (hk0 : -B≤k) (hk1 : k≤B) : (n,k) ∈ rectangle B := by
  let i := (n+B).toNat
  let j := (k+B).toNat
  have hi : (i : Int)=n+B := Int.toNat_of_nonneg (by omega)
  have hj : (j : Int)=k+B := Int.toNat_of_nonneg (by omega)
  have hB' : (B.toNat : Int)=B := Int.toNat_of_nonneg hB
  unfold rectangle
  apply List.mem_flatMap.mpr
  refine ⟨i,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  refine ⟨j,List.mem_range.mpr (by omega),?_⟩
  simp [hi,hj]

/-- The literal integer product curve in Jenkins (2016), §4, with fixed
    a=b=t≥2 has a finite list containing exactly all its integer points. -/
theorem jenkins_full_finiteness (t : Nat) (ht : 2≤t) :
    ∃ S : List (Int × Int), ∀ n k : Int, sourceIntEq t n k ↔ (n,k)∈S := by
  obtain ⟨B,hB,h⟩ := jenkins_full_integer_lattice t ht
  refine ⟨(rectangle B).filter (fun nk => decide (sourceIntEq t nk.1 nk.2)),?_⟩
  intro n k
  constructor
  · intro he
    obtain ⟨hn0,hn1,hk0,hk1⟩ := h n k ((integer_source_equiv t n k).mp he)
    exact List.mem_filter.mpr ⟨in_rectangle B n k hB hn0 hn1 hk0 hk1,by simpa using he⟩
  · intro hmem
    have hh := (List.mem_filter.mp hmem).2
    simpa using hh

#print axioms integer_source_equiv
#print axioms jenkins_full_finiteness

end JenkinsFull63
