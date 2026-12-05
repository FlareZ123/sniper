import Std

/- An actual F2 algebra, not merely a raw-support approximation. Lists
   represent formal sums modulo equality under every Boolean linear test.
   No assumption of associativity, a unit, or a Lie identity. -/
namespace SelectorAgent49

inductive Label where
  | root
  | sel (src dst tag : Label)
  deriving DecidableEq

def ht : Label → Nat
  | .root => 0
  | .sel s t u => 1 + max (ht s) (max (ht t) (ht u))

def pad : Nat → Label
  | 0 => .root
  | n+1 => .sel .root .root (pad n)

@[simp] theorem ht_pad (n : Nat) : ht (pad n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pad, ht, ih]; omega

def act (a b : Label) : Option Label :=
  match b with
  | .root => none
  | .sel s t _ => if a = s then some t else none

def prod (a b : Label) : Option Label :=
  if ht a < ht b then act a b else if ht b < ht a then act b a else none

theorem prod_comm (a b : Label) : prod a b = prod b a := by
  unfold prod
  by_cases h : ht a < ht b
  · have h' : ¬ ht b < ht a := by omega
    simp [h,h']
  · by_cases h' : ht b < ht a <;> simp [h,h']

theorem act_lt {a b c : Label} (h : act a b = some c) : ht c < ht b := by
  cases b with
  | root => simp [act] at h
  | sel s t u =>
    by_cases h' : a = s
    · simp [act,h'] at h
      subst c
      simp only [ht]; omega
    · simp [act,h'] at h

theorem prod_lt {a b c : Label} (h : prod a b = some c) : ht c < max (ht a) (ht b) := by
  unfold prod at h
  by_cases h' : ht a < ht b
  · simp [h'] at h
    have := act_lt h
    omega
  · by_cases h'' : ht b < ht a
    · simp [h',h''] at h
      have := act_lt h
      omega
    · simp [h',h''] at h

def fresh (n : Nat) (a b : Label) : Label := .sel a b (pad n)
theorem fresh_prod {n : Nat} {a b x : Label} (h : ht x < n) :
    prod x (fresh n a b) = if x = a then some b else none := by
  have h' : ht x < ht (fresh n a b) := by
    simp only [fresh, ht, ht_pad]; omega
  unfold prod
  rw [if_pos h']
  simp [act,fresh]

/- Linear evaluation modulo 2. Equality against all tests is exactly
   equality of the finite-support coefficient function (normalization below). -/
def ev {α : Type} (f : α → Bool) : List α → Bool
  | [] => false
  | x::xs => f x ^^ ev f xs

@[simp] theorem ev_nil {α : Type} (f : α → Bool) : ev f [] = false := rfl
@[simp] theorem ev_cons {α : Type} (f : α → Bool) (x : α) (xs : List α) :
    ev f (x::xs) = (f x ^^ ev f xs) := rfl

theorem ev_append {α : Type} (f : α → Bool) (xs ys : List α) :
    ev f (xs ++ ys) = (ev f xs ^^ ev f ys) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Bool.xor_assoc]

theorem ev_perm {α : Type} (f : α → Bool) {xs ys : List α} (h : xs.Perm ys) :
    ev f xs = ev f ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap x y zs => simp only [ev_cons]; cases f x <;> cases f y <;> cases ev f zs <;> rfl
  | trans _ _ ih ih' => exact ih.trans ih'

theorem ev_agree {α : Type} {f g : α → Bool} {xs : List α}
    (h : ∀ x ∈ xs, f x = g x) : ev f xs = ev g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp [hx, hs]

def test (a : Label) (x : Label) : Bool := decide (x = a)

theorem ev_absent (a : Label) {xs : List Label} (h : a ∉ xs) : ev (test a) xs = false := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ≠ a := fun e => h (by simp [e])
    have hs : a ∉ xs := fun e => h (by simp [e])
    simp [test,hx,ih hs]

theorem ev_nodup_mem {xs : List Label} (h : xs.Nodup) {a : Label} (ha : a ∈ xs) :
    ev (test a) xs = true := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hh := List.nodup_cons.mp h
    by_cases he : x = a
    · subst x
      simp [test, ev_absent a hh.1]
    · have hmem : a ∈ xs := by simpa [Ne.symm he] using ha
      simp [test,he,ih hh.2 hmem]

-- Cancel duplicate pairs, retaining only labels from the original list.
theorem normalize (xs : List Label) : ∃ ys : List Label, ys.Nodup ∧
    (∀ y ∈ ys, y ∈ xs) ∧ (∀ f, ev f xs = ev f ys) := by
  induction xs with
  | nil => exact ⟨[], by simp, by simp, fun _ => rfl⟩
  | cons x xs ih =>
    obtain ⟨ys,hn,hs,he⟩ := ih
    by_cases hm : x ∈ ys
    · refine ⟨ys.erase x, hn.erase x, ?_, ?_⟩
      · intro y hy
        exact List.mem_cons_of_mem _ (hs y (List.mem_of_mem_erase hy))
      · intro f
        have hp := ev_perm f (List.perm_cons_erase hm)
        simp only [ev_cons] at hp ⊢
        rw [he, hp]
        cases f x <;> cases ev f (ys.erase x) <;> rfl
    · refine ⟨x::ys, List.nodup_cons.mpr ⟨hm,hn⟩, ?_, ?_⟩
      · intro y hy
        rcases List.mem_cons.mp hy with rfl | hy
        · simp
        · exact List.mem_cons_of_mem _ (hs y hy)
      · intro f; simp [he]

def rel (xs ys : List Label) : Prop := ∀ f : Label → Bool, ev f xs = ev f ys

def vecSetoid : Setoid (List Label) where
  r := rel
  iseqv := ⟨fun _ _ => rfl, fun h f => (h f).symm, fun h h' f => (h f).trans (h' f)⟩

abbrev Vec := Quotient vecSetoid

def mk (xs : List Label) : Vec := Quotient.mk vecSetoid xs

def z : Vec := mk []
def e (a : Label) : Vec := mk [a]

theorem eq_mk {xs ys : List Label} (h : rel xs ys) : mk xs = mk ys := Quotient.sound h

def eval (f : Label → Bool) (v : Vec) : Bool := Quotient.lift (s := vecSetoid) (ev f) (fun xs ys h => (show rel xs ys from h) f) v

@[simp] theorem eval_mk (f : Label → Bool) (xs : List Label) : eval f (mk xs) = ev f xs := rfl

theorem vec_ext {v w : Vec} (h : ∀ f, eval f v = eval f w) : v = w := by
  induction v, w using Quotient.inductionOn₂ with
  | _ xs ys => exact eq_mk h

def plus (v w : Vec) : Vec := Quotient.liftOn₂ v w (fun xs ys => mk (xs++ys)) (by
  intro xs ys xs' ys' h h'
  apply eq_mk
  intro f
  simp only [ev_append]
  change rel xs xs' at h
  change rel ys ys' at h'
  rw [h f, h' f])

@[simp] theorem plus_mk (xs ys : List Label) : plus (mk xs) (mk ys) = mk (xs++ys) := rfl
@[simp] theorem eval_plus (f : Label → Bool) (v w : Vec) : eval f (plus v w) = (eval f v ^^ eval f w) := by
  induction v, w using Quotient.inductionOn₂ with
  | _ xs ys => exact ev_append f xs ys

@[simp] theorem plus_zero (v : Vec) : plus v z = v := by
  apply vec_ext; intro f; simp [z]
@[simp] theorem zero_plus (v : Vec) : plus z v = v := by
  apply vec_ext; intro f; simp [z]
@[simp] theorem plus_self (v : Vec) : plus v v = z := by
  apply vec_ext; intro f; simp [z]
theorem plus_comm (v w : Vec) : plus v w = plus w v := by
  apply vec_ext; intro f; simp [Bool.xor_comm]
theorem plus_assoc (u v w : Vec) : plus (plus u v) w = plus u (plus v w) := by
  apply vec_ext; intro f; simp [Bool.xor_assoc]

-- Explicit F2 scalar action: 0 acts by zero, 1 by the identity.
def scale (b : Bool) (v : Vec) : Vec := if b then v else z

theorem scale_add (a b : Bool) (v : Vec) : scale (a ^^ b) v = plus (scale a v) (scale b v) := by
  cases a <;> cases b <;> simp [scale]
theorem scale_mul (a b : Bool) (v : Vec) : scale (a && b) v = scale a (scale b v) := by
  cases a <;> cases b <;> simp [scale]
theorem scale_plus (a : Bool) (v w : Vec) : scale a (plus v w) = plus (scale a v) (scale a w) := by
  cases a <;> simp [scale]

-- Raw multiplication and exact linearity on the quotient.
def raw (xs ys : List Label) : List Label := xs.flatMap (fun x => ys.filterMap (prod x))
def optEval (f : Label → Bool) : Option Label → Bool
  | none => false
  | some x => f x

theorem ev_filterMap (f : Label → Bool) (g : Label → Option Label) (ys : List Label) :
    ev f (ys.filterMap g) = ev (fun y => optEval f (g y)) ys := by
  induction ys with
  | nil => rfl
  | cons y ys ih =>
    cases h : g y <;> simp [List.filterMap_cons, h, ih, optEval]

theorem ev_raw (f : Label → Bool) (xs ys : List Label) :
    ev f (raw xs ys) = ev (fun x => ev (fun y => optEval f (prod x y)) ys) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change ev f (ys.filterMap (prod x) ++ raw xs ys) = _
    simp [ev_append, ev_filterMap, ih]

theorem ev_interchange (f : Label → Label → Bool) (xs ys : List Label) :
    ev (fun x => ev (f x) ys) xs = ev (fun y => ev (fun x => f x y) xs) ys := by
  have ev_xor : ∀ (g h : Label → Bool) (l : List Label),
      ev (fun x => g x ^^ h x) l = (ev g l ^^ ev h l) := by
    intro g h l
    induction l with
    | nil => rfl
    | cons x l ih =>
      simp only [ev_cons, ih]
      cases g x <;> cases h x <;> cases ev g l <;> cases ev h l <;> rfl
  induction xs with
  | nil =>
    induction ys with
    | nil => rfl
    | cons y ys ih =>
      change false = (false ^^ ev (fun _ : Label => false) ys)
      change false = ev (fun _ : Label => false) ys at ih
      simpa using ih
  | cons x xs ih => simp only [ev_cons, ih, ev_xor]

theorem ev_raw_comm (f : Label → Bool) (xs ys : List Label) : ev f (raw xs ys) = ev f (raw ys xs) := by
  rw [ev_raw, ev_raw, ev_interchange]
  apply ev_agree
  intro y _
  apply ev_agree
  intro x _
  rw [prod_comm x y]

def mul (v w : Vec) : Vec := Quotient.liftOn₂ v w (fun xs ys => mk (raw xs ys)) (by
  intro xs ys xs' ys' h h'
  apply eq_mk
  intro f
  calc
    ev f (raw xs ys) = ev f (raw xs' ys) := by rw [ev_raw,ev_raw]; exact h _
    _ = ev f (raw xs' ys') := by
      rw [ev_raw_comm f xs' ys, ev_raw_comm f xs' ys', ev_raw, ev_raw]
      exact h' _)

@[simp] theorem mul_mk (xs ys : List Label) : mul (mk xs) (mk ys) = mk (raw xs ys) := rfl

theorem mul_comm (v w : Vec) : mul v w = mul w v := by
  induction v, w using Quotient.inductionOn₂ with
  | _ xs ys => exact eq_mk (fun f => ev_raw_comm f xs ys)

theorem mul_left_add (u v w : Vec) : mul (plus u v) w = plus (mul u w) (mul v w) := by
  induction u using Quotient.inductionOn with
  | _ xs =>
    induction v using Quotient.inductionOn with
    | _ ys =>
      induction w using Quotient.inductionOn with
      | _ zs =>
        change mul (plus (mk xs) (mk ys)) (mk zs) = _
        change mul (plus (mk xs) (mk ys)) (mk zs) = plus (mul (mk xs) (mk zs)) (mul (mk ys) (mk zs))
        simp only [plus_mk, mul_mk, raw, List.flatMap_append]

theorem mul_right_add (u v w : Vec) : mul u (plus v w) = plus (mul u v) (mul u w) := by
  rw [mul_comm u (plus v w), mul_left_add, mul_comm v u, mul_comm w u]

@[simp] theorem zero_mul (v : Vec) : mul z v = z := by
  induction v using Quotient.inductionOn with
  | _ xs => rfl
@[simp] theorem mul_zero (v : Vec) : mul v z = z := by rw [mul_comm, zero_mul]

theorem mul_scale (a : Bool) (v w : Vec) : mul (scale a v) w = scale a (mul v w) := by
  cases a <;> simp [scale]
theorem mul_scale_right (a : Bool) (v w : Vec) : mul v (scale a w) = scale a (mul v w) := by
  rw [mul_comm v (scale a w), mul_scale, mul_comm w v]

-- Height-bounded subspaces, all finite as sets.
def small (n : Nat) (xs : List Label) : Prop := ∀ a ∈ xs, ht a < n
def Below (n : Nat) (v : Vec) : Prop := ∃ xs : List Label, small n xs ∧ v = mk xs

theorem below_mono {n m : Nat} {v : Vec} (hnm : n ≤ m) (h : Below n v) : Below m v := by
  obtain ⟨xs,hs,rfl⟩ := h
  exact ⟨xs,fun a ha => Nat.lt_of_lt_of_le (hs a ha) hnm,rfl⟩

@[simp] theorem below_z (n : Nat) : Below n z := ⟨[],by simp [small],rfl⟩
theorem below_zero {v : Vec} (h : Below 0 v) : v = z := by
  obtain ⟨xs,hs,rfl⟩ := h
  cases xs with
  | nil => rfl
  | cons x xs => have h := hs x (by simp); omega

def bound : List Label → Nat
  | [] => 0
  | x::xs => max (ht x+1) (bound xs)
theorem small_bound (xs : List Label) : small (bound xs) xs := by
  induction xs with
  | nil => simp [small]
  | cons x xs ih =>
    intro a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · simp only [bound]; omega
    · have h := ih a ha
      simp only [bound]; omega

theorem exists_below (v : Vec) : ∃ n, Below n v := by
  induction v using Quotient.inductionOn with
  | _ xs => exact ⟨bound xs,xs,small_bound xs,rfl⟩

theorem below_plus {n : Nat} {v w : Vec} (hv : Below n v) (hw : Below n w) : Below n (plus v w) := by
  obtain ⟨xs,hx,rfl⟩ := hv
  obtain ⟨ys,hy,rfl⟩ := hw
  refine ⟨xs++ys,?_,rfl⟩
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · exact hx a h
  · exact hy a h

theorem below_scale {n : Nat} {v : Vec} (h : Below n v) (a : Bool) : Below n (scale a v) := by
  cases a <;> simp [scale,h]

theorem raw_lowers {n : Nat} {xs ys : List Label} (hx : small (n+1) xs) (hy : small (n+1) ys) : small n (raw xs ys) := by
  intro a ha
  simp only [raw, List.mem_flatMap, List.mem_filterMap] at ha
  obtain ⟨x,hx',y,hy',hp⟩ := ha
  have h1 := hx x hx'
  have h2 := hy y hy'
  have h3 := prod_lt hp
  omega

theorem below_mul_lowers {n : Nat} {v w : Vec} (hv : Below (n+1) v) (hw : Below (n+1) w) : Below n (mul v w) := by
  obtain ⟨xs,hx,rfl⟩ := hv
  obtain ⟨ys,hy,rfl⟩ := hw
  exact ⟨raw xs ys,raw_lowers hx hy,rfl⟩

theorem below_mul {n : Nat} {v w : Vec} (hv : Below n v) (hw : Below n w) : Below n (mul v w) := by
  have h : n ≤ n+1 := by omega
  exact below_mul_lowers (below_mono h hv) (below_mono h hw)

def labels : Nat → List Label
  | 0 => []
  | n+1 => .root :: (labels n).flatMap (fun x =>
       (labels n).flatMap (fun y => (labels n).map (fun u => Label.sel x y u)))

theorem mem_labels (n : Nat) (a : Label) : a ∈ labels n ↔ ht a < n := by
  induction n generalizing a with
  | zero => simp [labels]
  | succ n ih =>
    cases a with
    | root => simp [labels,ht]
    | sel s t u =>
      simp only [labels,List.mem_cons,Label.sel.injEq,reduceCtorEq,false_or,
        List.mem_flatMap,List.mem_map,ht]
      constructor
      · rintro ⟨a,ha,b,hb,c,hc,h⟩
        rcases h with ⟨rfl,rfl,rfl⟩
        have h1 := (ih _).mp ha
        have h2 := (ih _).mp hb
        have h3 := (ih _).mp hc
        omega
      · intro h
        have h1 : ht s < n := by omega
        have h2 : ht t < n := by omega
        have h3 : ht u < n := by omega
        exact ⟨s,(ih s).mpr h1,t,(ih t).mpr h2,u,(ih u).mpr h3,rfl,rfl,rfl⟩

def powers : List Label → List (List Label)
  | [] => [[]]
  | a::as => powers as ++ (powers as).map (fun xs => a::xs)

theorem nodup_in_powers (ys xs : List Label) (hn : xs.Nodup) (hs : ∀ a ∈ xs, a ∈ ys) :
    ∃ ws ∈ powers ys, xs.Perm ws := by
  induction ys generalizing xs with
  | nil =>
    cases xs with
    | nil => exact ⟨[],by simp [powers],List.Perm.refl _⟩
    | cons x xs => have h := hs x (by simp); simp at h
  | cons y ys ih =>
    by_cases h : y ∈ xs
    · have hsub : ∀ a ∈ xs.erase y, a ∈ ys := by
        intro a ha
        obtain ⟨hne,hmem⟩ := hn.mem_erase_iff.mp ha
        rcases List.mem_cons.mp (hs a hmem) with he | hm
        · exact False.elim (hne he)
        · exact hm
      obtain ⟨ws,hw,hperm⟩ := ih (xs.erase y) (hn.erase y) hsub
      refine ⟨y::ws,?_,(List.perm_cons_erase h).trans (hperm.cons y)⟩
      exact List.mem_append_right _ (List.mem_map_of_mem hw)
    · have hsub : ∀ a ∈ xs, a ∈ ys := by
        intro a ha
        rcases List.mem_cons.mp (hs a ha) with he | hm
        · subst a; exact False.elim (h ha)
        · exact hm
      obtain ⟨ws,hw,hperm⟩ := ih xs hn hsub
      exact ⟨ws,List.mem_append_left _ hw,hperm⟩

def stage (n : Nat) : List Vec := (powers (labels n)).map mk

theorem stage_covers {n : Nat} {v : Vec} (h : Below n v) : v ∈ stage n := by
  obtain ⟨xs,hx,rfl⟩ := h
  obtain ⟨ys,hn,hs,he⟩ := normalize xs
  have hsub : ∀ a ∈ ys, a ∈ labels n := by
    intro a ha
    exact (mem_labels n a).mpr (hx a (hs a ha))
  obtain ⟨ws,hw,hp⟩ := nodup_in_powers (labels n) ys hn hsub
  have heq : mk xs = mk ws := eq_mk (fun f => (he f).trans (ev_perm f hp))
  rw [heq]
  exact List.mem_map_of_mem hw

theorem finite_set_bounded (vs : List Vec) : ∃ n, ∀ v ∈ vs, Below n v := by
  induction vs with
  | nil => exact ⟨0,by simp⟩
  | cons v vs ih =>
    obtain ⟨m,hm⟩ := exists_below v
    obtain ⟨n,hn⟩ := ih
    refine ⟨max m n,?_⟩
    intro w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · exact below_mono (Nat.le_max_left _ _) hm
    · exact below_mono (Nat.le_max_right _ _) (hn w hw)

-- Local finiteness is expressed as finite-list enumeration of a subalgebra
-- containing any finite list of generators, not merely a bounded height.
def LocallyFinite : Prop := ∀ vs : List Vec, ∃ S : Vec → Prop, ∃ l : List Vec,
  (∀ v ∈ vs, S v) ∧ (∀ v, S v → v ∈ l) ∧ S z ∧
  (∀ x y, S x → S y → S (plus x y)) ∧
  (∀ a x, S x → S (scale a x)) ∧ (∀ x y, S x → S y → S (mul x y))

theorem locally_finite : LocallyFinite := by
  intro vs
  obtain ⟨n,hn⟩ := finite_set_bounded vs
  exact ⟨Below n,stage n,hn,fun v hv => stage_covers hv,below_z n,
    fun _ _ h h' => below_plus h h',fun a _ h => below_scale h a,
    fun _ _ h h' => below_mul h h'⟩

-- Exact coordinate extraction on the quotient.
theorem e_nonzero (a : Label) : e a ≠ z := by
  intro h
  have h' := congrArg (eval (test a)) h
  simp [e,z,test] at h'

theorem e_injective : Function.Injective e := by
  intro a b h
  have h' := congrArg (eval (test a)) h
  by_cases hn : a = b
  · exact hn
  · have hn' : b ≠ a := Ne.symm hn
    simp [e,test,hn'] at h'

theorem infinite_injection : Function.Injective (fun n => e (pad n)) := by
  intro m n h
  have hp := congrArg ht (e_injective h)
  simpa using hp

theorem nonzero_coord (v : Vec) (h : v ≠ z) : ∃ a : Label, eval (test a) v = true := by
  induction v using Quotient.inductionOn with
  | _ xs =>
    obtain ⟨ys,hn,_,he⟩ := normalize xs
    have hne : ys ≠ [] := by
      intro hy
      apply h
      change mk xs = z
      apply eq_mk
      intro f
      simpa [hy] using he f
    obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil ys hne
    exact ⟨a,(he (test a)).trans (ev_nodup_mem hn ha)⟩

theorem ev_and_const (f : Label → Bool) (xs : List Label) (b : Bool) :
    ev (fun a => f a && b) xs = (ev f xs && b) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [ev_cons,ih]
    cases b <;> cases f x <;> cases ev f xs <;> rfl

theorem extract_eval {n : Nat} {xs : List Label} (h : small n xs) (a b : Label) (f : Label → Bool) :
    ev f (raw xs [fresh n a b]) = (ev (test a) xs && f b) := by
  rw [ev_raw, ← ev_and_const]
  apply ev_agree
  intro x hx
  simp only [ev_cons,ev_nil,Bool.xor_false]
  rw [fresh_prod (h x hx)]
  by_cases he : x = a <;> simp [he,test,optEval]

theorem extract (v : Vec) (h : v ≠ z) (b : Label) : ∃ w : Vec, mul v w = e b := by
  obtain ⟨a,ha⟩ := nonzero_coord v h
  obtain ⟨n,xs,hx,rfl⟩ := exists_below v
  refine ⟨e (fresh n a b),?_⟩
  apply vec_ext; intro f
  change ev f (raw xs [fresh n a b]) = ev f [b]
  rw [extract_eval hx]
  change ev (test a) xs = true at ha
  simp [ha]

-- An ideal is an additive F2-subspace closed under multiplication by arbitrary
-- ambient elements. In a commutative algebra the one-sided condition suffices.
def Ideal (I : Vec → Prop) : Prop := I z ∧ (∀ x y, I x → I y → I (plus x y)) ∧
  (∀ a x, I x → I (scale a x)) ∧ (∀ x y, I x → I (mul x y))

theorem ideal_all (I : Vec → Prop) (hI : Ideal I) (h : ∃ v, I v ∧ v ≠ z) : ∀ v, I v := by
  obtain ⟨v,hv,hne⟩ := h
  have hb : ∀ b, I (e b) := by
    intro b
    obtain ⟨w,hw⟩ := extract v hne b
    rw [← hw]
    exact hI.2.2.2 v w hv
  have hl : ∀ xs : List Label, I (mk xs) := by
    intro xs
    induction xs with
    | nil => exact hI.1
    | cons x xs ih =>
      change I (plus (e x) (mk xs))
      exact hI.2.1 _ _ (hb x) ih
  intro w
  induction w using Quotient.inductionOn with
  | _ xs => exact hl xs

theorem nonzero_multiplication : ∃ x y : Vec, mul x y ≠ z := by
  obtain ⟨w,hw⟩ := extract (e .root) (e_nonzero .root) .root
  refine ⟨e .root,w,?_⟩
  rw [hw]
  exact e_nonzero .root

def Simple : Prop := (∃ x y, mul x y ≠ z) ∧ ∀ I, Ideal I → (∃ v, I v ∧ v ≠ z) → ∀ v, I v

theorem simple : Simple := ⟨nonzero_multiplication,ideal_all⟩


-- A square is the F2-linear span of all products. Explicitly includes zero
-- and is closed under addition; scalars 0,1 add no additional closure.
inductive Square {Q : Type} (qz : Q) (qa qm : Q → Q → Q) : Q → Prop where
  | zero : Square qz qa qm qz
  | prod (x y : Q) : Square qz qa qm (qm x y)
  | add {x y : Q} : Square qz qa qm x → Square qz qa qm y → Square qz qa qm (qa x y)

def QIdeal {Q : Type} (qz : Q) (qa qm : Q → Q → Q) (I : Q → Prop) : Prop :=
  I qz ∧ (∀ x y, I x → I y → I (qa x y)) ∧
  (∀ x y, I x → I (qm x y)) ∧ (∀ x y, I x → I (qm y x))

def QSimple {Q : Type} (qz : Q) (qa qm : Q → Q → Q) : Prop :=
  (∃ x y, qm x y ≠ qz) ∧
  ∀ I, QIdeal qz qa qm I → (∃ x, I x ∧ x ≠ qz) → ∀ x, I x

theorem simple_perfect {Q : Type} {qz : Q} {qa qm : Q → Q → Q}
    (h : QSimple qz qa qm) : ∀ q, Square qz qa qm q := by
  obtain ⟨⟨x,y,hxy⟩,hs⟩ := h
  apply hs (Square qz qa qm)
  · exact ⟨Square.zero,fun _ _ h h' => Square.add h h',
      fun x y _ => Square.prod x y,fun x y _ => Square.prod y x⟩
  · exact ⟨qm x y,Square.prod x y,hxy⟩

-- All homomorphisms from arbitrary (possibly infinite) subalgebras, written
-- as total functions on Vec with preservation required only on the domain.
-- Any actual function on a subtype extends this way by qz outside it.
def SectionMap {Q : Type} (qz : Q) (qa qm : Q → Q → Q)
    (S : Vec → Prop) (f : Vec → Q) : Prop :=
  S z ∧ (∀ x y, S x → S y → S (plus x y)) ∧
  (∀ x y, S x → S y → S (mul x y)) ∧ f z = qz ∧
  (∀ x y, S x → S y → f (plus x y) = qa (f x) (f y)) ∧
  (∀ x y, S x → S y → f (mul x y) = qm (f x) (f y)) ∧
  (∀ q : Q, ∃ v, S v ∧ f v = q)

def BoundedSurj {Q : Type} (S : Vec → Prop) (f : Vec → Q) (n : Nat) : Prop :=
  ∀ q : Q, ∃ v, S v ∧ Below n v ∧ f v = q

theorem finite_lifts {Q : Type} {S : Vec → Prop} {f : Vec → Q}
    (surj : ∀ q : Q, ∃ v, S v ∧ f v = q) (l : List Q) :
    ∃ n, ∀ q ∈ l, ∃ v, S v ∧ Below n v ∧ f v = q := by
  induction l with
  | nil => exact ⟨0,by simp⟩
  | cons q l ih =>
    obtain ⟨v,hv,he⟩ := surj q
    obtain ⟨m,hm⟩ := exists_below v
    obtain ⟨n,hn⟩ := ih
    refine ⟨max m n,?_⟩
    intro q' hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact ⟨v,hv,below_mono (Nat.le_max_left _ _) hm,he⟩
    · obtain ⟨w,hw,hb,hf⟩ := hn q' hq
      exact ⟨w,hw,below_mono (Nat.le_max_right _ _) hb,hf⟩

theorem finite_bounded_surj {Q : Type} {S : Vec → Prop} {f : Vec → Q}
    (surj : ∀ q : Q, ∃ v, S v ∧ f v = q) (l : List Q) (finite : ∀ q : Q, q ∈ l) :
    ∃ n, BoundedSurj S f n := by
  obtain ⟨n,hn⟩ := finite_lifts surj l
  exact ⟨n,fun q => hn q (finite q)⟩

theorem square_lift {Q : Type} {qz : Q} {qa qm : Q → Q → Q}
    {S : Vec → Prop} {f : Vec → Q} (h : SectionMap qz qa qm S f)
    {n : Nat} (hs : BoundedSurj S f (n+1)) {q : Q} (hq : Square qz qa qm q) :
    ∃ v, S v ∧ Below n v ∧ f v = q := by
  rcases h with ⟨hz,ha,hm,hfz,hfa,hfm,_⟩
  induction hq with
  | zero => exact ⟨z,hz,below_z n,hfz⟩
  | prod x y =>
    obtain ⟨v,hv,hvb,hvf⟩ := hs x
    obtain ⟨w,hw,hwb,hwf⟩ := hs y
    refine ⟨mul v w,hm v w hv hw,below_mul_lowers hvb hwb,?_⟩
    rw [hfm v w hv hw,hvf,hwf]
  | add hx hy ihx ihy =>
    obtain ⟨v,hv,hvb,hvf⟩ := ihx
    obtain ⟨w,hw,hwb,hwf⟩ := ihy
    refine ⟨plus v w,ha v w hv hw,below_plus hvb hwb,?_⟩
    rw [hfa v w hv hw,hvf,hwf]

theorem finite_perfect_section_trivial {Q : Type} {qz : Q} {qa qm : Q → Q → Q}
    {S : Vec → Prop} {f : Vec → Q} (h : SectionMap qz qa qm S f)
    (perfect : ∀ q, Square qz qa qm q) (l : List Q) (finite : ∀ q : Q, q ∈ l) :
    ∀ q : Q, q = qz := by
  obtain ⟨n,hn⟩ := finite_bounded_surj h.2.2.2.2.2.2 l finite
  have descend : ∀ k : Nat, BoundedSurj S f k → ∀ q : Q, q = qz := by
    intro k
    induction k with
    | zero =>
      intro hk q
      obtain ⟨v,_,hb,hf⟩ := hk q
      rw [below_zero hb] at hf
      exact hf.symm.trans h.2.2.2.1
    | succ k ih =>
      intro hk
      apply ih
      intro q
      exact square_lift h hk (perfect q)
  exact descend n hn

theorem no_finite_simple_section {Q : Type} {qz : Q} {qa qm : Q → Q → Q}
    {S : Vec → Prop} {f : Vec → Q} (h : SectionMap qz qa qm S f)
    (l : List Q) (finite : ∀ q : Q, q ∈ l) : ¬ QSimple qz qa qm := by
  intro hsimple
  have htriv := finite_perfect_section_trivial h (simple_perfect hsimple) l finite
  obtain ⟨x,y,hxy⟩ := hsimple.1
  exact hxy (htriv (qm x y))

-- Source-facing bundle: an F2-vector space with a single bilinear operation.
-- Bool with XOR, AND, false and true is the field of two elements.
structure F2Algebra where
  Carrier : Type
  zero : Carrier
  add : Carrier → Carrier → Carrier
  smul : Bool → Carrier → Carrier
  mul : Carrier → Carrier → Carrier
  add_zero : ∀ x, add x zero = x
  zero_add : ∀ x, add zero x = x
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_self : ∀ x, add x x = zero
  smul_zero : ∀ x, smul false x = zero
  smul_one : ∀ x, smul true x = x
  smul_add : ∀ b x y, smul b (add x y) = add (smul b x) (smul b y)
  add_smul : ∀ a b x, smul (a ^^ b) x = add (smul a x) (smul b x)
  mul_smul : ∀ a b x, smul (a && b) x = smul a (smul b x)
  smul_z : ∀ a, smul a zero = zero
  left_distrib : ∀ x y z, mul (add x y) z = add (mul x z) (mul y z)
  right_distrib : ∀ x y z, mul x (add y z) = add (mul x y) (mul x z)
  mul_left_scale : ∀ a x y, mul (smul a x) y = smul a (mul x y)
  mul_right_scale : ∀ a x y, mul x (smul a y) = smul a (mul x y)

def algebra : F2Algebra where
  Carrier := Vec
  zero := z
  add := plus
  smul := scale
  mul := mul
  add_zero := plus_zero
  zero_add := zero_plus
  add_comm := plus_comm
  add_assoc := plus_assoc
  add_self := plus_self
  smul_zero := fun _ => rfl
  smul_one := fun _ => rfl
  smul_add := scale_plus
  add_smul := scale_add
  mul_smul := scale_mul
  smul_z := fun a => by cases a <;> rfl
  left_distrib := mul_left_add
  right_distrib := mul_right_add
  mul_left_scale := mul_scale
  mul_right_scale := mul_scale_right

namespace F2Algebra

def IsSubalgebra (A : F2Algebra) (S : A.Carrier → Prop) : Prop :=
  S A.zero ∧ (∀ x y, S x → S y → S (A.add x y)) ∧
  (∀ b x, S x → S (A.smul b x)) ∧ (∀ x y, S x → S y → S (A.mul x y))

def IsIdeal (A : F2Algebra) (I : A.Carrier → Prop) : Prop :=
  I A.zero ∧ (∀ x y, I x → I y → I (A.add x y)) ∧
  (∀ b x, I x → I (A.smul b x)) ∧
  (∀ x y, I x → I (A.mul x y)) ∧ (∀ x y, I x → I (A.mul y x))

def IsSimple (A : F2Algebra) : Prop := (∃ x y, A.mul x y ≠ A.zero) ∧
  ∀ I, A.IsIdeal I → (∃ x, I x ∧ x ≠ A.zero) → ∀ x, I x

def IsLocallyFinite (A : F2Algebra) : Prop := ∀ xs : List A.Carrier,
  ∃ S : A.Carrier → Prop, ∃ l : List A.Carrier,
  (∀ x ∈ xs, S x) ∧ (∀ x, S x → x ∈ l) ∧ A.IsSubalgebra S

def IsInfinite (A : F2Algebra) : Prop := ∃ g : Nat → A.Carrier, Function.Injective g

def IsFinite (A : F2Algebra) : Prop := ∃ l : List A.Carrier, ∀ x, x ∈ l

def IsSection (A Q : F2Algebra) : Prop := ∃ S : A.Carrier → Prop,
  A.IsSubalgebra S ∧ ∃ f : A.Carrier → Q.Carrier,
  f A.zero = Q.zero ∧
  (∀ x y, S x → S y → f (A.add x y) = Q.add (f x) (f y)) ∧
  (∀ b x, S x → f (A.smul b x) = Q.smul b (f x)) ∧
  (∀ x y, S x → S y → f (A.mul x y) = Q.mul (f x) (f y)) ∧
  (∀ q, ∃ x, S x ∧ f x = q)

-- Scalar closure of an F2 additive subgroup is automatic.
theorem qsimple_of_simple (Q : F2Algebra) (h : Q.IsSimple) :
    QSimple Q.zero Q.add Q.mul := by
  refine ⟨h.1,?_⟩
  intro I hI hn
  apply h.2 I _ hn
  refine ⟨hI.1,hI.2.1,?_,hI.2.2.1,hI.2.2.2⟩
  intro b x hx
  cases b
  · rw [Q.smul_zero]; exact hI.1
  · rw [Q.smul_one]; exact hx

end F2Algebra

-- A literal complete counterexample to Problem 4 at the level of these
-- bundled elementary F2 algebra definitions; no finite section is simple.
theorem problem4_counterexample : ∃ A : F2Algebra,
    A.IsInfinite ∧ A.IsLocallyFinite ∧ A.IsSimple ∧
    (∀ x y, A.mul x y = A.mul y x) ∧
    (∀ Q : F2Algebra, Q.IsFinite → A.IsSection Q → ¬ Q.IsSimple) := by
  refine ⟨algebra,⟨fun n => e (pad n),infinite_injection⟩,locally_finite,?_,mul_comm,?_⟩
  · refine ⟨nonzero_multiplication,?_⟩
    intro I hI hne
    exact ideal_all I ⟨hI.1,hI.2.1,hI.2.2.1,hI.2.2.2.1⟩ hne
  · intro Q hfin hsec hsimple
    obtain ⟨l,hl⟩ := hfin
    obtain ⟨S,hS,f,hz,ha,_,hm,hs⟩ := hsec
    have hmap : SectionMap Q.zero Q.add Q.mul S f :=
      ⟨hS.1,hS.2.1,hS.2.2.2,hz,ha,hm,hs⟩
    exact no_finite_simple_section hmap l hl (Q.qsimple_of_simple hsimple)

#print axioms problem4_counterexample
#print axioms no_finite_simple_section
#print axioms locally_finite
#print axioms simple
#print axioms mul_left_add
#print axioms normalize

end SelectorAgent49
