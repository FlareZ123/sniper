import Std
set_option warningAsError true
namespace PowerMultiplicity39

abbrev Vec (k : Nat) := Fin k → Int

def va {k : Nat} (x y : Vec k) : Vec k := fun i => x i + y i
def vs {k : Nat} (c : Int) (x : Vec k) : Vec k := fun i => c*x i
def vz (k : Nat) : Vec k := fun _ => 0

structure Lin (k : Nat) where
  run : Vec k → Vec k
  add : ∀ x y, run (va x y) = va (run x) (run y)
  scale : ∀ c x, run (vs c x) = vs c (run x)

def isum : List Int → Int := List.sum

theorem sum_zip_add (xs ys : List Int) (h : xs.length=ys.length) :
    isum (List.zipWith (· + ·) xs ys) = isum xs + isum ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [isum]
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [List.zipWith_cons_cons, isum, List.sum_cons]
      have hh := ih ys h
      simp only [isum] at hh
      rw [hh]
      omega

theorem sum_scale (c : Int) (xs : List Int) :
    isum (xs.map (fun x => c*x)) = c*isum xs := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    simp only [List.map_cons,isum,List.sum_cons]
    simp only [isum] at ih
    rw [ih,Int.mul_add]

def matApply {k : Nat} (M : Fin k → Fin k → Int) (x : Vec k) : Vec k :=
  fun i => isum ((List.finRange k).map (fun j => M i j*x j))

theorem mat_add_aux {k : Nat} (M : Fin k → Fin k → Int) (i : Fin k)
    (x y : Vec k) (js : List (Fin k)) :
    isum (js.map (fun j => M i j*(x j+y j))) =
      isum (js.map (fun j => M i j*x j)) + isum (js.map (fun j => M i j*y j)) := by
  induction js with
  | nil => simp [isum]
  | cons j js ih =>
    simp only [List.map_cons,isum,List.sum_cons]
    simp only [isum] at ih
    rw [ih,Int.mul_add]
    omega

theorem mat_scale_aux {k : Nat} (M : Fin k → Fin k → Int) (i : Fin k)
    (c : Int) (x : Vec k) (js : List (Fin k)) :
    isum (js.map (fun j => M i j*(c*x j))) =
      c*isum (js.map (fun j => M i j*x j)) := by
  induction js with
  | nil => simp [isum]
  | cons j js ih =>
    simp only [List.map_cons,isum,List.sum_cons]
    simp only [isum] at ih
    rw [ih,Int.mul_add]
    grind

def ofMat {k : Nat} (M : Fin k → Fin k → Int) : Lin k where
  run := matApply M
  add := by intro x y; funext i; exact mat_add_aux M i x y _
  scale := by intro c x; funext i; exact mat_scale_aux M i c x _

structure Raw (k : Nat) where
  x : Vec k
  t : Int

def one (k : Nat) : Raw k := ⟨vz k,0⟩
def mul {k : Nat} (p : Int) (A : Lin k) (a b : Raw k) : Raw k :=
  ⟨va (va a.x b.x) (vs (p*a.t) (A.run b.x)), a.t+b.t⟩
def inv {k : Nat} (p : Int) (A : Lin k) (a : Raw k) : Raw k :=
  ⟨va (vs (-1) a.x) (vs (p*a.t) (A.run a.x)), -a.t⟩
def rel {k : Nat} (p : Int) (a b : Raw k) : Prop :=
  ∃ (v : Vec k) (l : Int), b.x=va a.x (vs (p*p) v) ∧ b.t=a.t+p*l

theorem lin_zero {k : Nat} (A : Lin k) : A.run (vz k)=vz k := by
  have h := A.scale 0 (vz k)
  have he : vs 0 (vz k)=vz k := by funext i; simp [vs,vz]
  rw [he] at h
  have hh : vs 0 (A.run (vz k))=vz k := by funext i; simp [vs,vz]
  exact h.trans hh

theorem rel_refl {k : Nat} (p : Int) (a : Raw k) : rel p a a := by
  refine ⟨vz k,0,?_,by simp⟩
  funext i; simp [va,vs,vz]

theorem rel_symm {k : Nat} (p : Int) {a b : Raw k} (h : rel p a b) : rel p b a := by
  rcases h with ⟨v,l,hx,ht⟩
  refine ⟨vs (-1) v,-l,?_,by grind⟩
  rw [hx]; funext i; simp [va,vs]; grind

theorem rel_trans {k : Nat} (p : Int) {a b c : Raw k} (h : rel p a b)
    (h' : rel p b c) : rel p a c := by
  rcases h with ⟨v,l,hx,ht⟩
  rcases h' with ⟨w,m,hy,hs⟩
  refine ⟨va v w,l+m,?_,by grind⟩
  rw [hy,hx]; funext i; simp [va,vs]; grind

theorem mul_rel {k : Nat} (p : Int) (A : Lin k) {a b c d : Raw k}
    (h : rel p a b) (h' : rel p c d) : rel p (mul p A a c) (mul p A b d) := by
  rcases h with ⟨v,l,hx,ht⟩
  rcases h' with ⟨w,m,hy,hs⟩
  refine ⟨fun i => v i+w i+l*A.run c.x i+p*a.t*A.run w i+p*p*l*A.run w i,l+m,?_,?_⟩
  · simp only [mul,hx,hy,ht,A.add,A.scale]
    funext i; simp only [va,vs]; grind
  · simp only [mul,ht,hs]; grind

theorem mul_assoc_rel {k : Nat} (p : Int) (A : Lin k) (a b c : Raw k) :
    rel p (mul p A (mul p A a b) c) (mul p A a (mul p A b c)) := by
  refine ⟨vs (a.t*b.t) (A.run (A.run c.x)),0,?_,?_⟩
  · simp only [mul,A.add,A.scale]
    funext i; simp only [va,vs]; grind
  · simp [mul]; omega

theorem one_mul {k : Nat} (p : Int) (A : Lin k) (a : Raw k) :
    mul p A (one k) a=a := by
  cases a; simp only [mul,one,Int.mul_zero,Int.zero_add,Raw.mk.injEq,and_true]; funext i; simp [va,vs,vz]

theorem mul_one {k : Nat} (p : Int) (A : Lin k) (a : Raw k) :
    mul p A a (one k)=a := by
  cases a; simp only [mul,one,lin_zero,Int.add_zero,Raw.mk.injEq,and_true]; funext i; simp [va,vs,vz]

theorem inv_mul_rel {k : Nat} (p : Int) (A : Lin k) (a : Raw k) :
    rel p (one k) (mul p A (inv p A a) a) := by
  refine ⟨vz k,0,?_,by simp [mul,inv,one] <;> omega⟩
  simp only [mul,inv,one]
  funext i; simp [va,vs,vz]; grind

theorem mul_inv_rel {k : Nat} (p : Int) (A : Lin k) (a : Raw k) :
    rel p (one k) (mul p A a (inv p A a)) := by
  refine ⟨vs (a.t*a.t) (A.run (A.run a.x)),0,?_,by simp [mul,inv,one] <;> omega⟩
  simp only [mul,inv,one,A.add,A.scale]
  funext i; simp [va,vs,vz]; grind

def sourceSetoid {k : Nat} (p : Int) : Setoid (Raw k) where
  r := rel p
  iseqv := ⟨rel_refl p,rel_symm p,rel_trans p⟩
def Source (k : Nat) (p : Int) := Quotient (sourceSetoid (k:=k) p)
def mk {k : Nat} (p : Int) (a : Raw k) : Source k p := Quotient.mk _ a

def gmul {k : Nat} (p : Int) (A : Lin k) (a b : Source k p) : Source k p :=
  Quotient.liftOn₂ a b (fun x y => mk p (mul p A x y))
    (fun _ _ _ _ h h' => Quotient.sound (mul_rel p A h h'))

theorem gmul_mk {k : Nat} (p : Int) (A : Lin k) (a b : Raw k) :
    gmul p A (mk p a) (mk p b)=mk p (mul p A a b) := rfl

theorem g_assoc {k : Nat} (p : Int) (A : Lin k) (a b c : Source k p) :
    gmul p A (gmul p A a b) c=gmul p A a (gmul p A b c) := by
  induction a using Quotient.inductionOn
  induction b using Quotient.inductionOn
  induction c using Quotient.inductionOn
  exact Quotient.sound (mul_assoc_rel p A _ _ _)

theorem g_one_mul {k : Nat} (p : Int) (A : Lin k) (a : Source k p) :
    gmul p A (mk p (one k)) a=a := by
  induction a using Quotient.inductionOn
  change mk p (mul p A (one k) _)=mk p _
  rw [one_mul]

theorem g_mul_one {k : Nat} (p : Int) (A : Lin k) (a : Source k p) :
    gmul p A a (mk p (one k))=a := by
  induction a using Quotient.inductionOn
  change mk p (mul p A _ (one k))=mk p _
  rw [mul_one]

theorem g_inv_exists {k : Nat} (p : Int) (A : Lin k) (a : Source k p) :
    ∃ b : Source k p, gmul p A b a=mk p (one k) ∧ gmul p A a b=mk p (one k) := by
  induction a using Quotient.inductionOn with
  | _ x =>
    exact ⟨mk p (inv p A x),Quotient.sound (rel_symm p (inv_mul_rel p A x)),
      Quotient.sound (rel_symm p (mul_inv_rel p A x))⟩

def rawPow {k : Nat} (p : Int) (A : Lin k) (a : Raw k) : Nat → Raw k
  | 0 => one k
  | n+1 => mul p A (rawPow p A a n) a

theorem pow_coords {k : Nat} (p : Int) (A : Lin k) (a : Raw k) (n : Nat) :
    (rawPow p A a n).t=(n:Int)*a.t ∧
    ∀ i, 2*(rawPow p A a n).x i=2*(n:Int)*a.x i+
      p*(n:Int)*((n:Int)-1)*a.t*A.run a.x i := by
  induction n with
  | zero => simp [rawPow,one,vz]
  | succ n ih =>
    rcases ih with ⟨ht,hx⟩
    constructor
    · simp [rawPow,mul,ht,Int.natCast_succ]; grind
    · intro i
      have hh := hx i
      simp only [rawPow,mul,va,vs,ht,Int.natCast_succ]
      grind

theorem p_power_rel {k n b : Nat} (hn : n=2*b+1) (A : Lin k) (a : Raw k) :
    rel (n:Int) ⟨vs (n:Int) a.x,0⟩ (rawPow (n:Int) A a n) := by
  have h := pow_coords (n:Int) A a n
  refine ⟨vs ((b:Int)*a.t) (A.run a.x),a.t,?_,by simp [h.1]⟩
  funext i
  have hh := h.2 i
  have he : (n:Int)-1=2*(b:Int) := by omega
  rw [he] at hh
  simp only [va,vs]; grind

def gpow {k : Nat} (p : Int) (A : Lin k) (a : Source k p) : Nat → Source k p
  | 0 => mk p (one k)
  | n+1 => gmul p A (gpow p A a n) a

theorem gpow_mk {k : Nat} (p : Int) (A : Lin k) (a : Raw k) (n : Nat) :
    gpow p A (mk p a) n=mk p (rawPow p A a n) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [gpow,rawPow,ih,gmul_mk]

theorem g_p_power {k n b : Nat} (hn : n=2*b+1) (A : Lin k) (a : Raw k) :
    gpow (n:Int) A (mk (n:Int) a) n=mk (n:Int) ⟨vs (n:Int) a.x,0⟩ := by
  rw [gpow_mk]
  exact Quotient.sound (rel_symm (n:Int) (p_power_rel hn A a))

theorem order_p_iff {k n b : Nat} (hn : n=2*b+1) (A : Lin k) (a : Raw k) :
    gpow (n:Int) A (mk (n:Int) a) n=mk (n:Int) (one k) ↔
      ∃ v : Vec k, a.x=vs (n:Int) v := by
  rw [g_p_power hn]
  have hp : (n:Int)≠0 := by omega
  constructor
  · intro h
    have hh := Quotient.exact h
    change rel (n:Int) (⟨vs (n:Int) a.x,0⟩ : Raw k) (one k) at hh
    rcases hh with ⟨v,l,hx,_⟩
    refine ⟨vs (-1) v,?_⟩
    funext i
    have hv := congrFun hx i
    simp only [one,vz,va,vs] at hv ⊢
    have he : (n:Int)*(a.x i+(n:Int)*v i)=0 := by grind
    have hf := (Int.mul_eq_zero.mp he).resolve_left hp
    grind
  · rintro ⟨v,hv⟩
    apply Quotient.sound
    change rel (n:Int) (⟨vs (n:Int) a.x,0⟩ : Raw k) (one k)
    refine ⟨vs (-1) v,0,?_,by simp [one]⟩
    rw [hv]
    funext i; simp [one,vz,va,vs]; grind

-- The commutator is the p-multiple of t A y - s A x.
theorem commutator_relation {k : Nat} (p : Int) (A : Lin k) (a b : Raw k) :
    gmul p A (mk p a) (mk p b)=
      gmul p A (gmul p A (mk p b) (mk p a))
        (mk p ⟨vs p (va (vs a.t (A.run b.x)) (vs (-b.t) (A.run a.x))),0⟩) := by
  simp only [gmul_mk]
  apply Quotient.sound
  refine ⟨vs (a.t+b.t) (va (vs a.t (A.run (A.run b.x))) (vs (-b.t) (A.run (A.run a.x)))),0,?_,?_⟩
  · simp only [mul,A.add,A.scale]
    funext i; simp only [va,vs]; grind
  · simp [mul]; omega

-- Abstract exact finite branch bijection. In the application act a g=(I-aT)g.
-- The no-eigenvalue hypothesis supplies its inverse for each a, and T
-- injective supplies uniqueness of a for a nonzero branch.
theorem branch_bijection {p : Nat} {V : Type} (z f : V)
    (act invA : Fin p → V → V) (hf : f ≠ z)
    (h0 : ∀ a, act a z = z)
    (hl : ∀ a x, act a (invA a x)=x)
    (hr : ∀ a x, invA a (act a x)=x)
    (hu : ∀ a b x, x≠z → act a x=act b x → a=b) :
    (∀ a, invA a f≠z ∧ act a (invA a f)=f) ∧
    (∀ a b, invA a f=invA b f → a=b) ∧
    (∀ x, (∃ a, act a x=f) → ∃ a, invA a f=x) := by
  have hne : ∀ a, invA a f≠z := by
    intro a h
    have hh := hl a f
    rw [h,h0] at hh
    exact hf hh.symm
  refine ⟨(fun a => ⟨hne a,hl a f⟩),?_,?_⟩
  · intro a b h
    apply hu a b (invA a f) (hne a)
    rw [hl,h,hl]
  · intro x h
    rcases h with ⟨a,ha⟩
    exact ⟨a,by rw [← ha,hr]⟩

-- Exact fiber normalizations for the irreducible semidirect source.
theorem pow_add_rat (p : Rat) (m n : Nat) : p^(m+n)=p^m*p^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ]
    grind

theorem pow_nonzero_rat (p : Rat) (hp : p≠0) (n : Nat) : p^n≠0 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Rat.pow_succ]; grind

theorem exact_ratio (p m : Rat) (k : Nat) (hp : p≠0) :
    m*p^(k*(k+1))/p^((k+1)*(k+1))=m/p^(k+1) := by
  rw [show (k+1)*(k+1)=k*(k+1)+(k+1) by rw [Nat.add_mul,Nat.one_mul], pow_add_rat]
  have hh : p^(k*(k+1))≠0 := pow_nonzero_rat p hp _
  grind

theorem carry (x : Int) (d : Nat) :
    1+(x-1)*((List.range d).map (fun i => 1+x^(2^i))).prod=x^(2^d) := by
  induction d with
  | zero => simp [Int.pow_one] <;> omega
  | succ d ih =>
    rw [List.range_succ,List.map_append,List.prod_append]
    simp only [List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,Int.mul_one]
    rw [Nat.pow_succ,Int.pow_mul]
    grind

#print axioms ofMat
#print axioms mul_rel
#print axioms g_assoc
#print axioms g_one_mul
#print axioms g_mul_one
#print axioms g_inv_exists
#print axioms g_p_power
#print axioms order_p_iff
#print axioms commutator_relation
#print axioms branch_bijection
#print axioms exact_ratio
#print axioms carry
end PowerMultiplicity39
