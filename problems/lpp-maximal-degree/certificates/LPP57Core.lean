import Std
open Lean.Grind
namespace LPP57
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

variable {K : Type} [Field K]

-- Enumeration-independent linearity of finite sums.
def sm {A : Type} (xs : List A) (f : A → K) : K := (xs.map f).sum

theorem sm_nil {A : Type} (f : A → K) : sm [] f = 0 := rfl

theorem sm_cons {A : Type} (a : A) (xs : List A) (f : A → K) :
    sm (a::xs) f = f a + sm xs f := rfl

theorem sm_zero {A : Type} (xs : List A) : sm xs (fun _ => (0:K)) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rw [sm_cons, ih]; grind

theorem sm_add {A : Type} (xs : List A) (f g : A → K) :
    sm xs (fun x => f x + g x) = sm xs f + sm xs g := by
  induction xs with
  | nil => simp only [sm_nil]; grind
  | cons a xs ih => simp only [sm_cons, ih]; grind

theorem sm_mul {A : Type} (xs : List A) (c : K) (f : A → K) :
    sm xs (fun x => c * f x) = c * sm xs f := by
  induction xs with
  | nil => simp only [sm_nil]; grind
  | cons a xs ih => simp only [sm_cons, ih]; grind

theorem sm_sub {A : Type} (xs : List A) (f g : A → K) :
    sm xs (fun x => f x - g x) = sm xs f - sm xs g := by
  induction xs with
  | nil => simp only [sm_nil]; grind
  | cons a xs ih => simp only [sm_cons, ih]; grind

theorem sm_congr {A : Type} (xs : List A) (f g : A → K) (h : ∀ a ∈ xs, f a = g a) :
    sm xs f = sm xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [sm_cons]
    rw [h a (by simp), ih (by intro b hb; exact h b (by simp [hb]))]

theorem sm_swap {A B : Type} (xs : List A) (ys : List B) (f : A → B → K) :
    sm xs (fun a => sm ys (f a)) = sm ys (fun b => sm xs (fun a => f a b)) := by
  induction xs with
  | nil => simp only [sm_nil, sm_zero]
  | cons a xs ih => simp only [sm_cons, ih, sm_add]

theorem sm_perm {A : Type} {xs ys : List A} (h : xs.Perm ys) (f : A → K) : sm xs f = sm ys f := by
  induction h with
  | nil => rfl
  | cons a h ih => simp only [sm_cons, ih]
  | swap a b l => simp only [sm_cons]; grind
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

variable [DecidableEq K]

theorem sm_absent (E : List K) (a : K) (f : K → K) (h : a ∉ E) :
    sm E (fun x => if x = a then f x else 0) = 0 := by
  apply Eq.trans (sm_congr E _ (fun _ => 0) _ ) (sm_zero E)
  intro x hx
  have hne : x ≠ a := by intro h'; subst x; exact h hx
  simp [hne]

theorem sm_delta (E : List K) (a : K) (f : K → K) (hn : E.Nodup) (hm : a ∈ E) :
    sm E (fun x => if x = a then f x else 0) = f a := by
  induction E with
  | nil => simp at hm
  | cons b E ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.mem_cons] at hm
    rw [sm_cons]
    by_cases h : b = a
    · subst b
      simp only [ite_eq_left rfl, sm_absent E a f hn.1]
      grind
    · have ha : a ∈ E := hm.resolve_left (Ne.symm h)
      simp only [ite_eq_right h, ih hn.2 ha]
      grind

def PermFn (E : List K) (f : K → K) : Prop := (E.map f).Perm E

theorem map_nodup_of_inj {A B : Type} (f : A → B) (hf : Function.Injective f) (xs : List A) (hn : xs.Nodup) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.nodup_cons, List.map_cons] at *
    refine ⟨?_, ih hn.2⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    have hb' : b = a := hf he
    subst b
    exact hn.1 hb

theorem perm_of_bij (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) (f : K → K)
    (hi : Function.Injective f) (hs : Function.Surjective f) : PermFn E f := by
  unfold PermFn
  apply (List.perm_ext_iff_of_nodup (map_nodup_of_inj f hi E hn) hn).2
  intro a
  constructor
  · intro _; exact he a
  · intro _
    obtain ⟨b,hb⟩ := hs a
    exact List.mem_map.mpr ⟨b,he b,hb⟩

theorem perm_of_inv (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) (f : K → K)
    (hf : ∀ x, f (f x) = x) : PermFn E f := by
  apply perm_of_bij E hn he f
  · intro x y h; simpa only [hf] using congrArg f h
  · intro x; exact ⟨f x,hf x⟩

theorem perm_comp (E : List K) {f g : K → K} (hf : PermFn E f) (hg : PermFn E g) : PermFn E (g ∘ f) := by
  unfold PermFn at *
  rw [← List.map_map]
  exact (hf.map g).trans hg

theorem perm_id (E : List K) : PermFn E id := by simp [PermFn]

theorem perm_sum (E : List K) {f : K → K} (h : PermFn E f) : sm E f = sm E id := by
  unfold PermFn at h
  simpa only [sm, List.map_id] using sm_perm h id

def tr (a b : K) (x : K) : K := if x=a then b else if x=b then a else x

theorem tr_invol (a b x : K) : tr a b (tr a b x) = x := by
  unfold tr
  by_cases ha : x = a
  · subst x; by_cases hab : b = a <;> simp [hab]
  · by_cases hb : x = b
    · subst x; simp [ha]
    · simp [ha,hb]

theorem tr_left (a b : K) : tr a b a = b := by simp [tr]

theorem tr_right (a b : K) : tr a b b = a := by
  by_cases h : a = b
  · subst b; simp [tr]
  · simp [tr, Ne.symm h]

theorem tr_other (a b x : K) (ha : x ≠ a) (hb : x ≠ b) : tr a b x = x := by simp [tr,ha,hb]

theorem perm_inv (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) : PermFn E (fun x => x⁻¹) :=
  perm_of_inv E hn he _ Field.inv_inv

theorem perm_tr (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) (a b : K) : PermFn E (tr a b) :=
  perm_of_inv E hn he _ (tr_invol a b)

theorem perm_translate (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) (c : K) :
    PermFn E (fun x => c+x) := by
  apply perm_of_bij E hn he
  · intro a b h; grind
  · intro a; exact ⟨a-c,by grind⟩

-- Weighted sum over all tuples, each coordinate in E. The exponent is one here.
def wt (E : List K) : Nat → (List K → K) → K
  | 0, f => f []
  | n+1, f => sm E (fun x => x * wt E n (fun ys => f (x::ys)))

theorem wt_congr (E : List K) (n : Nat) (f g : List K → K)
    (h : ∀ xs, xs.length = n → f xs = g xs) : wt E n f = wt E n g := by
  induction n generalizing f g with
  | zero => exact h [] rfl
  | succ n ih =>
    simp only [wt]
    apply sm_congr
    intro x hx
    rw [ih (fun ys => f (x::ys)) (fun ys => g (x::ys)) (by intro ys hy; exact h _ (by simp [hy]))]

theorem wt_mul (E : List K) (n : Nat) (c : K) (f : List K → K) :
    wt E n (fun xs => c * f xs) = c * wt E n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [wt, ih, ← sm_mul]
    apply sm_congr
    intro x _; grind

theorem wt_sm {A : Type} (E : List K) (n : Nat) (D : List A) (f : A → List K → K) :
    wt E n (fun xs => sm D (fun a => f a xs)) = sm D (fun a => wt E n (f a)) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [wt, ih, ← sm_mul]
    exact sm_swap E D _

theorem wt_cons_swap (E : List K) (n : Nat) (f : List K → K) :
    wt E (n+1) f = wt E n (fun ys => sm E (fun x => x * f (x::ys))) := by
  simp only [wt, wt_sm, wt_mul]

-- The literal distribution and its moment.
def W (E : List K) (n : Nat) (F : List K → K) (s : K) : K :=
    wt E n (fun xs => if F xs = s then 1 else 0)

def moment (E : List K) (n : Nat) (F : List K → K) : K := wt E n F

theorem moment_as_W (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) (n : Nat) (F : List K → K) :
    moment E n F = sm E (fun s => s * W E n F s) := by
  simp only [moment, W, ← wt_mul, ← wt_sm]
  apply wt_congr
  intro xs hxs
  symm
  calc
    _ = sm E (fun s => if s = F xs then s else 0) := by
      apply sm_congr
      intro s hs
      by_cases h : s = F xs
      · subst s; simp; grind
      · simp [h, Ne.symm h]; grind
    _ = F xs := sm_delta E (F xs) id hn (he _)

-- Coordinatewise permutation property for arity n, no unreachable input lists.
def LPP (E : List K) (n : Nat) (F : List K → K) : Prop :=
    ∀ pre post : List K, pre.length + 1 + post.length = n →
      PermFn E (fun x => F (pre ++ x::post))

def base (xs : List K) : K := match xs with
  | [] => 0
  | x::_ => x⁻¹

def extend (α : K → K) (F : List K → K) (xs : List K) : K := match xs with
  | [] => 0
  | x::ys => α (F ys) + x⁻¹

theorem base_LPP (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) : LPP E 1 base := by
  intro pre post h
  have hp : pre.length = 0 := by omega
  have hq : post.length = 0 := by omega
  have hp' := List.length_eq_zero_iff.mp hp
  have hq' := List.length_eq_zero_iff.mp hq
  subst pre post
  exact perm_inv E hn he

theorem extend_LPP (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) {n : Nat} {F : List K → K}
    {α : K → K} (hF : LPP E n F) (hα : PermFn E α) : LPP E (n+1) (extend α F) := by
  intro pre post h
  cases pre with
  | nil => exact perm_comp E (perm_inv E hn he) (perm_translate E hn he (α (F post)))
  | cons a pre =>
    have hp : pre.length + 1 + post.length = n := by simp at h; omega
    have H := perm_comp E (hF pre post hp) hα
    have H' := perm_comp E H (perm_translate E hn he (a⁻¹))
    simpa only [Function.comp_def, List.cons_append, extend, Semiring.add_comm (a⁻¹) _] using H'

theorem relabel_LPP (E : List K) {n : Nat} {F : List K → K} {τ : K → K}
    (hF : LPP E n F) (hτ : PermFn E τ) : LPP E n (τ ∘ F) := by
  intro pre post h
  exact perm_comp E (hF pre post h) hτ

theorem base_W (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) (s : K) :
    W E 1 base s = s⁻¹ := by
  simp only [W, wt, base]
  calc
    _ = sm E (fun x => if x = s⁻¹ then x else 0) := by
      apply sm_congr
      intro x _
      change (x * (if x⁻¹ = s then 1 else 0)) = _
      simp only [Field.inv_eq_iff_eq_iff x s]
      split <;> grind
    _ = _ := sm_delta E _ id hn (he _)

theorem extend_W (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E) (n : Nat) (F : List K → K)
    (α : K → K) (s : K) :
    W E (n+1) (extend α F) s = sm E (fun u => W E n F u * (s-α u)⁻¹) := by
  unfold W
  rw [wt_cons_swap]
  have inner (ys : List K) :
      sm E (fun x => x * (if extend α F (x::ys) = s then 1 else 0)) = (s-α (F ys))⁻¹ := by
    calc
      _ = sm E (fun x => if x = (s-α (F ys))⁻¹ then x else 0) := by
        apply sm_congr
        intro x _
        have h : extend α F (x::ys) = s ↔ x = (s-α (F ys))⁻¹ := by
          simp only [extend]
          constructor
          · intro hh
            have hh' : x⁻¹ = s-α (F ys) := by grind
            exact (Field.inv_eq_iff_eq_iff _ _).1 hh'
          · intro hh
            have hh' := (Field.inv_eq_iff_eq_iff _ _).2 hh
            grind
        simp only [h]
        split <;> grind
      _ = _ := sm_delta E _ id hn (he _)
  simp only [inner]
  simp only [CommSemiring.mul_comm (wt E n _) _, ← wt_mul, ← wt_sm]
  apply wt_congr
  intro ys _
  symm
  calc
    _ = sm E (fun u => if u = F ys then (s-α u)⁻¹ else 0) := by
      apply sm_congr
      intro u _
      by_cases h : u = F ys
      · subst u; simp; grind
      · simp [h,Ne.symm h]; grind
    _ = _ := sm_delta E _ _ hn (he _)

theorem relabel_W (E : List K) (n : Nat) (F : List K → K) (a b s : K) :
    W E n (tr a b ∘ F) s = W E n F (tr a b s) := by
  unfold W
  apply wt_congr
  intro xs _
  simp only [Function.comp_def]
  have h : tr a b (F xs) = s ↔ F xs = tr a b s := by
    constructor
    · intro h; simpa only [tr_invol] using congrArg (tr a b) h
    · intro h; rw [h,tr_invol]
  simp only [h]

-- Local two-point perturbations are evaluated without any heuristic argument.
theorem sm_two (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E)
    (a b : K) (hab : a ≠ b) (f g : K → K)
    (ho : ∀ x, x ≠ a → x ≠ b → f x = g x) :
    sm E f - sm E g = (f a-g a)+(f b-g b) := by
  rw [← sm_sub]
  calc
    _ = sm E (fun x => (if x=a then f x-g x else 0) + (if x=b then f x-g x else 0)) := by
      apply sm_congr
      intro x _
      by_cases ha : x=a
      · subst x; simp [hab]; grind
      · by_cases hb : x=b
        · subst x; simp [ha]; grind
        · simp [ha,hb,ho x ha hb]; grind
    _ = _ := by rw [sm_add,sm_delta E a _ hn (he a),sm_delta E b _ hn (he b)]

theorem extend_difference (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E)
    (n : Nat) (F : List K → K) (a b s : K) (hab : a ≠ b) :
    W E (n+1) (extend (tr a b) F) s - W E (n+1) (extend id F) s =
      (W E n F b - W E n F a)*((s-a)⁻¹-(s-b)⁻¹) := by
  rw [extend_W E hn he,extend_W E hn he]
  rw [sm_two E hn he a b hab _ _ (by intro x ha hb; simp [tr_other a b x ha hb])]
  simp only [tr_left,tr_right,id]
  grind

theorem moment_relabel (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E)
    (n : Nat) (F : List K → K) (a b : K) (hab : a ≠ b) :
    moment E n (tr a b ∘ F) - moment E n F = (b-a)*(W E n F a-W E n F b) := by
  rw [moment_as_W E hn he, moment_as_W E hn he]
  simp only [relabel_W]
  rw [sm_two E hn he a b hab _ _ (by intro x ha hb; simp [tr_other a b x ha hb])]
  simp only [tr_left,tr_right]
  grind

def NC (P : K → Prop) (w : K → K) : Prop :=
    ∃ a b, P a ∧ P b ∧ w a ≠ w b

theorem relabel_NC (E : List K) (n : Nat) (F : List K → K) (P : K → Prop)
    (a b : K) (ha : P a) (hb : P b) (h : W E n F a ≠ W E n F b) :
    NC P (W E n (tr a b ∘ F)) := by
  refine ⟨a,b,ha,hb,?_⟩
  simp only [relabel_W,tr_left,tr_right]
  exact Ne.symm h

theorem invdiff_a (a b : K) : ((a-a)⁻¹-(a-b)⁻¹) = (b-a)⁻¹ := by
  have h : a-b = -(b-a) := by grind
  have h' : a-a = 0 := by grind
  rw [h',h,Field.inv_zero,Field.inv_neg]
  grind

theorem invdiff_mid (a b : K) (h2 : (2:K) ≠ 0) :
    ((((a+b)/2)-a)⁻¹-(((a+b)/2)-b)⁻¹) = 4*(b-a)⁻¹ := by
  have h2' := Field.mul_inv_cancel h2
  simp only [Field.div_eq_mul_inv]
  have h₁ : (a+b)*(2:K)⁻¹-a = (b-a)*(2:K)⁻¹ := by grind
  have h₂ : (a+b)*(2:K)⁻¹-b = -((b-a)*(2:K)⁻¹) := by grind
  rw [h₁,h₂,Field.inv_neg,Field.inv_mul,Field.inv_inv]
  grind

theorem extension_NC (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E)
    (P : K → Prop) (hmid : ∀ a b, P a → P b → P ((a+b)/2))
    (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0)
    (n : Nat) (F : List K → K) (a b : K) (ha : P a) (hb : P b)
    (h : W E n F a ≠ W E n F b) :
    NC P (W E (n+1) (extend id F)) ∨ NC P (W E (n+1) (extend (tr a b) F)) := by
  classical
  apply Classical.byContradiction
  intro H
  have H1 : ¬ NC P (W E (n+1) (extend id F)) := fun hh => H (Or.inl hh)
  have H2 : ¬ NC P (W E (n+1) (extend (tr a b) F)) := fun hh => H (Or.inr hh)
  let c := (a+b)/2
  have hc : P c := hmid a b ha hb
  have he1 : W E (n+1) (extend id F) a = W E (n+1) (extend id F) c := by
    apply Classical.byContradiction; intro hh; exact H1 ⟨a,c,ha,hc,hh⟩
  have he2 : W E (n+1) (extend (tr a b) F) a = W E (n+1) (extend (tr a b) F) c := by
    apply Classical.byContradiction; intro hh; exact H2 ⟨a,c,ha,hc,hh⟩
  have hab : a ≠ b := by intro hh; subst b; exact h rfl
  have hd := extend_difference E hn he n F a b a hab
  have hd' := extend_difference E hn he n F a b c hab
  rw [invdiff_a] at hd
  have hc' : ((c-a)⁻¹-(c-b)⁻¹) = 4*(b-a)⁻¹ := invdiff_mid a b h2
  rw [hc'] at hd'
  rw [he1,he2,hd'] at hd
  have hh : (3:K) * ((W E n F b - W E n F a)*(b-a)⁻¹) = 0 := by grind
  have hdif : W E n F b - W E n F a ≠ 0 := by grind
  have hba : b-a ≠ 0 := by grind
  have hbi : (b-a)⁻¹ ≠ 0 := fun hzero => hba ((Field.inv_eq_zero_iff).1 hzero)
  rcases Field.of_mul_eq_zero hh with hf | hf
  · exact h3 hf
  · rcases Field.of_mul_eq_zero hf with hg | hg
    · exact hdif hg
    · exact hbi hg

-- A syntactic provenance predicate: these are precisely the allowed recipes
-- using zero-fixed inversion, addition and swaps of elements of P.
inductive Built (P : K → Prop) : Nat → (List K → K) → Prop where
  | base : Built P 1 LPP57.base
  | growId {n F} : Built P n F → Built P (n+1) (extend id F)
  | growSwap {n F a b} : Built P n F → P a → P b → Built P (n+1) (extend (tr a b) F)
  | relabel {n F a b} : Built P n F → P a → P b → Built P n (tr a b ∘ F)

theorem built_LPP (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E)
    {P : K → Prop} {n : Nat} {F : List K → K} (h : Built P n F) : LPP E n F := by
  induction h with
  | base => exact base_LPP E hn he
  | growId h ih => exact extend_LPP E hn he ih (perm_id E)
  | growSwap h ha hb ih => exact extend_LPP E hn he ih (perm_tr E hn he _ _)
  | relabel h ha hb ih => exact relabel_LPP E ih (perm_tr E hn he _ _)

theorem ensure_moment (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E)
    {P : K → Prop} {n : Nat} {F : List K → K} (hB : Built P n F) (hNC : NC P (W E n F)) :
    ∃ G, Built P n G ∧ NC P (W E n G) ∧ moment E n G ≠ 0 := by
  by_cases hm : moment E n F = 0
  · obtain ⟨a,b,ha,hb,hd⟩ := hNC
    have hab : a ≠ b := by intro h; subst b; exact hd rfl
    refine ⟨tr a b ∘ F,Built.relabel hB ha hb,relabel_NC E n F P a b ha hb hd,?_⟩
    have heq := moment_relabel E hn he n F a b hab
    intro hz
    rw [hz,hm] at heq
    have hprod : (b-a)*(W E n F a-W E n F b) = 0 := by grind
    rcases Field.of_mul_eq_zero hprod with hh | hh <;> grind
  · exact ⟨F,hB,hNC,hm⟩

theorem adaptive_all_arities (E : List K) (hn : E.Nodup) (he : ∀ x : K, x ∈ E)
    (P : K → Prop) (h0 : P 0) (h1 : P 1)
    (hmid : ∀ a b, P a → P b → P ((a+b)/2))
    (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0) (n : Nat) :
    ∃ F, Built P (n+1) F ∧ LPP E (n+1) F ∧ NC P (W E (n+1) F) ∧ moment E (n+1) F ≠ 0 := by
  induction n with
  | zero =>
    have hNC : NC P (W E 1 base) := by
      refine ⟨0,1,h0,h1,?_⟩
      rw [base_W E hn he,base_W E hn he,Field.inv_zero,Field.inv_one]
      exact Field.zero_ne_one
    obtain ⟨F,hB,hN,hM⟩ := ensure_moment E hn he Built.base hNC
    exact ⟨F,hB,built_LPP E hn he hB,hN,hM⟩
  | succ n ih =>
    obtain ⟨F,hB,hL,⟨a,b,ha,hb,hd⟩,hM⟩ := ih
    rcases extension_NC E hn he P hmid h2 h3 (n+1) F a b ha hb hd with h | h
    · obtain ⟨G,hG,hN,hM⟩ := ensure_moment E hn he (Built.growId hB) h
      exact ⟨G,hG,built_LPP E hn he hG,hN,hM⟩
    · obtain ⟨G,hG,hN,hM⟩ := ensure_moment E hn he (Built.growSwap hB ha hb) h
      exact ⟨G,hG,built_LPP E hn he hG,hN,hM⟩

#print axioms extend_W
#print axioms moment_relabel
#print axioms adaptive_all_arities

end LPP57
