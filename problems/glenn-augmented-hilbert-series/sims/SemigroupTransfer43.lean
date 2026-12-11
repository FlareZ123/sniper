import Std

namespace SemigroupTransfer43

/-- Coordinatewise positive support requirements for the source squarefree face. -/
def Fits : List Bool → List Nat → Prop
  | [], [] => True
  | b::bs, z::zs => (b = true → 0 < z) ∧ Fits bs zs
  | _, _ => False

def Shift : List Bool → List Nat → List Nat
  | b::bs,z::zs => (z + b.toNat)::Shift bs zs
  | _,_ => []

def Unshift : List Bool → List Nat → List Nat
  | b::bs,z::zs => (z - b.toNat)::Unshift bs zs
  | _,_ => []

def Mass : List Nat → List Nat → Nat
  | a::as,z::zs => a*z + Mass as zs
  | _,_ => 0

def Demand (a : List Nat) (b : List Bool) : Nat := Mass a (b.map Bool.toNat)

theorem shift_fits (b : List Bool) (z : List Nat) (h : b.length = z.length) :
    Fits b (Shift b z) := by
  induction b generalizing z with
  | nil => cases z <;> simp_all [Fits,Shift]
  | cons c bs ih =>
    cases z with
    | nil => simp at h
    | cons x xs =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp only [Fits, Shift]
      constructor
      · intro hc
        subst c
        simp [Bool.toNat]
      · exact ih xs h

theorem unshift_shift (b : List Bool) (z : List Nat) (h : b.length = z.length) :
    Unshift b (Shift b z) = z := by
  induction b generalizing z with
  | nil => cases z <;> simp_all [Unshift]
  | cons c bs ih =>
    cases z with
    | nil => simp at h
    | cons x xs =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp [Shift, Unshift, ih xs h]

theorem shift_unshift (b : List Bool) (z : List Nat) (h : Fits b z) :
    Shift b (Unshift b z) = z := by
  induction b generalizing z with
  | nil => cases z <;> simp_all [Fits,Shift]
  | cons c bs ih =>
    cases z with
    | nil => simp [Fits] at h
    | cons x xs =>
      simp only [Fits] at h
      simp only [Shift,Unshift, List.cons.injEq]
      constructor
      · cases c <;> simp_all [Bool.toNat] <;> omega
      · exact ih xs h.2

theorem shift_length (b : List Bool) (z : List Nat) (h : b.length = z.length) :
    (Shift b z).length = z.length := by
  induction b generalizing z with
  | nil => cases z <;> simp_all [Shift]
  | cons c bs ih => cases z <;> simp_all [Shift]

theorem unshift_length (b : List Bool) (z : List Nat) (h : Fits b z) :
    (Unshift b z).length = z.length := by
  induction b generalizing z with
  | nil => cases z <;> simp_all [Fits,Unshift]
  | cons c bs ih => cases z <;> simp_all [Fits,Unshift]

theorem mass_shift (a : List Nat) (b : List Bool) (z : List Nat)
    (h : a.length = b.length) (h' : b.length = z.length) :
    Mass a (Shift b z) = Mass a z + Demand a b := by
  induction a generalizing b z with
  | nil => simp [Mass,Demand]
  | cons x xs ih =>
    cases b with
    | nil => simp at h
    | cons c bs =>
      cases z with
      | nil => simp at h'
      | cons y ys =>
        simp only [List.length_cons,Nat.succ.injEq] at h h'
        simp only [Shift,Mass,Demand,List.map_cons,Nat.mul_add]
        have e := ih bs ys h h'
        unfold Demand at e
        rw [e]
        omega

theorem fits_lengths (b : List Bool) (z : List Nat) (h : Fits b z) :
    b.length = z.length := by
  induction b generalizing z with
  | nil => cases z <;> simp_all [Fits]
  | cons c bs ih =>
    cases z with
    | nil => simp [Fits] at h
    | cons x xs =>
      simp only [Fits] at h
      simp only [List.length_cons, Nat.succ.injEq]
      exact ih xs h.2

/-- A direct source-level add/subtract bijection: integer targets are permitted,
    so negative residuals are not accidentally identified with zero by Nat subtraction. -/
def Fiber (a : List Nat) (n : Int) := {z : List Nat // z.length = a.length ∧ (Mass a z : Int) = n}
def RequiredFiber (a : List Nat) (b : List Bool) (n : Int) :=
    {z : List Nat // z.length = a.length ∧ (Mass a z : Int) = n ∧ Fits b z}

def liftFiber (a : List Nat) (b : List Bool) (n : Int) (h : a.length = b.length)
    (z : Fiber a (n - (Demand a b : Int))) : RequiredFiber a b n := by
  have hz : b.length = z.val.length := by rw [← h, z.property.1]
  refine ⟨Shift b z.val, ?_, ?_, shift_fits b z.val hz⟩
  · rw [shift_length b z.val hz, z.property.1]
  · rw [mass_shift a b z.val h hz, Int.natCast_add, z.property.2]
    omega

def lowerFiber (a : List Nat) (b : List Bool) (n : Int) (h : a.length = b.length)
    (z : RequiredFiber a b n) : Fiber a (n - (Demand a b : Int)) := by
  have hf := z.property.2.2
  have hz : b.length = (Unshift b z.val).length := by
    rw [unshift_length b z.val hf, z.property.1, h]
  refine ⟨Unshift b z.val, ?_, ?_⟩
  · rw [unshift_length b z.val hf, z.property.1]
  · have e := mass_shift a b (Unshift b z.val) h hz
    rw [shift_unshift b z.val hf] at e
    have e' : (Mass a z.val : Int) = (Mass a (Unshift b z.val) : Int) + (Demand a b : Int) := by exact_mod_cast e
    rw [z.property.2.1] at e'
    omega

theorem lift_lower (a : List Nat) (b : List Bool) (n : Int) (h : a.length = b.length)
    (z : RequiredFiber a b n) : liftFiber a b n h (lowerFiber a b n h z) = z := by
  apply Subtype.ext
  exact shift_unshift b z.val z.property.2.2

theorem lower_lift (a : List Nat) (b : List Bool) (n : Int) (h : a.length = b.length)
    (z : Fiber a (n - (Demand a b : Int))) : lowerFiber a b n h (liftFiber a b n h z) = z := by
  apply Subtype.ext
  exact unshift_shift b z.val (by rw [← h, z.property.1])

theorem source_face_iff (a : List Nat) (b : List Bool) (n : Int) (h : a.length = b.length) :
    Nonempty (RequiredFiber a b n) ↔ Nonempty (Fiber a (n - (Demand a b : Int))) := by
  constructor
  · intro ⟨z⟩; exact ⟨lowerFiber a b n h z⟩
  · intro ⟨z⟩; exact ⟨liftFiber a b n h z⟩

#print axioms mass_shift
#print axioms lift_lower
#print axioms lower_lift
#print axioms source_face_iff
end SemigroupTransfer43

namespace SupportCompression43

abbrev Support (α : Type) := α → Bool

def meet {α : Type} (x y : Support α) : Support α := fun a => x a && y a

def top {α : Type} : Support α := fun _ => true

def Sub {α : Type} (x y : Support α) : Prop := ∀ a, x a = true → y a = true

theorem meet_eq_left {α : Type} {x y : Support α} (h : Sub x y) : meet x y = x := by
  funext a
  cases hx : x a with
  | false => simp [meet,hx]
  | true => simp [meet,hx,h a hx]

theorem meet_sub {α : Type} {x y z : Support α} (h : Sub x z) : Sub (meet x y) z := by
  intro a ha
  have hh : x a = true := (Bool.and_eq_true_iff.mp ha).1
  exact h a hh

theorem meet_swap {α : Type} (x y z : Support α) : meet (meet x y) z = meet (meet x z) y := by
  funext a
  simp only [meet]
  cases x a <;> cases y a <;> cases z a <;> rfl

/-- Signed Euler evaluation, retaining the exact intersection as a state.
    Starting at `top` includes the empty face with weight `w top`. -/
def euler {α : Type} (rows : List (Support α)) (cap : Support α) (w : Support α → Int) : Int :=
  match rows with
  | [] => w cap
  | x::xs => euler xs cap w - euler xs (meet cap x) w

theorem euler_zero {α : Type} (rows : List (Support α)) (cap : Support α) :
    euler rows cap (fun _ => 0) = 0 := by
  induction rows generalizing cap with
  | nil => rfl
  | cons x xs ih => simp [euler, ih]

theorem euler_sub {α : Type} (rows : List (Support α)) (cap : Support α) (w v : Support α → Int) :
    euler rows cap (fun x => w x - v x) = euler rows cap w - euler rows cap v := by
  induction rows generalizing cap with
  | nil => rfl
  | cons x xs ih => simp only [euler, ih]; omega

theorem euler_neg {α : Type} (rows : List (Support α)) (cap : Support α) (w : Support α → Int) :
    euler rows cap (fun x => -w x) = -euler rows cap w := by
  induction rows generalizing cap with
  | nil => rfl
  | cons x xs ih => simp only [euler, ih]; omega

/-- If the cap is already contained in any row, toggling that row cancels
    every subset term, for ANY weight depending on exact common support. -/
theorem euler_cancel {α : Type} (rows : List (Support α)) (cap : Support α)
    (w : Support α → Int) (h : ∃ r ∈ rows, Sub cap r) : euler rows cap w = 0 := by
  induction rows generalizing cap with
  | nil => simp at h
  | cons x xs ih =>
    obtain ⟨r, hr, hs⟩ := h
    simp only [List.mem_cons] at hr
    rcases hr with he | hm
    · subst r
      rw [euler, meet_eq_left hs, Int.sub_self]
    · have h1 := ih cap ⟨r, hm, hs⟩
      have h2 := ih (meet cap x) ⟨r, hm, meet_sub hs⟩
      simp [euler,h1,h2]

theorem meet_sub_right {α : Type} (x y : Support α) : Sub (meet x y) y := by
  intro a ha
  exact (Bool.and_eq_true_iff.mp ha).2

theorem sub_trans {α : Type} {x y z : Support α} (h : Sub x y) (h' : Sub y z) : Sub x z := by
  intro a ha; exact h' a (h a ha)

/-- Strong compression: inserting a duplicate or contained support does
    not change ANY signed intersection-class evaluation, regardless of
    the other rows, weights, or the initial cap. -/
theorem dominated_insertion {α : Type} (b : Support α) (rows : List (Support α))
    (cap : Support α) (w : Support α → Int)
    (h : ∃ r ∈ rows, Sub b r) : euler (b::rows) cap w = euler rows cap w := by
  obtain ⟨r,hr,hs⟩ := h
  rw [euler, euler_cancel rows (meet cap b) w ⟨r,hr,sub_trans (meet_sub_right cap b) hs⟩, Int.sub_zero]

theorem adjacent_swap {α : Type} (x y : Support α) (rows : List (Support α))
    (cap : Support α) (w : Support α → Int) :
    euler (x::y::rows) cap w = euler (y::x::rows) cap w := by
  simp only [euler]
  rw [meet_swap cap x y]
  omega

/-- Domination can be removed at any position, without appealing to ordering
    or permutations of the factorization vertices. -/
theorem dominated_insertion_anywhere {α : Type} (pre rows : List (Support α)) (b : Support α)
    (cap : Support α) (w : Support α → Int)
    (h : ∃ r ∈ rows, Sub b r) : euler (pre ++ b::rows) cap w = euler (pre ++ rows) cap w := by
  induction pre generalizing cap with
  | nil => simpa using dominated_insertion b rows cap w h
  | cons x xs ih => simp only [List.cons_append,euler,ih]

/-- Label a generator subset by a signed finite sum, without importing
    the author's incidence proof. -/
def alt {α : Type} : List α → (List α → Int) → Int
  | [], w => w []
  | x::xs,w => alt xs w - alt xs (fun a => w (x::a))

theorem alt_zero {α : Type} (U : List α) : alt U (fun _ => 0) = 0 := by
  induction U with
  | nil => rfl
  | cons x xs ih => simp [alt,ih]

theorem alt_sub {α : Type} (U : List α) (f g : List α → Int) :
    alt U (fun a => f a - g a) = alt U f - alt U g := by
  induction U generalizing f g with
  | nil => rfl
  | cons x xs ih => simp only [alt,ih]; omega

theorem alt_empty {α : Type} (U : List α) (c : Int) : alt U (fun a => if a.isEmpty then c else 0) = c := by
  induction U with
  | nil => rfl
  | cons x xs ih =>
    simp only [alt,List.isEmpty_cons,Bool.false_eq_true,ite_false]
    rw [alt_zero,Int.sub_zero,ih]

theorem all_meet {α : Type} (A : List α) (x y : Support α) :
    A.all (meet x y) = (A.all x && A.all y) := by
  induction A with
  | nil => rfl
  | cons a as ih =>
    simp only [List.all_cons,meet] at *
    -- `meet` is deliberately left reducible when matching the induction hypothesis.
    change (x a && y a && as.all (meet x y)) = (x a && as.all x && (y a && as.all y))
    rw [ih]
    cases x a <;> cases y a <;> cases as.all x <;> cases as.all y <;> rfl

theorem all_top {α : Type} (A : List α) : A.all (top : Support α) = true := by
  induction A with
  | nil => rfl
  | cons a as ih => simp [List.all_cons,top,ih]

/-- Indicator basis: a single required generator subset survives the Euler
    recurrence exactly when it is contained in the cap but in no row. -/
theorem euler_indicator {α : Type} (rows : List (Support α)) (cap : Support α)
    (A : List α) (c : Int) :
    euler rows cap (fun x => if A.all x then c else 0) =
      if A.all cap && !(rows.any (fun r => A.all r)) then c else 0 := by
  induction rows generalizing cap with
  | nil => simp [euler]
  | cons x xs ih =>
    simp only [euler,ih,all_meet,List.any_cons]
    have calcB (p q r : Bool) :
        (if p && !r then c else 0) - (if p && q && !r then c else 0) =
          (if p && !(q || r) then c else 0) := by
      cases p <;> cases q <;> cases r <;> simp
    exact calcB (A.all cap) (A.all x) (xs.any (fun r => A.all r))

theorem interchange {α : Type} (rows : List (Support α)) (cap : Support α)
    (U : List α) (f : List α → Support α → Int) :
    euler rows cap (fun s => alt U (fun A => f A s)) =
      alt U (fun A => euler rows cap (f A)) := by
  induction U generalizing f with
  | nil => rfl
  | cons x xs ih => simp only [alt,euler_sub,ih]

def localWeight {α : Type} (U : List α) (w : List α → Int) (cap : Support α) : Int :=
  -alt U (fun A => if A.isEmpty then 0 else if A.all cap then w A else 0)

def nerve {α : Type} (rows : List (Support α)) (w : List α → Int) (A : List α) : Int :=
  if A.isEmpty then w [] else if rows.any (fun r => A.all r) then w A else 0

/-- Exact source Euler equality. The correction restores the fixed empty-face
    weight; every nonempty face with empty common support has label zero. -/
theorem weighted_transfer {α : Type} (rows : List (Support α)) (U : List α) (w : List α → Int) :
    euler rows top (localWeight U w) + w [] - localWeight U w top = alt U (nerve rows w) := by
  let f : List α → Support α → Int := fun A s => if A.isEmpty then 0 else if A.all s then w A else 0
  let g : List α → Int := fun A => if A.isEmpty then 0 else if rows.any (fun r => A.all r) then w A else 0
  let h : List α → Int := fun A => if A.isEmpty then 0 else w A
  have hf : localWeight U w = fun s => - alt U (fun A => f A s) := rfl
  rw [hf,euler_neg,interchange]
  have he : (fun A => euler rows top (f A)) = fun A => h A - g A := by
    funext A
    cases A with
    | nil => simp [f,h,g,euler_zero]
    | cons a as =>
      have hi : f (a::as) = fun s => if (a::as).all s then w (a::as) else 0 := by rfl
      rw [hi,euler_indicator,all_top]
      simp only [h,g,List.isEmpty_cons,Bool.false_eq_true,ite_false,Bool.true_and]
      cases rows.any (fun r => (a::as).all r) <;> simp
  have ht : (fun A => f A top) = h := by
    funext A
    simp only [f,h,all_top,ite_true]
  have hn : nerve rows w = fun A => g A - (if A.isEmpty then -w [] else 0) := by
    funext A; cases A <;> simp [nerve,g]
  change -alt U (fun A => euler rows top (f A)) + w [] - (-alt U (fun A => f A top)) = alt U (nerve rows w)
  rw [he,ht,hn,alt_sub,alt_sub,alt_empty]
  omega

theorem alt_filter {α : Type} (U : List α) (cap : Support α) (w : List α → Int) :
    alt U (fun A => if A.all cap then w A else 0) = alt (U.filter cap) w := by
  induction U generalizing w with
  | nil => rfl
  | cons a as ih =>
    cases ha : cap a with
    | false =>
      simp only [alt,List.all_cons,ha,Bool.false_and,Bool.false_eq_true,ite_false,List.filter_cons]
      rw [ih,alt_zero,Int.sub_zero]
    | true =>
      simp only [alt,List.all_cons,ha,Bool.true_and,List.filter_cons,ite_true]
      rw [ih,ih]

theorem alt_const {α : Type} (U : List α) (c : Int) :
    alt U (fun _ => c) = if U.isEmpty then c else 0 := by
  cases U <;> simp [alt]

theorem alt_add {α : Type} (U : List α) (f g : List α → Int) :
    alt U (fun A => f A + g A) = alt U f + alt U g := by
  induction U generalizing f g with
  | nil => rfl
  | cons a as ih => simp only [alt,ih]; omega

theorem alt_length {α : Type} (U : List α) :
    alt U (fun A => (A.length : Int)) = if U.length = 1 then -1 else 0 := by
  induction U with
  | nil => rfl
  | cons a as ih =>
    simp only [alt,List.length_cons]
    have he : (fun A : List α => ((A.length + 1 : Nat) : Int)) =
        fun A => (A.length : Int) + 1 := by
      funext A; omega
    rw [he,alt_add,alt_const]
    cases as <;> simp <;> omega

theorem augmentation {α : Type} (U : List α) (w : List α → Int) (cap : Support α) :
    localWeight U (fun A => w A + (A.length : Int)) cap =
      localWeight U w cap + (if (U.filter cap).length = 1 then 1 else 0) := by
  unfold localWeight
  have he : (fun A : List α => if A.isEmpty then (0 : Int) else if A.all cap then w A + (A.length : Int) else 0) =
    fun A : List α => (if A.isEmpty then 0 else if A.all cap then w A else 0) +
      (if A.all cap then (A.length : Int) else 0) := by
    funext A
    cases A with
    | nil => rfl
    | cons a as =>
      simp only [List.isEmpty_cons,Bool.false_eq_true,ite_false]
      cases (a::as).all cap <;> simp
  rw [he,alt_add,alt_filter,alt_length]
  split <;> omega

#print axioms augmentation
#print axioms euler_cancel
#print axioms dominated_insertion
#print axioms dominated_insertion_anywhere
#print axioms adjacent_swap
#print axioms euler_indicator
#print axioms weighted_transfer
end SupportCompression43
