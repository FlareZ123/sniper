import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace CPDBBoolean147

abbrev Assignment := Nat → Bool
abbrev Term := List Nat × Int
abbrev Poly := List Term

def value (a : Assignment) (t : Term) : Int :=
  if t.1.all a then t.2 else 0

def eval (p : Poly) (a : Assignment) : Int :=
  p.foldr (fun t v => value a t + v) 0

def cap (t : Term) : Int := if t.1.isEmpty then t.2 else max t.2 0

def upper (p : Poly) : Int := p.foldr (fun t v => cap t + v) 0

theorem value_le_cap (a : Assignment) (t : Term) : value a t ≤ cap t := by
  rcases t with ⟨xs,w⟩
  cases xs with
  | nil => simp [value,cap]
  | cons x xs =>
    unfold value cap
    simp only [List.isEmpty_cons, Bool.false_eq_true, ite_false]
    split <;> omega

theorem eval_le_upper (p : Poly) (a : Assignment) : eval p a ≤ upper p := by
  induction p with
  | nil => simp [eval,upper]
  | cons t ts ih =>
    simp only [eval,upper,List.foldr_cons] at *
    have h := value_le_cap a t
    omega

-- Substitution changes the evaluation only at assignments inconsistent
-- with the substituted value.
def subTerm (v : Nat) (b : Bool) (t : Term) : Option Term :=
  if v ∈ t.1 then
    if b then some (t.1.filter (fun x => x != v),t.2) else none
  else some t

def subst (p : Poly) (v : Nat) (b : Bool) : Poly := p.filterMap (subTerm v b)

theorem all_filter_true (xs : List Nat) (a : Assignment) (v : Nat)
    (h : a v = true) : (xs.filter (fun x => x != v)).all a = xs.all a := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases hx : x=v
    · subst x
      simp [h,ih]
    · simp [hx,ih]

theorem all_false_of_mem (xs : List Nat) (a : Assignment) (v : Nat)
    (h : a v = false) (hm : v ∈ xs) : xs.all a = false := by
  induction xs with
  | nil => simp at hm
  | cons x xs ih =>
    rcases List.mem_cons.mp hm with hx|hx
    · subst x; simp [h]
    · simp [ih hx]

theorem value_subTerm (a : Assignment) (t : Term) (v : Nat) (b : Bool)
    (h : a v = b) : ((subTerm v b t).map (value a)).getD 0 = value a t := by
  unfold subTerm
  by_cases hm : v ∈ t.1
  · simp only [hm,ite_true]
    cases b with
    | false => simp [value,all_false_of_mem t.1 a v h hm]
    | true => simp [value,all_filter_true t.1 a v h]
  · simp [hm]

theorem eval_subst (p : Poly) (a : Assignment) (v : Nat) (b : Bool)
    (h : a v = b) : eval (subst p v b) a = eval p a := by
  induction p with
  | nil => rfl
  | cons t ts ih =>
    have hv := value_subTerm a t v b h
    unfold subst at *
    simp only [List.filterMap_cons]
    cases ht : subTerm v b t with
    | none =>
      simp only [ht,Option.map_none,Option.getD_none] at hv
      simp [eval,ht] at *
      omega
    | some u =>
      simp [ht] at hv
      simp only [ht,eval,List.foldr_cons] at *
      omega

-- Sort and merge equal monomials exactly. Soundness only needs the
-- sorting permutation and the equality check; no ordering assumptions.
def emit (t : Term) : Poly := if t.2=0 then [] else [t]

def combine (t : Term) : Poly → Poly
  | [] => emit t
  | u::us => if t.1=u.1 then combine (u.1,t.2+u.2) us
    else emit t ++ combine u us

def normalize (p : Poly) : Poly :=
  match p.mergeSort (fun a b => a.1 == b.1 || List.lex a.1 b.1) with
  | [] => []
  | t::ts => combine t ts

theorem eval_append (p q : Poly) (a : Assignment) :
    eval (p++q) a = eval p a + eval q a := by
  induction p with
  | nil => simp [eval]
  | cons t ts ih => simp only [List.cons_append,eval,List.foldr_cons] at *; omega

theorem eval_emit (t : Term) (a : Assignment) : eval (emit t) a = value a t := by
  unfold emit
  split
  · rename_i h; simp [value,h,eval]
  · simp [eval]

theorem eval_combine (p : Poly) (a : Assignment) (t : Term) :
    eval (combine t p) a = value a t + eval p a := by
  induction p generalizing t with
  | nil => rw [combine,eval_emit]; simp [eval]
  | cons u us ih =>
    simp only [combine]
    split
    · rename_i h
      rw [ih]
      simp only [eval,List.foldr_cons,value]
      rw [h]
      split <;> omega
    · rw [eval_append,eval_emit,ih]
      rfl

theorem eval_normalize (p : Poly) (a : Assignment) : eval (normalize p) a = eval p a := by
  have hsort : eval (p.mergeSort (fun x y => x.1 == y.1 || List.lex x.1 y.1)) a = eval p a := by
    unfold eval
    apply List.Perm.foldr_eq' (List.mergeSort_perm p _)
    intros; omega
  unfold normalize
  split
  · rename_i h
    rw [h] at hsort
    exact hsort
  · rename_i t ts h
    rw [eval_combine]
    rw [h] at hsort
    exact hsort

-- Monotone variables may be fixed without excluding a larger value.
def setVar (a : Assignment) (v : Nat) (b : Bool) : Assignment :=
  fun x => if x=v then b else a x

theorem all_set_true (xs : List Nat) (a : Assignment) (v : Nat)
    (h : xs.all a = true) : xs.all (setVar a v true) = true := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.all_cons,Bool.and_eq_true] at h ⊢
    exact ⟨by by_cases hx : x=v <;> simp [setVar,hx,h.1], ih h.2⟩

theorem all_set_false (xs : List Nat) (a : Assignment) (v : Nat)
    (h : xs.all (setVar a v false) = true) : xs.all a = true := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.all_cons,Bool.and_eq_true] at h ⊢
    have hx : x≠v := by intro he; simp [setVar,he] at h
    exact ⟨by simpa [setVar,hx] using h.1, ih h.2⟩

theorem all_set_absent (xs : List Nat) (a : Assignment) (v : Nat) (b : Bool)
    (h : v ∉ xs) : xs.all (setVar a v b) = xs.all a := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.mem_cons,not_or] at h
    have hx : x≠v := Ne.symm h.1
    simp [setVar,hx,ih h.2]

def pureTerm (v : Nat) (b : Bool) (t : Term) : Bool :=
  if v ∈ t.1 then if b then decide (0 ≤ t.2) else decide (t.2 ≤ 0) else true

def pure (p : Poly) (v : Nat) (b : Bool) : Bool := p.all (pureTerm v b)

theorem value_set_pure (a : Assignment) (t : Term) (v : Nat) (b : Bool)
    (hp : pureTerm v b t = true) : value a t ≤ value (setVar a v b) t := by
  by_cases hm : v ∈ t.1
  · cases b with
    | false =>
      have hw : t.2 ≤ 0 := by simpa [pureTerm,hm] using hp
      unfold value
      cases hnew : t.1.all (setVar a v false) with
      | true => simp [all_set_false t.1 a v hnew]
      | false => simp only [Bool.false_eq_true,ite_false]; split <;> omega
    | true =>
      have hw : 0 ≤ t.2 := by simpa [pureTerm,hm] using hp
      unfold value
      cases hold : t.1.all a with
      | true => simp [all_set_true t.1 a v hold]
      | false => simp only [Bool.false_eq_true,ite_false]; split <;> omega
  · simp [value,all_set_absent t.1 a v b hm]

theorem eval_set_pure (p : Poly) (a : Assignment) (v : Nat) (b : Bool)
    (hp : pure p v b = true) : eval p a ≤ eval p (setVar a v b) := by
  induction p with
  | nil => simp [eval]
  | cons t ts ih =>
    simp only [pure,List.all_cons,Bool.and_eq_true] at hp
    have h := value_set_pure a t v b hp.1
    have h' := ih hp.2
    simp only [eval,List.foldr_cons] at *
    omega

-- Pair relaxation: when N is a subset of T, a nonnegative amount f
-- of the negative monomial N can pay the same amount of positive T.
-- The adjusted polynomial is pointwise greater, independently of any
-- heuristic choice of capacity allocation.
def subset (N T : List Nat) : Bool := N.all (fun v => T.contains v)

theorem pair_relax (a : Assignment) (p : Poly) (N T : List Nat) (f : Int)
    (hs : subset N T = true) (hf : 0 ≤ f) :
    eval p a ≤ eval ((T,-f)::(N,f)::p) a := by
  have himp : T.all a = true → N.all a = true := by
    intro hT
    apply List.all_eq_true.mpr
    intro x hx
    have hmem : x ∈ T := by
      have := List.all_eq_true.mp hs x hx
      simpa using this
    exact List.all_eq_true.mp hT x hmem
  simp only [eval,List.foldr_cons,value]
  cases hT : T.all a with
  | false => simp only [Bool.false_eq_true,ite_false]; split <;> omega
  | true => simp [himp hT] <;> omega

-- Any untrusted search implementation may provide a certificate. A valid
-- certificate proves a bound for EVERY Boolean assignment.
inductive Cert where
  | leaf
  | split (v : Nat) (off on : Cert)
  | fixPure (v : Nat) (b : Bool) (child : Cert)
  | relaxPair (N T : List Nat) (f : Int) (child : Cert)
  deriving Repr

def check (p : Poly) (target : Int) : Cert → Bool
  | .leaf => decide (upper p ≤ target)
  | .split v off on =>
    check (normalize (subst p v false)) target off &&
      check (normalize (subst p v true)) target on
  | .fixPure v b child => pure p v b && check (normalize (subst p v b)) target child
  | .relaxPair N T f child => subset N T && decide (0 ≤ f) &&
      check (normalize ((T,-f)::(N,f)::p)) target child

theorem check_sound (c : Cert) (p : Poly) (target : Int)
    (h : check p target c = true) : ∀ a : Assignment, eval p a ≤ target := by
  induction c generalizing p with
  | leaf =>
    intro a
    have hu : upper p ≤ target := by simpa [check] using h
    exact Int.le_trans (eval_le_upper p a) hu
  | split v off on ihoff ihon =>
    intro a
    simp only [check,Bool.and_eq_true] at h
    cases hv : a v with
    | false =>
      have hb := ihoff _ h.1 a
      rw [eval_normalize,eval_subst p a v false hv] at hb
      exact hb
    | true =>
      have hb := ihon _ h.2 a
      rw [eval_normalize,eval_subst p a v true hv] at hb
      exact hb
  | fixPure v b child ih =>
    intro a
    simp only [check,Bool.and_eq_true] at h
    have hm := eval_set_pure p a v b h.1
    have hb := ih _ h.2 (setVar a v b)
    have hv : setVar a v b v = b := by simp [setVar]
    rw [eval_normalize,eval_subst p (setVar a v b) v b hv] at hb
    exact Int.le_trans hm hb

  | relaxPair N T f child ih =>
    intro a
    simp only [check,Bool.and_eq_true,decide_eq_true_eq] at h
    have hr := pair_relax a p N T f h.1.1 h.1.2
    have hb := ih _ h.2 a
    rw [eval_normalize] at hb
    exact Int.le_trans hr hb

-- Literal consecutive-block coefficient model. A singleton contributes x;
-- a nonsingleton interval of length l has weight -2 if its Boolean variable
-- is active, otherwise zero. Fuel is at least the number of remaining sites.
def varId (n i l : Nat) : Nat := (l-2)*(2*n-l+1)/2+i

def gen (n : Nat) : Nat → Nat → Nat → Nat → Poly
  | 0, _, rem, r => if rem=0 ∧ r=0 then [([],1)] else []
  | fuel+1, i, rem, r =>
    if rem=0 then if r=0 then [([],1)] else []
    else gen n fuel (i+1) (rem-1) r ++
      (List.range (min rem r - 1)).flatMap (fun j =>
        let l := j+2
        (gen n fuel (i+l) (rem-l) (r-l)).map
          (fun t => (varId n i l :: t.1, -2*t.2)))

def genPoly (n r : Nat) (sgn : Int) : Poly :=
  (gen n n 0 n r).map (fun t => (t.1,sgn*t.2))

#print axioms pair_relax
#print axioms check_sound

end CPDBBoolean147
