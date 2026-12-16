import Std
open Lean.Grind
namespace LPPAdaptive65
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
attribute [local instance] Semiring.natCast

variable {K : Type} [Field K] [DecidableEq K]

-- All fields use zero-fixed inversion.  The data only specify an exact finite
-- enumeration and a field automorphism (later, choose Frobenius).
structure Data (K : Type) [Field K] where
  elems : List K
  nodup : elems.Nodup
  complete : ∀ a : K, a ∈ elems
  fr : K → K
  fr_inj : Function.Injective fr
  fr_surj : Function.Surjective fr
  fr_zero : fr 0 = 0
  fr_one : fr 1 = 1
  fr_add : ∀ a b, fr (a+b) = fr a + fr b
  fr_mul : ∀ a b, fr (a*b) = fr a * fr b
  cast_card : (Nat.cast elems.length : K) = 0

variable (d : Data K)

def sumF (f : K → K) : K := (d.elems.map f).sum

theorem sum_map_congr {A : Type} (xs : List A) (f g : A → K) (h : ∀ x, f x = g x) :
    (xs.map f).sum = (xs.map g).sum := by rw [show f = g from funext h]

theorem sum_map_add {A : Type} (xs : List A) (f g : A → K) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp [Semiring.add_zero]
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_mul {A : Type} (xs : List A) (f : A → K) (a : K) :
    (xs.map (fun x => a * f x)).sum = a * (xs.map f).sum := by
  induction xs with
  | nil => simp [Semiring.mul_zero]
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih, Semiring.left_distrib]

theorem sum_map_zero {A : Type} (xs : List A) : (xs.map (fun _ => (0:K))).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih, Semiring.add_zero]

theorem sum_map_neg {A : Type} (xs : List A) (f : A → K) :
    (xs.map (fun x => -f x)).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp [AddCommGroup.neg_zero]
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sumF_add (f g : K → K) : sumF d (fun x => f x + g x) = sumF d f + sumF d g :=
  sum_map_add d.elems f g

theorem sumF_mul (a : K) (f : K → K) : sumF d (fun x => a * f x) = a * sumF d f :=
  sum_map_mul d.elems f a

theorem sumF_zero : sumF d (fun _ => 0) = 0 := sum_map_zero d.elems

theorem sumF_neg (f : K → K) : sumF d (fun x => -f x) = -sumF d f := sum_map_neg d.elems f

theorem sumF_sub (f g : K → K) : sumF d (fun x => f x - g x) = sumF d f - sumF d g := by
  simp only [Ring.sub_eq_add_neg, sumF_add, sumF_neg]

theorem sumF_swap (f : K → K → K) :
    sumF d (fun a => sumF d (fun b => f a b)) = sumF d (fun b => sumF d (fun a => f a b)) := by
  have aux (xs : List K) :
      (xs.map (fun a => sumF d (fun b => f a b))).sum =
      sumF d (fun b => (xs.map (fun a => f a b)).sum) := by
    induction xs with
    | nil => exact (sumF_zero d).symm
    | cons x xs ih =>
      simp only [List.map_cons,List.sum_cons,ih]
      rw [sumF_add]
  exact aux d.elems

theorem sum_perm {xs ys : List K} (p : xs.Perm ys) : xs.sum = ys.sum := by
  induction p with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp only [List.sum_cons]; grind
  | trans _ _ ih ih' => exact ih.trans ih'

def PermFn (f : K → K) : Prop := List.Perm (d.elems.map f) d.elems

theorem nodup_map_of_inj {A B : Type} (f : A → B) (hf : Function.Injective f)
    (xs : List A) (h : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    have heq : y = x := hf he
    exact h.1 (heq ▸ hy)

theorem perm_of_bij (f : K → K) (hi : Function.Injective f) (hs : Function.Surjective f) :
    PermFn d f := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_of_inj f hi d.elems d.nodup) d.nodup).2
  intro a
  constructor
  · intro _; exact d.complete a
  · intro _; obtain ⟨b,hb⟩ := hs a; exact List.mem_map.mpr ⟨b,d.complete b,hb⟩

theorem perm_of_involution (f : K → K) (h : ∀ a, f (f a) = a) : PermFn d f := by
  apply perm_of_bij d f
  · intro a b hab; calc a = f (f a) := (h a).symm
                        _ = f (f b) := congrArg f hab
                        _ = b := h b
  · intro a; exact ⟨f a,h a⟩

theorem perm_comp {f g : K → K} (hf : PermFn d f) (hg : PermFn d g) : PermFn d (g ∘ f) := by
  unfold PermFn at *
  rw [← List.map_map]
  exact (hf.map g).trans hg

theorem perm_id : PermFn d id := by unfold PermFn; simp

theorem sumF_permute (f g : K → K) (hg : PermFn d g) : sumF d (f ∘ g) = sumF d f := by
  unfold sumF
  rw [← List.map_map]
  exact sum_perm (hg.map f)

theorem sum_map_delta (xs : List K) (hn : xs.Nodup) (a : K) (f : K → K) :
    (xs.map (fun x => if x=a then f x else 0)).sum = if a ∈ xs then f a else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.map_cons,List.sum_cons,ih hn.2,List.mem_cons]
    by_cases h : x=a
    · subst x; simp [hn.1,Semiring.add_zero]
    · have h' : a ≠ x := Ne.symm h
      simp [h,h',AddCommMonoid.zero_add]

theorem sumF_delta (a : K) (f : K → K) : sumF d (fun x => if x=a then f x else 0) = f a := by
  unfold sumF
  rw [sum_map_delta d.elems d.nodup a f, if_pos (d.complete a)]

theorem sumF_delta_mul (a : K) (f : K → K) :
    sumF d (fun x => (if x=a then 1 else 0) * f x) = f a := by
  calc
    _ = sumF d (fun x => if x=a then f x else 0) := by
      apply congrArg (sumF d); funext x; split <;> simp [Semiring.one_mul,Semiring.zero_mul]
    _ = _ := sumF_delta d a f

theorem sumF_const (a : K) : sumF d (fun _ => a) = 0 := by
  have aux (xs : List K) : (xs.map (fun _ => a)).sum = (Nat.cast xs.length : K)*a := by
    induction xs with
    | nil => simp [Semiring.natCast_zero,Semiring.zero_mul]
    | cons x xs ih =>
      simp only [List.map_cons,List.sum_cons,ih,List.length_cons,Semiring.natCast_succ]
      grind
  unfold sumF
  rw [aux,d.cast_card,Semiring.zero_mul]

def swap (a b x : K) : K := if x=a then b else if x=b then a else x

theorem swap_involution (a b x : K) : swap a b (swap a b x) = x := by
  unfold swap
  by_cases hab : a=b
  · subst b; split <;> simp_all
  · by_cases ha : x=a
    · subst x; simp [hab,Ne.symm hab]
    · by_cases hb : x=b
      · subst x; simp [ha,hab]
      · simp [ha,hb]

theorem swap_perm (a b : K) : PermFn d (swap a b) := perm_of_involution d _ (swap_involution a b)

theorem inv_perm : PermFn d (fun a => a⁻¹) := perm_of_involution d _ Field.inv_inv

theorem add_perm (a : K) : PermFn d (fun x => a + x) := by
  apply perm_of_bij d
  · intro x y h; grind
  · intro x; exact ⟨x-a,by grind⟩

def Local (n : Nat) (f : List K → K) : Prop :=
  ∀ pre post : List K, pre.length + post.length + 1 = n →
    PermFn d (fun a => f (pre ++ a::post))

def Equivariant (f : List K → K) : Prop := ∀ xs, d.fr (f xs) = f (xs.map d.fr)

def Fixed (a : K) : Prop := d.fr a = a

theorem fr_neg (a : K) : d.fr (-a) = -d.fr a := by
  have h := d.fr_add (-a) a
  rw [Ring.neg_add_cancel,d.fr_zero] at h
  grind

theorem fr_sub (a b : K) : d.fr (a-b) = d.fr a - d.fr b := by
  simp [Ring.sub_eq_add_neg,d.fr_add,fr_neg d]

theorem fr_inv (a : K) : d.fr a⁻¹ = (d.fr a)⁻¹ := by
  by_cases h : a=0
  · subst a; simp [Field.inv_zero,d.fr_zero]
  · apply Field.eq_inv_of_mul_eq_one
    rw [← d.fr_mul,CommSemiring.mul_comm,Field.mul_inv_cancel h,d.fr_one]

theorem fr_two : d.fr (2:K) = 2 := by
  have h := d.fr_add 1 1
  rw [d.fr_one] at h
  have he : (1:K)+1=2 := by grind
  rw [he] at h
  exact h

theorem fr_swap (a b x : K) (ha : Fixed d a) (hb : Fixed d b) :
    d.fr (swap a b x) = swap a b (d.fr x) := by
  unfold Fixed at ha hb
  unfold swap
  by_cases hxa : x=a
  · subst x; simp [ha,hb]
  · have hfa : d.fr x ≠ a := by intro h; exact hxa (d.fr_inj (h.trans ha.symm))
    by_cases hxb : x=b
    · subst x; simp [ha,hb,hxa]
    · have hfb : d.fr x ≠ b := by intro h; exact hxb (d.fr_inj (h.trans hb.symm))
      simp [hxa,hxb,hfa,hfb]

def base (xs : List K) : K := match xs with | [] => 0 | x::_ => x⁻¹

def extend (alpha : K → K) (f : List K → K) (xs : List K) : K :=
  match xs with | [] => 0 | y::ys => alpha (f ys) + y⁻¹

def relabel (alpha : K → K) (f : List K → K) (xs : List K) : K := alpha (f xs)

theorem local_base : Local d 1 (base : List K → K) := by
  intro pre post h
  have hp : pre.length=0 := by omega
  have hq : post.length=0 := by omega
  simp [List.length_eq_zero_iff.mp hp,List.length_eq_zero_iff.mp hq,base,inv_perm d]

theorem equiv_base : Equivariant d (base : List K → K) := by
  intro xs; cases xs with
  | nil => exact d.fr_zero
  | cons x xs => exact fr_inv d x

theorem local_relabel (n : Nat) (f : List K → K) (alpha : K → K)
    (hf : Local d n f) (ha : PermFn d alpha) : Local d n (relabel alpha f) := by
  intro pre post h
  exact perm_comp d (hf pre post h) ha

theorem equiv_relabel (f : List K → K) (alpha : K → K)
    (hf : Equivariant d f) (ha : ∀ x, d.fr (alpha x) = alpha (d.fr x)) : Equivariant d (relabel alpha f) := by
  intro xs; simp only [relabel,ha,hf xs]

theorem local_extend (n : Nat) (f : List K → K) (alpha : K → K)
    (hf : Local d n f) (ha : PermFn d alpha) : Local d (n+1) (extend alpha f) := by
  intro pre post h
  cases pre with
  | nil => exact perm_comp d (inv_perm d) (add_perm d (alpha (f post)))
  | cons y ys =>
    simp only [List.length_cons] at h
    have hp : ys.length + post.length + 1 = n := by omega
    have hadd : PermFn d (fun x => x+y⁻¹) := by
      have e : (fun x => x+y⁻¹) = (fun x => y⁻¹+x) := by funext x; exact Semiring.add_comm _ _
      rw [e]; exact add_perm d _
    exact perm_comp d (perm_comp d (hf ys post hp) ha) hadd

theorem equiv_extend (f : List K → K) (alpha : K → K)
    (hf : Equivariant d f) (ha : ∀ x, d.fr (alpha x) = alpha (d.fr x)) : Equivariant d (extend alpha f) := by
  intro xs; cases xs with
  | nil => exact d.fr_zero
  | cons x xs => simp only [extend,List.map_cons,d.fr_add,ha,hf xs,fr_inv d]

-- Tuple enumeration and weighted output distribution.
def tupleSum : Nat → (List K → K) → K
  | 0, f => f []
  | n+1, f => sumF d (fun x => tupleSum n (fun xs => f (x::xs)))

theorem tupleSum_congr (n : Nat) (f g : List K → K)
    (h : ∀ xs, xs.length=n → f xs=g xs) : tupleSum d n f = tupleSum d n g := by
  induction n generalizing f g with
  | zero => exact h [] rfl
  | succ n ih =>
    simp only [tupleSum]
    apply congrArg (sumF d); funext x
    exact ih _ _ (by intro xs hx; exact h (x::xs) (by simp [hx]))

theorem tupleSum_add (n : Nat) (f g : List K → K) :
    tupleSum d n (fun xs => f xs + g xs) = tupleSum d n f + tupleSum d n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih => simp only [tupleSum,ih,sumF_add]

theorem tupleSum_mul (n : Nat) (a : K) (f : List K → K) :
    tupleSum d n (fun xs => a*f xs) = a*tupleSum d n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [tupleSum,ih,sumF_mul]

theorem tupleSum_sumF (n : Nat) (f : K → List K → K) :
    tupleSum d n (fun xs => sumF d (fun a => f a xs)) = sumF d (fun a => tupleSum d n (f a)) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [tupleSum,ih]; exact sumF_swap d _

def W (n : Nat) (f : List K → K) (s : K) : K :=
  tupleSum d n (fun xs => if f xs=s then xs.prod else 0)

def moment (n : Nat) (f : List K → K) : K := tupleSum d n (fun xs => xs.prod * f xs)

def Nonconstant (w : K → K) : Prop := ∃ a b, Fixed d a ∧ Fixed d b ∧ w a ≠ w b

theorem W_base (s : K) : W d 1 base s = s⁻¹ := by
  unfold W
  simp only [tupleSum,base,List.prod_cons,List.prod_nil,Semiring.mul_one]
  have he (x : K) : (x⁻¹=s) ↔ x=s⁻¹ := by
    constructor
    · intro h; rw [← h,Field.inv_inv]
    · intro h; rw [h,Field.inv_inv]
  simp only [he]
  exact sumF_delta d s⁻¹ id

theorem W_base_nonconstant : Nonconstant d (W d 1 base) := by
  refine ⟨0,1,d.fr_zero,d.fr_one,?_⟩
  rw [W_base d,W_base d,Field.inv_zero,Field.inv_one]
  exact Field.zero_ne_one

theorem partition (n : Nat) (f : List K → K) (h : K → K) :
    sumF d (fun s => W d n f s * h s) = tupleSum d n (fun xs => xs.prod * h (f xs)) := by
  unfold W
  have e (s : K) : tupleSum d n (fun xs => if f xs=s then xs.prod else 0) * h s =
      tupleSum d n (fun xs => h s * (if f xs=s then xs.prod else 0)) := by rw [tupleSum_mul,CommSemiring.mul_comm]
  simp only [e,← tupleSum_sumF]
  apply tupleSum_congr d n
  intro xs _
  calc
    _ = sumF d (fun s => if s=f xs then xs.prod*h s else 0) := by
      apply congrArg (sumF d); funext s
      by_cases h : s=f xs
      · simp [h,CommSemiring.mul_comm]
      · simp [h,Ne.symm h,Semiring.mul_zero]
    _ = _ := sumF_delta d (f xs) (fun s => xs.prod*h s)

theorem moment_partition (n : Nat) (f : List K → K) :
    moment d n f = sumF d (fun s => W d n f s * s) := (partition d n f id).symm

theorem W_relabel_swap (n : Nat) (f : List K → K) (a b s : K) :
    W d n (relabel (swap a b) f) s = W d n f (swap a b s) := by
  unfold W relabel
  apply tupleSum_congr d n
  intro xs _
  have he : (swap a b (f xs)=s) ↔ f xs=swap a b s := by
    constructor
    · intro h; rw [← h,swap_involution]
    · intro h; rw [h,swap_involution]
  simp only [he]

theorem W_extend (n : Nat) (f : List K → K) (alpha : K → K) (s : K) :
    W d (n+1) (extend alpha f) s = sumF d (fun u => W d n f u * (s-alpha u)⁻¹) := by
  change sumF d (fun y => tupleSum d n (fun xs => if alpha (f xs)+y⁻¹=s then y*xs.prod else 0)) = _
  rw [← tupleSum_sumF,partition d n f (fun u => (s-alpha u)⁻¹)]
  apply tupleSum_congr d n
  intro xs _
  have he (y : K) : (alpha (f xs) + y⁻¹ = s) ↔ y=(s-alpha (f xs))⁻¹ := by
    constructor
    · intro h
      have hy : y⁻¹=s-alpha (f xs) := by grind
      rw [← hy,Field.inv_inv]
    · intro h; rw [h,Field.inv_inv]; grind
  simp only [he]
  rw [sumF_delta d _ (fun y => y * xs.prod),CommSemiring.mul_comm]

theorem moment_base : moment d 1 (base : List K → K) = -1 := by
  rw [moment_partition]
  simp only [W_base]
  have he (s : K) : s⁻¹ * s = 1 - (if s=0 then (1:K) else 0) := by
    by_cases h : s=0
    · subst s; simp [Semiring.mul_zero]; grind
    · rw [Field.inv_mul_cancel h]; simp [h]; grind
  simp only [he,sumF_sub,sumF_const]
  rw [sumF_delta d 0 (fun _ => 1)]; grind

-- Exact change under a transposition, at arbitrary finite-field weights.
theorem swap_sum_change (w h : K → K) (a b : K) (hab : a ≠ b) :
    sumF d (fun u => w u * h (swap a b u)) - sumF d (fun u => w u * h u) =
      (w a - w b)*(h b-h a) := by
  rw [← sumF_sub]
  have he (u : K) : w u*h (swap a b u)-w u*h u =
      (if u=a then w a*(h b-h a) else 0) + (if u=b then w b*(h a-h b) else 0) := by
    by_cases ha : u=a
    · subst u; simp [swap,hab,Semiring.add_zero]; grind
    · by_cases hb : u=b
      · subst u; simp [swap,ha,AddCommMonoid.zero_add]; grind
      · simp [swap,ha,hb]; grind
  simp only [he,sumF_add]
  rw [sumF_delta d a (fun _ => w a*(h b-h a)),sumF_delta d b (fun _ => w b*(h a-h b))]
  grind

theorem W_extend_change (n : Nat) (f : List K → K) (a b s : K) (hab : a≠b) :
    W d (n+1) (extend (swap a b) f) s - W d (n+1) (extend id f) s =
      (W d n f b-W d n f a)*((s-a)⁻¹-(s-b)⁻¹) := by
  simp only [W_extend,id]
  rw [swap_sum_change d (W d n f) (fun u => (s-u)⁻¹) a b hab]
  grind

theorem moment_relabel_change (n : Nat) (f : List K → K) (a b : K) (hab : a≠b) :
    moment d n (relabel (swap a b) f) - moment d n f = (W d n f a-W d n f b)*(b-a) := by
  have e : moment d n (relabel (swap a b) f) = sumF d (fun u => W d n f u * swap a b u) :=
    (partition d n f (swap a b)).symm
  rw [e,moment_partition]
  exact swap_sum_change d (W d n f) id a b hab

theorem W_swap_nonconstant (n : Nat) (f : List K → K) (a b : K) (ha : Fixed d a) (hb : Fixed d b)
    (hw : Nonconstant d (W d n f)) : Nonconstant d (W d n (relabel (swap a b) f)) := by
  obtain ⟨c,e,hc,he,hne⟩ := hw
  have hc' : Fixed d (swap a b c) := by unfold Fixed at *; rw [fr_swap d a b c ha hb,hc]
  have he' : Fixed d (swap a b e) := by unfold Fixed at *; rw [fr_swap d a b e ha hb,he]
  refine ⟨swap a b c,swap a b e,hc',he',?_⟩
  simpa only [W_relabel_swap,swap_involution] using hne

-- A nonzero weighted difference can always be made into a nonzero moment.
theorem relabel_choice (n : Nat) (f : List K → K) (hl : Local d n f)
    (he : Equivariant d f) (hw : Nonconstant d (W d n f)) :
    ∃ g, Local d n g ∧ Equivariant d g ∧ Nonconstant d (W d n g) ∧ moment d n g ≠ 0 := by
  by_cases hm : moment d n f = 0
  · obtain ⟨a,b,ha,hb,hne⟩ := hw
    have hab : a≠b := by intro h; exact hne (congrArg (W d n f) h)
    let g := relabel (swap a b) f
    refine ⟨g,local_relabel d n f _ hl (swap_perm d a b),equiv_relabel d f _ he (fun x => fr_swap d a b x ha hb),?_,?_⟩
    · exact W_swap_nonconstant d n f a b ha hb ⟨a,b,ha,hb,hne⟩
    · intro hz
      have h := moment_relabel_change d n f a b hab
      change moment d n g - moment d n f = _ at h
      rw [hz,hm] at h
      have hp : (W d n f a-W d n f b)*(b-a)=0 := by grind
      rcases Field.of_mul_eq_zero hp with h1|h2 <;> grind
  · exact ⟨f,hl,he,hw,hm⟩

-- At a prime-fixed pair a,b the inverse-difference kernel is nonconstant
-- between a and (a+b)/2, provided the characteristic is neither 2 nor 3.
theorem midpoint_kernel (a b : K) (_hab : a≠b) (h2 : (2:K)≠0) :
    let m := (a+b)/2
    (a-a)⁻¹-(a-b)⁻¹ = (b-a)⁻¹ ∧
    (m-a)⁻¹-(m-b)⁻¹ = 4*(b-a)⁻¹ := by
  dsimp
  constructor
  · have he : a-b= -(b-a) := by grind
    rw [show a-a=0 by grind,Field.inv_zero,he,Field.inv_neg]; grind
  · have hm1 : (a+b)/2-a=(b-a)/2 := by grind
    have hm2 : (a+b)/2-b= -(b-a)/2 := by grind
    rw [hm1,hm2,Field.div_eq_mul_inv,Field.div_eq_mul_inv,Field.inv_mul,Field.inv_mul,Field.inv_inv,Field.inv_neg]
    grind

theorem extend_choice (n : Nat) (f : List K → K) (h2 : (2:K)≠0) (h3 : (3:K)≠0)
    (hl : Local d n f) (he : Equivariant d f) (hw : Nonconstant d (W d n f)) :
    ∃ g, Local d (n+1) g ∧ Equivariant d g ∧ Nonconstant d (W d (n+1) g) := by
  obtain ⟨a,b,ha,hb,hne⟩ := hw
  have hab : a≠b := by intro h; exact hne (congrArg (W d n f) h)
  let g0 := extend id f
  let g1 := extend (swap a b) f
  by_cases h0 : Nonconstant d (W d (n+1) g0)
  · exact ⟨g0,local_extend d n f id hl (perm_id d),equiv_extend d f id he (by intro; rfl),h0⟩
  · refine ⟨g1,local_extend d n f _ hl (swap_perm d a b),equiv_extend d f _ he (fun x => fr_swap d a b x ha hb),?_⟩
    let m := (a+b)/2
    have hm : Fixed d m := by
      unfold Fixed at ha hb ⊢
      simp [m,Field.div_eq_mul_inv,d.fr_mul,d.fr_add,ha,hb,fr_inv d,fr_two d]
    refine ⟨a,m,ha,hm,?_⟩
    intro eq1
    have eq0 : W d (n+1) g0 a = W d (n+1) g0 m := by
      by_cases hn : W d (n+1) g0 a = W d (n+1) g0 m
      · exact hn
      · exact False.elim (h0 ⟨a,m,ha,hm,hn⟩)
    have e1 := W_extend_change d n f a b a hab
    have e2 := W_extend_change d n f a b m hab
    change W d (n+1) g1 a - W d (n+1) g0 a = _ at e1
    change W d (n+1) g1 m - W d (n+1) g0 m = _ at e2
    have e := midpoint_kernel a b hab h2
    change (a-a)⁻¹-(a-b)⁻¹ = (b-a)⁻¹ ∧ (m-a)⁻¹-(m-b)⁻¹=4*(b-a)⁻¹ at e
    rw [e.1,eq1,eq0,e2,e.2] at e1
    have hprod : (W d n f b-W d n f a)*(3*(b-a)⁻¹)=0 := by grind
    rcases Field.of_mul_eq_zero hprod with hp|hp
    · grind
    · rcases Field.of_mul_eq_zero hp with hp|hp
      · exact h3 hp
      · have hb0 := Field.inv_eq_zero_iff.mp hp; grind

-- All arities, over any finite field of characteristic different from 2,3,
-- and any chosen field automorphism.  In a finite field choose Frobenius.
theorem adaptive_moment_exists (n : Nat) (h2 : (2:K)≠0) (h3 : (3:K)≠0) :
    ∃ f : List K → K, Local d (n+1) f ∧ Equivariant d f ∧
      Nonconstant d (W d (n+1) f) ∧ moment d (n+1) f ≠ 0 := by
  induction n with
  | zero =>
    refine ⟨base,local_base d,equiv_base d,W_base_nonconstant d,?_⟩
    rw [moment_base]
    intro h
    have h' : (0:K)=1 := by grind
    exact Field.zero_ne_one h'
  | succ n ih =>
    obtain ⟨f,hl,he,hw,hm⟩ := ih
    obtain ⟨g,hl',he',hw'⟩ := extend_choice d (n+1) f h2 h3 hl he hw
    exact relabel_choice d (n+2) g hl' he' hw'

#print axioms W_extend
#print axioms W_extend_change
#print axioms midpoint_kernel
#print axioms extend_choice
#print axioms adaptive_moment_exists

-- Additional standard finite-field facts used for polynomial reconstruction.
-- Every finite field has these properties by cyclicity of K^* and Fermat.
structure PowerLaws (d : Data K) : Prop where
  card_gt : 3 < d.elems.length
  fermat : ∀ a : K, a ≠ 0 → a^(d.elems.length-1) = 1
  witness : ∀ k : Nat, 0<k → k<2*d.elems.length-2 → k≠d.elems.length-1 →
    ∃ a : K, a≠0 ∧ a^k≠1

abbrev q := d.elems.length
abbrev Exponent := Fin (q d)

def sumE (f : Exponent d → K) : K := ((List.finRange (q d)).map f).sum

theorem sumE_add (f g : Exponent d → K) :
    sumE d (fun x => f x+g x) = sumE d f + sumE d g := sum_map_add _ f g

theorem sumE_mul (a : K) (f : Exponent d → K) :
    sumE d (fun x => a*f x) = a*sumE d f := sum_map_mul _ f a

theorem sumE_sub (f g : Exponent d → K) :
    sumE d (fun x => f x-g x) = sumE d f-sumE d g := by
  unfold sumE; simp only [Ring.sub_eq_add_neg,sum_map_add,sum_map_neg]

theorem sum_map_delta_gen {A : Type} [DecidableEq A] (xs : List A) (hn : xs.Nodup) (a : A) (f : A → K) :
    (xs.map (fun x => if x=a then f x else 0)).sum = if a ∈ xs then f a else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.map_cons,List.sum_cons,ih hn.2,List.mem_cons]
    by_cases h : x=a
    · subst x; simp [hn.1,Semiring.add_zero]
    · have h' : a≠x := Ne.symm h
      simp [h,h',AddCommMonoid.zero_add]

theorem sumE_delta (a : Exponent d) (f : Exponent d → K) :
    sumE d (fun k => if k=a then f k else 0) = f a := by
  unfold sumE
  rw [sum_map_delta_gen _ (List.nodup_finRange _) a f,if_pos (List.mem_finRange a)]

theorem sumE_delta_mul (a : Exponent d) (f : Exponent d → K) :
    sumE d (fun k => (if k=a then 1 else 0)*f k) = f a := by
  calc
    _ = sumE d (fun k => if k=a then f k else 0) := by
      apply congrArg (sumE d); funext x; split <;> simp [Semiring.one_mul,Semiring.zero_mul]
    _ = _ := sumE_delta d a f

theorem sum_map_swap {A B : Type} (as : List A) (bs : List B) (f : A → B → K) :
    (as.map (fun a => (bs.map (fun b => f a b)).sum)).sum =
    (bs.map (fun b => (as.map (fun a => f a b)).sum)).sum := by
  induction as with
  | nil => exact (sum_map_zero bs).symm
  | cons a as ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    rw [sum_map_add]

theorem sumF_sumE (f : K → Exponent d → K) :
    sumF d (fun x => sumE d (f x)) = sumE d (fun k => sumF d (fun x => f x k)) :=
  sum_map_swap _ _ f

theorem sumE_sumF (f : Exponent d → K → K) :
    sumE d (fun k => sumF d (f k)) = sumF d (fun x => sumE d (fun k => f k x)) :=
  sum_map_swap _ _ f

theorem sumE_swap (f : Exponent d → Exponent d → K) :
    sumE d (fun k => sumE d (f k)) = sumE d (fun j => sumE d (fun k => f k j)) :=
  sum_map_swap _ _ f

theorem zero_pow_pos (n : Nat) (hn : 0<n) : (0:K)^n=0 := by
  cases n with
  | zero => omega
  | succ n => rw [Semiring.pow_succ,Semiring.mul_zero]

theorem mul_perm (a : K) (ha : a≠0) : PermFn d (fun x => a*x) := by
  apply perm_of_bij d
  · intro x y he
    have he' := congrArg (fun z => a⁻¹*z) he
    simp only [← Semiring.mul_assoc,Field.inv_mul_cancel ha,Semiring.one_mul] at he'
    exact he'
  · intro x
    exact ⟨a⁻¹*x,by change a*(a⁻¹*x)=x; rw [← Semiring.mul_assoc,Field.mul_inv_cancel ha,Semiring.one_mul]⟩

theorem power_sum (pw : PowerLaws d) (e : Nat) (he : e<2*q d-2) :
    sumF d (fun x => x^e) = if e=q d-1 then -1 else 0 := by
  by_cases ez : e=0
  · subst e
    have hne : 0≠q d-1 := by have := pw.card_gt; unfold q; omega
    simp only [Semiring.pow_zero,sumF_const,hne,if_false]
  · by_cases ef : e=q d-1
    · have aux (a : K) : a^e = 1-(if a=0 then (1:K) else 0) := by
        by_cases ha : a=0
        · subst a; rw [zero_pow_pos e (by omega)]; simp; grind
        · rw [ef,pw.fermat a ha]; simp [ha]; grind
      simp only [aux,sumF_sub,sumF_const]
      rw [sumF_delta d 0 (fun _ => 1),ef]
      simp; grind
    · obtain ⟨a,ha,hpow⟩ := pw.witness e (by omega) he ef
      have h := sumF_permute d (fun x => x^e) (fun x => a*x) (mul_perm d a ha)
      change sumF d (fun x => (a*x)^e) = _ at h
      simp only [CommSemiring.mul_pow,sumF_mul] at h
      have hprod : (a^e-1)*sumF d (fun x => x^e)=0 := by grind
      rcases Field.of_mul_eq_zero hprod with hh|hh
      · have : a^e=1 := by grind
        exact False.elim (hpow this)
      · simpa only [ef,if_false] using hh

theorem pow_card (pw : PowerLaws d) (a : K) : a^(q d)=a := by
  by_cases h : a=0
  · subst a; apply zero_pow_pos; exact Nat.zero_lt_of_lt pw.card_gt
  · have hh : q d = (q d-1)+1 := by have := pw.card_gt; unfold q; omega
    rw [hh,Semiring.pow_succ,pw.fermat a h,Semiring.one_mul]

-- The interpolation identity is obtained by telescoping the polynomial
-- divided difference (X^q-A^q)/(X-A), including X=A separately.
def geom (a x : K) (n : Nat) : K := ((List.range n).map (fun k => a^(n-1-k)*x^k)).sum

theorem sum_map_append {A : Type} (as bs : List A) (f : A → K) :
    ((as++bs).map f).sum = (as.map f).sum+(bs.map f).sum := by
  induction as with
  | nil => simp [AddCommMonoid.zero_add]
  | cons a as ih => simp only [List.cons_append,List.map_cons,List.sum_cons,ih]; grind

theorem geom_succ (a x : K) (n : Nat) : geom a x (n+1) = a*geom a x n+x^n := by
  unfold geom
  rw [List.range_succ,sum_map_append]
  have he : (List.range n).map (fun k => a^(n+1-1-k)*x^k) =
      (List.range n).map (fun k => a*(a^(n-1-k)*x^k)) := by
    apply List.map_congr_left
    intro k hk
    have hkn := List.mem_range.mp hk
    have h : n+1-1-k=(n-1-k)+1 := by omega
    rw [h,Semiring.pow_succ]; grind
  rw [he,sum_map_mul]
  simp [Semiring.pow_zero,Semiring.one_mul,Semiring.add_zero]

theorem geom_telescope (a x : K) (n : Nat) : (x-a)*geom a x n = x^n-a^n := by
  induction n with
  | zero => simp [geom,Semiring.pow_zero]; grind
  | succ n ih =>
    rw [geom_succ,Semiring.pow_succ,Semiring.pow_succ]
    calc
      _ = a*((x-a)*geom a x n)+(x-a)*x^n := by grind
      _ = _ := by rw [ih]; grind

theorem geom_diag (a : K) (n : Nat) : geom a a n = (Nat.cast n : K)*a^(n-1) := by
  induction n with
  | zero => simp [geom,Semiring.natCast_zero,Semiring.zero_mul]
  | succ n ih =>
    rw [geom_succ,ih,Semiring.natCast_succ]
    by_cases h : n=0
    · subst n; simp [Semiring.natCast_zero,Semiring.pow_zero]; grind
    · have hn : n=(n-1)+1 := by omega
      have e : a*a^(n-1)=a^n := by
        rw [CommSemiring.mul_comm,← Semiring.pow_succ,← hn]
      have hn' : n+1-1=n := by omega
      rw [hn']
      calc
        _ = (Nat.cast n : K)*(a*a^(n-1))+a^n := by grind
        _ = _ := by rw [e]; grind

theorem geom_card (pw : PowerLaws d) (a x : K) : geom a x (q d) = if x=a then 0 else 1 := by
  by_cases h : x=a
  · subst x; rw [geom_diag,d.cast_card,Semiring.zero_mul]; simp
  · have ht := geom_telescope a x (q d)
    rw [pow_card d pw a,pow_card d pw x] at ht
    have hzero : (x-a)*(geom a x (q d)-1)=0 := by grind
    rcases Field.of_mul_eq_zero hzero with hh|hh
    · have e : x=a := by grind
      exact False.elim (h e)
    · simp [h]; grind

theorem finRange_vals (n : Nat) : (List.finRange n).map Fin.val = List.range n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.finRange_succ,List.range_succ_eq_map]
    simp only [List.map_cons,List.map_map]
    have he : (fun k : Fin n => (Fin.succ k).val) = (fun k => Nat.succ k.val) := rfl
    change 0 :: (List.finRange n).map (fun k => (Fin.succ k).val) = _
    rw [he]
    change 0 :: (List.finRange n).map (Nat.succ ∘ Fin.val) = _
    rw [← List.map_map,ih]

theorem sumE_val (f : Nat → K) : sumE d (fun k => f k.val) = ((List.range (q d)).map f).sum := by
  unfold sumE
  change ((List.finRange (q d)).map (f ∘ Fin.val)).sum = _
  rw [← List.map_map,finRange_vals]

def lag (a : K) (k : Exponent d) : K :=
  (if k.val=0 then 1 else 0)-a^(q d-1-k.val)

theorem lag_eval (pw : PowerLaws d) (a x : K) :
    sumE d (fun k => lag d a k*x^k.val) = if x=a then 1 else 0 := by
  let z : Exponent d := ⟨0,Nat.zero_lt_of_lt pw.card_gt⟩
  have hzero (k : Exponent d) : k.val=0 ↔ k=z := ⟨fun h => Fin.ext h,fun h => congrArg Fin.val h⟩
  have hterm (k : Exponent d) : lag d a k*x^k.val =
    (if k=z then (1:K) else 0)*x^k.val-a^(q d-1-k.val)*x^k.val := by
    unfold lag; simp only [hzero k]; grind
  simp only [hterm,sumE_sub,sumE_delta_mul]
  rw [sumE_val d (fun k => a^(q d-1-k)*x^k)]
  change x^(0:Nat)-geom a x (q d) = _
  rw [Semiring.pow_zero,geom_card d pw]
  split <;> grind

theorem lag_extract (pw : PowerLaws d) (k j : Exponent d) :
    sumF d (fun a => lag d a k*a^j.val) = if k=j then 1 else 0 := by
  by_cases hk : k.val=0
  · have aux (a : K) : lag d a k*a^j.val = if a=0 then a^j.val else 0 := by
      unfold lag; simp only [hk,if_true,Nat.sub_zero]
      by_cases ha : a=0
      · have hp : 0<q d-1 := by have := pw.card_gt; unfold q; omega
        subst a; rw [zero_pow_pos _ hp]; simp; grind
      · rw [pw.fermat a ha]; simp [ha]; grind
    simp only [aux,sumF_delta d 0]
    by_cases hj : j.val=0
    · have e : k=j := Fin.ext (hk.trans hj.symm)
      simp [hj,e,Semiring.pow_zero]
    · have e : k≠j := by intro h; exact hj (h ▸ hk)
      simp only [e,if_false]
      exact zero_pow_pos j.val (by omega)
  · have aux (a : K) : lag d a k*a^j.val = -(a^(q d-1-k.val+j.val)) := by
      unfold lag; simp only [hk,if_false,Semiring.pow_add]; grind
    simp only [aux,sumF_neg]
    have hlt : q d-1-k.val+j.val<2*q d-2 := by
      have hk' := k.isLt; have hj' := j.isLt; have hq := pw.card_gt; unfold q at *; omega
    rw [power_sum d pw _ hlt]
    have he : q d-1-k.val+j.val=q d-1 ↔ k=j := by
      constructor
      · intro h; apply Fin.ext; have hk' := k.isLt; have hj' := j.isLt; omega
      · intro h; subst j; have hk' := k.isLt; omega
    simp only [he]; split <;> grind

def high (pw : PowerLaws d) : Exponent d := ⟨q d-1,by have := pw.card_gt; unfold q; omega⟩
def top (pw : PowerLaws d) : Exponent d := ⟨q d-2,by have := pw.card_gt; unfold q; omega⟩

theorem lag_high (pw : PowerLaws d) (a : K) : lag d a (high d pw) = -1 := by
  unfold lag high
  have h : q d-1≠0 := by have := pw.card_gt; unfold q; omega
  simp [h,Semiring.pow_zero]; grind

theorem lag_top (pw : PowerLaws d) (a : K) : lag d a (top d pw) = -a := by
  unfold lag top
  have h : q d-2≠0 := by have := pw.card_gt; unfold q; omega
  have he : q d-1-(q d-2)=1 := by have := pw.card_gt; unfold q; omega
  simp [h,he,Semiring.pow_one]; grind


-- Tensor coefficient extraction and polynomial evaluation on reduced
-- exponent vectors.  The following are genuine inverse transforms.
def weighted : List (Exponent d) → (List K → K) → K
  | [], f => f []
  | k::ks, f => sumF d (fun x => lag d x k * weighted ks (fun ys => f (x::ys)))

def polyEval : List K → (List (Exponent d) → K) → K
  | [], c => c []
  | x::xs, c => sumE d (fun k => x^k.val * polyEval xs (fun ks => c (k::ks)))

theorem weighted_congr (ks : List (Exponent d)) (f g : List K → K)
    (h : ∀ xs, xs.length = ks.length → f xs=g xs) : weighted d ks f = weighted d ks g := by
  induction ks generalizing f g with
  | nil => exact h [] rfl
  | cons k ks ih =>
    simp only [weighted]
    apply congrArg (sumF d); funext x
    rw [ih (fun xs => f (x::xs)) (fun xs => g (x::xs)) (by intro xs hx; exact h (x::xs) (by simp [hx]))]

theorem weighted_zero (ks : List (Exponent d)) : weighted d ks (fun _ => 0) = 0 := by
  induction ks with
  | nil => rfl
  | cons k ks ih => simp only [weighted,ih,Semiring.mul_zero,sumF_zero]

theorem weighted_mul (ks : List (Exponent d)) (a : K) (f : List K → K) :
    weighted d ks (fun xs => a*f xs) = a*weighted d ks f := by
  induction ks generalizing f with
  | nil => rfl
  | cons k ks ih =>
    simp only [weighted,ih,← sumF_mul]
    apply congrArg (sumF d); funext x; grind

theorem weighted_sumF (ks : List (Exponent d)) (f : K → List K → K) :
    weighted d ks (fun xs => sumF d (fun a => f a xs)) = sumF d (fun a => weighted d ks (f a)) := by
  induction ks generalizing f with
  | nil => rfl
  | cons k ks ih => simp only [weighted,ih,← sumF_mul]; exact sumF_swap d _

theorem weighted_sumE (ks : List (Exponent d)) (f : Exponent d → List K → K) :
    weighted d ks (fun xs => sumE d (fun k => f k xs)) = sumE d (fun k => weighted d ks (f k)) := by
  induction ks generalizing f with
  | nil => rfl
  | cons k ks ih => simp only [weighted,ih,← sumE_mul]; exact sumF_sumE d _

theorem polyEval_mul (xs : List K) (a : K) (c : List (Exponent d) → K) :
    polyEval d xs (fun ks => a*c ks) = a*polyEval d xs c := by
  induction xs generalizing c with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval,ih,← sumE_mul]
    apply congrArg (sumE d); funext k; grind

theorem polyEval_sumE (xs : List K) (c : Exponent d → List (Exponent d) → K) :
    polyEval d xs (fun ks => sumE d (fun a => c a ks)) = sumE d (fun a => polyEval d xs (c a)) := by
  induction xs generalizing c with
  | nil => rfl
  | cons x xs ih => simp only [polyEval,ih,← sumE_mul]; exact sumE_swap d _

theorem polyEval_sumF (xs : List K) (c : K → List (Exponent d) → K) :
    polyEval d xs (fun ks => sumF d (fun a => c a ks)) = sumF d (fun a => polyEval d xs (c a)) := by
  induction xs generalizing c with
  | nil => rfl
  | cons x xs ih => simp only [polyEval,ih,← sumF_mul]; exact sumE_sumF d _

theorem weighted_cons_swap (k : Exponent d) (ks : List (Exponent d)) (f : List K → K) :
    weighted d (k::ks) f = weighted d ks (fun ys => sumF d (fun a => lag d a k * f (a::ys))) := by
  simp only [weighted,weighted_sumF,weighted_mul]

theorem polyEval_cons_swap (x : K) (xs : List K) (c : List (Exponent d) → K) :
    polyEval d (x::xs) c = polyEval d xs (fun ks => sumE d (fun j => x^j.val * c (j::ks))) := by
  simp only [polyEval,polyEval_sumE,polyEval_mul]

theorem reconstruct (pw : PowerLaws d) (xs : List K) (f : List K → K) :
    polyEval d xs (fun ks => weighted d ks f) = f xs := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval,weighted_cons_swap,ih,← sumF_mul]
    rw [sumE_sumF]
    have he (a : K) : sumE d (fun k => x^k.val*(lag d a k*f (a::xs))) = (if a=x then 1 else 0)*f (a::xs) := by
      calc
        _ = sumE d (fun k => f (a::xs)*(lag d a k*x^k.val)) := by
          apply congrArg (sumE d); funext k; grind
        _ = _ := by
          rw [sumE_mul,lag_eval d pw]
          by_cases h : a=x
          · subst a; simp [Semiring.mul_one,Semiring.one_mul]
          · simp [h,Ne.symm h,Semiring.mul_zero,Semiring.zero_mul]
    simp only [he]
    exact sumF_delta_mul d x (fun a => f (a::xs))

theorem extract_eval (pw : PowerLaws d) (ks : List (Exponent d)) (c : List (Exponent d) → K) :
    weighted d ks (fun xs => polyEval d xs c) = c ks := by
  induction ks generalizing c with
  | nil => rfl
  | cons k ks ih =>
    simp only [weighted,polyEval_cons_swap,ih,← sumE_mul]
    rw [sumF_sumE]
    have he (j : Exponent d) : sumF d (fun a => lag d a k*(a^j.val*c (j::ks))) = (if j=k then 1 else 0)*c (j::ks) := by
      calc
        _ = sumF d (fun a => c (j::ks)*(lag d a k*a^j.val)) := by
          apply congrArg (sumF d); funext a; grind
        _ = _ := by
          rw [sumF_mul,lag_extract d pw]
          by_cases h : j=k
          · subst j; simp [Semiring.mul_one,Semiring.one_mul]
          · simp [h,Ne.symm h,Semiring.mul_zero,Semiring.zero_mul]
    simp only [he]
    exact sumE_delta_mul d k (fun j => c (j::ks))

theorem unique_reduced (pw : PowerLaws d) (n : Nat) (c c' : List (Exponent d) → K)
    (h : ∀ xs, xs.length=n → polyEval d xs c=polyEval d xs c') :
    ∀ ks, ks.length=n → c ks=c' ks := by
  intro ks hk
  rw [← extract_eval d pw ks c,← extract_eval d pw ks c']
  exact weighted_congr d ks _ _ (by intro xs hx; exact h xs (hx.trans hk))

theorem local_coordinate_sum (pw : PowerLaws d) (n : Nat) (f : List K → K) (hf : Local d n f)
    (pre post : List K) (h : pre.length+post.length+1=n) :
    sumF d (fun x => f (pre++x::post)) = 0 := by
  have p := hf pre post h
  unfold PermFn at p
  unfold sumF
  rw [sum_perm p]
  have he := power_sum d pw 1 (by have := pw.card_gt; unfold q; omega)
  have hn : 1≠q d-1 := by have := pw.card_gt; unfold q; omega
  simp only [Semiring.pow_one,hn,if_false] at he
  simpa [sumF] using he

theorem coeff_high_zero (pw : PowerLaws d) (n : Nat) (f : List K → K) (hf : Local d n f)
    (ks : List (Exponent d)) (pre : List K) (hlen : pre.length+ks.length=n)
    (h : high d pw ∈ ks) : weighted d ks (fun xs => f (pre++xs))=0 := by
  induction ks generalizing pre with
  | nil => simp at h
  | cons k ks ih =>
    simp only [List.mem_cons] at h
    rcases h with hk|hks
    · subst k
      simp only [weighted,lag_high d pw,sumF_mul]
      rw [← weighted_sumF]
      have hz : weighted d ks (fun ys => sumF d (fun a => f (pre++a::ys))) = weighted d ks (fun _ => 0) := by
        apply weighted_congr d ks
        intro ys hy
        apply local_coordinate_sum d pw n f hf pre ys
        simp only [List.length_cons] at hlen
        omega
      rw [hz,weighted_zero,Semiring.mul_zero]
    · simp only [weighted]
      have hz (x : K) : weighted d ks (fun ys => f (pre++x::ys))=0 := by
        have hl' : (pre++[x]).length+ks.length=n := by
          simp [List.length_cons,List.length_append] at hlen ⊢; omega
        simpa [List.append_assoc] using ih (pre++[x]) hl' hks
      simp only [hz,Semiring.mul_zero,sumF_zero]

theorem weighted_top (pw : PowerLaws d) (n : Nat) (f : List K → K) :
    weighted d (List.replicate n (top d pw)) f = (-1:K)^n * moment d n f := by
  induction n generalizing f with
  | zero => simp [weighted,moment,tupleSum,Semiring.pow_zero,List.prod_nil,Semiring.one_mul]
  | succ n ih =>
    simp only [List.replicate_succ,weighted,lag_top d pw,ih,moment,tupleSum,List.prod_cons,Semiring.pow_succ]
    have e (x : K) : tupleSum d n (fun xs => x*xs.prod*f (x::xs)) = x*tupleSum d n (fun xs => xs.prod*f (x::xs)) := by
      rw [← tupleSum_mul]
      apply tupleSum_congr d n
      intro xs _; grind
    simp only [e,← sumF_mul]
    apply congrArg (sumF d); funext x; grind

theorem fr_sumF (f : K → K) : d.fr (sumF d f) = sumF d (fun x => d.fr (f x)) := by
  have aux (xs : List K) : d.fr (xs.map f).sum = (xs.map (fun x => d.fr (f x))).sum := by
    induction xs with
    | nil => exact d.fr_zero
    | cons x xs ih => simp only [List.map_cons,List.sum_cons,d.fr_add,ih]
  exact aux d.elems

theorem fr_pow (a : K) (n : Nat) : d.fr (a^n) = (d.fr a)^n := by
  induction n with
  | zero => simp [Semiring.pow_zero,d.fr_one]
  | succ n ih => simp only [Semiring.pow_succ,d.fr_mul,ih]

theorem fr_lag (a : K) (k : Exponent d) : d.fr (lag d a k) = lag d (d.fr a) k := by
  unfold lag
  rw [fr_sub d,fr_pow d]
  split <;> simp [d.fr_one,d.fr_zero]

theorem fr_weighted (ks : List (Exponent d)) (f g : List K → K)
    (h : ∀ xs, d.fr (f xs)=g (xs.map d.fr)) :
    d.fr (weighted d ks f)=weighted d ks g := by
  induction ks generalizing f g with
  | nil => exact h []
  | cons k ks ih =>
    simp only [weighted,fr_sumF,d.fr_mul,fr_lag d]
    have e (a : K) : d.fr (weighted d ks (fun xs => f (a::xs))) =
        weighted d ks (fun ys => g (d.fr a::ys)) :=
      ih _ _ (by intro xs; exact h (a::xs))
    simp only [e]
    exact sumF_permute d (fun a => lag d a k * weighted d ks (fun ys => g (a::ys))) d.fr
      (perm_of_bij d d.fr d.fr_inj d.fr_surj)

def totalExponent (ks : List (Exponent d)) : Nat := (ks.map Fin.val).sum

def ExactDegree (n D : Nat) (c : List (Exponent d) → K) : Prop :=
    (∀ ks, ks.length=n → D<totalExponent d ks → c ks=0) ∧
    (∃ ks, ks.length=n ∧ totalExponent d ks=D ∧ c ks≠0)

theorem degree_bound (pw : PowerLaws d) (ks : List (Exponent d)) (h : high d pw ∉ ks) :
    totalExponent d ks ≤ (q d-2)*ks.length := by
  induction ks with
  | nil => simp [totalExponent]
  | cons k ks ih =>
    simp only [List.mem_cons,_root_.not_or] at h
    have hb := ih h.2
    have hk : k.val ≤ q d-2 := by
      have hl := k.isLt
      have hn : k.val≠q d-1 := by intro he; exact h.1 ((Fin.ext he).symm)
      have hq := pw.card_gt
      unfold q at *; omega
    simp only [totalExponent,List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ] at *
    omega

theorem total_top (pw : PowerLaws d) (n : Nat) :
    totalExponent d (List.replicate n (top d pw))=(q d-2)*n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [List.replicate_succ,totalExponent,List.map_cons,List.sum_cons,Nat.mul_succ] at *
    change q d-2 + (List.map Fin.val (List.replicate n (top d pw))).sum = _
    omega

theorem moment_exact_degree (pw : PowerLaws d) (n : Nat) (f : List K → K) (hl : Local d n f)
    (hm : moment d n f≠0) : ExactDegree d n ((q d-2)*n) (fun ks => weighted d ks f) := by
  constructor
  · intro ks hk hd
    by_cases h : high d pw ∈ ks
    · simpa using coeff_high_zero d pw n f hl ks [] (by simp [hk]) h
    · have hbound := degree_bound d pw ks h
      rw [hk] at hbound
      omega
  · refine ⟨List.replicate n (top d pw),by simp,total_top d pw n,?_⟩
    change weighted d (List.replicate n (top d pw)) f ≠ 0
    rw [weighted_top d pw n f]
    intro hz
    rcases Field.of_mul_eq_zero hz with h|h
    · have hh := Field.of_pow_eq_zero (-1:K) n h
      have hz' : (0:K)=1 := by grind
      exact Field.zero_ne_one hz'
    · exact hm h

-- Final theorem: a literal reduced polynomial on all n+1 variables, all
-- coefficients in the fixed field of Frobenius, locally a permutation, and
-- exact maximal total degree.  No hypothesis about the desired polynomial.
theorem adaptive_maximal_reduced_exists (pw : PowerLaws d) (n : Nat) (h2 : (2:K)≠0) (h3 : (3:K)≠0) :
    ∃ c : List (Exponent d) → K,
      (∀ ks, ks.length=n+1 → Fixed d (c ks)) ∧
      Local d (n+1) (fun xs => polyEval d xs c) ∧
      ExactDegree d (n+1) ((q d-2)*(n+1)) c := by
  obtain ⟨f,hl,he,hw,hm⟩ := adaptive_moment_exists d n h2 h3
  refine ⟨fun ks => weighted d ks f,?_,?_,moment_exact_degree d pw (n+1) f hl hm⟩
  · intro ks _
    exact fr_weighted d ks f f he
  · intro pre post hp
    have hf : (fun a => polyEval d (pre++a::post) (fun ks => weighted d ks f)) = (fun a => f (pre++a::post)) := by
      funext a; exact reconstruct d pw _ _
    rw [hf]
    exact hl pre post hp

#print axioms power_sum
#print axioms lag_eval
#print axioms lag_extract
#print axioms reconstruct
#print axioms extract_eval
#print axioms unique_reduced
#print axioms coeff_high_zero
#print axioms weighted_top
#print axioms fr_weighted
#print axioms moment_exact_degree
#print axioms adaptive_maximal_reduced_exists
end LPPAdaptive65
