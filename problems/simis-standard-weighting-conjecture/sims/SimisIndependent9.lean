import Std

/-! Independent exponent-monoid formalization of MPV Conjecture 5.7 counterexample.
No mathlib or native_decide. The ideal-theoretic bridge is in the review manuscript. -/
namespace Simis9

structure E where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  deriving DecidableEq, Repr

def zero : E := ⟨0,0,0,0,0⟩
def plus (x y : E) : E := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d,x.e+y.e⟩
def fits (x y : E) : Prop := x.a ≤ y.a ∧ x.b ≤ y.b ∧ x.c ≤ y.c ∧ x.d ≤ y.d ∧ x.e ≤ y.e

def ga (t : Nat) : E := ⟨t,0,0,0,0⟩
def gb (t : Nat) : E := ⟨0,t,0,0,0⟩
def gc (t : Nat) : E := ⟨0,0,t,0,0⟩
def gd (t : Nat) : E := ⟨0,0,0,t,0⟩
def ge (t : Nat) : E := ⟨0,0,0,0,t⟩

def be : E := ⟨0,1,0,0,1⟩
def ad : E := ⟨1,0,0,1,0⟩
def de (r : Nat) : E := ⟨0,0,r,1,1⟩
def ab (s : Nat) : E := ⟨1,1,s,0,0⟩
def generators (r s : Nat) : List E := [be,ad,de r,ab s]
def q1 : List E := [gb 1, gd 1]
def q2 : List E := [ga 1, ge 1]
def q3 (r : Nat) : List E := [ga 1, gb 1, gc r]
def q4 (s : Nat) : List E := [gc s, gd 1, ge 1]

inductive Exact (G : List E) : Nat → E → Prop
  | nil : Exact G 0 zero
  | cons {k x} (g : E) : g ∈ G → Exact G k x → Exact G (k+1) (plus g x)

def power (G : List E) (k : Nat) (x : E) : Prop := ∃ y, Exact G k y ∧ fits y x

theorem fits_refl (x : E) : fits x x := by simp [fits]
theorem fits_trans {x y z : E} (h : fits x y) (i : fits y z) : fits x z := by
  simp only [fits] at *; omega
theorem fits_antisymm {x y : E} (h : fits x y) (i : fits y x) : x = y := by
  cases x; cases y; simp [fits] at *; congr <;> omega
theorem fits_plus {x y z w : E} (h : fits x y) (i : fits z w) : fits (plus x z) (plus y w) := by
  simp only [fits, plus] at *; omega
theorem plus_zero (x : E) : plus x zero = x := by cases x; simp [plus,zero]
theorem zero_plus (x : E) : plus zero x = x := by cases x; simp [plus,zero]
theorem plus_assoc (x y z : E) : plus (plus x y) z = plus x (plus y z) := by
  cases x; cases y; cases z; simp [plus,Nat.add_assoc]
theorem plus_comm (x y : E) : plus x y = plus y x := by
  cases x; cases y; simp [plus,Nat.add_comm]

theorem power_one (G : List E) (x : E) : power G 1 x ↔ ∃ g ∈ G, fits g x := by
  constructor
  · rintro ⟨y,h,hf⟩
    cases h with
    | cons g hg h =>
      cases h
      exact ⟨g,hg,by simpa [plus_zero] using hf⟩
  · rintro ⟨g,hg,hf⟩
    exact ⟨plus g zero,Exact.cons g hg Exact.nil,by simpa [plus_zero] using hf⟩

-- A generic construction of sums of repeated and possibly different generators.
def scale (t : Nat) (g : E) : E := ⟨t*g.a,t*g.b,t*g.c,t*g.d,t*g.e⟩
theorem exact_scale {G : List E} {g : E} (hg : g ∈ G) (t : Nat) : Exact G t (scale t g) := by
  induction t with
  | zero =>
    have he : scale 0 g = zero := by cases g; simp [scale,zero]
    rw [he]; exact Exact.nil
  | succ t ih =>
    have he : scale (t+1) g = plus g (scale t g) := by
      cases g; simp [scale,plus,Nat.add_mul,Nat.add_comm]
    rw [he]; exact Exact.cons g hg ih
theorem exact_plus {G : List E} {k l : Nat} {x y : E} (hx : Exact G k x) (hy : Exact G l y) :
    Exact G (k+l) (plus x y) := by
  induction hx with
  | nil => simpa [zero_plus] using hy
  | @cons k x g hg hx ih =>
    have h := Exact.cons g hg ih
    simpa [plus_assoc,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using h

-- Literal count formula for the four monomial generators.
def allocation (r s p q u v : Nat) : E := ⟨q+v,p+v,r*u+s*v,q+u,p+u⟩

theorem exact_alloc_forward {r s k : Nat} {x : E} (h : Exact (generators r s) k x) :
    ∃ p q u v : Nat, p+q+u+v=k ∧ x=allocation r s p q u v := by
  induction h with
  | nil => exact ⟨0,0,0,0,rfl,by simp [allocation,zero]⟩
  | @cons k x g hg h ih =>
    obtain ⟨p,q,u,v,hk,rfl⟩ := ih
    simp only [generators,List.mem_cons,List.mem_nil_iff,or_false] at hg
    rcases hg with rfl | rfl | rfl | rfl
    · refine ⟨p+1,q,u,v,by omega,?_⟩
      simp [plus,be,allocation,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    · refine ⟨p,q+1,u,v,by omega,?_⟩
      simp [plus,ad,allocation,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    · refine ⟨p,q,u+1,v,by omega,?_⟩
      simp [plus,de,allocation,Nat.mul_add,Nat.add_assoc,Nat.add_comm]
    · refine ⟨p,q,u,v+1,by omega,?_⟩
      simp [plus,ab,allocation,Nat.mul_add,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
theorem exact_alloc_backward (r s p q u v : Nat) :
    Exact (generators r s) (p+q+u+v) (allocation r s p q u v) := by
  have hp := exact_scale (G:=generators r s) (g:=be) (by simp [generators]) p
  have hq := exact_scale (G:=generators r s) (g:=ad) (by simp [generators]) q
  have hu := exact_scale (G:=generators r s) (g:=de r) (by simp [generators]) u
  have hv := exact_scale (G:=generators r s) (g:=ab s) (by simp [generators]) v
  have h := exact_plus (exact_plus (exact_plus hp hq) hu) hv
  simpa [scale,plus,be,ad,de,ab,allocation,Nat.mul_comm] using h

def packed (r s k : Nat) (x : E) : Prop := ∃ p q u v : Nat,
  p+q+u+v=k ∧ fits (allocation r s p q u v) x
theorem power_iff_packed (r s k : Nat) (x : E) : power (generators r s) k x ↔ packed r s k x := by
  constructor
  · rintro ⟨y,hy,hf⟩
    obtain ⟨p,q,u,v,hk,rfl⟩ := exact_alloc_forward hy
    exact ⟨p,q,u,v,hk,hf⟩
  · rintro ⟨p,q,u,v,hk,hf⟩
    exact ⟨allocation r s p q u v,hk ▸ exact_alloc_backward r s p q u v,hf⟩

-- Greedy cheap-edge matching: first match ad and be; then at most one expensive edge is needed.
def cuts (r s k : Nat) (x : E) : Prop :=
  k ≤ x.b+x.d ∧ k ≤ x.a+x.e ∧
  k ≤ x.a+x.b+x.c/r ∧ k ≤ x.d+x.e+x.c/s

theorem packing_cuts {r s k : Nat} {x : E} (hr : 0<r) (hs : 0<s) (h : packed r s k x) : cuts r s k x := by
  obtain ⟨p,q,u,v,hk,hf⟩ := h
  simp only [fits,allocation] at hf
  obtain ⟨ha,hb,hc,hd,he⟩ := hf
  have hu : u ≤ x.c/r := by
    apply (Nat.le_div_iff_mul_le hr).2
    rw [Nat.mul_comm]; omega
  have hv : v ≤ x.c/s := by
    apply (Nat.le_div_iff_mul_le hs).2
    rw [Nat.mul_comm]; omega
  simp only [cuts]; omega

theorem cuts_packing {r s k : Nat} {x : E} (hr : 0<r) (hs : 0<s) (h : cuts r s k x) : packed r s k x := by
  obtain ⟨A,B,C,D,F⟩ := x
  simp only [cuts] at h
  obtain ⟨hBD,hAF,hAB,hDF⟩ := h
  let p := min B F
  let q := min A D
  by_cases hh : k ≤ p+q
  · let p' := min p k
    let q' := k-p'
    refine ⟨p',q',0,0,by dsimp [q',p']; omega,?_⟩
    simp only [fits,allocation,Nat.add_zero,Nat.mul_zero]
    dsimp [p',q',p,q] at *
    omega
  · have hh' : p+q<k := by omega
    by_cases hAD : A ≤ D
    · by_cases hBF : B ≤ F
      · have : p=B := Nat.min_eq_left hBF
        have : q=A := Nat.min_eq_left hAD
        let u := k-p-q
        have hu : u ≤ C/r := by dsimp [u]; omega
        have huc : r*u ≤ C := by
          rw [Nat.mul_comm]; exact (Nat.le_div_iff_mul_le hr).1 hu
        refine ⟨p,q,u,0,by dsimp [u]; omega,?_⟩
        simp only [fits,allocation,Nat.mul_zero,Nat.add_zero]
        dsimp [u] at *; omega
      · have : p=F := Nat.min_eq_right (by omega)
        have : q=A := Nat.min_eq_left hAD
        omega
    · by_cases hBF : B ≤ F
      · have : p=B := Nat.min_eq_left hBF
        have : q=D := Nat.min_eq_right (by omega)
        omega
      · have : p=F := Nat.min_eq_right (by omega)
        have : q=D := Nat.min_eq_right (by omega)
        let v := k-p-q
        have hv : v ≤ C/s := by dsimp [v]; omega
        have hvc : s*v ≤ C := by
          rw [Nat.mul_comm]; exact (Nat.le_div_iff_mul_le hs).1 hv
        refine ⟨p,q,0,v,by dsimp [v]; omega,?_⟩
        simp only [fits,allocation,Nat.mul_zero,Nat.add_zero,Nat.zero_add]
        dsimp [v] at *; omega

theorem ordinary_iff_cuts {r s k : Nat} (hr : 0<r) (hs : 0<s) (x : E) :
    power (generators r s) k x ↔ cuts r s k x :=
  (power_iff_packed r s k x).trans ⟨packing_cuts hr hs, cuts_packing hr hs⟩

-- Each component power is literally a power in the same exponent monoid.
theorem three_split (k a b c : Nat) (h : k≤a+b+c) :
    k-min k a-min (k-min k a) b ≤ c := by omega

theorem deficit_le (k a c : Nat) (h : k≤a+c) : k-a≤c := by omega

theorem exact_q1 {k : Nat} {y : E} (h : Exact q1 k y) : k = y.b+y.d := by
  induction h with
  | nil => rfl
  | @cons k y g hg h ih =>
    simp [q1] at hg
    rcases hg with rfl | rfl <;> simp [plus,gb,gd] <;> omega

theorem q1_power (k : Nat) (x : E) : power q1 k x ↔ k ≤ x.b+x.d := by
  constructor
  · rintro ⟨y,h,hf⟩
    have he := exact_q1 h
    simp only [fits] at hf; omega
  · intro h
    let b := min k x.b
    let d := k-b
    have hb := exact_scale (G:=q1) (g:=gb 1) (by simp [q1]) b
    have hd := exact_scale (G:=q1) (g:=gd 1) (by simp [q1]) d
    have hsum : b+d=k := by dsimp [b,d]; omega
    refine ⟨plus (scale b (gb 1)) (scale d (gd 1)),hsum ▸ exact_plus hb hd,?_⟩
    simp [fits,plus,scale,gb,gd]; dsimp [b,d]; omega

theorem exact_q2 {k : Nat} {y : E} (h : Exact q2 k y) : k = y.a+y.e := by
  induction h with
  | nil => rfl
  | @cons k y g hg h ih =>
    simp [q2] at hg
    rcases hg with rfl | rfl <;> simp [plus,ga,ge] <;> omega

theorem q2_power (k : Nat) (x : E) : power q2 k x ↔ k ≤ x.a+x.e := by
  constructor
  · rintro ⟨y,h,hf⟩
    have he := exact_q2 h
    simp only [fits] at hf; omega
  · intro h
    let a := min k x.a
    let e := k-a
    have ha := exact_scale (G:=q2) (g:=ga 1) (by simp [q2]) a
    have he := exact_scale (G:=q2) (g:=ge 1) (by simp [q2]) e
    have hsum : a+e=k := by dsimp [a,e]; omega
    refine ⟨plus (scale a (ga 1)) (scale e (ge 1)),hsum ▸ exact_plus ha he,?_⟩
    simp [fits,plus,scale,ga,ge]; dsimp [a,e]; omega

theorem exact_q3 {r k : Nat} {y : E} (h : Exact (q3 r) k y) :
    ∃ c : Nat, k = y.a+y.b+c ∧ y.c=r*c := by
  induction h with
  | nil => exact ⟨0, rfl, by simp [zero]⟩
  | @cons k y g hg h ih =>
    obtain ⟨c,hk,hc⟩ := ih
    simp [q3] at hg
    rcases hg with rfl | rfl | rfl
    · exact ⟨c,by simp [plus,ga]; omega,by simpa [plus,ga] using hc⟩
    · exact ⟨c,by simp [plus,gb]; omega,by simpa [plus,gb] using hc⟩
    · exact ⟨c+1,by simp [plus,gc]; omega,by simp [plus,gc,hc,Nat.mul_add,Nat.add_comm]⟩

theorem q3_power {r : Nat} (hr : 0<r) (k : Nat) (x : E) :
    power (q3 r) k x ↔ k ≤ x.a+x.b+x.c/r := by
  constructor
  · rintro ⟨y,h,hf⟩
    obtain ⟨c,hk,hc⟩ := exact_q3 h
    simp only [fits] at hf
    have hdiv : c ≤ x.c/r := by
      apply (Nat.le_div_iff_mul_le hr).2; rw [Nat.mul_comm,← hc]; omega
    omega
  · intro h
    let a := min k x.a
    let b := min (k-a) x.b
    let c := k-a-b
    have ha := exact_scale (G:=q3 r) (g:=ga 1) (by simp [q3]) a
    have hb := exact_scale (G:=q3 r) (g:=gb 1) (by simp [q3]) b
    have hc := exact_scale (G:=q3 r) (g:=gc r) (by simp [q3]) c
    have hsum : a+b+c=k := by dsimp [a,b,c]; omega
    have hdiv : c ≤ x.c/r := three_split k x.a x.b (x.c/r) h
    have hmul := (Nat.le_div_iff_mul_le hr).1 hdiv
    refine ⟨plus (plus (scale a (ga 1)) (scale b (gb 1))) (scale c (gc r)),
      hsum ▸ exact_plus (exact_plus ha hb) hc,?_⟩
    simp [fits,plus,scale,ga,gb,gc]; dsimp [a,b,c] at hmul ⊢; omega

theorem exact_q4 {s k : Nat} {y : E} (h : Exact (q4 s) k y) :
    ∃ c : Nat, k = y.d+y.e+c ∧ y.c=s*c := by
  induction h with
  | nil => exact ⟨0, rfl, by simp [zero]⟩
  | @cons k y g hg h ih =>
    obtain ⟨c,hk,hc⟩ := ih
    simp [q4] at hg
    rcases hg with rfl | rfl | rfl
    · exact ⟨c+1,by simp [plus,gc]; omega,by simp [plus,gc,hc,Nat.mul_add,Nat.add_comm]⟩
    · exact ⟨c,by simp [plus,gd]; omega,by simpa [plus,gd] using hc⟩
    · exact ⟨c,by simp [plus,ge]; omega,by simpa [plus,ge] using hc⟩

theorem q4_power {s : Nat} (hs : 0<s) (k : Nat) (x : E) :
    power (q4 s) k x ↔ k ≤ x.d+x.e+x.c/s := by
  constructor
  · rintro ⟨y,h,hf⟩
    obtain ⟨c,hk,hc⟩ := exact_q4 h
    simp only [fits] at hf
    have hdiv : c ≤ x.c/s := by
      apply (Nat.le_div_iff_mul_le hs).2; rw [Nat.mul_comm,← hc]; omega
    omega
  · intro h
    let d := min k x.d
    let e := min (k-d) x.e
    let c := k-d-e
    have hd := exact_scale (G:=q4 s) (g:=gd 1) (by simp [q4]) d
    have he := exact_scale (G:=q4 s) (g:=ge 1) (by simp [q4]) e
    have hc := exact_scale (G:=q4 s) (g:=gc s) (by simp [q4]) c
    have hsum : d+e+c=k := by dsimp [d,e,c]; omega
    have hdiv : c ≤ x.c/s := three_split k x.d x.e (x.c/s) h
    have hmul := (Nat.le_div_iff_mul_le hs).1 hdiv
    refine ⟨plus (plus (scale d (gd 1)) (scale e (ge 1))) (scale c (gc s)),
      hsum ▸ exact_plus (exact_plus hd he) hc,?_⟩
    simp [fits,plus,scale,gd,ge,gc]; dsimp [d,e,c] at hmul ⊢; omega

def symbolic (r s k : Nat) (x : E) : Prop :=
  power q1 k x ∧ power q2 k x ∧ power (q3 r) k x ∧ power (q4 s) k x

theorem all_powers_eq {r s : Nat} (hr : 0<r) (hs : 0<s) (k : Nat) (x : E) :
    power (generators r s) k x ↔ symbolic r s k x := by
  rw [ordinary_iff_cuts hr hs, symbolic,q1_power,q2_power,q3_power hr,q4_power hs]
  rfl

-- The four displayed components are indispensable at k=1.
theorem component_witnesses {r s : Nat} (hr : 0<r) (hs : 0<s) :
    (∃ x, ¬ power q1 1 x ∧ power q2 1 x ∧ power (q3 r) 1 x ∧ power (q4 s) 1 x) ∧
    (∃ x, power q1 1 x ∧ ¬ power q2 1 x ∧ power (q3 r) 1 x ∧ power (q4 s) 1 x) ∧
    (∃ x, power q1 1 x ∧ power q2 1 x ∧ ¬ power (q3 r) 1 x ∧ power (q4 s) 1 x) ∧
    (∃ x, power q1 1 x ∧ power q2 1 x ∧ power (q3 r) 1 x ∧ ¬ power (q4 s) 1 x) := by
  simp only [q1_power,q2_power,q3_power hr,q4_power hs]
  refine ⟨⟨⟨1,0,0,0,1⟩,?_⟩,⟨⟨0,1,0,1,0⟩,?_⟩,⟨⟨0,0,0,1,1⟩,?_⟩,⟨⟨1,1,0,0,0⟩,?_⟩⟩ <;> simp

-- Literal standard weighting is multiplication by a fixed positive vector on squarefree vectors.
def squarefree (x : E) : Prop := x.a≤1 ∧ x.b≤1 ∧ x.c≤1 ∧ x.d≤1 ∧ x.e≤1
def positive (w : E) : Prop := 0<w.a ∧ 0<w.b ∧ 0<w.c ∧ 0<w.d ∧ 0<w.e
def weight (w x : E) : E := ⟨w.a*x.a,w.b*x.b,w.c*x.c,w.d*x.d,w.e*x.e⟩

theorem gen_antichain {r s : Nat} (_hr : 0<r) (_hs : 0<s) {g h : E}
    (hg : g ∈ generators r s) (hh : h ∈ generators r s) (hf : fits g h) : g=h := by
  simp [generators] at hg hh
  rcases hg with rfl | rfl | rfl | rfl <;>
    rcases hh with rfl | rfl | rfl | rfl <;>
    simp [fits,be,ad,de,ab] at hf <;> try rfl <;> omega

theorem minimal_generator {r s : Nat} (hr : 0<r) (hs : 0<s) {g x : E}
    (hg : g ∈ generators r s) (hpow : power (generators r s) 1 x) (hfit : fits x g) : x=g := by
  obtain ⟨h,hh,hf⟩ := (power_one _ _).1 hpow
  have he := gen_antichain hr hs hh hg (fits_trans hf hfit)
  exact fits_antisymm hfit (he ▸ hf)

theorem weighted_c_two_values {w x : E} (hx : squarefree x) :
    (weight w x).c=0 ∨ (weight w x).c=w.c := by
  have hc : x.c=0 ∨ x.c=1 := by simp only [squarefree] at hx; omega
  rcases hc with h|h <;> simp [weight,h]

theorem no_weighting {r s : Nat} (hr : 0<r) (hs : 0<s) (hne : r≠s) :
    ¬ ∃ (w : E) (G : List E), positive w ∧ (∀ g∈G, squarefree g) ∧
      (∀ x, power (generators r s) 1 x ↔ power (G.map (weight w)) 1 x) := by
  rintro ⟨w,G,hw,hG,hI⟩
  have get_weighted : ∀ g∈generators r s, ∃ t∈G, weight w t=g := by
    intro g hg
    have hpow : power (generators r s) 1 g := (power_one _ _).2 ⟨g,hg,fits_refl g⟩
    obtain ⟨h,hh,hf⟩ := (power_one _ _).1 ((hI g).1 hpow)
    obtain ⟨t,ht,he⟩ := List.mem_map.1 hh
    have hp : power (generators r s) 1 h := (hI h).2 ((power_one _ _).2 ⟨h,hh,fits_refl h⟩)
    exact ⟨t,ht,he.trans (minimal_generator hr hs hg hp hf)⟩
  obtain ⟨t,ht,he⟩ := get_weighted (de r) (by simp [generators])
  obtain ⟨u,hu,hf⟩ := get_weighted (ab s) (by simp [generators])
  have ht' := weighted_c_two_values (w:=w) (hG t ht)
  have hu' := weighted_c_two_values (w:=w) (hG u hu)
  rw [he] at ht'; rw [hf] at hu'
  simp only [de,ab] at ht' hu'; omega

-- The same cuts give monomial integral-closure root saturation of every power.
theorem homogeneous_cuts {r s k : Nat} (hr : 0<r) (hs : 0<s) (x : E) :
    cuts r s k x ↔ k≤x.b+x.d ∧ k≤x.a+x.e ∧
      r*k ≤ r*(x.a+x.b)+x.c ∧ s*k ≤ s*(x.d+x.e)+x.c := by
  simp only [cuts]
  constructor
  · rintro ⟨h1,h2,h3,h4⟩
    have h3' : k-(x.a+x.b)≤x.c/r := deficit_le k (x.a+x.b) (x.c/r) h3
    have h4' : k-(x.d+x.e)≤x.c/s := deficit_le k (x.d+x.e) (x.c/s) h4
    have hm3 := (Nat.le_div_iff_mul_le hr).1 h3'
    have hm4 := (Nat.le_div_iff_mul_le hs).1 h4'
    have hk3 : k≤x.a+x.b+(k-(x.a+x.b)) := by omega
    have hk4 : k≤x.d+x.e+(k-(x.d+x.e)) := by omega
    have ht3 := Nat.mul_le_mul_left r hk3
    have ht4 := Nat.mul_le_mul_left s hk4
    rw [Nat.mul_add] at ht3 ht4
    rw [Nat.mul_comm (k-(x.a+x.b)) r] at hm3
    rw [Nat.mul_comm (k-(x.d+x.e)) s] at hm4
    omega
  · rintro ⟨h1,h2,h3,h4⟩
    have h3' : r*(k-(x.a+x.b))≤x.c := by
      by_cases h : k≤x.a+x.b
      · simp [Nat.sub_eq_zero_of_le h]
      · rw [Nat.mul_sub_left_distrib]; omega
    have h4' : s*(k-(x.d+x.e))≤x.c := by
      by_cases h : k≤x.d+x.e
      · simp [Nat.sub_eq_zero_of_le h]
      · rw [Nat.mul_sub_left_distrib]; omega
    rw [Nat.mul_comm] at h3' h4'
    have hd3 := (Nat.le_div_iff_mul_le hr).2 h3'
    have hd4 := (Nat.le_div_iff_mul_le hs).2 h4'
    omega

theorem root_saturation {r s k m : Nat} (hr : 0<r) (hs : 0<s) (hm : 0<m) (x : E) :
    power (generators r s) (m*k) (scale m x) ↔ power (generators r s) k x := by
  rw [ordinary_iff_cuts hr hs, ordinary_iff_cuts hr hs,
    homogeneous_cuts hr hs, homogeneous_cuts hr hs]
  simp only [scale]
  -- Distributivity and associativity isolate the positive common factor m.
  constructor <;> rintro ⟨h1,h2,h3,h4⟩
  · have e1 : m*x.b+m*x.d=m*(x.b+x.d) := by rw [Nat.mul_add]
    have e2 : m*x.a+m*x.e=m*(x.a+x.e) := by rw [Nat.mul_add]
    have e3 : r*(m*x.a+m*x.b)+m*x.c=m*(r*(x.a+x.b)+x.c) := by
      simp [Nat.mul_add,Nat.mul_left_comm]
    have e4 : s*(m*x.d+m*x.e)+m*x.c=m*(s*(x.d+x.e)+x.c) := by
      simp [Nat.mul_add,Nat.mul_left_comm]
    rw [e1] at h1; rw [e2] at h2
    rw [e3,Nat.mul_left_comm r m k] at h3
    rw [e4,Nat.mul_left_comm s m k] at h4
    exact ⟨(Nat.le_of_mul_le_mul_left h1 hm),(Nat.le_of_mul_le_mul_left h2 hm),
      (Nat.le_of_mul_le_mul_left h3 hm),(Nat.le_of_mul_le_mul_left h4 hm)⟩
  · exact ⟨by simpa [Nat.mul_add] using Nat.mul_le_mul_left m h1,
      by simpa [Nat.mul_add] using Nat.mul_le_mul_left m h2,
      by simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using Nat.mul_le_mul_left m h3,
      by simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using Nat.mul_le_mul_left m h4⟩

#print axioms ordinary_iff_cuts
#print axioms all_powers_eq
#print axioms component_witnesses
#print axioms gen_antichain
#print axioms no_weighting
#print axioms homogeneous_cuts
#print axioms root_saturation
end Simis9
