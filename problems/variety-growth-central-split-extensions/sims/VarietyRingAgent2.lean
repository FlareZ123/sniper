import Std

namespace VarietyRingAgent2

structure R where
  e : Bool
  f : Bool
  z : Bool
  deriving DecidableEq, Repr

def zero : R := ⟨false,false,false⟩
def add (a b : R) : R := ⟨a.e ^^ b.e, a.f ^^ b.f, a.z ^^ b.z⟩
def mul (a b : R) : R := ⟨a.e && b.e, a.f && b.f, a.e && b.f⟩
def E : R := ⟨true,false,false⟩
def F : R := ⟨false,true,false⟩
def Z : R := ⟨false,false,true⟩

-- Literal ring operations on F_2^3, without a named identity.
theorem add_assoc (a b c : R) : add (add a b) c = add a (add b c) := by
  cases a; cases b; cases c; simp [add]
theorem add_comm (a b : R) : add a b = add b a := by
  cases a; cases b; simp [add, Bool.xor_comm]
theorem add_zero (a : R) : add a zero = a := by cases a; simp [add, zero]
theorem add_self (a : R) : add a a = zero := by cases a; simp [add,zero]
theorem left_distrib (a b c : R) : mul a (add b c) = add (mul a b) (mul a c) := by
  cases a with | mk x y z => cases b with | mk u v w => cases c with | mk p q r =>
  cases x <;> cases y <;> cases u <;> cases v <;> cases p <;> cases q <;> rfl
theorem right_distrib (a b c : R) : mul (add a b) c = add (mul a c) (mul b c) := by
  cases a with | mk x y z => cases b with | mk u v w => cases c with | mk p q r =>
  cases x <;> cases y <;> cases u <;> cases v <;> cases p <;> cases q <;> rfl
theorem annihilator (a : R) : mul a Z = zero ∧ mul Z a = zero := by
  cases a; simp [mul,Z,zero]
theorem nonassociative : mul (mul E E) F ≠ mul E (mul E F) := by decide

abbrev Vec (n : Nat) := Fin n → Bool
def zv {n : Nat} : Vec n := fun _ => false
def vxor {n : Nat} (a b : Vec n) : Vec n := fun i => a i ^^ b i

def dot : {n : Nat} → Vec n → Vec n → Bool
  | 0, _, _ => false
  | n+1, a,b => (a 0 && b 0) ^^ dot (fun i : Fin n => a i.succ) (fun i : Fin n => b i.succ)

theorem dot_zero_left {n : Nat} (a : Vec n) : dot zv a = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (false && _ ^^ dot zv _) = false
    simp [ih]
theorem dot_zero_right {n : Nat} (a : Vec n) : dot a zv = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (_ && false ^^ dot _ zv) = false
    simp [ih]

theorem xor_four (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem dot_xor_left {n : Nat} (a b c : Vec n) : dot (vxor a b) c = (dot a c ^^ dot b c) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot, vxor]
    rw [show (fun i : Fin n => a i.succ ^^ b i.succ) = vxor (fun i => a i.succ) (fun i => b i.succ) from rfl, ih]
    rw [← xor_four]
    congr 1
    cases a 0 <;> cases b 0 <;> cases c 0 <;> rfl

def unit {n : Nat} (i : Fin n) : Vec n := fun j => decide (j = i)

theorem dot_unit_left {n : Nat} (i : Fin n) (a : Vec n) : dot (unit i) a = a i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · have h : (fun k : Fin n => unit (0 : Fin (n+1)) k.succ) = zv := by
        funext k; have hk : k.succ ≠ (0 : Fin (n+1)) := Fin.succ_ne_zero k
        simp [unit,zv,hk]
      simp only [dot,h,dot_zero_left]
      simp [unit]
    · have h : (fun k : Fin n => unit j.succ k.succ) = unit j := by
        funext k; simp [unit]
      simp only [dot, h, ih]
      have hn : (0 : Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp [unit,hn]

theorem dot_unit_right {n : Nat} (i : Fin n) (a : Vec n) : dot a (unit i) = a i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · have h : (fun k : Fin n => unit (0 : Fin (n+1)) k.succ) = zv := by
        funext k; have hk : k.succ ≠ (0 : Fin (n+1)) := Fin.succ_ne_zero k
        simp [unit,zv,hk]
      simp only [dot,h,dot_zero_right]
      simp [unit]
    · have h : (fun k : Fin n => unit j.succ k.succ) = unit j := by
        funext k; simp [unit]
      simp only [dot, h, ih]
      have hn : (0 : Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp [unit,hn]

inductive Term (n : Nat) where
  | var : Fin n → Term n
  | zero : Term n
  | add : Term n → Term n → Term n
  | mul : Term n → Term n → Term n

def eval {n : Nat} (t : Term n) (u v c : Vec n) : R := match t with
  | .var i => ⟨u i,v i,c i⟩
  | .zero => zero
  | .add s t => add (eval s u v c) (eval t u v c)
  | .mul s t => mul (eval s u v c) (eval t u v c)

def U {n : Nat} (t : Term n) (u : Vec n) : Bool := match t with
  | .var i => u i
  | .zero => false
  | .add s t => U s u ^^ U t u
  | .mul s t => U s u && U t u

def H {n : Nat} (t : Term n) (u v : Vec n) : Bool := match t with
  | .var _ | .zero => false
  | .add s t => H s u v ^^ H t u v
  | .mul s t => U s u && U t v

def coeff {n : Nat} (t : Term n) : Vec n := match t with
  | .var i => unit i
  | .zero | .mul _ _ => zv
  | .add s t => vxor (coeff s) (coeff t)

theorem U_zero {n : Nat} (t : Term n) : U t zv = false := by
  induction t <;> simp [U,zv, *]

theorem H_zero_left {n : Nat} (t : Term n) (v : Vec n) : H t zv v = false := by
  induction t <;> simp [H,U_zero, *]

theorem H_zero_right {n : Nat} (t : Term n) (u : Vec n) : H t u zv = false := by
  induction t <;> simp [H,U_zero, *]

theorem diagonal {n : Nat} (t : Term n) (u : Vec n) : U t u = (H t u u ^^ dot (coeff t) u) := by
  induction t with
  | var i => simp [U,H,coeff,dot_unit_left]
  | zero => simp [U,H,coeff,dot_zero_left]
  | add s t hs ht =>
    simp only [U,H,coeff,dot_xor_left]
    rw [hs,ht,xor_four]
  | mul s t hs ht => simp [U,H,coeff,dot_zero_left]

theorem normal_form {n : Nat} (t : Term n) (u v c : Vec n) :
    eval t u v c = ⟨U t u,U t v,H t u v ^^ dot (coeff t) c⟩ := by
  induction t with
  | var i => simp [eval,U,H,coeff,dot_unit_left]
  | zero => simp [eval,zero,U,H,coeff,dot_zero_left]
  | add s t hs ht =>
    rw [eval,hs,ht]
    simp only [add,U,H,coeff,dot_xor_left]
    rw [xor_four]
  | mul s t hs ht => simp [eval,hs,ht,mul,U,H,coeff,dot_zero_left]

theorem exact_parameters {n : Nat} (s t : Term n) :
    (∀ u v c, eval s u v c = eval t u v c) ↔
    ((∀ u v, H s u v = H t u v) ∧ coeff s = coeff t) := by
  constructor
  · intro h
    constructor
    · intro u v
      have hz := congrArg R.z (h u v zv)
      simpa [normal_form,dot_zero_right] using hz
    · funext i
      have hz := congrArg R.z (h zv zv (unit i))
      simpa [normal_form,H_zero_left,dot_unit_right] using hz
  · rintro ⟨hh,hc⟩ u v c
    rw [normal_form,normal_form,diagonal s u,diagonal t u,diagonal s v,diagonal t v,hc,hh u u,hh v v,hh u v]


def refineTerm {n : Nat} (t : Term n) (a : Vec n) (i : Fin n) : Term n :=
  if a i then .mul t (.var i) else .add t (.mul t (.var i))

theorem U_refine {n : Nat} (t : Term n) (a u : Vec n) (i : Fin n) :
    U (refineTerm t a i) u = true ↔ U t u = true ∧ u i = a i := by
  cases ha : a i <;> cases hu : u i <;> cases ht : U t u <;> simp [refineTerm,U,ha,hu,ht]

def filterTerm {n : Nat} (l : List (Fin n)) (a : Vec n) (t : Term n) : Term n :=
  match l with
  | [] => t
  | i::is => filterTerm is a (refineTerm t a i)

theorem U_filter {n : Nat} (l : List (Fin n)) (a u : Vec n) (t : Term n) :
    U (filterTerm l a t) u = true ↔ U t u = true ∧ ∀ i ∈ l, u i = a i := by
  induction l generalizing t with
  | nil => simp [filterTerm]
  | cons i is ih =>
    rw [filterTerm,ih,U_refine]
    simp only [List.mem_cons]
    constructor
    · rintro ⟨⟨ht,hi⟩,hs⟩
      exact ⟨ht, fun j hj => hj.elim (fun h => h ▸ hi) (hs j)⟩
    · rintro ⟨ht,hs⟩
      exact ⟨⟨ht,hs i (.inl rfl)⟩,fun j hj => hs j (.inr hj)⟩

theorem nonzero_coordinate {n : Nat} (a : Vec n) (ha : a ≠ zv) : ∃ i, a i = true := by
  classical
  apply Classical.byContradiction
  intro hn
  apply ha
  funext i
  cases h : a i with
  | false => rfl
  | true => exact False.elim (hn ⟨i,h⟩)

noncomputable def indicator {n : Nat} (a : Vec n) : Term n := by
  classical
  exact if h : a = zv then .zero else
    filterTerm (List.finRange n) a (.var (Classical.choose (nonzero_coordinate a h)))

theorem U_indicator {n : Nat} (a u : Vec n) :
    U (indicator a) u = true ↔ u = a ∧ a ≠ zv := by
  classical
  unfold indicator
  split
  · rename_i h; simp [h,U]
  · rename_i h
    rw [U_filter]
    simp only [List.mem_finRange, true_implies, U]
    constructor
    · rintro ⟨_,hf⟩
      exact ⟨funext hf,h⟩
    · rintro ⟨he,_⟩
      subst u
      exact ⟨Classical.choose_spec (nonzero_coordinate a h),fun _ => rfl⟩


def prepend {n : Nat} (b : Bool) (v : Vec n) : Vec (n+1) := Fin.cases b v

def enumVec : (n : Nat) → List (Vec n)
  | 0 => [zv]
  | n+1 => (enumVec n).map (prepend false) ++ (enumVec n).map (prepend true)

theorem prepend_inj {n : Nat} (b : Bool) {u v : Vec n} (h : prepend b u = prepend b v) : u=v := by
  funext i
  simpa [prepend] using congrFun h i.succ

theorem enum_complete {n : Nat} (u : Vec n) : u ∈ enumVec n := by
  induction n with
  | zero =>
    have he : u = zv := funext (fun i => Fin.elim0 i)
    simp [enumVec,he]
  | succ n ih =>
    let v : Vec n := fun i => u i.succ
    have he : prepend (u 0) v = u := by
      funext i
      refine Fin.cases ?_ (fun j => ?_) i <;> simp [prepend,v]
    rw [enumVec,List.mem_append]
    cases hu : u 0 with
    | false => exact Or.inl (List.mem_map.mpr ⟨v,ih v,hu ▸ he⟩)
    | true => exact Or.inr (List.mem_map.mpr ⟨v,ih v,hu ▸ he⟩)

theorem enum_nodup (n : Nat) : (enumVec n).Nodup := by
  induction n with
  | zero => simp [enumVec]
  | succ n ih =>
    rw [enumVec,List.nodup_append]
    refine ⟨?_,?_,?_⟩
    · exact ih.map (prepend false) (fun _ _ h => fun he => h (prepend_inj false he))
    · exact ih.map (prepend true) (fun _ _ h => fun he => h (prepend_inj true he))
    · intro a ha b hb he
      obtain ⟨v,_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨w,_,rfl⟩ := List.mem_map.mp hb
      have hh := congrFun he 0
      simp [prepend] at hh

theorem enum_length (n : Nat) : (enumVec n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [enumVec,ih,Nat.pow_succ,Nat.mul_two]

def sumTerms {n : Nat} {α : Type} (l : List α) (f : α → Term n) : Term n :=
  match l with
  | [] => .zero
  | a::as => .add (f a) (sumTerms as f)

def xorSum {α : Type} (l : List α) (f : α → Bool) : Bool :=
  match l with
  | [] => false
  | a::as => f a ^^ xorSum as f

theorem H_sum {n : Nat} {α : Type} (l : List α) (f : α → Term n) (u v : Vec n) :
    H (sumTerms l f) u v = xorSum l (fun a => H (f a) u v) := by
  induction l <;> simp [sumTerms,xorSum,H, *]

theorem coeff_sum {n : Nat} {α : Type} (l : List α) (f : α → Term n) (i : Fin n) :
    coeff (sumTerms l f) i = xorSum l (fun a => coeff (f a) i) := by
  induction l <;> simp [sumTerms,xorSum,coeff,zv,vxor, *]

theorem U_sum {n : Nat} {α : Type} (l : List α) (f : α → Term n) (u : Vec n) :
    U (sumTerms l f) u = xorSum l (fun a => U (f a) u) := by
  induction l <;> simp [sumTerms,xorSum,U, *]

theorem xorSum_zero {α : Type} (l : List α) (f : α → Bool) (h : ∀ a ∈ l, f a = false) :
    xorSum l f = false := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    simp [xorSum,h a (List.mem_cons_self ..),ih (fun b hb => h b (List.mem_cons_of_mem _ hb))]

theorem xorSum_single {α : Type} (l : List α) (f : α → Bool) (x : α)
    (nd : l.Nodup) (h : ∀ a, a ≠ x → f a = false) :
    xorSum l f = (@ite Bool (x ∈ l) (Classical.propDecidable _) (f x) false) := by
  classical
  induction l with
  | nil => simp [xorSum]
  | cons a as ih =>
    have hn := List.nodup_cons.mp nd
    by_cases he : a=x
    · subst a
      have hz := xorSum_zero as f (fun b hb => h b (fun e => hn.1 (e ▸ hb)))
      simp [xorSum,hz]
    · rw [xorSum,h a he,ih hn.2]
      by_cases hm : x ∈ as <;> simp [List.mem_cons,Ne.symm he,hm]


def linearTerm {n : Nat} (lv : Vec n) : Term n :=
  sumTerms (List.finRange n) (fun i => if lv i then .var i else .zero)

theorem H_linear {n : Nat} (lv u v : Vec n) : H (linearTerm lv) u v = false := by
  rw [linearTerm,H_sum]
  apply xorSum_zero
  intro i hi
  cases h : lv i <;> simp [H]

theorem coeff_linear {n : Nat} (lv : Vec n) : coeff (linearTerm lv) = lv := by
  funext i
  rw [linearTerm,coeff_sum,xorSum_single _ _ i (List.nodup_finRange n)]
  · simp only [List.mem_finRange,ite_true]
    cases h : lv i <;> simp [coeff,zv,unit]
  · intro j hj
    cases h : lv j <;> simp [coeff,zv,unit,Ne.symm hj]

noncomputable def rectTerm {n : Nat} (h : Vec n → Vec n → Bool) (a b : Vec n) : Term n :=
  if h a b then .mul (indicator a) (indicator b) else .zero

theorem coeff_rect {n : Nat} (h : Vec n → Vec n → Bool) (a b : Vec n) : coeff (rectTerm h a b) = zv := by
  cases he : h a b <;> simp [rectTerm,he,coeff]

theorem H_rect_true {n : Nat} (h : Vec n → Vec n → Bool) (a b u v : Vec n) :
    H (rectTerm h a b) u v = true ↔ h a b = true ∧ (u=a ∧ a≠zv) ∧ (v=b ∧ b≠zv) := by
  cases he : h a b <;> simp [rectTerm,he,H,U_indicator]

noncomputable def rowTerm {n : Nat} (h : Vec n → Vec n → Bool) (a : Vec n) : Term n :=
  sumTerms (enumVec n) (rectTerm h a)

noncomputable def matrixTerm {n : Nat} (h : Vec n → Vec n → Bool) : Term n :=
  sumTerms (enumVec n) (rowTerm h)

theorem coeff_row {n : Nat} (h : Vec n → Vec n → Bool) (a : Vec n) : coeff (rowTerm h a) = zv := by
  funext i
  rw [rowTerm,coeff_sum]
  exact xorSum_zero _ _ (fun b _ => by rw [coeff_rect]; rfl)

theorem coeff_matrix {n : Nat} (h : Vec n → Vec n → Bool) : coeff (matrixTerm h) = zv := by
  funext i
  rw [matrixTerm,coeff_sum]
  exact xorSum_zero _ _ (fun a _ => by rw [coeff_row]; rfl)

theorem H_row {n : Nat} (h : Vec n → Vec n → Bool) (a u v : Vec n) :
    H (rowTerm h a) u v = H (rectTerm h a v) u v := by
  rw [rowTerm,H_sum,xorSum_single _ _ v (enum_nodup n)]
  · rw [ite_eq_left (enum_complete v)]
  · intro b hb
    apply Bool.eq_false_iff.mpr
    intro ht
    exact hb ((H_rect_true h a b u v).mp ht).2.2.1.symm

theorem H_matrix {n : Nat} (h : Vec n → Vec n → Bool)
    (hl : ∀ v, h zv v = false) (hr : ∀ u, h u zv = false) (u v : Vec n) :
    H (matrixTerm h) u v = h u v := by
  rw [matrixTerm,H_sum,xorSum_single _ _ u (enum_nodup n)]
  · rw [ite_eq_left (enum_complete u),H_row]
    cases he : h u v with
    | false =>
      apply Bool.eq_false_iff.mpr
      intro ht
      have hh := (H_rect_true h u v u v).mp ht
      simp [he] at hh
    | true =>
      have hn : u ≠ zv := fun e => by subst u; simp [hl] at he
      have hm : v ≠ zv := fun e => by subst v; simp [hr] at he
      exact (H_rect_true h u v u v).mpr ⟨he,⟨rfl,hn⟩,⟨rfl,hm⟩⟩
  · intro a ha
    rw [H_row]
    apply Bool.eq_false_iff.mpr
    intro ht
    exact ha ((H_rect_true h a v u v).mp ht).2.1.1.symm

theorem parameters_realized {n : Nat} (h : Vec n → Vec n → Bool) (lv : Vec n)
    (hl : ∀ v, h zv v = false) (hr : ∀ u, h u zv = false) :
    ∃ t : Term n, (∀ u v, H t u v = h u v) ∧ coeff t = lv := by
  refine ⟨.add (matrixTerm h) (linearTerm lv), ?_, ?_⟩
  · intro u v
    simp [H,H_matrix h hl hr,H_linear]
  · rw [coeff,coeff_matrix,coeff_linear]
    funext i
    simp [vxor,zv]

-- An exact normal form for the original term-function algebra.
theorem exact_ring_model {n : Nat} (f : Vec n → Vec n → Vec n → R) :
    (∃ t : Term n, ∀ u v c, eval t u v c = f u v c) ↔
    ∃ h : Vec n → Vec n → Bool, ∃ lv : Vec n,
      (∀ v, h zv v = false) ∧ (∀ u, h u zv = false) ∧
      ∀ u v c, f u v c = ⟨h u u ^^ dot lv u, h v v ^^ dot lv v, h u v ^^ dot lv c⟩ := by
  constructor
  · rintro ⟨t,ht⟩
    refine ⟨H t,coeff t,H_zero_left t,H_zero_right t,?_⟩
    intro u v c
    rw [← ht,normal_form,diagonal t u,diagonal t v]
  · rintro ⟨h,lv,hl,hr,hf⟩
    obtain ⟨t,ht,hc⟩ := parameters_realized h lv hl hr
    refine ⟨t,?_⟩
    intro u v c
    rw [normal_form,diagonal t u,diagonal t v,hc,ht u u,ht v v,ht u v,hf]


-- The split ring keeps the same additive space, but Z annihilates and ef=0.
def mulSplit (a b : R) : R := ⟨a.e && b.e, a.f && b.f, false⟩

def evalSplit {n : Nat} (t : Term n) (u v c : Vec n) : R := match t with
  | .var i => ⟨u i,v i,c i⟩
  | .zero => zero
  | .add s t => add (evalSplit s u v c) (evalSplit t u v c)
  | .mul s t => mulSplit (evalSplit s u v c) (evalSplit t u v c)

theorem split_normal {n : Nat} (t : Term n) (u v c : Vec n) :
    evalSplit t u v c = ⟨U t u,U t v,dot (coeff t) c⟩ := by
  induction t with
  | var i => simp [evalSplit,U,coeff,dot_unit_left]
  | zero => simp [evalSplit,zero,U,coeff,dot_zero_left]
  | add s t hs ht => simp [evalSplit,hs,ht,add,U,coeff,dot_xor_left]
  | mul s t hs ht => simp [evalSplit,hs,ht,mulSplit,U,coeff,dot_zero_left]

theorem split_exact_parameters {n : Nat} (s t : Term n) :
    (∀ u v c, evalSplit s u v c = evalSplit t u v c) ↔
    ((∀ u, U s u = U t u) ∧ coeff s = coeff t) := by
  constructor
  · intro h
    constructor
    · intro u
      have he := congrArg R.e (h u zv zv)
      simpa [split_normal] using he
    · funext i
      have hz := congrArg R.z (h zv zv (unit i))
      simpa [split_normal,dot_unit_right] using hz
  · rintro ⟨hu,hc⟩ u v c
    rw [split_normal,split_normal,hu u,hu v,hc]

noncomputable def scalarTerm {n : Nat} (g : Vec n → Bool) : Term n :=
  sumTerms (enumVec n) (fun a => if g a then .mul (indicator a) (indicator a) else .zero)

theorem coeff_scalar {n : Nat} (g : Vec n → Bool) : coeff (scalarTerm g) = zv := by
  funext i
  rw [scalarTerm,coeff_sum]
  apply xorSum_zero
  intro a ha
  cases hg : g a <;> simp [coeff,zv]

theorem U_scalar {n : Nat} (g : Vec n → Bool) (hg : g zv = false) (u : Vec n) :
    U (scalarTerm g) u = g u := by
  rw [scalarTerm,U_sum,xorSum_single _ _ u (enum_nodup n)]
  · rw [ite_eq_left (enum_complete u)]
    cases he : g u with
    | false => simp [U]
    | true =>
      have hn : u ≠ zv := fun e => by subst u; simp [hg] at he
      have hi := (U_indicator u u).mpr ⟨rfl,hn⟩
      simp [U,hi]
  · intro a ha
    have hi : U (indicator a) u = false := by
      apply Bool.eq_false_iff.mpr
      intro ht
      exact ha ((U_indicator a u).mp ht).1.symm
    cases he : g a <;> simp [U,hi]

theorem split_parameters_realized {n : Nat} (g : Vec n → Bool) (lv : Vec n) (hg : g zv = false) :
    ∃ t : Term n, (∀ u, U t u = g u) ∧ coeff t = lv := by
  let k := fun u => g u ^^ U (linearTerm lv) u
  have hk : k zv = false := by simp [k,hg,U_zero]
  refine ⟨.add (scalarTerm k) (linearTerm lv), ?_, ?_⟩
  · intro u
    simp only [U,U_scalar k hk,k]
    cases g u <;> cases U (linearTerm lv) u <;> rfl
  · rw [coeff,coeff_scalar,coeff_linear]
    funext i
    simp [vxor,zv]

-- Exact split-ring model; quotient is the scalar model U with no coefficient.
theorem exact_split_model {n : Nat} (f : Vec n → Vec n → Vec n → R) :
    (∃ t : Term n, ∀ u v c, evalSplit t u v c = f u v c) ↔
    ∃ g : Vec n → Bool, ∃ lv : Vec n,
      g zv = false ∧ ∀ u v c, f u v c = ⟨g u,g v,dot lv c⟩ := by
  constructor
  · rintro ⟨t,ht⟩
    refine ⟨U t,coeff t,U_zero t,?_⟩
    intro u v c
    rw [← ht,split_normal]
  · rintro ⟨g,lv,hg,hf⟩
    obtain ⟨t,ht,hc⟩ := split_parameters_realized g lv hg
    refine ⟨t,?_⟩
    intro u v c
    rw [split_normal,ht u,ht v,hc,hf]

theorem exact_quotient_model {n : Nat} (g : Vec n → Bool) :
    (∃ t : Term n, ∀ u, U t u = g u) ↔ g zv = false := by
  constructor
  · rintro ⟨t,ht⟩
    rw [← ht,U_zero]
  · intro hg
    exact ⟨scalarTerm g,U_scalar g hg⟩

-- Projecting the original multiplication to the first two components
-- gives exactly the coordinatewise Boolean quotient product.
theorem quotient_mul (a b : R) :
    (mul a b).e = (a.e && b.e) ∧ (mul a b).f = (a.f && b.f) := by exact ⟨rfl,rfl⟩

theorem quotient_add (a b : R) :
    (add a b).e = (a.e ^^ b.e) ∧ (add a b).f = (a.f ^^ b.f) := by exact ⟨rfl,rfl⟩

end VarietyRingAgent2

#print axioms VarietyRingAgent2.exact_parameters
#print axioms VarietyRingAgent2.exact_ring_model
#print axioms VarietyRingAgent2.split_exact_parameters
#print axioms VarietyRingAgent2.exact_split_model
#print axioms VarietyRingAgent2.exact_quotient_model
