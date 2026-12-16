import Std
open Lean.Grind
namespace FK65Cubic65
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {F : Type} [Field F] [IsCharP F 2]

def B : Nat → F → F
  | 0, x => x
  | n+1, x => (B n x)^2

theorem B_eq_pow (k : Nat) (x : F) : B k x=x^(2^k) := by
  induction k with
  | zero => simp [B, Semiring.pow_one]
  | succ k ih =>
    rw [B, ih, Nat.pow_succ, Nat.mul_two, Semiring.pow_add]
    grind

theorem B_add (k : Nat) (x y : F) : B k (x+y)=B k x+B k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_mul (k : Nat) (x y : F) : B k (x*y)=B k x*B k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_one (k : Nat) : B k (1:F)=1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_zero (k : Nat) : B k (0:F)=0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_pow (k n : Nat) (x : F) : B k (x^n)=(B k x)^n := by
  induction n with
  | zero => simp [Semiring.pow_zero, B_one]
  | succ n ih => rw [Semiring.pow_succ, B_mul, ih, Semiring.pow_succ]

def H (k : Nat) (x : F) : F := x+x*B k x*(B k x+B k (B k x))^(2^k-2)

theorem B_H (k : Nat) (x : F) : B k (H k x)=H k (B k x) := by
  simp [H, B_add, B_mul, B_pow]

theorem w_power (k : Nat) (hk : 1≤k) (w : F) :
    w^(2^k-2)*w^2=B k w := by
  rw [← Semiring.pow_add, B_eq_pow]
  have h : 2≤2^k := by
    simpa using Nat.pow_le_pow_right (by decide : 0<2) hk
  rw [Nat.sub_add_cancel h]

theorem B_comp (i j : Nat) (x : F) : B (i+j) x=B i (B j x) := by
  induction i with
  | zero => simp [B]
  | succ i ih => rw [Nat.succ_add]; simp only [B, ih]

theorem B_comm (i j : Nat) (x : F) : B i (B j x)=B j (B i x) := by
  rw [← B_comp, Nat.add_comm, B_comp]

theorem B_period_multiple (k n : Nat) (x : F) (hx : B k x=x) : B (n*k) x=x := by
  induction n with
  | zero => simp [B]
  | succ n ih => rw [Nat.succ_mul, B_comp, hx, ih]

def Trace (k : Nat) : Nat → F → F
  | 0, _ => 0
  | e+1, x => x+Trace k e (B k x)

theorem trace_shift (k e : Nat) (x : F) :
    B k (Trace k e x)+Trace k e x=x+B (e*k) x := by
  induction e generalizing x with
  | zero => simp [Trace,B_zero,B]; grind
  | succ e ih =>
    simp only [Trace,B_add,Nat.succ_mul,B_comp]
    have hh := ih (B k x)
    grind

theorem trace_add (k r s : Nat) (x : F) :
    Trace k (r+s) x=Trace k r x+Trace k s (B (r*k) x) := by
  induction r generalizing x with
  | zero => simp [Trace,B]; grind
  | succ r ih =>
    rw [Nat.succ_add,Trace,Trace,ih,Nat.succ_mul,B_comp]
    have h := B_comm (r*k) k x
    grind

theorem trace_multiple_zero (k r n : Nat) (x : F) (hp : B (r*k) x=x)
    (ht : Trace k r x=0) : Trace k (n*r) x=0 := by
  induction n with
  | zero => simp [Trace]
  | succ n ih =>
    rw [Nat.succ_mul,trace_add,ih,Nat.mul_assoc,B_period_multiple _ _ _ hp,ht]
    grind


def D (x y : F) : F := x^3+x^2*y+y^3
def N (x y : F) : F := x^3+x*y^2+y^3

theorem invariants_cyclic (x y z : F) (ht : x+y+z=0) :
    D y z = D x y ∧ N y z = N x y := by unfold D N; grind

theorem invariants_difference (x y z : F) (ht : x+y+z=0) :
    D x y+x*y*z=N x y := by unfold D N; grind

theorem B_inv (k : Nat) (x : F) : B k x⁻¹ = (B k x)⁻¹ := by
  by_cases hx : x=0
  · simp [hx,Field.inv_zero,B_zero]
  · have h := B_mul k x x⁻¹
    rw [Field.mul_inv_cancel hx,B_one] at h
    grind

theorem B_div (k : Nat) (x y : F) : B k (x/y)= B k x / B k y := by
  simp [Field.div_eq_mul_inv,B_mul,B_inv]

theorem H_scale (k : Nat) (hk : 1≤k) (c x : F) (hc : B k c=c) : H k (c*x)=c*H k x := by
  by_cases hz : c=0
  · simp [hz,H]; grind
  have hpow := w_power k hk c
  rw [hc] at hpow
  have hp : c*c^(2^k-2)=1 := by grind
  simp only [H,B_mul,hc,← Semiring.left_distrib,CommSemiring.mul_pow]
  grind

theorem H_rational (k : Nat) (hk : 1≤k) (x y z : F)
    (hxy : B k x=y) (hyz : B k y=z) (hzx : B k z=x) (hn : y+z≠0) :
    H k x=x+x*y*(z+x)/(y+z)^2 := by
  have hh := w_power k hk (y+z)
  rw [B_add,hyz,hzx] at hh
  simp only [H,hxy,hyz]
  grind

theorem H_tracezero (k : Nat) (hk : 1≤k) (x y z : F)
    (hxy : B k x=y) (hyz : B k y=z) (hzx : B k z=x)
    (hx : x≠0) (ht : x+y+z=0) : H k x=z^2/x := by
  have hn : y+z≠0 := by grind
  rw [H_rational k hk x y z hxy hyz hzx hn]
  grind

theorem differences (x y z : F) (hx : x≠0) (hy : y≠0) (hz : z≠0) (ht : x+y+z=0) :
    let u:=z^2/x; let v:=x^2/y; let w:=y^2/z
    v+w=D x y/(y*z) ∧ w+u=D x y/(x*z) ∧ u+v=D x y/(x*y) := by
  dsimp
  unfold D
  have hxy : x*y≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim hx hy
  have hxz : x*z≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim hx hz
  have hyz : y*z≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim hy hz
  refine ⟨?_,?_,?_⟩ <;> grind

theorem output_trace (x y z : F) (hx : x≠0) (hy : y≠0) (hz : z≠0) (ht : x+y+z=0) :
    z^2/x+x^2/y+y^2/z=(x^2+x*y+y^2)^2/(x*y*z) := by grind

theorem iteration_identity (x y z : F) (hx : x≠0) (hy : y≠0) (hz : z≠0) (ht : x+y+z=0)
    (hd : D x y≠0) :
    let u:=z^2/x; let v:=x^2/y; let w:=y^2/z
    u+u*v*(w+u)/(v+w)^2 = (N x y/D x y)*u := by
  dsimp
  obtain ⟨h1,h2,h3⟩ := differences x y z hx hy hz ht
  rw [h1,h2]
  have he := invariants_difference x y z ht
  have hxz : x*z≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim hx hz
  have hyz : y*z≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim hy hz
  have hh : D x y/(y*z) ≠ 0 := by grind
  have hs : (D x y/(y*z))^2 ≠ 0 := by grind
  have hr : (x^2/y)*(D x y/(x*z))/(D x y/(y*z))^2=x*y*z/D x y := by
    clear h1 h2 h3 he ht hh hs hxz hyz
    simp only [Field.div_eq_mul_inv, Field.inv_mul, Field.inv_pow, Field.inv_inv]
    grind
  have hq : 1 + x*y*z/D x y = N x y/D x y := by grind
  have ho : z^2/x + z^2/x*(x^2/y)*(D x y/(x*z))/(D x y/(y*z))^2 = z^2/x*(1+(x^2/y)*(D x y/(x*z))/(D x y/(y*z))^2) := by grind
  rw [ho,hr,hq]
  grind

theorem cubic_period (k : Nat) (x : F) (hx : B k (B k (B k x))=x) : B (6*k) x=x := by
  have h3 : B (3*k) x=x := by rw [show 3*k=k+(k+k) by omega,B_comp,B_comp,hx]
  rw [show 6*k=2*(3*k) by omega]
  exact B_period_multiple _ _ _ h3

theorem cubic_trace (k : Nat) (x : F) (hx : B k (B k (B k x))=x) : Trace k 6 x=0 := by
  simp [Trace,hx]
  grind

def G (k e : Nat) (x : F) : F := H k x+Trace k e x

-- A trace-zero cubic input avoiding two explicit homogeneous forms
-- produces a literal collision on every extension of degree divisible by six.
theorem multiple6_collision (k n : Nat) (hk : 1≤k) (x y z : F)
    (hxy : B k x=y) (hyz : B k y=z) (hzx : B k z=x)
    (hx : x≠0) (ht : x+y+z=0) (hd : D x y≠0) (ht2 : x^2+x*y+y^2≠0) :
    ∃ a b : F, a≠b ∧ B ((n*6)*k) a=a ∧ B ((n*6)*k) b=b ∧ G k (n*6) a=G k (n*6) b := by
  have hy : y≠0 := by intro h; rw [h,B_zero] at hyz; rw [←hyz,B_zero] at hzx; exact hx hzx.symm
  have hz : z≠0 := by intro h; rw [h,B_zero] at hzx; exact hx hzx.symm
  let u:=z^2/x
  let v:=x^2/y
  let w:=y^2/z
  let c:=N x y/D x y
  have hH : H k x=u := H_tracezero k hk x y z hxy hyz hzx hx ht
  have huv : B k u=v := by simp [u,v,B_div,B_pow,hxy,hzx]
  have hvw : B k v=w := by simp [v,w,B_div,B_pow,hxy,hyz]
  have hwu : B k w=u := by simp [w,u,B_div,B_pow,hyz,hzx]
  obtain ⟨hdc,hnc⟩ := invariants_cyclic x y z ht
  have hc : B k c=c := by
    unfold D at hdc
    unfold N at hnc
    simp [c,N,D,B_div,B_add,B_mul,B_pow,hxy,hyz,hdc,hnc]
  have hnon : v+w≠0 := by
    change x^2/y+y^2/z≠0
    rw [(differences x y z hx hy hz ht).1]
    have hp : y*z≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim hy hz
    grind
  have hiter : H k u=c*u := by
    rw [H_rational k hk u v w huv hvw hwu hnon]
    exact iteration_identity x y z hx hy hz ht hd
  have hmatch : H k (c*x)=c*u := by rw [H_scale k hk c x hc,hH]
  have hout : u+v+w≠0 := by
    change z^2/x+x^2/y+y^2/z≠0
    rw [output_trace x y z hx hy hz ht]
    have hxy' : x*y≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim hx hy
    have hp : x*y*z≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim hxy' hz
    grind
  have hne : u≠c*x := by
    intro h
    have hh := congrArg (B k) h
    rw [huv,B_mul,hc,hxy] at hh
    have hhh := congrArg (B k) hh
    rw [hvw,B_mul,hc,hyz] at hhh
    exact hout (by rw [h,hh,hhh]; grind)
  have ha : B k (B k (B k u))=u := by rw [huv,hvw,hwu]
  have hb : B k (B k (B k (c*x)))=c*x := by simp [B_mul,hc,hxy,hyz,hzx]
  have hap := cubic_period k u ha
  have hbp := cubic_period k (c*x) hb
  have hat := trace_multiple_zero k 6 n u hap (cubic_trace k u ha)
  have hbt := trace_multiple_zero k 6 n (c*x) hbp (cubic_trace k (c*x) hb)
  refine ⟨u,c*x,hne,?_,?_,?_⟩
  · rw [Nat.mul_assoc]; exact B_period_multiple _ _ _ hap
  · rw [Nat.mul_assoc]; exact B_period_multiple _ _ _ hbp
  · rw [G,G,hat,hbt,hiter,hmatch]

-- A monic polynomial of degree cs.length, with coefficients in ascending
-- degree and implicit leading coefficient 1. Synthetic division is exact.
def monic (cs : List F) (x : F) : F := match cs with
  | [] => 1
  | a::as => a+x*monic as x

def quotient (cs : List F) (r : F) : List F := match cs with
  | [] => []
  | [_] => []
  | _::b::bs => monic (b::bs) r :: quotient (b::bs) r

theorem quotient_length (cs : List F) (r : F) : (quotient cs r).length=cs.length-1 := by
  induction cs with
  | nil => rfl
  | cons a as ih =>
    cases as with
    | nil => rfl
    | cons b bs => simp [quotient,ih]

theorem synthetic (cs : List F) (r x : F) (hc : cs≠[]) :
    monic cs x+monic cs r=(x+r)*monic (quotient cs r) x := by
  induction cs with
  | nil => contradiction
  | cons a as ih =>
    cases as with
    | nil => simp [monic,quotient]; grind
    | cons b bs =>
      have ht := ih (by simp : b::bs≠[])
      simp only [monic,quotient] at *
      grind

theorem roots_bound (cs rs : List F) (hd : rs.Nodup)
    (hr : ∀ x∈rs, monic cs x=0) : rs.length≤cs.length := by
  induction rs generalizing cs with
  | nil => simp
  | cons r rs ih =>
    have hrd := List.nodup_cons.mp hd
    have hz : monic cs r=0 := hr r (by simp)
    have hcs : cs≠[] := by intro h; rw [h,monic] at hz; grind
    have hq : ∀ x∈rs, monic (quotient cs r) x=0 := by
      intro x hx
      have hx0 := hr x (by simp [hx])
      have h := synthetic cs r x hcs
      rw [hx0,hz] at h
      have hne : x≠r := by intro he; exact hrd.1 (he ▸ hx)
      have hsum : x+r≠0 := by grind
      grind
    have hh := ih (quotient cs r) hrd.2 hq
    rw [quotient_length] at hh
    cases cs <;> simp_all <;> omega

-- The product (r^3+r+1)(r^2+r+1) is the degree-five obstruction.
theorem bad_poly (r : F) : monic [1,0,0,0,1] r=(r^3+r+1)*(r^2+r+1) := by
  simp [monic]
  grind

theorem six_good_ratio (rs : List F) (hd : rs.Nodup) (hl : 5<rs.length) :
    ∃ r∈rs, r^3+r+1≠0 ∧ r^2+r+1≠0 := by
  classical
  by_cases hn : ∃ r∈rs, r^3+r+1≠0 ∧ r^2+r+1≠0
  · exact hn
  exfalso
  have hr : ∀ r∈rs, monic [1,0,0,0,1] r=0 := by
    intro r hm
    rw [bad_poly]
    have h : ¬(r^3+r+1≠0 ∧ r^2+r+1≠0) := by intro hh; exact hn ⟨r,hm,hh⟩
    grind
  have hh := roots_bound [1,0,0,0,1] rs hd hr
  simp at hh
  omega

-- Projective ratios supplied by the cubic trace-zero space; its q+1
-- distinct ratios are a finite-field cardinality lemma outside Std.
theorem six_ratios_collision (k n : Nat) (hk : 1≤k) (rs : List F)
    (hd : rs.Nodup) (hl : 5<rs.length)
    (hpre : ∀ r∈rs, ∃ x : F, x≠0 ∧ B k x=r*x ∧ B k (B k (B k x))=x ∧
      x+B k x+B k (B k x)=0) :
    ∃ a b : F, a≠b ∧ B ((n*6)*k) a=a ∧ B ((n*6)*k) b=b ∧ G k (n*6) a=G k (n*6) b := by
  obtain ⟨r,hm,hc,hq⟩ := six_good_ratio rs hd hl
  obtain ⟨x,hx,hxy,hp,ht⟩ := hpre r hm
  let y:=B k x
  let z:=B k y
  have hd' : D x y≠0 := by
    change D x (B k x)≠0
    rw [hxy]
    unfold D
    grind
  have ht' : x^2+x*y+y^2≠0 := by
    change x^2+x*B k x+(B k x)^2≠0
    rw [hxy]
    grind
  exact multiple6_collision k n hk x y z rfl rfl hp hx ht hd' ht'

-- At q=4 the cubic obstruction is impossible on every admissible ratio.
theorem q4_ratio_identity (x r : F) (hx : x≠0) (hxy : B 2 x=r*x)
    (ht : x+B 2 x+B 2 (B 2 x)=0) : r^5=r+1 := by
  have h4 : x^4=r*x := by simpa [B_eq_pow] using hxy
  rw [hxy,B_mul,hxy] at ht
  have hr4 : B 2 r=r^4 := by simpa using B_eq_pow 2 r
  rw [hr4] at ht
  grind

theorem q4_no_cubic_bad (r : F) (hr : r^5=r+1) : r^3+r+1≠0 := by grind

theorem q4_ratios_collision (n : Nat) (rs : List F)
    (hd : rs.Nodup) (hl : 2<rs.length)
    (hpre : ∀ r∈rs, ∃ x : F, x≠0 ∧ B 2 x=r*x ∧ B 2 (B 2 (B 2 x))=x ∧
      x+B 2 x+B 2 (B 2 x)=0) :
    ∃ a b : F, a≠b ∧ B ((n*6)*2) a=a ∧ B ((n*6)*2) b=b ∧ G 2 (n*6) a=G 2 (n*6) b := by
  classical
  have hgood : ∃ r∈rs, r^2+r+1≠0 := by
    by_cases h : ∃ r∈rs, r^2+r+1≠0
    · exact h
    exfalso
    have hr : ∀ r∈rs, monic [1,1] r=0 := by
      intro r hm
      have hh : r^2+r+1=0 := by
        by_cases he : r^2+r+1=0
        · exact he
        exact False.elim (h ⟨r,hm,he⟩)
      simp [monic]
      grind
    have hh := roots_bound [1,1] rs hd hr
    simp at hh
    omega
  obtain ⟨r,hm,hq⟩ := hgood
  obtain ⟨x,hx,hxy,hp,ht⟩ := hpre r hm
  have hc := q4_no_cubic_bad r (q4_ratio_identity x r hx hxy ht)
  let y:=B 2 x
  let z:=B 2 y
  have hd' : D x y≠0 := by
    change D x (B 2 x)≠0
    rw [hxy]
    unfold D
    grind
  have ht' : x^2+x*y+y^2≠0 := by
    change x^2+x*B 2 x+(B 2 x)^2≠0
    rw [hxy]
    grind
  exact multiple6_collision 2 n (by decide) x y z rfl rfl hp hx ht hd' ht'

#print axioms invariants_cyclic
#print axioms H_scale
#print axioms H_rational
#print axioms H_tracezero
#print axioms differences
#print axioms output_trace
#print axioms iteration_identity
#print axioms multiple6_collision
#print axioms quotient_length
#print axioms synthetic
#print axioms roots_bound
#print axioms six_good_ratio
#print axioms six_ratios_collision
#print axioms q4_ratios_collision
end FK65Cubic65
