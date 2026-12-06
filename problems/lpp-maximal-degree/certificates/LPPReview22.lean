import Std
namespace LPPReview22
set_option maxHeartbeats 0
set_option maxRecDepth 10000
abbrev F := Fin 7

def elems : List F := List.finRange 7
def sm (f : F → F) : F := (elems.map f).sum

theorem aa : ∀ a b c : F, a+b+c=a+(b+c) := by decide
theorem ac : ∀ a b : F, a+b=b+a := by decide
theorem ma : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
theorem am : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
theorem mix (a b c d : F) : (a+b)+(c+d)=(a+c)+(b+d) := by
  rw [aa a b, ← aa b c, ac b c, aa c b, ← aa a c]

theorem list_sum_add {A : Type} (xs : List A) (f g : A → F) :
    (xs.map (fun x => f x+g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; exact mix ..

theorem list_sum_mul {A : Type} (xs : List A) (f : A → F) (a : F) :
    (xs.map (fun x => a*f x)).sum = a*(xs.map f).sum := by
  induction xs with
  | nil => simp [Fin.mul_zero]
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih,ma]

theorem sm_add (f g : F → F) : sm (fun x => f x+g x)=sm f+sm g := list_sum_add elems f g
theorem sm_mul (a : F) (f : F → F) : sm (fun x => a*f x)=a*sm f := list_sum_mul elems f a
theorem sm_zero : sm (fun _ => 0)=0 := by decide

theorem sm_swap (f : F → F → F) : sm (fun a => sm (f a)) = sm (fun b => sm (fun a => f a b)) := by
  have aux (l : List F) : (l.map (fun a => sm (f a))).sum = sm (fun b => (l.map (fun a => f a b)).sum) := by
    induction l with
    | nil => simpa [sm] using sm_zero.symm
    | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih,sm_add]
  exact aux elems

theorem perm_sum {xs ys : List F} (h : xs.Perm ys) : xs.sum=ys.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp only [List.sum_cons]; rw [← aa,ac b a,aa]
  | trans _ _ ih ih' => exact ih.trans ih'

def pow (a : F) : Nat → F | 0 => 1 | k+1 => pow a k*a
def inv (a : F) : F := pow a 5
def tr (a : F) : F := a + ((List.range 6).map (fun i => pow a i)).sum
def step (a b : F) : F := tr (inv a + inv b)
def sol (a s : F) : F := inv (tr s - inv a)

theorem inverse_right : ∀ a s : F, step a (sol a s)=s := by decide
theorem inverse_left : ∀ a b : F, sol a (step a b)=b := by decide
theorem step_permutation : ∀ a : F, (elems.map (step a)).Perm elems := by decide

def lag (a k : F) : F := if k=0 then 1-pow a 6 else 0-pow a (6-k.val)
-- Both tensor extraction identities check actual coefficients of powers.
theorem lag_dual : ∀ k j : F, sm (fun a => lag a k*pow a j.val) = if k=j then 1 else 0 := by decide
theorem lag_value : ∀ a x : F, sm (fun k => lag a k*pow x k.val) = if a=x then 1 else 0 := by decide

def source : List F → F
  | [] => 0
  | a::as => as.foldl step a

def backward : List F → F → F
  | [], a => a
  | k::ks, a => sm (fun b => lag b k * backward ks (step a b))

def tensor : List F → (List F → F) → F
  | [], f => f []
  | k::ks, f => sm (fun b => lag b k*tensor ks (fun xs => f (b::xs)))

theorem suffix_semantics (ks : List F) (a : F) :
    tensor ks (fun xs => xs.foldl step a) = backward ks a := by
  induction ks generalizing a with
  | nil => rfl
  | cons k ks ih => simp only [tensor,backward,List.foldl_cons,ih]

theorem source_semantics (k : F) (ks : List F) :
    tensor (k::ks) source = sm (fun a => lag a k * backward ks a) := by
  simp only [tensor,source,suffix_semantics]

-- Forward, rather than the author's backward, weighted distribution.
def push (w : F → F) (k : F) (s : F) := sm (fun a => w a * lag (sol a s) k)

theorem change_variable (a k : F) (g : F → F) :
    sm (fun b => lag b k * g (step a b)) = sm (fun s => lag (sol a s) k * g s) := by
  let h : F → F := fun s => lag (sol a s) k * g s
  have he : (fun b => lag b k*g (step a b)) = (fun b => h (step a b)) := by
    funext b
    simp [h,inverse_left]
  rw [he]
  unfold sm
  have hp := (step_permutation a).map h
  rw [List.map_map] at hp
  exact perm_sum hp

theorem adjoint (w g : F → F) (k : F) :
    sm (fun a => w a * sm (fun b => lag b k*g (step a b))) = sm (fun s => push w k s * g s) := by
  simp only [change_variable, ← sm_mul]
  rw [sm_swap]
  apply congrArg sm
  funext s
  unfold push
  rw [Fin.mul_comm _ (g s), ← sm_mul]
  apply congrArg sm
  funext a
  rw [← Fin.mul_assoc, Fin.mul_comm (w a * lag (sol a s) k) (g s)]

theorem forward_semantics (ks : List F) (w : F → F) :
    sm (fun a => w a * backward ks a) = sm (fun s => ks.foldl push w s * s) := by
  induction ks generalizing w with
  | nil => rfl
  | cons k ks ih =>
    simp only [backward,List.foldl_cons]
    rw [adjoint w (backward ks) k]
    exact ih (push w k)

theorem source_forward (k : F) (ks : List F) :
    tensor (k::ks) source = sm (fun s => ks.foldl push (fun a => lag a k) s * s) := by
  rw [source_semantics,forward_semantics]

-- Row i is the forward distribution weighted by the first exponent and i
-- additional exponent-five inputs. Values generated independently below.
def topRow : Nat → F → F
  | 0 => fun a => lag a 5
  | n+1 => push (topRow n) 5

def nextRow : Nat → F → F
  | 0 => fun a => lag a 4
  | n+1 => push (nextRow n) 5

theorem top_fold (n : Nat) : (List.replicate n (5:F)).foldl push (fun a => lag a 5) = topRow n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ', List.foldl_append,ih]
    rfl

theorem next_fold (n : Nat) : (List.replicate n (5:F)).foldl push (fun a => lag a 4) = nextRow n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ', List.foldl_append,ih]
    rfl

-- Avoid exponentially re-evaluating the nested forward recurrence: freeze
-- small exact tables and kernel-check each transition separately.
def topTable : Nat → F → F
  | 0 => fun a => (#[0,6,5,4,3,2,1] : Array F)[a.val]!
  | 1 => fun a => (#[5,0,3,6,6,3,5] : Array F)[a.val]!
  | 2 => fun a => (#[6,2,0,0,3,1,2] : Array F)[a.val]!
  | 3 => fun a => (#[0,3,0,4,1,3,3] : Array F)[a.val]!
  | 4 => fun a => (#[2,3,5,4,1,1,5] : Array F)[a.val]!
  | 5 => fun a => (#[2,1,5,2,0,0,4] : Array F)[a.val]!
  | 6 => fun a => (#[4,6,1,5,2,5,5] : Array F)[a.val]!
  | 7 => fun a => (#[6,2,1,0,2,6,4] : Array F)[a.val]!
  | 8 => fun a => (#[2,3,6,2,1,3,4] : Array F)[a.val]!
  | 9 => fun a => (#[1,1,6,4,6,4,6] : Array F)[a.val]!
  | _ => fun _ => 0

theorem topTable_base : ∀ a : F, lag a 5 = topTable 0 a := by decide
theorem topTable_step : ∀ i : Fin 9, ∀ a : F, push (topTable i.val) 5 a = topTable (i.val+1) a := by decide
theorem topTable_semantics (n : Nat) (hn : n ≤ 9) : topRow n = topTable n := by
  induction n with
  | zero => funext a; exact topTable_base a
  | succ n ih =>
    simp only [topRow]
    rw [ih (by omega)]
    funext a
    exact topTable_step ⟨n, by omega⟩ a

def nextTable : Nat → F → F
  | 0 => fun a => (#[0,6,3,5,5,3,6] : Array F)[a.val]!
  | 1 => fun a => (#[4,0,4,3,4,3,3] : Array F)[a.val]!
  | 2 => fun a => (#[5,3,3,0,2,4,4] : Array F)[a.val]!
  | 3 => fun a => (#[5,5,1,5,0,3,2] : Array F)[a.val]!
  | 4 => fun a => (#[0,0,4,0,3,6,1] : Array F)[a.val]!
  | 5 => fun a => (#[1,0,3,6,0,0,4] : Array F)[a.val]!
  | 6 => fun a => (#[3,6,4,0,6,5,4] : Array F)[a.val]!
  | 7 => fun a => (#[6,3,4,0,0,6,2] : Array F)[a.val]!
  | 8 => fun a => (#[2,4,6,0,3,6,0] : Array F)[a.val]!
  | 9 => fun a => (#[6,2,4,5,0,4,0] : Array F)[a.val]!
  | _ => fun _ => 0

theorem nextTable_base : ∀ a : F, lag a 4 = nextTable 0 a := by decide
theorem nextTable_step : ∀ i : Fin 9, ∀ a : F, push (nextTable i.val) 5 a = nextTable (i.val+1) a := by decide
theorem nextTable_semantics (n : Nat) (hn : n ≤ 9) : nextRow n = nextTable n := by
  induction n with
  | zero => funext a; exact nextTable_base a
  | succ n ih =>
    simp only [nextRow]
    rw [ih (by omega)]
    funext a
    exact nextTable_step ⟨n, by omega⟩ a

theorem top_zero : tensor (List.replicate 10 (5:F)) source = 0 := by
  rw [List.replicate_succ,source_forward,top_fold,topTable_semantics 9 (by decide)]
  decide

theorem next_nonzero : tensor ((4:F)::List.replicate 9 (5:F)) source = 3 := by
  rw [source_forward,next_fold,nextTable_semantics 9 (by decide)]
  decide

-- Exact local permutation property, for any coordinate position.
def PermF (f : F → F) := (elems.map f).Perm elems
theorem leftPerm : ∀ b : F, PermF (fun a => step a b) := by unfold PermF; decide
theorem rightPerm : ∀ a : F, PermF (fun b => step a b) := step_permutation
theorem perm_comp {f g : F → F} (hf : PermF f) (hg : PermF g) : PermF (g ∘ f) := by
  unfold PermF at *
  rw [← List.map_map]
  exact (hf.map g).trans hg

theorem suffix_perm (xs : List F) : PermF (fun a => xs.foldl step a) := by
  induction xs with
  | nil => unfold PermF; decide
  | cons b xs ih => exact perm_comp (leftPerm b) ih

theorem local_perm (pre post : List F) : PermF (fun a => source (pre++a::post)) := by
  cases pre with
  | nil => exact suffix_perm post
  | cons x xs =>
    simp only [List.cons_append,source,List.foldl_append,List.foldl_cons]
    exact perm_comp (rightPerm (xs.foldl step x)) (suffix_perm post)

-- Tensor extraction and high-coefficient bound, independent of how the
-- candidate polynomial representative is supplied.
theorem tensor_mul (ks : List F) (a : F) (f : List F → F) :
    tensor ks (fun xs => a*f xs) = a*tensor ks f := by
  induction ks generalizing f with
  | nil => rfl
  | cons k ks ih =>
    simp only [tensor,ih,← sm_mul]
    apply congrArg sm
    funext x
    rw [← Fin.mul_assoc, Fin.mul_comm (lag x k) a, Fin.mul_assoc]

theorem tensor_sum (ks : List F) (f : F → List F → F) :
    tensor ks (fun xs => sm (fun a => f a xs)) = sm (fun a => tensor ks (f a)) := by
  induction ks generalizing f with
  | nil => rfl
  | cons k ks ih =>
    simp only [tensor,ih,← sm_mul]
    exact sm_swap _

theorem tensor_zero (ks : List F) : tensor ks (fun _ => 0)=0 := by
  induction ks with
  | nil => rfl
  | cons k ks ih => simp only [tensor,ih,Fin.mul_zero,sm_zero]

theorem high_zero (ks pre : List F) (h : (6:F) ∈ ks) :
    tensor ks (fun xs => source (pre++xs))=0 := by
  induction ks generalizing pre with
  | nil => simp at h
  | cons k ks ih =>
    simp only [List.mem_cons] at h
    rcases h with hk|ht
    · subst k
      have hl : ∀ x : F, lag x 6 = 6 := by decide
      simp only [tensor,hl,sm_mul]
      rw [← tensor_sum]
      have hz : (fun ys : List F => sm (fun a => source (pre++a::ys))) = (fun _ => (0:F)) := by
        funext ys
        unfold sm
        rw [perm_sum (local_perm pre ys)]
        decide
      rw [hz,tensor_zero,Fin.mul_zero]
    · simp only [tensor]
      have hz (x : F) : tensor ks (fun ys => source (pre++x::ys))=0 := by
        simpa [List.append_assoc] using ih (pre++[x]) ht
      simp only [hz,Fin.mul_zero,sm_zero]

def polyEval : List F → (List F → F) → F
  | [], c => c []
  | x::xs, c => sm (fun k => pow x k.val*polyEval xs (fun ks => c (k::ks)))

theorem eval_mul (xs : List F) (a : F) (c : List F → F) :
    polyEval xs (fun ks => a*c ks) = a*polyEval xs c := by
  induction xs generalizing c with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval,ih,← sm_mul]
    apply congrArg sm
    funext k
    rw [← Fin.mul_assoc,Fin.mul_comm (pow x k.val) a,Fin.mul_assoc]

theorem eval_sum (xs : List F) (c : F → List F → F) :
    polyEval xs (fun ks => sm (fun a => c a ks)) = sm (fun a => polyEval xs (c a)) := by
  induction xs generalizing c with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval,ih,← sm_mul]
    exact sm_swap _

theorem sm_delta (x : F) (g : F → F) : sm (fun a => (if x=a then 1 else 0)*g a)=g x := by
  have hx := (by decide : ∀ y : F, y=0 ∨ y=1 ∨ y=2 ∨ y=3 ∨ y=4 ∨ y=5 ∨ y=6) x
  have he : elems = [0,1,2,3,4,5,6] := by decide
  rw [sm,he]
  rcases hx with h|h|h|h|h|h|h <;> subst x <;> simp [Fin.zero_mul,Fin.one_mul,Fin.add_zero,Fin.zero_add]

theorem eval_front (x : F) (xs : List F) (c : List F → F) :
    polyEval (x::xs) c = polyEval xs (fun ks => sm (fun k => pow x k.val*c (k::ks))) := by
  simp only [polyEval,eval_sum,eval_mul]

theorem extract (ks : List F) (c : List F → F) : tensor ks (fun xs => polyEval xs c)=c ks := by
  induction ks generalizing c with
  | nil => rfl
  | cons k ks ih =>
    simp only [tensor,eval_front,ih,← sm_mul]
    rw [sm_swap]
    have he (j : F) : sm (fun a => lag a k*(pow a j.val*c (j::ks))) = (if k=j then 1 else 0)*c (j::ks) := by
      calc
        _ = sm (fun a => c (j::ks)*(lag a k*pow a j.val)) := by
          apply congrArg sm; funext a
          rw [← Fin.mul_assoc,Fin.mul_comm (lag a k*pow a j.val) (c (j::ks))]
        _ = _ := by rw [sm_mul,lag_dual,Fin.mul_comm]
    simp only [he]
    exact sm_delta k _

theorem tensor_congr (ks : List F) (f g : List F → F)
    (h : ∀ xs, xs.length = ks.length → f xs = g xs) : tensor ks f=tensor ks g := by
  induction ks generalizing f g with
  | nil => exact h [] rfl
  | cons k ks ih =>
    simp only [tensor]
    apply congrArg sm
    funext a
    rw [ih (fun xs => f (a::xs)) (fun xs => g (a::xs)) (by intro xs hx; exact h (a::xs) (by simp [hx]))]

def deg (ks : List F) := (ks.map Fin.val).sum

theorem deg_bound (ks : List F) (h : (6:F) ∉ ks) :
    deg ks ≤ 5*ks.length ∧ (deg ks = 5*ks.length → ks = List.replicate ks.length (5:F)) := by
  induction ks with
  | nil => simp [deg]
  | cons k ks ih =>
    simp only [List.mem_cons,not_or] at h
    have hb := ih h.2
    have hk : k.val ≤ 5 := (by decide : ∀ k:F, k ≠ 6 → k.val ≤ 5) k (Ne.symm h.1)
    simp only [deg,List.map_cons,List.sum_cons,List.length_cons] at *
    constructor
    · omega
    · intro he
      have ke : k.val=5 := by omega
      have k5 : k=(5:F) := Fin.ext ke
      have hks : (ks.map Fin.val).sum=5*ks.length := by omega
      rw [k5,List.replicate_succ,← hb.2 hks]

theorem all_high_zero (ks : List F) (hn : ks.length=10) (hd : 50 ≤ deg ks) : tensor ks source=0 := by
  by_cases hk : (6:F) ∈ ks
  · simpa using high_zero ks [] hk
  · have hb := deg_bound ks hk
    have he : deg ks=5*ks.length := by omega
    rw [hb.2 he,hn,top_zero]

def ExactDegree (c : List F → F) (n d : Nat) : Prop :=
  (∀ ks, ks.length=n → d<deg ks → c ks=0) ∧
  ∃ ks, ks.length=n ∧ deg ks=d ∧ c ks≠0

theorem exact_degree_of_rep (c : List F → F)
    (h : ∀ xs, xs.length=10 → polyEval xs c=source xs) : ExactDegree c 10 49 := by
  have hc (ks : List F) (hn : ks.length=10) : c ks=tensor ks source := by
    rw [← extract ks c]
    exact tensor_congr ks _ _ (by intro xs hx; exact h xs (hx.trans hn))
  constructor
  · intro ks hn hd
    rw [hc ks hn]
    exact all_high_zero ks hn (by omega)
  · refine ⟨(4:F)::List.replicate 9 (5:F), by decide, by decide, ?_⟩
    rw [hc _ (by decide),next_nonzero]
    decide

-- Explicit existence: the tensor coefficient functional interpolates every
-- length-n value function; the proof uses the other univariate duality.
theorem tensor_front (k : F) (ks : List F) (f : List F → F) :
    tensor (k::ks) f = tensor ks (fun ys => sm (fun a => lag a k*f (a::ys))) := by
  simp only [tensor,tensor_sum,tensor_mul]

theorem reconstruct (xs : List F) (f : List F → F) : polyEval xs (fun ks => tensor ks f)=f xs := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval,tensor_front,ih,← sm_mul]
    rw [sm_swap]
    have he (a : F) : sm (fun k => pow x k.val*(lag a k*f (a::xs))) = (if x=a then 1 else 0)*f (a::xs) := by
      calc
        _ = sm (fun k => f (a::xs)*(lag a k*pow x k.val)) := by
          apply congrArg sm; funext k
          rw [← Fin.mul_assoc,Fin.mul_comm (pow x k.val) (lag a k),Fin.mul_comm (lag a k*pow x k.val) (f (a::xs))]
        _ = _ := by
          rw [sm_mul,lag_value,Fin.mul_comm]
          by_cases h : a = x
          · subst a
            simp
          · have h2 : x ≠ a := Ne.symm h
            simp [h,h2]
    simp only [he]
    exact sm_delta x _

theorem literal_counterexample :
    (∀ pre post, PermF (fun a => source (pre++a::post))) ∧
    (∀ xs, xs.length=10 → polyEval xs (fun ks => tensor ks source)=source xs) ∧
    ExactDegree (fun ks => tensor ks source) 10 49 :=
  ⟨local_perm,fun xs _ => reconstruct xs source,exact_degree_of_rep _ (fun xs _ => reconstruct xs source)⟩

#print axioms source_forward
#print axioms top_zero
#print axioms next_nonzero
#print axioms local_perm
#print axioms extract
#print axioms reconstruct
#print axioms exact_degree_of_rep
#print axioms literal_counterexample
end LPPReview22
