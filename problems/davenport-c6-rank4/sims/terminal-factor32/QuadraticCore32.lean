import Std

namespace Davenport32

abbrev F := Fin 5

theorem fAddAssoc : ∀ a b c : F, (a+b)+c = a+(b+c) := by decide
theorem fMulAssoc : ∀ a b c : F, (a*b)*c = a*(b*c) := by decide
theorem fAddMul : ∀ a b c : F, (a+b)*c = a*c+b*c := by decide
theorem fMulAdd : ∀ a b c : F, a*(b+c) = a*b+a*c := by decide
theorem fAddSwap : ∀ a b c d : F, (a+b)+(c+d) = (a+c)+(b+d) := by decide
theorem fZeroAdd : ∀ a : F, 0+a = a := by decide
theorem fAddZero : ∀ a : F, a+0 = a := by decide
theorem fZeroMul : ∀ a : F, 0*a = 0 := by decide
theorem fMulZero : ∀ a : F, a*0 = 0 := by decide

theorem fMix (a b x u v s t : F) :
    (u*a+v*b)*x+(u*s+v*t) = u*(a*x+s)+v*(b*x+t) := by
  rw [fAddMul, fMulAssoc, fMulAssoc, fAddSwap, ← fMulAdd, ← fMulAdd]

-- A division-free pivot cancellation; all arithmetic really is in Fin 5.
theorem fCancel : ∀ a b x y z : F,
    b*y+(0-a)*z = b*(a*x+y)+(0-a)*(b*x+z) := by decide

def dot : List F → List F → F
  | a::as, x::xs => a*x + dot as xs
  | _, _ => 0

def combine (u v : F) (as bs : List F) : List F :=
  match as with
  | [] => bs.map (fun b => v*b)
  | a::as => match bs with
    | [] => (a::as).map (fun c => u*c)
    | b::bs => (u*a+v*b) :: combine u v as bs
termination_by structural as

@[simp] theorem dotNilLeft (xs : List F) : dot [] xs = 0 := by cases xs <;> rfl
@[simp] theorem dotNilRight (as : List F) : dot as [] = 0 := by cases as <;> rfl

theorem dotScale (u : F) (as xs : List F) :
    dot (as.map (fun a => u*a)) xs = u*dot as xs := by
  induction xs generalizing as with
  | nil => simp [fMulZero]
  | cons x xs ih =>
    cases as with
    | nil => simp [fMulZero]
    | cons a as =>
      simp only [List.map_cons, dot, ih]
      rw [fMulAssoc, ← fMulAdd]

theorem dotCombine (u v : F) (as bs xs : List F) :
    dot (combine u v as bs) xs = u*dot as xs+v*dot bs xs := by
  induction xs generalizing as bs with
  | nil => simp [fMulZero]
  | cons x xs ih =>
    cases as <;> cases bs
    · simp [combine, fMulZero]
    · rename_i b bs
      change dot ((b::bs).map (fun c => v*c)) (x::xs) = u*0+v*dot (b::bs) (x::xs)
      rw [dotScale, fMulZero, fZeroAdd]
    · rename_i a as
      change dot ((a::as).map (fun c => u*c)) (x::xs) = u*dot (a::as) (x::xs)+v*0
      rw [dotScale, fMulZero, fAddZero]
    · rename_i a as b bs
      simp only [combine, dot, ih]
      exact fMix a b x u v (dot as xs) (dot bs xs)

def head (as : List F) : F := as.headD 0

theorem dotCons (as : List F) (x : F) (xs : List F) :
    dot as (x::xs) = head as*x+dot as.tail xs := by
  cases as with
  | nil => simp [dot, head, fZeroMul]
  | cons a as => rfl

structure Row where
  a : List F
  b : F
  deriving Repr, DecidableEq

def Holds (r : Row) (x : List F) : Prop := dot r.a x = r.b

def elimRow (p r : Row) : Row :=
  ⟨combine (head p.a) (0-head r.a) r.a.tail p.a.tail,
    head p.a*r.b+(0-head r.a)*p.b⟩

theorem elimRowSound (p r : Row) (x : F) (xs : List F)
    (hp : Holds p (x::xs)) (hr : Holds r (x::xs)) : Holds (elimRow p r) xs := by
  unfold Holds elimRow at *
  rw [dotCombine, ← hp, ← hr, dotCons r.a, dotCons p.a]
  exact fCancel (head r.a) (head p.a) x (dot r.a.tail xs) (dot p.a.tail xs)

def dropRow (r : Row) : Row := ⟨r.a.tail,r.b⟩

theorem dropRowSound (r : Row) (x : F) (xs : List F) (h0 : head r.a = 0)
    (hr : Holds r (x::xs)) : Holds (dropRow r) xs := by
  unfold Holds dropRow at *
  rw [dotCons, h0, fZeroMul, fZeroAdd] at hr
  exact hr

def pivot : List Row → Option Row
  | [] => none
  | r::rs => if head r.a = 0 then pivot rs else some r

theorem pivotSomeMem (rs : List Row) (p : Row) (h : pivot rs = some p) : p ∈ rs := by
  induction rs with
  | nil => simp [pivot] at h
  | cons r rs ih =>
    simp only [pivot] at h
    split at h
    · exact List.mem_cons_of_mem _ (ih h)
    · have hp : r=p := Option.some.inj h
      subst p
      simp

theorem pivotNoneZero (rs : List Row) (h : pivot rs = none) :
    ∀ r ∈ rs, head r.a = 0 := by
  induction rs with
  | nil => simp
  | cons a rs ih =>
    simp only [pivot] at h
    split at h
    · rename_i hz
      intro r hr
      rcases List.mem_cons.mp hr with he | hm
      · subst r; exact hz
      · exact ih h r hm
    · contradiction

def elim (rs : List Row) : List Row :=
  match pivot rs with
  | some p => rs.map (elimRow p)
  | none => rs.map dropRow

theorem elimSound (rs : List Row) (x : F) (xs : List F)
    (h : ∀ r ∈ rs, Holds r (x::xs)) : ∀ q ∈ elim rs, Holds q xs := by
  unfold elim
  split
  · rename_i p hp
    intro q hq
    obtain ⟨r, hr, hq⟩ := List.mem_map.mp hq
    subst q
    exact elimRowSound p r x xs (h p (pivotSomeMem rs p hp)) (h r hr)
  · rename_i hp
    intro q hq
    obtain ⟨r, hr, hq⟩ := List.mem_map.mp hq
    subst q
    exact dropRowSound r x xs (pivotNoneZero rs hp r hr) (h r hr)

-- A checked contradiction is a valid proof of infeasibility.
-- No completeness of the row solver is needed for this implication.
def impossible : Nat → List Row → Bool
  | 0, rs => rs.any (fun r => r.b != 0)
  | n+1, rs => impossible n (elim rs)

theorem impossibleSound (xs : List F) (rs : List Row)
    (h : ∀ r ∈ rs, Holds r xs) : impossible xs.length rs = false := by
  induction xs generalizing rs with
  | nil =>
    simp only [List.length_nil, impossible]
    apply List.any_eq_false.mpr
    intro r hr
    have hb := h r hr
    unfold Holds at hb
    simp only [dotNilRight] at hb
    simp [← hb]
  | cons x xs ih =>
    simp only [List.length_cons, impossible]
    exact ih (elim rs) (elimSound rs x xs h)

theorem noSolutionOfImpossible (n : Nat) (rs : List Row)
    (h : impossible n rs = true) :
    ¬ ∃ xs : List F, xs.length = n ∧ ∀ r ∈ rs, Holds r xs := by
  intro ⟨xs, hx, hr⟩
  have hf := impossibleSound xs rs hr
  rw [hx, h] at hf
  contradiction

-- The first two elementary symmetric coefficients determine the quadratic
-- power sum for every actual multiset, with repetitions allowed.
def eOne : List F → F
  | [] => 0
  | x::xs => x + eOne xs

def eTwo : List F → F
  | [] => 0
  | x::xs => x * eOne xs + eTwo xs

def squareSum : List F → F
  | [] => 0
  | x::xs => x*x + squareSum xs

theorem newtonStep : ∀ x a b : F,
    x*x+(a*a-2*b) = (x+a)*(x+a)-2*(x*a+b) := by decide

theorem newtonTwo (xs : List F) : squareSum xs = eOne xs * eOne xs - 2 * eTwo xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [squareSum, eOne, eTwo, ih]
    exact newtonStep x (eOne xs) (eTwo xs)

-- The surviving product monomials have total T-degree <=4. These facts
-- justify eliminating e3,e4 as linear variables and retaining only e2_i*e2_j.
theorem noTwoHigher (a b rest : Nat) (ha : 3≤a) (hb : 3≤b)
    (h : a+b+rest≤4) : False := by omega

theorem noHigherSecond (a b rest : Nat) (ha : 3≤a) (hb : 2≤b)
    (h : a+b+rest≤4) : False := by omega

theorem noThreeSecond (a b c rest : Nat) (ha : 2≤a) (hb : 2≤b) (hc : 2≤c)
    (h : a+b+c+rest≤4) : False := by omega

theorem secondPairOnly (a b rest : Nat) (ha : 2≤a) (hb : 2≤b)
    (h : a+b+rest≤4) : a=2 ∧ b=2 ∧ rest=0 := by omega

end Davenport32

#print axioms Davenport32.fCancel
#print axioms Davenport32.dotCombine
#print axioms Davenport32.elimRowSound
#print axioms Davenport32.elimSound
#print axioms Davenport32.impossibleSound
#print axioms Davenport32.noSolutionOfImpossible

#print axioms Davenport32.newtonTwo
#print axioms Davenport32.noTwoHigher
#print axioms Davenport32.noHigherSecond
#print axioms Davenport32.noThreeSecond
#print axioms Davenport32.secondPairOnly
