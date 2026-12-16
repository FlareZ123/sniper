import Lean

/-! Arithmetic of rooted triangulated-polygon signatures. All integers,
    no native_decide. Graph/face trace and power arguments are analytic. -/
namespace OuterplanarCancellation16

def TA (t s a b c d : Int) := (t-1)*a*c + s*(t+1)*b*d
def TB (t s a b c d : Int) := t*(a*d+s*b*c)

def Resid (t v : Int) : Prop := ∃ w : Int, v=t*w ∨ v=t*w+1 ∨ v=t*w-1

def Shape (t a b : Int) : Prop :=
  ∃ k : Int, k ≠ 0 ∧
   ((a=k ∧ (b=k ∨ b= -k)) ∨
    ∃ u v : Int, a=k*(t*u+1) ∧ b=k*t*v ∧ Resid t v)

def Rep (t a b : Int) : Prop :=
  (a=1 ∧ (b=1 ∨ b= -1)) ∨
  ∃ u v : Int, a=t*u+1 ∧ b=t*v ∧ Resid t v

theorem unit_ne_multiple (t u v : Int) (ht : 2 ≤ t) : t*u+1 ≠ t*v := by
  intro h
  have h2 := congrArg (fun z : Int => z % t) h
  change (t*u+1)%t = (t*v)%t at h2
  rw [Int.add_emod,Int.mul_emod,Int.mul_emod] at h2
  simp [Int.emod_eq_of_lt (by decide : (0:Int) ≤ 1) (by omega : (1:Int)<t)] at h2

theorem shape_rep (t a b : Int) (h : Shape t a b) :
    ∃ k x y : Int, k≠0 ∧ a=k*x ∧ b=k*y ∧ Rep t x y := by
  obtain ⟨k,hk,⟨ha,hb|hb⟩|⟨u,v,ha,hb,hr⟩⟩ := h
  · exact ⟨k,1,1,hk,by grind,by grind,Or.inl ⟨rfl,Or.inl rfl⟩⟩
  · exact ⟨k,1,-1,hk,by grind,by grind,Or.inl ⟨rfl,Or.inr rfl⟩⟩
  · exact ⟨k,t*u+1,t*v,hk,ha,by grind,Or.inr ⟨u,v,rfl,rfl,hr⟩⟩

theorem shape_scale (t a b k : Int) (hk : k≠0) (h : Shape t a b) : Shape t (k*a) (k*b) := by
  obtain ⟨l,hl,⟨ha,hb|hb⟩|⟨u,v,ha,hb,hr⟩⟩ := h
  · exact ⟨k*l,Int.mul_ne_zero hk hl,Or.inl ⟨by grind,Or.inl (by grind)⟩⟩
  · exact ⟨k*l,Int.mul_ne_zero hk hl,Or.inl ⟨by grind,Or.inr (by grind)⟩⟩
  · exact ⟨k*l,Int.mul_ne_zero hk hl,Or.inr ⟨u,v,by grind,by grind,hr⟩⟩

theorem resid_flip (t v : Int) (h : Resid t v) : Resid t (-v) := by
  obtain ⟨w,h|h|h⟩ := h
  · exact ⟨-w,Or.inl (by grind)⟩
  · exact ⟨-w,Or.inr (Or.inr (by grind))⟩
  · exact ⟨-w,Or.inr (Or.inl (by grind))⟩

theorem shape_flip (t a b : Int) (h : Shape t a b) : Shape t a (-b) := by
  obtain ⟨k,hk,⟨ha,hb|hb⟩|⟨u,v,ha,hb,hr⟩⟩ := h
  · exact ⟨k,hk,Or.inl ⟨ha,Or.inr (by grind)⟩⟩
  · exact ⟨k,hk,Or.inl ⟨ha,Or.inl (by grind)⟩⟩
  · exact ⟨k,hk,Or.inr ⟨u,-v,ha,by grind,resid_flip t v hr⟩⟩

theorem rep_triangle (t s a b c d : Int) (ht : 2 ≤ t) (hs : s=1 ∨ s= -1)
    (h1 : Rep t a b) (h2 : Rep t c d) : Shape t (TA t s a b c d) (TB t s a b c d) := by
  rcases h1 with ⟨ha,he⟩|⟨u,v,ha,hb,hr⟩ <;> rcases h2 with ⟨hc,hf⟩|⟨x,y,hc,hd,hq⟩
  · subst a; subst c
    have H : (2:Int)*t≠0 := Int.mul_ne_zero (by decide) (by omega)
    rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;> rcases hf with rfl|rfl <;> simp [TA,TB]
    all_goals first
      | exact ⟨2*t,H,Or.inl ⟨by grind,Or.inl (by grind)⟩⟩
      | exact ⟨2*t,H,Or.inl ⟨by grind,Or.inr (by grind)⟩⟩
      | exact ⟨-2,by decide,Or.inr ⟨0,0,by grind,by grind,⟨0,Or.inl (by grind)⟩⟩⟩
  · subst a; subst c; subst d
    let U := -1-(t-1)*x-s*(t+1)*b*y
    let V := -(t*y+s*b*(t*x+1))
    refine ⟨-1,by decide,Or.inr ⟨U,V,?_,?_,?_⟩⟩
    · simp [TA,U]; grind
    · simp [TB,V]; grind
    · rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;>
        first | exact ⟨-y-x,Or.inr (Or.inr (by simp [V]; grind))⟩
              | exact ⟨-y+x,Or.inr (Or.inl (by simp [V]; grind))⟩
  · subst a; subst b; subst c
    let U := -1-(t-1)*u-s*(t+1)*d*v
    let V := -(d*(t*u+1)+s*t*v)
    refine ⟨-1,by decide,Or.inr ⟨U,V,?_,?_,?_⟩⟩
    · simp [TA,U]; grind
    · simp [TB,V]; grind
    · rcases hs with rfl|rfl <;> rcases hf with rfl|rfl <;>
        first | exact ⟨-u-v,Or.inr (Or.inr (by simp [V]; grind))⟩
              | exact ⟨u-v,Or.inr (Or.inl (by simp [V]; grind))⟩
              | exact ⟨-u+v,Or.inr (Or.inr (by simp [V]; grind))⟩
              | exact ⟨u+v,Or.inr (Or.inl (by simp [V]; grind))⟩
  · subst a; subst b; subst c; subst d
    let U := -1-(t-1)*(t*u*x+u+x)-s*(t+1)*t*v*y
    let V := -((t*u+1)*y+s*v*(t*x+1))
    refine ⟨-1,by decide,Or.inr ⟨U,t*V,?_,?_,⟨V,Or.inl rfl⟩⟩⟩
    · simp [TA,U]; grind
    · simp [TB,V]; grind

theorem shape_triangle (t s a b c d : Int) (ht : 2 ≤ t) (hs : s=1 ∨ s= -1)
    (h1 : Shape t a b) (h2 : Shape t c d) : Shape t (TA t s a b c d) (TB t s a b c d) := by
  obtain ⟨k,x,y,hk,ha,hb,hx⟩ := shape_rep t a b h1
  obtain ⟨l,z,w,hl,hc,hd,hz⟩ := shape_rep t c d h2
  have H := shape_scale t _ _ (k*l) (Int.mul_ne_zero hk hl) (rep_triangle t s x y z w ht hs hx hz)
  have ea : TA t s a b c d = (k*l)*TA t s x y z w := by simp [TA,ha,hb,hc,hd]; grind
  have eb : TB t s a b c d = (k*l)*TB t s x y z w := by simp [TB,ha,hb,hc,hd]; grind
  rw [ea,eb]; exact H

inductive Expr where
  | leaf
  | tri (negative : Bool) (x y : Expr)

def eval (t : Int) : Expr → Int × Int
  | .leaf => (1,1)
  | .tri neg x y => let (a,b) := eval t x; let (c,d) := eval t y
    let s : Int := if neg then -1 else 1
    (TA t s a b c d,TB t s a b c d)

theorem all_shape (t : Int) (ht : 2≤t) (e : Expr) : Shape t (eval t e).1 (eval t e).2 := by
  induction e with
  | leaf => exact ⟨1,by decide,Or.inl ⟨rfl,Or.inl rfl⟩⟩
  | tri neg x y hx hy =>
    cases neg <;> simp [eval] <;> apply shape_triangle t _ _ _ _ _ ht <;> first | exact hx | exact hy | decide

-- Algebraic face obstruction, after removing nonzero scales.
theorem two_special_nozero (t p q w : Int) (ht : 3≤t) (e : Int) (he : e=1 ∨ e= -1) :
    t*t*p+t*t*q+2*t*(t*w+e) ≠ 0 := by
  intro H
  have ht0 : t≠0 := by omega
  have eq : t*(t*(p+q+2*w)+2*e)=t*0 := by grind
  have hz := Int.eq_of_mul_eq_mul_left ht0 eq
  have hmod := congrArg (fun z : Int => z%t) hz
  rcases he with rfl|rfl
  · rw [Int.add_emod,Int.mul_emod] at hmod
    simp [Int.emod_eq_of_lt (by decide : (0:Int)≤2) (by omega : (2:Int)<t)] at hmod
  · have eq2 : t*(p+q+2*w)=2 := by grind
    have hm := congrArg (fun z : Int => z%t) eq2
    rw [Int.mul_emod] at hm
    simp [Int.emod_eq_of_lt (by decide : (0:Int)≤2) (by omega : (2:Int)<t)] at hm

-- A square with regular orientations 1 and 2 forces this exact ratio.
theorem square_ratio (t a v : Int) (ht : 2≤t)
    (h : -(2*t+1)*(a+(t+1)*v)+(2*t+1)^2*(a-(t+1)*v)=2*a) :
    (t+1)*(2*t+1)*v=(2*t-1)*a := by
  have hn : (2*(t+1):Int)≠0 := by omega
  have eq : (2*(t+1))*((t+1)*(2*t+1)*v)= (2*(t+1))*((2*t-1)*a) := by grind
  exact Int.eq_of_mul_eq_mul_left hn eq

-- For a normalized special + regular triangle, the square target has
-- only the preimage v/a=-3/(t+1); the opposite target is impossible.
theorem mixed_square_preimage (t u v : Int) (ht : 3≤t)
    (h : (t+1)*(2*t+1)*(t*u+1+t*v) =
          (2*t-1)*((t-1)*(t*u+1)+(t+1)*t*v)) :
    (t+1)*v = -3*(t*u+1) := by
  have hn : (2*t:Int)≠0 := by omega
  have eq : (2*t)*((t+1)*v)=(2*t)*(-3*(t*u+1)) := by grind
  exact Int.eq_of_mul_eq_mul_left hn eq

theorem mixed_square_negative (t u v : Int) (ht : 3≤t) :
    (t+1)*(2*t+1)*(t*u+1+t*v) ≠
    -(2*t-1)*((t-1)*(t*u+1)+(t+1)*t*v) := by
  intro H
  have eq : (2:Int)*((2*t*t+1)*(t*u+1)+2*(t+1)*t*t*v)=2*0 := by grind
  have hz := Int.eq_of_mul_eq_mul_left (by decide : (2:Int)≠0) eq
  apply unit_ne_multiple t (u+2*t*(t*u+1)+2*(t+1)*t*v) 0 (by omega)
  grind

theorem preimage_large (t u v : Int) (ht : 5≤t) (hr : Resid t v) :
    (t+1)*v ≠ -3*(t*u+1) := by
  intro H
  obtain ⟨w,h|h|h⟩ := hr
  · have eq : t*((t+1)*w+3*u) = -3 := by grind
    have hm := congrArg (fun z : Int => z%t) eq
    rw [Int.mul_emod] at hm
    have hm2 : (-3:Int)%t = t-3 := by
      have hh : (-3:Int)= (t-3)-t := by omega
      conv => lhs; rw [hh]
      rw [Int.sub_emod]
      simp [Int.emod_eq_of_lt (by omega : (0:Int)≤t-3) (by omega : t-3<t)]
    simp [hm2] at hm; omega
  · have eq : t*((t+1)*w+1+3*u) = -4 := by grind
    have hm := congrArg (fun z : Int => z%t) eq
    rw [Int.mul_emod] at hm
    have hm2 : (-4:Int)%t = t-4 := by
      have hh : (-4:Int)= (t-4)-t := by omega
      conv => lhs; rw [hh]
      rw [Int.sub_emod]
      simp [Int.emod_eq_of_lt (by omega : (0:Int)≤t-4) (by omega : t-4<t)]
    simp [hm2] at hm; omega
  · have eq : t*((t+1)*w-1+3*u) = -2 := by grind
    have hm := congrArg (fun z : Int => z%t) eq
    rw [Int.mul_emod] at hm
    have hm2 : (-2:Int)%t = t-2 := by
      have hh : (-2:Int)= (t-2)-t := by omega
      conv => lhs; rw [hh]
      rw [Int.sub_emod]
      simp [Int.emod_eq_of_lt (by omega : (0:Int)≤t-2) (by omega : t-2<t)]
    simp [hm2] at hm; omega

-- Explicit t=4 obstruction at one more triangle level.  It is enough
-- to use normalized children; the property is invariant under scaling.
def NoPre4 (a b : Int) : Prop := 5*b≠12*a ∧ 5*b≠ -12*a

theorem noPre4_rep (s a b c d : Int) (hs : s=1 ∨ s= -1)
    (h1 : Rep 4 a b) (h2 : Rep 4 c d) : NoPre4 (TA 4 s a b c d) (TB 4 s a b c d) := by
  unfold NoPre4
  rcases h1 with ⟨ha,he⟩|⟨u,v,ha,hb,hr⟩ <;> rcases h2 with ⟨hc,hf⟩|⟨x,y,hc,hd,hq⟩
  · subst a; subst c; rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;> rcases hf with rfl|rfl <;> decide
  · subst a; subst c; subst d; rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;> simp [TA,TB] <;> omega
  · subst a; subst b; subst c; rcases hs with rfl|rfl <;> rcases hf with rfl|rfl <;> simp [TA,TB] <;> omega
  · subst a; subst b; subst c; subst d
    let U := -1-3*(4*u*x+u+x)-s*5*4*v*y
    let V := -((4*u+1)*y+s*v*(4*x+1))
    have ea : TA 4 s (4*u+1) (4*v) (4*x+1) (4*y) = -(4*U+1) := by simp [TA,U]; grind
    have eb : TB 4 s (4*u+1) (4*v) (4*x+1) (4*y) = -(16*V) := by simp [TB,V]; grind
    rw [ea,eb]; omega

theorem noPre4_all (e : Expr) : NoPre4 (eval 4 e).1 (eval 4 e).2 := by
  cases e with
  | leaf => simp [NoPre4,eval]
  | tri neg x y =>
    let s : Int := if neg then -1 else 1
    have hs : s=1 ∨ s= -1 := by cases neg <;> simp [s]
    obtain ⟨k,a,b,hk,ha,hb,h1⟩ := shape_rep 4 _ _ (all_shape 4 (by decide) x)
    obtain ⟨l,c,d,hl,hc,hd,h2⟩ := shape_rep 4 _ _ (all_shape 4 (by decide) y)
    have hn := Int.mul_ne_zero hk hl
    have H := noPre4_rep s a b c d hs h1 h2
    change NoPre4 (TA 4 s (eval 4 x).1 (eval 4 x).2 (eval 4 y).1 (eval 4 y).2)
      (TB 4 s (eval 4 x).1 (eval 4 x).2 (eval 4 y).1 (eval 4 y).2)
    rw [ha,hb,hc,hd]
    have ea : TA 4 s (k*a) (k*b) (l*c) (l*d) = (k*l)*TA 4 s a b c d := by simp [TA]; grind
    have eb : TB 4 s (k*a) (k*b) (l*c) (l*d) = (k*l)*TB 4 s a b c d := by simp [TB]; grind
    rw [ea,eb]
    constructor <;> intro Hbad
    · apply H.1
      apply Int.eq_of_mul_eq_mul_left hn
      grind
    · apply H.2
      apply Int.eq_of_mul_eq_mul_left hn
      grind

-- Full expression-level exclusion of the square target for t>=4.
def NoSquare (t a b : Int) : Prop :=
  (t+1)*(2*t+1)*b ≠ t*(2*t-1)*a ∧
  (t+1)*(2*t+1)*b ≠ -t*(2*t-1)*a

theorem noSquare_flip (t a b : Int) (h : NoSquare t a b) : NoSquare t a (-b) := by
  constructor <;> intro H
  · apply h.2; grind
  · apply h.1; grind

theorem noPre4_flip (a b : Int) (h : NoPre4 a b) : NoPre4 a (-b) := by
  constructor <;> intro H
  · apply h.2; grind
  · apply h.1; grind

theorem noSquare_scale (t a b k : Int) (hk : k≠0) (h : NoSquare t a b) : NoSquare t (k*a) (k*b) := by
  constructor <;> intro H
  · apply h.1; apply Int.eq_of_mul_eq_mul_left hk; grind
  · apply h.2; apply Int.eq_of_mul_eq_mul_left hk; grind

theorem noPre4_unscale (a b k : Int) (h : NoPre4 (k*a) (k*b)) : NoPre4 a b := by
  constructor <;> intro H
  · apply h.1; grind
  · apply h.2; grind

theorem noSquare_regular (t : Int) (ht : 4≤t) : NoSquare t 1 1 := by
  unfold NoSquare
  constructor <;> intro H
  · have eq : 4*t+1=0 := by grind
    omega
  · have eq : 4*(t*t)+2*t+1=0 := by grind
    have Hpos : 0≤t*t := Int.mul_nonneg (by omega) (by omega)
    omega

theorem noSquare_zero (t : Int) (ht : 4≤t) : NoSquare t 1 0 := by
  have hn : t*(2*t-1)≠0 := Int.mul_ne_zero (by omega) (by omega)
  unfold NoSquare
  simp; exact ⟨Ne.symm hn,by intro H; apply hn; grind⟩

theorem noSquare_two (t u v : Int) (ht : 4≤t) : NoSquare t (t*u+1) (t*t*v) := by
  unfold NoSquare
  constructor <;> intro H
  · have eq : t*((t+1)*(2*t+1)*t*v)=t*((2*t-1)*(t*u+1)) := by grind
    have hz := Int.eq_of_mul_eq_mul_left (by omega : t≠0) eq
    apply unit_ne_multiple t ((t+1)*(2*t+1)*v+u-2*(t*u+1)) 0 (by omega)
    grind
  · have eq : t*((t+1)*(2*t+1)*t*v)=t*(-(2*t-1)*(t*u+1)) := by grind
    have hz := Int.eq_of_mul_eq_mul_left (by omega : t≠0) eq
    apply unit_ne_multiple t (-(t+1)*(2*t+1)*v+u-2*(t*u+1)) 0 (by omega)
    grind

theorem noSquare_mixed (t u v : Int) (ht : 4≤t) (hr : Resid t v)
    (h4 : t=4 → NoPre4 (t*u+1) (t*v)) :
    NoSquare t ((t-1)*(t*u+1)+(t+1)*t*v) (t*(t*u+1+t*v)) := by
  unfold NoSquare
  constructor <;> intro H
  · have eq : t*((t+1)*(2*t+1)*(t*u+1+t*v)) =
        t*((2*t-1)*((t-1)*(t*u+1)+(t+1)*t*v)) := by grind
    have hz := Int.eq_of_mul_eq_mul_left (by omega : t≠0) eq
    have pre := mixed_square_preimage t u v (by omega) hz
    by_cases h : t=4
    · have hp := h4 h
      subst t
      apply hp.2
      grind
    · exact preimage_large t u v (by omega) hr pre
  · have eq : t*((t+1)*(2*t+1)*(t*u+1+t*v)) =
        t*(-(2*t-1)*((t-1)*(t*u+1)+(t+1)*t*v)) := by grind
    have hz := Int.eq_of_mul_eq_mul_left (by omega : t≠0) eq
    exact mixed_square_negative t u v (by omega) hz

theorem noSquare_mixed_rep (t s e u v : Int) (ht : 4≤t) (hs : s=1 ∨ s= -1)
    (he : e=1 ∨ e= -1) (hr : Resid t v) (h4 : t=4 → NoPre4 (t*u+1) (t*v)) :
    NoSquare t (TA t s (t*u+1) (t*v) 1 e) (TB t s (t*u+1) (t*v) 1 e) := by
  have hp := noSquare_mixed t u v ht hr h4
  have hn := noSquare_mixed t u (-v) ht (resid_flip t v hr) (by
    intro H; have h := noPre4_flip _ _ (h4 H)
    have eq : t*(-v) = -(t*v) := by grind
    rw [eq]; exact h)
  have hpf := noSquare_flip _ _ _ hp
  have hnf := noSquare_flip _ _ _ hn
  rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;> simp [TA,TB]
  all_goals first
    | exact hp
    | exact hpf
    | exact hn
    | exact hnf
    | constructor <;> intro H <;> first | apply hp.1; grind | apply hp.2; grind | apply hn.1; grind | apply hn.2; grind

theorem noSquare_rep (t s a b c d : Int) (ht : 4≤t) (hs : s=1 ∨ s= -1)
    (h1 : Rep t a b) (h2 : Rep t c d)
    (h4a : t=4 → NoPre4 a b) (h4c : t=4 → NoPre4 c d) :
    NoSquare t (TA t s a b c d) (TB t s a b c d) := by
  rcases h1 with ⟨ha,he⟩|⟨u,v,ha,hb,hr⟩ <;> rcases h2 with ⟨hc,hf⟩|⟨x,y,hc,hd,hq⟩
  · subst a; subst c
    have H : (2:Int)*t≠0 := Int.mul_ne_zero (by decide) (by omega)
    have hP := noSquare_scale t 1 1 (2*t) H (noSquare_regular t ht)
    have hN := noSquare_flip _ _ _ hP
    have hZ := noSquare_scale t 1 0 (-2) (by decide) (noSquare_zero t ht)
    rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;> rcases hf with rfl|rfl <;> simp [TA,TB]
    all_goals first
      | exact hP
      | exact hN
      | exact hZ
      | constructor <;> intro Hbad <;> first | apply hP.1; grind | apply hP.2; grind | apply hN.1; grind | apply hN.2; grind | apply hZ.1; grind | apply hZ.2; grind
  · subst a; subst c; subst d
    have H := noSquare_mixed_rep t s b x y ht hs he hq h4c
    have ea : TA t s 1 b (t*x+1) (t*y) = TA t s (t*x+1) (t*y) 1 b := by simp [TA]; grind
    rw [ea]
    rcases hs with rfl|rfl
    · have eb : TB t 1 1 b (t*x+1) (t*y) = TB t 1 (t*x+1) (t*y) 1 b := by simp [TB]; grind
      rw [eb]; exact H
    · have eb : TB t (-1) 1 b (t*x+1) (t*y) = -TB t (-1) (t*x+1) (t*y) 1 b := by simp [TB]; grind
      rw [eb]; exact noSquare_flip _ _ _ H
  · subst a; subst b; subst c
    exact noSquare_mixed_rep t s d u v ht hs hf hr h4a
  · subst a; subst b; subst c; subst d
    let U := -1-(t-1)*(t*u*x+u+x)-s*(t+1)*t*v*y
    let V := -((t*u+1)*y+s*v*(t*x+1))
    have ea : TA t s (t*u+1) (t*v) (t*x+1) (t*y) = -1*(t*U+1) := by simp [TA,U]; grind
    have eb : TB t s (t*u+1) (t*v) (t*x+1) (t*y) = -1*(t*t*V) := by simp [TB,V]; grind
    rw [ea,eb]
    exact noSquare_scale t _ _ (-1) (by decide) (noSquare_two t U V ht)

theorem noSquare_all (t : Int) (ht : 4≤t) (e : Expr) : NoSquare t (eval t e).1 (eval t e).2 := by
  cases e with
  | leaf => exact noSquare_regular t ht
  | tri neg x y =>
    let s : Int := if neg then -1 else 1
    have hs : s=1 ∨ s= -1 := by cases neg <;> simp [s]
    obtain ⟨k,a,b,hk,ha,hb,h1⟩ := shape_rep t _ _ (all_shape t (by omega) x)
    obtain ⟨l,c,d,hl,hc,hd,h2⟩ := shape_rep t _ _ (all_shape t (by omega) y)
    have h4a : t=4 → NoPre4 a b := by
      intro H; subst t
      have hp := noPre4_all x
      rw [ha,hb] at hp; exact noPre4_unscale _ _ _ hp
    have h4c : t=4 → NoPre4 c d := by
      intro H; subst t
      have hp := noPre4_all y
      rw [hc,hd] at hp; exact noPre4_unscale _ _ _ hp
    have H := noSquare_rep t s a b c d ht hs h1 h2 h4a h4c
    change NoSquare t (TA t s (eval t x).1 (eval t x).2 (eval t y).1 (eval t y).2)
      (TB t s (eval t x).1 (eval t x).2 (eval t y).1 (eval t y).2)
    rw [ha,hb,hc,hd]
    have ea : TA t s (k*a) (k*b) (l*c) (l*d) = (k*l)*TA t s a b c d := by simp [TA]; grind
    have eb : TB t s (k*a) (k*b) (l*c) (l*d) = (k*l)*TB t s a b c d := by simp [TB]; grind
    rw [ea,eb]
    exact noSquare_scale t _ _ (k*l) (Int.mul_ne_zero hk hl) H

-- Kernel-check two explicit triangle expressions yielding the forced ratio.
def E := Expr.leaf
def Q := Expr.tri true E E
def R := Expr.tri true E Q
def W6 := Expr.tri false E R
def W8 := Expr.tri false E (Expr.tri true Q R)

theorem witness6 : 5*(eval 2 W6).2 = 2*(eval 2 W6).1 ∨
    5*(eval 2 W6).2 = -2*(eval 2 W6).1 := by decide

theorem witness8 : 28*(eval 3 W8).2 = 15*(eval 3 W8).1 ∨
    28*(eval 3 W8).2 = -15*(eval 3 W8).1 := by decide

#print axioms all_shape
#print axioms two_special_nozero
#print axioms square_ratio
#print axioms mixed_square_preimage
#print axioms mixed_square_negative
#print axioms preimage_large
#print axioms noPre4_all
#print axioms noSquare_all
#print axioms witness6
#print axioms witness8
end OuterplanarCancellation16
