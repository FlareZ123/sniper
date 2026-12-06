import Std
open Lean.Grind
namespace FixedSwitch94
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
attribute [local instance] Semiring.natCast
variable {K : Type} [Field K] [DecidableEq K]

-- Finite-field enumeration, same standard data as LPPAdaptive65.
structure Data (K : Type) [Field K] where
  elems : List K
  nodup : elems.Nodup
  complete : forall a : K, a ∈ elems
  cast_card : (Nat.cast elems.length : K) = 0

variable (d : Data K)
def sumF (f : K -> K) : K := (d.elems.map f).sum

theorem sum_map_add {A : Type} (xs : List A) (f g : A -> K) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp [Semiring.add_zero]
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_mul {A : Type} (xs : List A) (f : A -> K) (a : K) :
    (xs.map (fun x => a * f x)).sum = a * (xs.map f).sum := by
  induction xs with
  | nil => simp [Semiring.mul_zero]
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih, Semiring.left_distrib]

theorem sum_map_zero {A : Type} (xs : List A) : (xs.map (fun _ => (0:K))).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih, Semiring.add_zero]

theorem sum_map_neg {A : Type} (xs : List A) (f : A -> K) :
    (xs.map (fun x => -f x)).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp [AddCommGroup.neg_zero]
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sumF_add (f g : K -> K) : sumF d (fun x => f x + g x) = sumF d f + sumF d g :=
  sum_map_add d.elems f g

theorem sumF_mul (a : K) (f : K -> K) : sumF d (fun x => a * f x) = a * sumF d f :=
  sum_map_mul d.elems f a

theorem sumF_zero : sumF d (fun _ => 0) = 0 := sum_map_zero d.elems

theorem sumF_neg (f : K -> K) : sumF d (fun x => -f x) = -sumF d f := sum_map_neg d.elems f

theorem sumF_sub (f g : K -> K) : sumF d (fun x => f x - g x) = sumF d f - sumF d g := by
  simp only [Ring.sub_eq_add_neg, sumF_add, sumF_neg]

theorem sumF_swap (f : K -> K -> K) :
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

def PermFn (f : K -> K) : Prop := List.Perm (d.elems.map f) d.elems

theorem nodup_map_of_inj {A B : Type} (f : A -> B) (hf : Function.Injective f)
    (xs : List A) (h : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨y,hy,he ⟩:= List.mem_map.mp hm
    have heq : y = x := hf he
    exact h.1 (heq ▸ hy)

theorem perm_of_bij (f : K -> K) (hi : Function.Injective f) (hs : Function.Surjective f) :
    PermFn d f := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_of_inj f hi d.elems d.nodup) d.nodup).2
  intro a
  constructor
  · intro _; exact d.complete a
  · intro _; obtain ⟨b,hb ⟩:= hs a; exact List.mem_map.mpr ⟨b,d.complete b,hb⟩

theorem perm_of_involution (f : K -> K) (h : forall a, f (f a) = a) : PermFn d f := by
  apply perm_of_bij d f
  · intro a b hab
    calc
      a = f (f a) := (h a).symm
      _ = f (f b) := congrArg f hab
      _ = b := h b
  · intro a; exact ⟨f a,h a⟩

theorem perm_comp {f g : K -> K} (hf : PermFn d f) (hg : PermFn d g) : PermFn d (g ∘ f) := by
  unfold PermFn at *
  rw [← List.map_map]
  exact (hf.map g).trans hg

theorem sumF_permute (f g : K -> K) (hg : PermFn d g) : sumF d (f ∘ g) = sumF d f := by
  unfold sumF
  rw [← List.map_map]
  exact sum_perm (hg.map f)

theorem sum_map_delta (xs : List K) (hn : xs.Nodup) (a : K) (f : K -> K) :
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

theorem sumF_delta (a : K) (f : K -> K) : sumF d (fun x => if x=a then f x else 0) = f a := by
  unfold sumF
  rw [sum_map_delta d.elems d.nodup a f, if_pos (d.complete a)]

theorem sumF_const (a : K) : sumF d (fun _ => a) = 0 := by
  have aux (xs : List K) : (xs.map (fun _ => a)).sum = (Nat.cast xs.length : K)*a := by
    induction xs with
    | nil => simp [Semiring.natCast_zero,Semiring.zero_mul]
    | cons x xs ih =>
      simp only [List.map_cons,List.sum_cons,ih,List.length_cons,Semiring.natCast_succ]
      grind
  unfold sumF
  rw [aux,d.cast_card,Semiring.zero_mul]

def delta (a x : K) : K := if x=a then 1 else 0

theorem sum_delta (a : K) : sumF d (delta a) = 1 := sumF_delta d a (fun _ => 1)

theorem sum_delta_mul (a : K) (f : K -> K) : sumF d (fun x => delta a x * f x) = f a := by
  calc
    _ = sumF d (fun x => if x=a then f x else 0) := by
      apply congrArg (sumF d); funext x; unfold delta; split <;> simp [Semiring.one_mul,Semiring.zero_mul]
    _ = _ := sumF_delta d a f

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

theorem add_perm (a : K) : PermFn d (fun x => a + x) := by
  apply perm_of_bij d
  · intro x y h; grind
  · intro x; exact ⟨x-a,by grind⟩

theorem mul_perm (a : K) (ha : a ≠ 0) : PermFn d (fun x => a*x) := by
  apply perm_of_bij d
  · intro x y h; grind
  · intro x; exact ⟨a⁻¹*x,by change a*(a⁻¹*x)=x; rw [← Semiring.mul_assoc, Field.mul_inv_cancel ha, Semiring.one_mul]⟩

def M (w : K -> K) : K := sumF d (fun x => w x * x)

theorem sum_linear (h2 : (2:K) ≠ 0) : sumF d (fun x => x) = 0 := by
  have h := sumF_permute d id (fun x => -x) (perm_of_involution d _ (by intro x; grind))
  change sumF d (fun x => -x) = sumF d id at h
  change sumF d (fun x => -x) = sumF d (fun x => x) at h
  rw [sumF_neg] at h
  have hs : (2:K)*sumF d (fun x => x)=0 := by grind
  grind

theorem sum_square (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0) : sumF d (fun x => x*x) = 0 := by
  have h := sumF_permute d (fun x => x*x) (fun x => 2*x) (mul_perm d 2 h2)
  change sumF d (fun x => (2*x)*(2*x)) = sumF d (fun x => x*x) at h
  have he : (fun x : K => (2*x)*(2*x)) = (fun x => 4*(x*x)) := by funext x; grind
  rw [he,sumF_mul] at h
  have hs : (3:K)*sumF d (fun x => x*x)=0 := by grind
  grind

theorem swap_delta (a b x : K) (hab : a ≠ b) : swap a b x = x + (b-a)*delta a x - (b-a)*delta b x := by
  unfold swap delta
  by_cases ha : x=a
  · subst x; simp [hab]; grind
  · by_cases hb : x=b
    · subst x; simp [ha]; grind
    · simp [ha,hb]; grind

def D (w : K -> K) (s : K) : K := w s - w (s-1)
def T (w : K -> K) (s : K) : K := sumF d (fun u => w u * swap 0 1 (s-u))

theorem T_formula (w : K -> K) (hs : sumF d w = 0) (s : K) :
    T d w s = D w s - M d w := by
  unfold T D M
  have he (u : K) : w u * swap 0 1 (s-u) =
      s*w u - w u*u + (if u=s then w u else 0) - (if u=s-1 then w u else 0) := by
    rw [swap_delta 0 1 _ Field.zero_ne_one]
    unfold delta
    have h0 : (s-u=0) ↔ u=s := by constructor <;> intro h <;> grind
    have h1 : (s-u=1) ↔ u=s-1 := by constructor <;> intro h <;> grind
    simp only [h0,h1]
    split <;> split <;> grind
  simp only [he,sumF_sub,sumF_add,sumF_mul,hs,Semiring.mul_zero]
  rw [sumF_delta d s w,sumF_delta d (s-1) w]
  grind

-- All fields and all arities: literal tuple-weight transfer.
def Local (n : Nat) (f : List K -> K) : Prop :=
  forall pre post : List K, pre.length + post.length + 1 = n -> PermFn d (fun a => f (pre ++ a::post))
def seed (xs : List K) : K := match xs with | [] => 0 | x::_ => swap 0 2 x
def ext (f : List K -> K) (xs : List K) : K := match xs with | [] => 0 | y::ys => f ys + swap 0 1 y
def relabel (a : K -> K) (f : List K -> K) (xs : List K) : K := a (f xs)

theorem local_seed : Local d 1 (seed : List K -> K) := by
  intro pre post h
  have hp : pre.length=0 := by omega
  have hq : post.length=0 := by omega
  simp [List.length_eq_zero_iff.mp hp,List.length_eq_zero_iff.mp hq,seed,swap_perm d]

theorem local_relabel (n : Nat) (f : List K -> K) (a : K -> K)
    (hf : Local d n f) (ha : PermFn d a) : Local d n (relabel a f) := by
  intro pre post h
  exact perm_comp d (hf pre post h) ha

theorem local_ext (n : Nat) (f : List K -> K) (hf : Local d n f) : Local d (n+1) (ext f) := by
  intro pre post h
  cases pre with
  | nil => exact perm_comp d (swap_perm d 0 1) (add_perm d (f post))
  | cons y ys =>
    simp only [List.length_cons] at h
    have hp : ys.length + post.length + 1 = n := by omega
    have hadd : PermFn d (fun x => x+swap 0 1 y) := by
      have e : (fun x => x+swap 0 1 y) = (fun x => swap 0 1 y+x) := by funext x; exact Semiring.add_comm _ _
      rw [e]; exact add_perm d _
    exact perm_comp d (hf ys post hp) hadd

def tupleSum : Nat -> (List K -> K) -> K
  | 0, f => f []
  | n+1, f => sumF d (fun x => tupleSum n (fun xs => f (x::xs)))

theorem tupleSum_congr (n : Nat) (f g : List K -> K)
    (h : forall xs, xs.length=n -> f xs=g xs) : tupleSum d n f = tupleSum d n g := by
  induction n generalizing f g with
  | zero => exact h [] rfl
  | succ n ih =>
    simp only [tupleSum]
    apply congrArg (sumF d); funext x
    exact ih _ _ (by intro xs hx; exact h (x::xs) (by simp [hx]))

theorem tupleSum_mul (n : Nat) (a : K) (f : List K -> K) :
    tupleSum d n (fun xs => a*f xs) = a*tupleSum d n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [tupleSum,ih,sumF_mul]

theorem tupleSum_sumF (n : Nat) (f : K -> List K -> K) :
    tupleSum d n (fun xs => sumF d (fun a => f a xs)) = sumF d (fun a => tupleSum d n (f a)) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [tupleSum,ih]; exact sumF_swap d _

def W (n : Nat) (f : List K -> K) (s : K) : K := tupleSum d n (fun xs => if f xs=s then xs.prod else 0)

def moment (n : Nat) (f : List K -> K) : K := tupleSum d n (fun xs => xs.prod * f xs)

theorem partition (n : Nat) (f : List K -> K) (h : K -> K) :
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

theorem moment_partition (n : Nat) (f : List K -> K) : moment d n f = M d (W d n f) := (partition d n f id).symm

theorem W_seed (s : K) : W d 1 seed s = swap 0 2 s := by
  unfold W
  simp only [tupleSum,seed,List.prod_cons,List.prod_nil,Semiring.mul_one]
  have he (x : K) : (swap 0 2 x=s) ↔ x=swap 0 2 s := by
    constructor
    · intro h; rw [← h,swap_involution]
    · intro h; rw [h,swap_involution]
  simp only [he]
  exact sumF_delta d _ id

theorem W_relabel_swap (n : Nat) (f : List K -> K) (a b s : K) :
    W d n (relabel (swap a b) f) s = W d n f (swap a b s) := by
  unfold W relabel
  apply tupleSum_congr d n
  intro xs _
  have he : (swap a b (f xs)=s) ↔ f xs=swap a b s := by
    constructor
    · intro h; rw [← h,swap_involution]
    · intro h; rw [h,swap_involution]
  simp only [he]

theorem W_ext (n : Nat) (f : List K -> K) (s : K) : W d (n+1) (ext f) s = T d (W d n f) s := by
  change sumF d (fun y => tupleSum d n (fun xs => if f xs+swap 0 1 y=s then y*xs.prod else 0)) = _
  unfold T
  rw [← tupleSum_sumF,partition d n f (fun u => swap 0 1 (s-u))]
  apply tupleSum_congr d n
  intro xs _
  have he (y : K) : (f xs + swap 0 1 y = s) ↔ y=swap 0 1 (s-f xs) := by
    constructor
    · intro h
      have hy : swap 0 1 y=s-f xs := by grind
      rw [← hy,swap_involution]
    · intro h; rw [h,swap_involution]; grind
  simp only [he]
  rw [sumF_delta d _ (fun y => y * xs.prod),CommSemiring.mul_comm]


-- The output relabeling sequence is in the actual order of its swaps.
def imageSwaps : List (K × K) -> K -> K
  | [], x => x
  | (a,b)::rest, x => imageSwaps rest (swap a b x)

def moveW : List (K × K) -> (K -> K) -> K -> K
  | [], w => w
  | (a,b)::rest, w => moveW rest (fun x => w (swap a b x))

def moveF : List (K × K) -> (List K -> K) -> List K -> K
  | [], f => f
  | (a,b)::rest, f => moveF rest (relabel (swap a b) f)

theorem W_move (n : Nat) (f : List K -> K) (l : List (K × K)) :
    W d n (moveF l f) = moveW l (W d n f) := by
  induction l generalizing f with
  | nil => rfl
  | cons p l ih =>
    rcases p with ⟨a,b⟩
    simp only [moveF,moveW,ih]
    rw [show W d n (relabel (swap a b) f) = (fun x => W d n f (swap a b x)) from funext (W_relabel_swap d n f a b)]

theorem local_move (n : Nat) (f : List K -> K) (l : List (K × K)) (hf : Local d n f) :
    Local d n (moveF l f) := by
  induction l generalizing f with
  | nil => exact hf
  | cons p l ih =>
    rcases p with ⟨a,b⟩
    exact ih _ (local_relabel d n f _ hf (swap_perm d a b))

theorem delta_swap (a b c s : K) : delta a (swap b c s) = delta (swap b c a) s := by
  unfold delta
  have h : (swap b c s = a) ↔ s = swap b c a := by
    constructor
    · intro he; rw [← he,swap_involution]
    · intro he; rw [he,swap_involution]
  simp only [h]

theorem move_delta (l : List (K × K)) (a : K) : moveW l (delta a) = delta (imageSwaps l a) := by
  induction l generalizing a with
  | nil => rfl
  | cons p l ih =>
    rcases p with ⟨b,c⟩
    simp only [moveW,imageSwaps]
    rw [show (fun x => delta a (swap b c x)) = delta (swap b c a) from funext (delta_swap a b c),ih]

theorem move_add (l : List (K × K)) (w v : K -> K) :
    moveW l (fun s => w s + v s) = fun s => moveW l w s + moveW l v s := by
  induction l generalizing w v with
  | nil => rfl
  | cons p l ih => rcases p with ⟨a,b⟩; exact ih _ _

theorem move_sub (l : List (K × K)) (w v : K -> K) :
    moveW l (fun s => w s - v s) = fun s => moveW l w s - moveW l v s := by
  induction l generalizing w v with
  | nil => rfl
  | cons p l ih => rcases p with ⟨a,b⟩; exact ih _ _

theorem move_smul (l : List (K × K)) (c : K) (w : K -> K) :
    moveW l (fun s => c*w s) = fun s => c*moveW l w s := by
  induction l generalizing w with
  | nil => rfl
  | cons p l ih => rcases p with ⟨a,b⟩; exact ih _

theorem move_const (l : List (K × K)) (c : K) : moveW l (fun _ => c) = fun _ => c := by
  induction l with
  | nil => rfl
  | cons p l ih => rcases p with ⟨a,b⟩; exact ih

theorem delta_shift (a s : K) : delta a (s-1) = delta (a+1) s := by
  unfold delta
  have h : (s-1=a) ↔ s=a+1 := by constructor <;> intro h <;> grind
  simp only [h]

theorem M_add (w v : K -> K) : M d (fun s => w s+v s) = M d w + M d v := by
  unfold M
  rw [← sumF_add]
  apply congrArg (sumF d); funext x; grind

theorem M_sub (w v : K -> K) : M d (fun s => w s-v s) = M d w - M d v := by
  unfold M
  rw [← sumF_sub]
  apply congrArg (sumF d); funext x; grind

theorem M_smul (c : K) (w : K -> K) : M d (fun s => c*w s) = c*M d w := by
  unfold M
  rw [← sumF_mul]
  apply congrArg (sumF d); funext x; grind

theorem M_delta (a : K) : M d (delta a) = a := sum_delta_mul d a id

theorem M_const (c : K) (h2 : (2:K) ≠ 0) : M d (fun _ => c) = 0 := by
  unfold M
  rw [sumF_mul,sum_linear d h2,Semiring.mul_zero]

def beta7 : List (K × K) := [(1,3),(2,4)]
def gamma7 : List (K × K) := [(1,2),(1,3),(1,4),(1,5)]
def beta5 : List (K × K) := [(2,3)]
def gamma5 : List (K × K) := [(0,1),(2,4),(2,3)]

def V (s : K) : K := 2*(delta 0 s + delta 3 s - delta 1 s - delta 2 s)
def P7 (s : K) : K := 2*(delta 0 s + delta 1 s - delta 3 s - delta 4 s)
def P5 (s : K) : K := 2*(delta 0 s + delta 2 s - delta 1 s - delta 3 s)
def Q5 (s : K) : K := delta 0 s + delta 1 s + delta 2 s + delta 3 s + delta 4 s

-- All subsequent ring proofs reduce to these literal prime-subfield labels.
structure Char5 (K : Type) [Field K] : Prop where
  two : (2:K) ≠ 0
  three : (3:K) ≠ 0
  five : (5:K) = 0
structure CharGe7 (K : Type) [Field K] : Prop where
  two : (2:K) ≠ 0
  three : (3:K) ≠ 0
  five : (5:K) ≠ 0

-- Use these nonzero hypotheses explicitly to keep computations symbolic.
theorem sum_seed (h2 : (2:K) ≠ 0) : sumF d (W d 1 seed) = 0 := by
  rw [show W d 1 seed = swap 0 2 from funext (W_seed d)]
  have h := sumF_permute d id (swap 0 2) (swap_perm d 0 2)
  change sumF d (swap 0 2) = sumF d (fun x => x) at h
  rw [h,sum_linear d h2]

theorem moment_seed (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0) : M d (W d 1 seed) = -4 := by
  rw [show W d 1 seed = (fun s => s+2*delta 0 s-2*delta 2 s) from funext (by
    intro s; rw [W_seed,swap_delta 0 2 s (Ne.symm h2)]; grind)]
  rw [M_sub,M_add,M_smul,M_smul,M_delta,M_delta]
  unfold M
  rw [sum_square d h2 h3]
  grind

theorem D_seed (h2 : (2:K) ≠ 0) (s : K) : D (W d 1 seed) s = 1 + V s := by
  unfold D V
  rw [W_seed,W_seed,swap_delta 0 2 s (Ne.symm h2),swap_delta 0 2 (s-1) (Ne.symm h2),delta_shift,delta_shift]
  have h01 : (0:K)+1=1 := by grind
  have h23 : (2:K)+1=3 := by grind
  rw [h01,h23]; grind

theorem T_seed (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0) : T d (W d 1 seed) = fun s => 5 + V s := by
  funext s
  rw [T_formula d _ (sum_seed d h2),D_seed d h2,moment_seed d h2 h3]
  grind

theorem sum_P7 : sumF d (P7 : K -> K) = 0 := by
  change sumF d (fun x => P7 x) = 0
  simp only [P7,sumF_mul,sumF_add,sumF_sub,sum_delta]
  grind

theorem sum_P5 : sumF d (P5 : K -> K) = 0 := by
  change sumF d (fun x => P5 x) = 0
  simp only [P5,sumF_mul,sumF_add,sumF_sub,sum_delta]
  grind

theorem M_P7 : M d (P7 : K -> K) = -12 := by
  change M d (fun x => P7 x) = -12
  simp only [P7,M_smul,M_add,M_sub,M_delta]
  grind

theorem M_P5 : M d (P5 : K -> K) = -4 := by
  change M d (fun x => P5 x) = -4
  simp only [P5,M_smul,M_add,M_sub,M_delta]
  grind

theorem sum_Q5 (h : Char5 K) : sumF d (Q5 : K -> K) = 0 := by
  change sumF d (fun x => Q5 x) = 0
  simp only [Q5,sumF_add,sum_delta]
  have := h.five; grind

theorem M_Q5 (h : Char5 K) : M d (Q5 : K -> K) = 0 := by
  change M d (fun x => Q5 x) = 0
  simp only [Q5,M_add,M_delta]
  have := h.five; grind

theorem D_Q5 (h : Char5 K) (s : K) : D (Q5 : K -> K) s = 0 := by
  unfold D Q5
  simp only [delta_shift]
  have h01 : (0:K)+1=1 := by grind
  have h12 : (1:K)+1=2 := by grind
  have h23 : (2:K)+1=3 := by grind
  have h34 : (3:K)+1=4 := by grind
  have h40 : (4:K)+1=0 := by have := h.five; grind
  rw [h01,h12,h23,h34,h40]
  grind

-- A small reusable identity for any four-mark profile.
theorem D_four (a b c e s : K) :
    D (fun x => 2*(delta a x+delta b x-delta c x-delta e x)) s =
      2*(delta a s+delta b s-delta c s-delta e s-
        delta (a+1) s-delta (b+1) s+delta (c+1) s+delta (e+1) s) := by
  unfold D
  simp only [delta_shift]
  grind

theorem D_P7 (s : K) : D (P7 : K -> K) s = 2*(delta 0 s+delta 5 s-delta 2 s-delta 3 s) := by
  unfold P7
  rw [D_four]
  have h01 : (0:K)+1=1 := by grind
  have h12 : (1:K)+1=2 := by grind
  have h34 : (3:K)+1=4 := by grind
  have h45 : (4:K)+1=5 := by grind
  rw [h01,h12,h34,h45]; grind

theorem D_P5 (s : K) : D (P5 : K -> K) s = 2*delta 0 s+4*delta 2 s-4*delta 1 s-4*delta 3 s+2*delta 4 s := by
  unfold P5
  rw [D_four]
  have h01 : (0:K)+1=1 := by grind
  have h12 : (1:K)+1=2 := by grind
  have h23 : (2:K)+1=3 := by grind
  have h34 : (3:K)+1=4 := by grind
  rw [h01,h12,h23,h34]; grind

-- The exact prime-label permutations are checked in the kernel.
theorem beta7_images (h : CharGe7 K) :
    imageSwaps (beta7 : List (K × K)) 0=0 ∧ imageSwaps (beta7 : List (K × K)) 3=1 ∧
    imageSwaps (beta7 : List (K × K)) 1=3 ∧ imageSwaps (beta7 : List (K × K)) 2=4 := by
  have h2 := h.two; have h3 := h.three; have h5 := h.five
  have h01 : (0:K) ≠ 1 := by grind
  have h02 : (0:K) ≠ 2 := by grind
  have h03 : (0:K) ≠ 3 := by grind
  have h04 : (0:K) ≠ 4 := by
    intro hz; have he2 : (2:K)*2=0 := by grind
    exact (Field.of_mul_eq_zero he2).elim h2 h2
  have h05 : (0:K) ≠ 5 := by grind
  have h10 : (1:K) ≠ 0 := by grind
  have h12 : (1:K) ≠ 2 := by grind
  have h13 : (1:K) ≠ 3 := by grind
  have h14 : (1:K) ≠ 4 := by grind
  have h15 : (1:K) ≠ 5 := by grind
  have h20 : (2:K) ≠ 0 := by grind
  have h21 : (2:K) ≠ 1 := by grind
  have h23 : (2:K) ≠ 3 := by grind
  have h24 : (2:K) ≠ 4 := by grind
  have h25 : (2:K) ≠ 5 := by grind
  have h30 : (3:K) ≠ 0 := by grind
  have h31 : (3:K) ≠ 1 := by grind
  have h32 : (3:K) ≠ 2 := by grind
  have h34 : (3:K) ≠ 4 := by grind
  have h35 : (3:K) ≠ 5 := by grind
  have h40 : (4:K) ≠ 0 := by grind
  have h41 : (4:K) ≠ 1 := by grind
  have h42 : (4:K) ≠ 2 := by grind
  have h43 : (4:K) ≠ 3 := by grind
  have h45 : (4:K) ≠ 5 := by grind
  have h50 : (5:K) ≠ 0 := by grind
  have h51 : (5:K) ≠ 1 := by grind
  have h52 : (5:K) ≠ 2 := by grind
  have h53 : (5:K) ≠ 3 := by grind
  have h54 : (5:K) ≠ 4 := by grind
  simp [beta7,imageSwaps,swap,h01,h02,h03,h04,h05,h10,h12,h13,h14,h15,h20,h21,h23,h24,h25,h30,h31,h32,h34,h35,h40,h41,h42,h43,h45,h50,h51,h52,h53,h54]

theorem gamma7_images (h : CharGe7 K) :
    imageSwaps (gamma7 : List (K × K)) 0=0 ∧ imageSwaps (gamma7 : List (K × K)) 5=1 ∧
    imageSwaps (gamma7 : List (K × K)) 2=3 ∧ imageSwaps (gamma7 : List (K × K)) 3=4 := by
  have h2 := h.two; have h3 := h.three; have h5 := h.five
  have h01 : (0:K) ≠ 1 := by grind
  have h02 : (0:K) ≠ 2 := by grind
  have h03 : (0:K) ≠ 3 := by grind
  have h04 : (0:K) ≠ 4 := by
    intro hz; have he2 : (2:K)*2=0 := by grind
    exact (Field.of_mul_eq_zero he2).elim h2 h2
  have h05 : (0:K) ≠ 5 := by grind
  have h10 : (1:K) ≠ 0 := by grind
  have h12 : (1:K) ≠ 2 := by grind
  have h13 : (1:K) ≠ 3 := by grind
  have h14 : (1:K) ≠ 4 := by grind
  have h15 : (1:K) ≠ 5 := by grind
  have h20 : (2:K) ≠ 0 := by grind
  have h21 : (2:K) ≠ 1 := by grind
  have h23 : (2:K) ≠ 3 := by grind
  have h24 : (2:K) ≠ 4 := by grind
  have h25 : (2:K) ≠ 5 := by grind
  have h30 : (3:K) ≠ 0 := by grind
  have h31 : (3:K) ≠ 1 := by grind
  have h32 : (3:K) ≠ 2 := by grind
  have h34 : (3:K) ≠ 4 := by grind
  have h35 : (3:K) ≠ 5 := by grind
  have h40 : (4:K) ≠ 0 := by grind
  have h41 : (4:K) ≠ 1 := by grind
  have h42 : (4:K) ≠ 2 := by grind
  have h43 : (4:K) ≠ 3 := by grind
  have h45 : (4:K) ≠ 5 := by grind
  have h50 : (5:K) ≠ 0 := by grind
  have h51 : (5:K) ≠ 1 := by grind
  have h52 : (5:K) ≠ 2 := by grind
  have h53 : (5:K) ≠ 3 := by grind
  have h54 : (5:K) ≠ 4 := by grind
  simp [gamma7,imageSwaps,swap,h01,h02,h03,h04,h05,h10,h12,h13,h14,h15,h20,h21,h23,h24,h25,h30,h31,h32,h34,h35,h40,h41,h42,h43,h45,h50,h51,h52,h53,h54]

theorem beta5_images (h : Char5 K) :
    imageSwaps (beta5 : List (K × K)) 0=0 ∧ imageSwaps (beta5 : List (K × K)) 3=2 ∧
    imageSwaps (beta5 : List (K × K)) 1=1 ∧ imageSwaps (beta5 : List (K × K)) 2=3 := by
  have h2 := h.two; have h3 := h.three; have h5 := h.five
  have h01 : (0:K) ≠ 1 := by grind
  have h02 : (0:K) ≠ 2 := by grind
  have h03 : (0:K) ≠ 3 := by grind
  have h04 : (0:K) ≠ 4 := by
    intro hz; have he2 : (2:K)*2=0 := by grind
    exact (Field.of_mul_eq_zero he2).elim h2 h2
  have h10 : (1:K) ≠ 0 := by grind
  have h12 : (1:K) ≠ 2 := by grind
  have h13 : (1:K) ≠ 3 := by grind
  have h14 : (1:K) ≠ 4 := by grind
  have h20 : (2:K) ≠ 0 := by grind
  have h21 : (2:K) ≠ 1 := by grind
  have h23 : (2:K) ≠ 3 := by grind
  have h24 : (2:K) ≠ 4 := by grind
  have h30 : (3:K) ≠ 0 := by grind
  have h31 : (3:K) ≠ 1 := by grind
  have h32 : (3:K) ≠ 2 := by grind
  have h34 : (3:K) ≠ 4 := by grind
  have h40 : (4:K) ≠ 0 := by grind
  have h41 : (4:K) ≠ 1 := by grind
  have h42 : (4:K) ≠ 2 := by grind
  have h43 : (4:K) ≠ 3 := by grind
  simp [beta5,imageSwaps,swap,h01,h02,h03,h04,h10,h12,h13,h14,h20,h21,h23,h24,h30,h31,h32,h34,h40,h41,h42,h43]

theorem gamma5_images (h : Char5 K) :
    imageSwaps (gamma5 : List (K × K)) 0=1 ∧ imageSwaps (gamma5 : List (K × K)) 1=0 ∧
    imageSwaps (gamma5 : List (K × K)) 2=4 ∧ imageSwaps (gamma5 : List (K × K)) 3=2 ∧ imageSwaps (gamma5 : List (K × K)) 4=3 := by
  have h2 := h.two; have h3 := h.three; have h5 := h.five
  have h01 : (0:K) ≠ 1 := by grind
  have h02 : (0:K) ≠ 2 := by grind
  have h03 : (0:K) ≠ 3 := by grind
  have h04 : (0:K) ≠ 4 := by
    intro hz; have he2 : (2:K)*2=0 := by grind
    exact (Field.of_mul_eq_zero he2).elim h2 h2
  have h10 : (1:K) ≠ 0 := by grind
  have h12 : (1:K) ≠ 2 := by grind
  have h13 : (1:K) ≠ 3 := by grind
  have h14 : (1:K) ≠ 4 := by grind
  have h20 : (2:K) ≠ 0 := by grind
  have h21 : (2:K) ≠ 1 := by grind
  have h23 : (2:K) ≠ 3 := by grind
  have h24 : (2:K) ≠ 4 := by grind
  have h30 : (3:K) ≠ 0 := by grind
  have h31 : (3:K) ≠ 1 := by grind
  have h32 : (3:K) ≠ 2 := by grind
  have h34 : (3:K) ≠ 4 := by grind
  have h40 : (4:K) ≠ 0 := by grind
  have h41 : (4:K) ≠ 1 := by grind
  have h42 : (4:K) ≠ 2 := by grind
  have h43 : (4:K) ≠ 3 := by grind
  simp [gamma5,imageSwaps,swap,h01,h02,h03,h04,h10,h12,h13,h14,h20,h21,h23,h24,h30,h31,h32,h34,h40,h41,h42,h43]

theorem move_beta7 (h : CharGe7 K) : moveW (beta7 : List (K × K)) V = P7 := by
  obtain ⟨a,b,c,e⟩ := beta7_images h
  change moveW beta7 (fun s => V s) = (fun s => P7 s)
  simp only [V,P7,move_smul,move_add,move_sub,move_delta,a,b,c,e]

theorem move_beta5 (h : Char5 K) : moveW (beta5 : List (K × K)) V = P5 := by
  obtain ⟨a,b,c,e⟩ := beta5_images h
  change moveW beta5 (fun s => V s) = (fun s => P5 s)
  simp only [V,P5,move_smul,move_add,move_sub,move_delta,a,b,c,e]

theorem move_D_P7 (h : CharGe7 K) : moveW (gamma7 : List (K × K)) (D P7) = P7 := by
  obtain ⟨a,b,c,e⟩ := gamma7_images h
  rw [show D (P7 : K -> K) = (fun s => 2*(delta 0 s+delta 5 s-delta 2 s-delta 3 s)) from funext D_P7]
  simp only [P7,move_smul,move_add,move_sub,move_delta,a,b,c,e]
  rfl

theorem move_D_P5 (h : Char5 K) : moveW (gamma5 : List (K × K)) (D P5) = fun s => P5 s+4*Q5 s := by
  obtain ⟨a,b,c,e,f⟩ := gamma5_images h
  rw [show D (P5 : K -> K) = (fun s => 2*delta 0 s+4*delta 2 s-4*delta 1 s-4*delta 3 s+2*delta 4 s) from funext D_P5]
  simp only [P5,Q5,move_smul,move_add,move_sub,move_delta,a,b,c,e,f]
  funext s
  have := h.five; grind

-- Exact recurrence using a seed output relabeling, then one fixed relabeling.
def family (beta gamma : List (K × K)) : Nat -> List K -> K
  | 0 => seed
  | 1 => moveF beta (ext seed)
  | n+2 => moveF gamma (ext (family beta gamma (n+1)))

theorem local_family (beta gamma : List (K × K)) (n : Nat) : Local d (n+1) (family beta gamma n) := by
  induction n with
  | zero => exact local_seed d
  | succ n ih =>
    cases n with
    | zero => exact local_move d 2 _ beta (local_ext d 1 _ (local_seed d))
    | succ n => exact local_move d (n+3) _ gamma (local_ext d (n+2) _ ih)

theorem weight_first7 (h : CharGe7 K) : W d 2 (family beta7 gamma7 1) = (fun s => 5+P7 s) := by
  change W d 2 (moveF beta7 (ext seed)) = _
  rw [W_move,show W d 2 (ext seed) = T d (W d 1 seed) from funext (W_ext d 1 seed)]
  rw [T_seed d h.two h.three,move_add,move_const,move_beta7 h]

theorem weight_first5 (h : Char5 K) : W d 2 (family beta5 gamma5 1) = (fun s => 5+P5 s) := by
  change W d 2 (moveF beta5 (ext seed)) = _
  rw [W_move,show W d 2 (ext seed) = T d (W d 1 seed) from funext (W_ext d 1 seed)]
  rw [T_seed d h.two h.three,move_add,move_const,move_beta5 h]

theorem stable7 (h : CharGe7 K) (c : K) :
    moveW gamma7 (T d (fun s => c+P7 s)) = fun s => P7 s+12 := by
  have hs : sumF d (fun s => c+P7 s)=0 := by rw [sumF_add,sumF_const,sum_P7]; grind
  rw [show T d (fun s => c+P7 s) = (fun s => D P7 s+12) from funext (by
    intro s; rw [T_formula d _ hs,M_add,M_const d c h.two,M_P7]; unfold D; grind)]
  rw [move_add,move_D_P7 h,move_const]

theorem stable5 (h : Char5 K) (c e : K) :
    moveW gamma5 (T d (fun s => c+e*Q5 s+P5 s)) = fun s => P5 s+4*Q5 s+4 := by
  have hs : sumF d (fun s => c+e*Q5 s+P5 s)=0 := by
    rw [sumF_add,sumF_add,sumF_const,sumF_mul,sum_Q5 d h,sum_P5]; grind
  have hm : M d (fun s => c+e*Q5 s+P5 s) = -4 := by
    rw [M_add,M_add,M_const d c h.two,M_smul,M_Q5 d h,M_P5]; grind
  have hd (s : K) : D (fun s => c+e*Q5 s+P5 s) s = D P5 s := by
    have he := D_Q5 h s
    unfold D at *; grind
  rw [show T d (fun s => c+e*Q5 s+P5 s) = (fun s => D P5 s+4) from funext (by
    intro s; rw [T_formula d _ hs,hm,hd]; grind)]
  rw [move_add,move_D_P5 h,move_const]

theorem weight_family7 (h : CharGe7 K) (n : Nat) : ∃ c : K, W d (n+2) (family beta7 gamma7 (n+1)) = fun s => c+P7 s := by
  induction n with
  | zero => exact ⟨5,weight_first7 d h⟩
  | succ n ih =>
    obtain ⟨c,hc⟩ := ih
    refine ⟨12,?_⟩
    change W d (n+3) (moveF gamma7 (ext (family beta7 gamma7 (n+1)))) = _
    rw [W_move,show W d (n+3) (ext (family beta7 gamma7 (n+1))) = T d (W d (n+2) (family beta7 gamma7 (n+1))) from funext (W_ext d (n+2) _),hc,stable7 d h]
    funext s; grind

theorem weight_family5 (h : Char5 K) (n : Nat) : ∃ c e : K, W d (n+2) (family beta5 gamma5 (n+1)) = fun s => c+e*Q5 s+P5 s := by
  induction n with
  | zero =>
    refine ⟨5,0,?_⟩
    rw [weight_first5 d h]
    funext s; grind
  | succ n ih =>
    obtain ⟨c,e,hc⟩ := ih
    refine ⟨4,4,?_⟩
    change W d (n+3) (moveF gamma5 (ext (family beta5 gamma5 (n+1)))) = _
    rw [W_move,show W d (n+3) (ext (family beta5 gamma5 (n+1))) = T d (W d (n+2) (family beta5 gamma5 (n+1))) from funext (W_ext d (n+2) _),hc,stable5 d h]
    funext s; grind

theorem moment_family7 (h : CharGe7 K) (n : Nat) : moment d (n+1) (family beta7 gamma7 n) ≠ 0 := by
  rw [moment_partition]
  cases n with
  | zero =>
    change M d (W d 1 seed) ≠ 0
    rw [moment_seed d h.two h.three]
    have hh : (2:K)*(2:K) ≠ 0 := by
      intro hz
      exact (Field.of_mul_eq_zero hz).elim h.two h.two
    intro he; apply hh; grind
  | succ n =>
    obtain ⟨c,hc⟩ := weight_family7 d h n
    rw [hc,M_add,M_const d c h.two,M_P7]
    have hh : (2:K)*(2:K)*(3:K) ≠ 0 := by
      intro hz
      exact (Field.of_mul_eq_zero hz).elim (fun h0 => (Field.of_mul_eq_zero h0).elim h.two h.two) h.three
    intro he; apply hh; grind

theorem moment_family5 (h : Char5 K) (n : Nat) : moment d (n+1) (family beta5 gamma5 n) ≠ 0 := by
  rw [moment_partition]
  cases n with
  | zero =>
    change M d (W d 1 seed) ≠ 0
    rw [moment_seed d h.two h.three]
    have hh : (2:K)*(2:K) ≠ 0 := by
      intro hz
      exact (Field.of_mul_eq_zero hz).elim h.two h.two
    intro he; apply hh; grind
  | succ n =>
    obtain ⟨c,e,hc⟩ := weight_family5 d h n
    rw [hc,M_add,M_add,M_const d c h.two,M_smul,M_Q5 d h,M_P5]
    have hh : (2:K)*(2:K) ≠ 0 := by
      intro hz
      exact (Field.of_mul_eq_zero hz).elim h.two h.two
    intro he; apply hh; grind

theorem fixed_family7 (h : CharGe7 K) (n : Nat) :
    Local d (n+1) (family beta7 gamma7 n) ∧ moment d (n+1) (family beta7 gamma7 n) ≠ 0 :=
  ⟨local_family d beta7 gamma7 n,moment_family7 d h n⟩

theorem fixed_family5 (h : Char5 K) (n : Nat) :
    Local d (n+1) (family beta5 gamma5 n) ∧ moment d (n+1) (family beta5 gamma5 n) ≠ 0 :=
  ⟨local_family d beta5 gamma5 n,moment_family5 d h n⟩

#print axioms T_formula
#print axioms W_ext
#print axioms local_family
#print axioms weight_family7
#print axioms weight_family5
#print axioms fixed_family7
#print axioms fixed_family5
end FixedSwitch94
