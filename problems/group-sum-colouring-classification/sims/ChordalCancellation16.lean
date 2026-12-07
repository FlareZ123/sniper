import Lean

/-! Projective arithmetic for rooted 2-tree signed-colouring signatures.
The graph-to-expression and block reductions are proved in the companion note. -/
namespace ChordalCancellation16

-- t = h/2 - 1.  A regular pair has ratio ±1.  A special pair has
-- first coordinate 1 modulo t, second coordinate 0 modulo t, and
-- avoids the two cancellation ratios ±(t+1)/t.
def Safe (t a b : Int) : Prop :=
  ∃ k : Int, k ≠ 0 ∧
    ((a = k ∧ (b = k ∨ b = -k)) ∨
      ∃ u v : Int, a = k * (t*u+1) ∧ b = k * (t*v) ∧
        t*u+1 ≠ (t+1)*v ∧ t*u+1 ≠ -(t+1)*v)

def PA (a c : Int) := a*c
def PB (b d : Int) := b*d
def TA (t s a b c d : Int) := (t-1)*a*c + s*(t+1)*b*d
def TB (t s a b c d : Int) := t*(a*d+s*b*c)

theorem unit_ne_multiple (t u v : Int) (ht : 2 ≤ t) : t*u+1 ≠ t*v := by
  intro h
  -- A nontrivial positive modulus cannot divide one.
  have h2 := congrArg (fun z : Int => z % t) h
  change (t*u+1) % t = (t*v) % t at h2
  rw [Int.add_emod, Int.mul_emod, Int.mul_emod] at h2
  simp [Int.emod_eq_of_lt (by decide : (0:Int) ≤ 1) (by omega : (1:Int) < t)] at h2

theorem unit_ne_zero (t u : Int) (ht : 2 ≤ t) : t*u+1 ≠ 0 := by
  simpa using unit_ne_multiple t u 0 ht

theorem safe_nonzero (t a b : Int) (ht : 2 ≤ t) (h : Safe t a b) : a ≠ 0 := by
  obtain ⟨k,hk,hreg|⟨u,v,ha,hb,hp,hn⟩⟩ := h
  · simpa [hreg.1] using hk
  · rw [ha]
    exact Int.mul_ne_zero hk (unit_ne_zero t u ht)

theorem safe_avoids (t a b : Int) (ht : 2 ≤ t) (h : Safe t a b) :
    t*a ≠ (t+1)*b ∧ t*a ≠ -(t+1)*b := by
  obtain ⟨k,hk,⟨ha,hb|hb⟩|⟨u,v,ha,hb,hp,hn⟩⟩ := h
  · rw [ha,hb]
    constructor <;> intro H
    · have eq : k*t = k*(t+1) := by grind
      have := Int.eq_of_mul_eq_mul_left hk eq
      omega
    · have eq : k*t = k*(-(t+1)) := by grind
      have := Int.eq_of_mul_eq_mul_left hk eq
      omega
  · rw [ha,hb]
    constructor <;> intro H
    · have eq : k*t = k*(-(t+1)) := by grind
      have := Int.eq_of_mul_eq_mul_left hk eq
      omega
    · have eq : k*t = k*(t+1) := by grind
      have := Int.eq_of_mul_eq_mul_left hk eq
      omega
  · rw [ha,hb]
    have hkt := Int.mul_ne_zero hk (by omega : t ≠ 0)
    constructor <;> intro H
    · have eq : (k*t)*(t*u+1) = (k*t)*((t+1)*v) := by grind
      exact hp (Int.eq_of_mul_eq_mul_left hkt eq)
    · have eq : (k*t)*(t*u+1) = (k*t)*(-(t+1)*v) := by grind
      exact hn (Int.eq_of_mul_eq_mul_left hkt eq)

theorem safe_scale (t a b l : Int) (hl : l ≠ 0) (h : Safe t a b) : Safe t (l*a) (l*b) := by
  obtain ⟨k,hk,⟨ha,hb|hb⟩|⟨u,v,ha,hb,hp,hn⟩⟩ := h
  · exact ⟨l*k, Int.mul_ne_zero hl hk, Or.inl ⟨by grind, Or.inl (by grind)⟩⟩
  · exact ⟨l*k, Int.mul_ne_zero hl hk, Or.inl ⟨by grind, Or.inr (by grind)⟩⟩
  · exact ⟨l*k, Int.mul_ne_zero hl hk, Or.inr ⟨u,v,by grind,by grind,hp,hn⟩⟩

theorem safe_base (t : Int) : Safe t 1 1 := ⟨1,by decide,Or.inl ⟨rfl,Or.inl rfl⟩⟩

theorem safe_reg (t e : Int) (he : e = 1 ∨ e = -1) : Safe t 1 e := by
  exact ⟨1,by decide,Or.inl ⟨rfl,he⟩⟩

theorem safe_special (t u v : Int) (hp : t*u+1 ≠ (t+1)*v)
    (hn : t*u+1 ≠ -(t+1)*v) : Safe t (t*u+1) (t*v) :=
  ⟨1,by decide,Or.inr ⟨u,v,by simp,by simp,hp,hn⟩⟩

-- The regular×special and special×regular products merely change B's sign.
theorem par_reg_special (t e u v : Int) (he : e = 1 ∨ e = -1)
    (hp : t*u+1 ≠ (t+1)*v) (hn : t*u+1 ≠ -(t+1)*v) :
    Safe t (t*u+1) (e*(t*v)) := by
  rcases he with rfl|rfl
  · simpa using safe_special t u v hp hn
  · have H : Safe t (t*u+1) (t*(-v)) := safe_special t u (-v) (by grind) (by grind)
    have eq : (-1:Int)*(t*v) = t*(-v) := by grind
    rw [eq]; exact H

theorem par_special_special (t u v x y : Int) (ht : 2 ≤ t) :
    Safe t ((t*u+1)*(t*x+1)) ((t*v)*(t*y)) := by
  have he : (t*u+1)*(t*x+1) = t*(t*u*x+u+x)+1 := by grind
  have hb : (t*v)*(t*y) = t*(t*v*y) := by grind
  rw [he,hb]
  apply safe_special
  · intro H
    apply unit_ne_multiple t (t*u*x+u+x) ((t+1)*v*y) ht
    grind
  · intro H
    apply unit_ne_multiple t (t*u*x+u+x) (-(t+1)*v*y) ht
    grind

-- Expose a representative before applying a bilinear operation.
def Rep (t a b : Int) : Prop :=
  (a = 1 ∧ (b = 1 ∨ b = -1)) ∨
    ∃ u v : Int, a = t*u+1 ∧ b = t*v ∧
      t*u+1 ≠ (t+1)*v ∧ t*u+1 ≠ -(t+1)*v

theorem safe_rep (t a b : Int) (h : Safe t a b) :
    ∃ k x y : Int, k ≠ 0 ∧ a = k*x ∧ b = k*y ∧ Rep t x y := by
  obtain ⟨k,hk,⟨ha,hb|hb⟩|⟨u,v,ha,hb,hp,hn⟩⟩ := h
  · exact ⟨k,1,1,hk,by simp [ha],by simp [hb],Or.inl ⟨rfl,Or.inl rfl⟩⟩
  · exact ⟨k,1,-1,hk,by simp [ha],by grind,Or.inl ⟨rfl,Or.inr rfl⟩⟩
  · exact ⟨k,t*u+1,t*v,hk,ha,hb,Or.inr ⟨u,v,rfl,rfl,hp,hn⟩⟩

theorem safe_flip (t a b : Int) (h : Safe t a b) : Safe t a (-b) := by
  obtain ⟨k,hk,⟨ha,hb|hb⟩|⟨u,v,ha,hb,hp,hn⟩⟩ := h
  · exact ⟨k,hk,Or.inl ⟨ha,Or.inr (by grind)⟩⟩
  · exact ⟨k,hk,Or.inl ⟨ha,Or.inl (by grind)⟩⟩
  · exact ⟨k,hk,Or.inr ⟨u,-v,ha,by grind,by grind,by grind⟩⟩

theorem rep_parallel (t a b c d : Int) (ht : 2 ≤ t)
    (h1 : Rep t a b) (h2 : Rep t c d) : Safe t (a*c) (b*d) := by
  rcases h1 with ⟨ha,he⟩|⟨u,v,ha,hb,hp,hn⟩ <;>
  rcases h2 with ⟨hc,hf⟩|⟨x,y,hc,hd,hq,hm⟩
  · subst a; subst c
    have H : b*d = 1 ∨ b*d = -1 := by rcases he with rfl|rfl <;> rcases hf with rfl|rfl <;> decide
    simpa using safe_reg t (b*d) H
  · subst a; subst c; subst d
    simpa using par_reg_special t b x y he hq hm
  · subst a; subst b; subst c
    have H := par_reg_special t d u v hf hp hn
    have e : (t*v)*d = d*(t*v) := by grind
    rw [e]; simpa using H
  · subst a; subst b; subst c; subst d
    exact par_special_special t u v x y ht

theorem safe_parallel (t a b c d : Int) (ht : 2 ≤ t)
    (h1 : Safe t a b) (h2 : Safe t c d) : Safe t (a*c) (b*d) := by
  obtain ⟨k,x,y,hk,ha,hb,hx⟩ := safe_rep t a b h1
  obtain ⟨l,z,w,hl,hc,hd,hz⟩ := safe_rep t c d h2
  have H := safe_scale t (x*z) (y*w) (k*l) (Int.mul_ne_zero hk hl) (rep_parallel t x y z w ht hx hz)
  have ea : a*c = (k*l)*(x*z) := by grind
  have eb : b*d = (k*l)*(y*w) := by grind
  rw [ea,eb]; exact H

-- A triangle with two special children has, after negating, a unit
-- first coordinate modulo t and second coordinate divisible by t².
theorem tri_special_special (t s u v x y : Int) (ht : 2 ≤ t) :
    Safe t (TA t s (t*u+1) (t*v) (t*x+1) (t*y))
           (TB t s (t*u+1) (t*v) (t*x+1) (t*y)) := by
  let U := -1-(t-1)*(t*u*x+u+x)-s*(t+1)*t*v*y
  let V := -((t*u+1)*y+s*v*(t*x+1))
  have ea : TA t s (t*u+1) (t*v) (t*x+1) (t*y) = -1*(t*U+1) := by
    simp [TA,U]; grind
  have eb : TB t s (t*u+1) (t*v) (t*x+1) (t*y) = -1*(t*(t*V)) := by
    simp [TB,V]; grind
  have hp : t*U+1 ≠ (t+1)*(t*V) := by
    intro H; apply unit_ne_multiple t U ((t+1)*V) ht; grind
  have hn : t*U+1 ≠ -(t+1)*(t*V) := by
    intro H; apply unit_ne_multiple t U (-(t+1)*V) ht; grind
  rw [ea,eb]
  exact safe_scale t _ _ (-1) (by decide) (safe_special t U (t*V) hp hn)

-- A triangle with just one special child cannot create a cancellation
-- ratio: it would make that child's first coordinate zero or give it
-- one of the forbidden ratios already.
theorem tri_one_avoids (t s e a v : Int) (ht : 2 ≤ t)
    (hs : s = 1 ∨ s = -1) (he : e = 1 ∨ e = -1)
    (ha : a ≠ 0) (hp : a ≠ (t+1)*v) (hn : a ≠ -(t+1)*v) :
    (t-1)*a+s*(t+1)*e*(t*v) ≠ (t+1)*(e*a+s*t*v) ∧
    (t-1)*a+s*(t+1)*e*(t*v) ≠ -(t+1)*(e*a+s*t*v) := by
  have h2 : (2:Int)*a ≠ 0 := Int.mul_ne_zero (by decide) ha
  have ht2 : (2:Int)*t ≠ 0 := Int.mul_ne_zero (by decide) (by omega)
  have hP : (2*t)*(a-(t+1)*v) ≠ 0 := Int.mul_ne_zero ht2 (by omega)
  have hN : (2*t)*(a+(t+1)*v) ≠ 0 := Int.mul_ne_zero ht2 (by intro H; apply hn; grind)
  rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;>
    constructor <;> intro H <;> grind

theorem tri_special_reg (t s e u v : Int) (ht : 2 ≤ t)
    (hs : s = 1 ∨ s = -1) (he : e = 1 ∨ e = -1)
    (hp : t*u+1 ≠ (t+1)*v) (hn : t*u+1 ≠ -(t+1)*v) :
    Safe t (TA t s (t*u+1) (t*v) 1 e) (TB t s (t*u+1) (t*v) 1 e) := by
  let U := -1-(t-1)*u-s*(t+1)*e*v
  let V := -(e*(t*u+1)+s*t*v)
  have ea : TA t s (t*u+1) (t*v) 1 e = -1*(t*U+1) := by simp [TA,U]; grind
  have eb : TB t s (t*u+1) (t*v) 1 e = -1*(t*V) := by simp [TB,V]; grind
  have H := tri_one_avoids t s e (t*u+1) v ht hs he (unit_ne_zero t u ht) hp hn
  have hP : t*U+1 ≠ (t+1)*V := by
    intro K; apply H.1; simp [U,V] at K; grind
  have hN : t*U+1 ≠ -(t+1)*V := by
    intro K; apply H.2; simp [U,V] at K; grind
  rw [ea,eb]; exact safe_scale t _ _ (-1) (by decide) (safe_special t U V hP hN)

theorem tri_reg_special (t s e u v : Int) (ht : 2 ≤ t)
    (hs : s = 1 ∨ s = -1) (he : e = 1 ∨ e = -1)
    (hp : t*u+1 ≠ (t+1)*v) (hn : t*u+1 ≠ -(t+1)*v) :
    Safe t (TA t s 1 e (t*u+1) (t*v)) (TB t s 1 e (t*u+1) (t*v)) := by
  have H := tri_special_reg t s e u v ht hs he hp hn
  have ea : TA t s 1 e (t*u+1) (t*v) = TA t s (t*u+1) (t*v) 1 e := by simp [TA]; grind
  rw [ea]
  rcases hs with rfl|rfl
  · have eb : TB t 1 1 e (t*u+1) (t*v) = TB t 1 (t*u+1) (t*v) 1 e := by simp [TB]; grind
    rw [eb]; exact H
  · have eb : TB t (-1) 1 e (t*u+1) (t*v) = -TB t (-1) (t*u+1) (t*v) 1 e := by simp [TB]; grind
    rw [eb]; exact safe_flip t _ _ H

theorem tri_reg_reg (t s e f : Int) (ht : 2 ≤ t)
    (hs : s = 1 ∨ s = -1) (he : e = 1 ∨ e = -1) (hf : f = 1 ∨ f = -1) :
    Safe t (TA t s 1 e 1 f) (TB t s 1 e 1 f) := by
  have hT : (2:Int)*t ≠ 0 := Int.mul_ne_zero (by decide) (by omega)
  have R := safe_scale t 1 f (2*t) hT (safe_reg t f hf)
  have S := safe_scale t (t*0+1) (t*0) (-2) (by decide)
    (safe_special t 0 0 (by simp) (by simp))
  have S' : Safe t (-2) 0 := by simpa using S
  have h : s*e*f = 1 ∨ s*e*f = -1 := by
    rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;> rcases hf with rfl|rfl <;> decide
  rcases h with h|h
  · have ea : TA t s 1 e 1 f = (2*t)*1 := by simp [TA]; grind
    have eb : TB t s 1 e 1 f = (2*t)*f := by
      rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;> rcases hf with rfl|rfl <;> simp [TB] at * <;> grind
    rw [ea,eb]; exact R
  · have ea : TA t s 1 e 1 f = -2 := by simp [TA]; grind
    have eb : TB t s 1 e 1 f = 0 := by
      rcases hs with rfl|rfl <;> rcases he with rfl|rfl <;> rcases hf with rfl|rfl <;> simp [TB] at * <;> grind
    rw [ea,eb]; exact S'

theorem rep_triangle (t s a b c d : Int) (ht : 2 ≤ t) (hs : s = 1 ∨ s = -1)
    (h1 : Rep t a b) (h2 : Rep t c d) : Safe t (TA t s a b c d) (TB t s a b c d) := by
  rcases h1 with ⟨ha,he⟩|⟨u,v,ha,hb,hp,hn⟩ <;>
  rcases h2 with ⟨hc,hf⟩|⟨x,y,hc,hd,hq,hm⟩
  · subst a; subst c; exact tri_reg_reg t s b d ht hs he hf
  · subst a; subst c; subst d; exact tri_reg_special t s b x y ht hs he hq hm
  · subst a; subst b; subst c; exact tri_special_reg t s d u v ht hs hf hp hn
  · subst a; subst b; subst c; subst d; exact tri_special_special t s u v x y ht

theorem safe_triangle (t s a b c d : Int) (ht : 2 ≤ t) (hs : s = 1 ∨ s = -1)
    (h1 : Safe t a b) (h2 : Safe t c d) : Safe t (TA t s a b c d) (TB t s a b c d) := by
  obtain ⟨k,x,y,hk,ha,hb,hx⟩ := safe_rep t a b h1
  obtain ⟨l,z,w,hl,hc,hd,hz⟩ := safe_rep t c d h2
  have H := safe_scale t (TA t s x y z w) (TB t s x y z w) (k*l) (Int.mul_ne_zero hk hl)
    (rep_triangle t s x y z w ht hs hx hz)
  have ea : TA t s a b c d = (k*l)*TA t s x y z w := by simp [TA,ha,hb,hc,hd]; grind
  have eb : TB t s a b c d = (k*l)*TB t s x y z w := by simp [TB,ha,hb,hc,hd]; grind
  rw [ea,eb]; exact H

inductive Expr where
  | leaf
  | parallel (x y : Expr)
  | triangle (negative : Bool) (x y : Expr)

def eval (t : Int) : Expr → Int × Int
  | .leaf => (1,1)
  | .parallel x y => let (a,b) := eval t x; let (c,d) := eval t y; (a*c,b*d)
  | .triangle neg x y => let (a,b) := eval t x; let (c,d) := eval t y
    let s : Int := if neg then -1 else 1
    (TA t s a b c d,TB t s a b c d)

theorem all_safe (t : Int) (ht : 2 ≤ t) (e : Expr) : Safe t (eval t e).1 (eval t e).2 := by
  induction e with
  | leaf => exact safe_base t
  | parallel x y hx hy =>
    simpa [eval] using safe_parallel t _ _ _ _ ht hx hy
  | triangle neg x y hx hy =>
    cases neg <;> simp [eval] <;> apply safe_triangle t _ _ _ _ _ ht <;> first | exact hx | exact hy | decide

theorem all_noncancelling (t : Int) (ht : 2 ≤ t) (e : Expr) :
    (eval t e).1 ≠ 0 ∧
    t*(eval t e).1 ≠ (t+1)*(eval t e).2 ∧
    t*(eval t e).1 ≠ -(t+1)*(eval t e).2 :=
  ⟨safe_nonzero t _ _ ht (all_safe t ht e),safe_avoids t _ _ ht (all_safe t ht e)⟩

#print axioms unit_ne_multiple
#print axioms safe_nonzero
#print axioms safe_avoids
#print axioms safe_parallel
#print axioms tri_one_avoids
#print axioms safe_triangle
#print axioms all_safe
#print axioms all_noncancelling

end ChordalCancellation16
