import Std
namespace LPP65
abbrev F := Fin 7
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem add_assocF : ∀ a b c : F, a+b+c=a+(b+c) := by decide
theorem add_commF : ∀ a b : F, a+b=b+a := by decide
theorem mul_addF : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
theorem add_mulF : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
theorem add_mixF (a b c d : F) : (a+b)+(c+d)=(a+c)+(b+d) := by
  rw [add_assocF a b, ← add_assocF b c, add_commF b c, add_assocF c b, ← add_assocF a c]

def elems := List.finRange 7
def sumF (f : F → F) : F := (elems.map f).sum

theorem sum_map_add {A : Type} (xs : List A) (f g : A → F) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; exact add_mixF ..

theorem sum_map_mul {A : Type} (xs : List A) (f : A → F) (a : F) :
    (xs.map (fun x => a * f x)).sum = a * (xs.map f).sum := by
  induction xs with
  | nil => simp [Fin.mul_zero]
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih, mul_addF]

theorem sum_map_zero {A : Type} (xs : List A) : (xs.map (fun _ => (0:F))).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem sum_map_congr {A : Type} (xs : List A) (f g : A → F) (h : ∀ x, f x = g x) :
    (xs.map f).sum = (xs.map g).sum := by
  have : f = g := funext h
  rw [this]

theorem sumF_add (f g : F → F) : sumF (fun x => f x + g x) = sumF f + sumF g :=
  sum_map_add elems f g

theorem sumF_mul (a : F) (f : F → F) : sumF (fun x => a * f x) = a * sumF f :=
  sum_map_mul elems f a

theorem sumF_zero : sumF (fun _ => 0) = 0 := by decide

theorem sumF_swap (f : F → F → F) :
    sumF (fun a => sumF (fun b => f a b)) = sumF (fun b => sumF (fun a => f a b)) := by
  have aux (xs : List F) :
      (xs.map (fun a => sumF (fun b => f a b))).sum =
      sumF (fun b => (xs.map (fun a => f a b)).sum) := by
    induction xs with
    | nil => simpa [sumF] using sumF_zero.symm
    | cons x xs ih =>
      simp only [List.map_cons,List.sum_cons,ih]
      rw [sumF_add]
  exact aux elems

def powF (a:F) : Nat → F
  | 0 => 1
  | k+1 => powF a k * a

def invF (a:F) : F := powF a 5

def tLit (a:F) : F := a + ((List.range 6).map (fun k => powF a k)).sum

def step (a b : F) : F := tLit (invF a + invF b)

def lag (a k : F) : F := if k = 0 then 1 - powF a 6 else 0 - powF a (6-k.val)

theorem lag_eval : ∀ a x : F, sumF (fun k => lag a k * powF x k.val) = if x=a then 1 else 0 := by decide

theorem lag_extract : ∀ k j : F, sumF (fun a => lag a k * powF a j.val) = if k=j then 1 else 0 := by decide

theorem lag_high : ∀ a : F, lag a 6 = 6 := by decide

theorem lag_top : ∀ a : F, lag a 5 = 0-a := by decide

theorem t_swap : ∀ a:F, tLit a = if a=0 then 1 else if a=1 then 0 else a := by decide

def PermFn (f : F → F) := List.Perm (elems.map f) elems

theorem step_left : ∀ b:F, PermFn (fun a => step a b) := by unfold PermFn; decide

theorem step_right : ∀ a:F, PermFn (fun b => step a b) := by unfold PermFn; decide

theorem perm_id : PermFn id := by unfold PermFn; decide

theorem perm_comp {f g : F → F} (hf : PermFn f) (hg : PermFn g) : PermFn (g ∘ f) := by
  unfold PermFn at *
  rw [← List.map_map]
  exact (hf.map g).trans hg

theorem sum_perm {xs ys : List F} (p : xs.Perm ys) : xs.sum = ys.sum := by
  induction p with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp only [List.sum_cons]; rw [← add_assocF,add_commF b a,add_assocF]
  | trans _ _ ih ih' => exact ih.trans ih'

theorem sum_permFn {f : F → F} (h : PermFn f) : sumF f = 0 := by
  unfold sumF
  rw [sum_perm h]
  decide

def runFrom (s:F) (xs:List F) : F := xs.foldl step s

def sourceF : List F → F
  | [] => 0
  | x::xs => runFrom x xs

theorem run_perm (xs : List F) : PermFn (fun a => runFrom a xs) := by
  induction xs with
  | nil => exact perm_id
  | cons b xs ih => exact perm_comp (step_left b) ih

theorem coordinate_perm (pre post : List F) : PermFn (fun a => sourceF (pre ++ a::post)) := by
  cases pre with
  | nil => exact run_perm post
  | cons x xs =>
    simp only [List.cons_append, sourceF, runFrom, List.foldl_append, List.foldl_cons]
    exact perm_comp (step_right (xs.foldl step x)) (run_perm post)

theorem coordinate_sum (pre post : List F) : sumF (fun a => sourceF (pre ++ a::post)) = 0 :=
  sum_permFn (coordinate_perm pre post)

-- Tensor coefficient functional: k is an exponent, each in {0,...,6}.
def weighted : List F → (List F → F) → F
  | [], f => f []
  | k::ks, f => sumF (fun x => lag x k * weighted ks (fun ys => f (x::ys)))

theorem weighted_zero (ks : List F) : weighted ks (fun _ => 0) = 0 := by
  induction ks with
  | nil => rfl
  | cons k ks ih =>
    simp only [weighted, ih, Fin.mul_zero]
    exact sumF_zero

theorem weighted_mul (ks : List F) (a : F) (f : List F → F) :
    weighted ks (fun xs => a * f xs) = a * weighted ks f := by
  induction ks generalizing f with
  | nil => rfl
  | cons k ks ih =>
    simp only [weighted, ih, ← sumF_mul]
    apply congrArg sumF
    funext x
    rw [← Fin.mul_assoc, Fin.mul_comm (lag x k) a, Fin.mul_assoc]

theorem weighted_sumF (ks : List F) (f : F → List F → F) :
    weighted ks (fun xs => sumF (fun a => f a xs)) = sumF (fun a => weighted ks (f a)) := by
  induction ks generalizing f with
  | nil => rfl
  | cons k ks ih =>
    simp only [weighted, ih, ← sumF_mul]
    exact sumF_swap _

theorem coeff_high_zero (ks : List F) (pre : List F) (h : (6:F) ∈ ks) :
    weighted ks (fun xs => sourceF (pre ++ xs)) = 0 := by
  induction ks generalizing pre with
  | nil => simp at h
  | cons k ks ih =>
    simp only [List.mem_cons] at h
    rcases h with hk | hks
    · subst k
      simp only [weighted, lag_high, sumF_mul]
      rw [← weighted_sumF]
      have hz : (fun ys : List F => sumF (fun a => sourceF (pre ++ a::ys))) = (fun _ => (0:F)) := by
        funext ys
        exact coordinate_sum pre ys
      rw [hz, weighted_zero, Fin.mul_zero]
    · simp only [weighted]
      have hz (x : F) : weighted ks (fun ys => sourceF (pre ++ x::ys)) = 0 := by
        simpa [List.append_assoc] using ih (pre ++ [x]) hks
      simp only [hz, Fin.mul_zero, sumF_zero]

-- A second tensor transform for polynomial evaluation.
def polyEval : List F → (List F → F) → F
  | [], c => c []
  | x::xs, c => sumF (fun k => powF x k.val * polyEval xs (fun ks => c (k::ks)))

theorem polyEval_mul (xs : List F) (a : F) (c : List F → F) :
    polyEval xs (fun ks => a * c ks) = a * polyEval xs c := by
  induction xs generalizing c with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval, ih, ← sumF_mul]
    apply congrArg sumF
    funext k
    rw [← Fin.mul_assoc, Fin.mul_comm (powF x k.val) a, Fin.mul_assoc]

theorem polyEval_sumF (xs : List F) (c : F → List F → F) :
    polyEval xs (fun ks => sumF (fun a => c a ks)) = sumF (fun a => polyEval xs (c a)) := by
  induction xs generalizing c with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval, ih, ← sumF_mul]
    exact sumF_swap _

theorem sumF_delta (x : F) (g : F → F) : sumF (fun a => (if x=a then 1 else 0)*g a) = g x := by
  have hx := (by decide : ∀ y : F, y=0 ∨ y=1 ∨ y=2 ∨ y=3 ∨ y=4 ∨ y=5 ∨ y=6) x
  have he : elems = [0,1,2,3,4,5,6] := by decide
  rw [sumF, he]
  rcases hx with h|h|h|h|h|h|h <;> subst x <;> simp [Fin.zero_mul, Fin.one_mul, Fin.add_zero, Fin.zero_add]

theorem lag_eval_rev (a x:F) : sumF (fun k => powF x k.val * lag a k) = if x=a then 1 else 0 := by
  simp only [Fin.mul_comm (powF x _) (lag a _), lag_eval]

theorem weighted_cons_swap (k : F) (ks : List F) (f : List F → F) :
    weighted (k::ks) f = weighted ks (fun ys => sumF (fun a => lag a k * f (a::ys))) := by
  simp only [weighted, weighted_sumF, weighted_mul]

theorem polyEval_cons_swap (x : F) (xs : List F) (c : List F → F) :
    polyEval (x::xs) c = polyEval xs (fun ks => sumF (fun j => powF x j.val * c (j::ks))) := by
  simp only [polyEval, polyEval_sumF, polyEval_mul]

-- Exact multivariate reconstruction and uniqueness, no appeal to an
-- unformalized bound or identification of polynomial with value table.
theorem reconstruct (xs : List F) (f : List F → F) :
    polyEval xs (fun ks => weighted ks f) = f xs := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih =>
    simp only [polyEval, weighted_cons_swap, ih]
    simp only [← sumF_mul]
    rw [sumF_swap]
    have he (a : F) : sumF (fun k => powF x k.val * (lag a k * f (a::xs))) = (if x=a then 1 else 0)* f (a::xs) := by
      calc
        _ = sumF (fun k => f (a::xs) * (powF x k.val * lag a k)) := by
          apply congrArg sumF; funext k
          rw [← Fin.mul_assoc, Fin.mul_comm (powF x k.val * lag a k) (f (a::xs))]
        _ = _ := by rw [sumF_mul, lag_eval_rev, Fin.mul_comm]
    simp only [he]
    exact sumF_delta x _

theorem extract_eval (ks : List F) (c : List F → F) :
    weighted ks (fun xs => polyEval xs c) = c ks := by
  induction ks generalizing c with
  | nil => rfl
  | cons k ks ih =>
    simp only [weighted, polyEval_cons_swap, ih]
    simp only [← sumF_mul]
    rw [sumF_swap]
    have he (j : F) : sumF (fun a => lag a k * (powF a j.val * c (j::ks))) = (if k=j then 1 else 0)* c (j::ks) := by
      calc
        _ = sumF (fun a => c (j::ks) * (lag a k * powF a j.val)) := by
          apply congrArg sumF; funext a
          rw [← Fin.mul_assoc, Fin.mul_comm (lag a k * powF a j.val) (c (j::ks))]
        _ = _ := by rw [sumF_mul, lag_extract, Fin.mul_comm]
    simp only [he]
    exact sumF_delta k _

-- Backward transfer; table contains only 7 states, not 7^10 tuples.
def back (k : F) (g : F → F) (a : F) : F := sumF (fun x => lag x k * g (step a x))
def backList : List F → F → F
  | [] => id
  | k::ks => back k (backList ks)

theorem backList_spec (ks : List F) (a : F) :
    weighted ks (fun xs => runFrom a xs) = backList ks a := by
  induction ks generalizing a with
  | nil => rfl
  | cons k ks ih =>
    simp only [weighted, runFrom, List.foldl_cons, backList, back]
    apply congrArg sumF
    funext x
    exact congrArg (fun z => lag x k * z) (ih (step a x))

theorem source_coeff (k : F) (ks : List F) :
    weighted (k::ks) sourceF = sumF (fun a => lag a k * backList ks a) := by
  simp only [weighted, sourceF, backList_spec]

def table : Nat → F → F
  | 0 => id
  | 1 => fun a => (#[2,2,5,2,4,2,4] : Array F)[a.val]!
  | 2 => fun a => (#[0,2,4,1,2,5,0] : Array F)[a.val]!
  | 3 => fun a => (#[2,2,2,4,2,6,3] : Array F)[a.val]!
  | 4 => fun a => (#[0,2,1,0,4,0,0] : Array F)[a.val]!
  | 5 => fun a => (#[2,2,1,1,6,0,2] : Array F)[a.val]!
  | 6 => fun a => (#[0,3,4,2,2,3,0] : Array F)[a.val]!
  | 7 => fun a => (#[3,3,0,4,1,5,5] : Array F)[a.val]!
  | 8 => fun a => (#[0,6,0,6,0,2,0] : Array F)[a.val]!
  | 9 => fun a => (#[6,6,2,0,1,1,5] : Array F)[a.val]!
  | _ => fun _ => 0

theorem table_step : ∀ i:Fin 9, ∀ a:F, back 5 (table i.val) a = table (i.val+1) a := by decide

theorem table_spec (n : Nat) (hn : n ≤ 9) : backList (List.replicate n (5:F)) = table n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ, backList, ih (by omega)]
    funext a
    exact table_step ⟨n, by omega⟩ a

theorem source_top_zero : weighted (List.replicate 10 (5:F)) sourceF = 0 := by
  rw [List.replicate_succ, source_coeff, table_spec 9 (by decide)]
  decide

theorem source_degree49_nonzero : weighted ((4:F)::List.replicate 9 (5:F)) sourceF = 3 := by
  rw [source_coeff, table_spec 9 (by decide)]
  decide

def totalExponent (ks : List F) : Nat := (ks.map Fin.val).sum

theorem degree_bound_and_eq (ks : List F) (h : (6:F) ∉ ks) :
    totalExponent ks ≤ 5 * ks.length ∧
    (totalExponent ks = 5 * ks.length → ks = List.replicate ks.length (5:F)) := by
  induction ks with
  | nil => simp [totalExponent]
  | cons k ks ih =>
    simp only [List.mem_cons, not_or] at h
    have hb := ih h.2
    have hk : k.val ≤ 5 := (by decide : ∀ k:F, k ≠ 6 → k.val ≤ 5) k (Ne.symm h.1)
    simp only [totalExponent, List.map_cons, List.sum_cons, List.length_cons] at *
    constructor
    · omega
    · intro he
      have ke : k.val = 5 := by omega
      have k5 : k = (5:F) := Fin.ext ke
      have hks : (ks.map Fin.val).sum = 5 * ks.length := by omega
      rw [k5, List.replicate_succ, ← hb.2 hks]

theorem source_all_high_zero (ks : List F) (h : ks.length = 10) (hd : 50 ≤ totalExponent ks) :
    weighted ks sourceF = 0 := by
  by_cases hk : (6:F) ∈ ks
  · simpa using coeff_high_zero ks [] hk
  · have hb := degree_bound_and_eq ks hk
    have he : totalExponent ks = 5 * ks.length := by omega
    rw [hb.2 he, h, source_top_zero]

-- Exact degree of the unique reduced representative of the literal
-- source recurrence on F_7^10. Coefficient function is indexed by the
-- exponent vector (all exponents in {0,...,6}).
def ExactDegree (n d : Nat) (c : List F → F) : Prop :=
  (∀ ks, ks.length = n → d < totalExponent ks → c ks = 0) ∧
  (∃ ks, ks.length = n ∧ totalExponent ks = d ∧ c ks ≠ 0)

theorem literal_source_exact_degree49 : ExactDegree 10 49 (fun ks => weighted ks sourceF) := by
  constructor
  · intro ks h hdeg
    exact source_all_high_zero ks h (by omega)
  · refine ⟨(4:F)::List.replicate 9 (5:F), ?_, ?_, ?_⟩
    · decide
    · decide
    · change weighted ((4:F)::List.replicate 9 (5:F)) sourceF ≠ 0
      rw [source_degree49_nonzero]; decide

-- The degree assertion is independent of which reduced representative
-- is supplied: tensor extraction establishes uniqueness at every arity.
theorem every_reduced_rep_exact_degree49 (c : List F → F)
    (hc : ∀ xs, xs.length = 10 → polyEval xs c = sourceF xs) : ExactDegree 10 49 c := by
  have weighted_congr (ks : List F) (f g : List F → F)
      (h : ∀ xs, xs.length = ks.length → f xs = g xs) : weighted ks f = weighted ks g := by
    induction ks generalizing f g with
    | nil => exact h [] rfl
    | cons k ks ih =>
      simp only [weighted]
      apply congrArg sumF; funext a
      rw [ih (fun xs => f (a::xs)) (fun xs => g (a::xs)) (by intro xs hx; exact h (a::xs) (by simp [hx]))]
  have he (ks : List F) (hk : ks.length = 10) : c ks = weighted ks sourceF := by
    rw [← extract_eval ks c]
    exact weighted_congr ks _ _ (by intro xs hx; exact hc xs (hx.trans hk))
  constructor
  · intro ks h hd
    rw [he ks h]
    exact literal_source_exact_degree49.1 ks h hd
  · obtain ⟨ks, h, hd, hn⟩ := literal_source_exact_degree49.2
    exact ⟨ks,h,hd,by rw [he ks h]; exact hn⟩

theorem literal_source_counterexample :
    (∀ pre post, PermFn (fun a => sourceF (pre ++ a::post))) ∧
    (∀ xs, xs.length = 10 → polyEval xs (fun ks => weighted ks sourceF) = sourceF xs) ∧
    ExactDegree 10 49 (fun ks => weighted ks sourceF) := by
  exact ⟨coordinate_perm, fun xs _ => reconstruct xs sourceF, literal_source_exact_degree49⟩

#print axioms coordinate_perm
#print axioms reconstruct
#print axioms extract_eval
#print axioms source_all_high_zero
#print axioms source_degree49_nonzero
#print axioms every_reduced_rep_exact_degree49
#print axioms literal_source_counterexample
end LPP65
