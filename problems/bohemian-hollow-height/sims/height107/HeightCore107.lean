import Std

namespace Height107
abbrev Term := Nat × Int
abbrev Poly := List Term

def evTerm (f : Nat) (t : Term) : Int := if t.1 &&& f = t.1 then t.2 else 0
def ev (f : Nat) : Poly → Int
  | [] => 0
  | t :: ts => evTerm f t + ev f ts

def upperTerm (t : Term) : Int := if t.1 = 0 then t.2 else max 0 t.2
def lowerTerm (t : Term) : Int := if t.1 = 0 then t.2 else min 0 t.2
def upper : Poly → Int
  | [] => 0
  | t :: ts => upperTerm t + upper ts
def lower : Poly → Int
  | [] => 0
  | t :: ts => lowerTerm t + lower ts

theorem evTerm_bounds (f : Nat) (t : Term) : lowerTerm t ≤ evTerm f t ∧ evTerm f t ≤ upperTerm t := by
  by_cases h : t.1 = 0
  · simp [lowerTerm, upperTerm, evTerm, h]
  · simp only [lowerTerm, upperTerm, h, ite_false, evTerm]
    split <;> omega

theorem ev_bounds (f : Nat) (p : Poly) : lower p ≤ ev f p ∧ ev f p ≤ upper p := by
  induction p with
  | nil => simp [ev,lower,upper]
  | cons t ts ih =>
    have ht := evTerm_bounds f t
    simp only [ev,lower,upper]
    omega

theorem ev_append (f : Nat) (p q : Poly) : ev f (p ++ q) = ev f p + ev f q := by
  induction p with
  | nil => simp [ev]
  | cons t ts ih => simp [ev,ih,Int.add_assoc]

theorem ev_perm (f : Nat) {p q : Poly} (h : p.Perm q) : ev f p = ev f q := by
  induction h with
  | nil => rfl
  | cons t _ ih => simp [ev,ih]
  | swap x y xs => simp only [ev]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

-- Structural fuel avoids opaque well-founded-recursion proofs during kernel replay.
def mergeFuel : Nat → Poly → Poly → Poly
  | 0, p, q => p ++ q
  | _k+1, [], q => q
  | _k+1, p, [] => p
  | k+1, x::xs, y::ys =>
      if x.1 ≤ y.1 then x :: mergeFuel k xs (y::ys)
      else y :: mergeFuel k (x::xs) ys

theorem ev_mergeFuel (f k : Nat) (p q : Poly) : ev f (mergeFuel k p q) = ev f p + ev f q := by
  induction k generalizing p q with
  | zero => simp [mergeFuel,ev_append]
  | succ k ih =>
    cases p with
    | nil => simp [mergeFuel,ev]
    | cons x xs =>
      cases q with
      | nil => simp [mergeFuel,ev]
      | cons y ys =>
        simp only [mergeFuel]
        split <;> simp only [ev,ih] <;> omega

def sortFuel : Nat → Poly → Poly
  | 0, p => p
  | k+1, p =>
    if p.length ≤ 1 then p else
      let a := sortFuel k (p.take (p.length/2))
      let b := sortFuel k (p.drop (p.length/2))
      mergeFuel (p.length) a b

theorem ev_sortFuel (f k : Nat) (p : Poly) : ev f (sortFuel k p) = ev f p := by
  induction k generalizing p with
  | zero => rfl
  | succ k ih =>
    simp only [sortFuel]
    split
    · rfl
    · rw [ev_mergeFuel,ih,ih,← ev_append,List.take_append_drop]

def mergeAcc (t : Term) : Poly → Poly
  | [] => [t]
  | x :: xs => if t.1 = x.1 then mergeAcc (t.1,t.2+x.2) xs
      else t :: mergeAcc x xs

theorem ev_mergeAcc (f : Nat) (t : Term) (p : Poly) : ev f (mergeAcc t p) = evTerm f t + ev f p := by
  induction p generalizing t with
  | nil => simp [mergeAcc,ev]
  | cons x xs ih =>
    simp only [mergeAcc]
    split
    · rw [ih]
      simp only [ev,evTerm]
      rename_i h
      rw [← h]
      split <;> omega
    · simp [ev,ih]

def mergeEqual : Poly → Poly
  | [] => []
  | x :: xs => mergeAcc x xs

theorem ev_mergeEqual (f : Nat) (p : Poly) : ev f (mergeEqual p) = ev f p := by
  cases p with
  | nil => rfl
  | cons x xs => exact ev_mergeAcc f x xs

def normalize (p : Poly) : Poly := (mergeEqual (sortFuel (p.length.log2+1) p)).filter (fun t => t.2 != 0)

theorem ev_filterZero (f : Nat) (p : Poly) : ev f (p.filter (fun t => t.2 != 0)) = ev f p := by
  induction p with
  | nil => rfl
  | cons t ts ih =>
    by_cases h : t.2 = 0
    · have ht : evTerm f t = 0 := by simp [evTerm,h]
      simp [h,ev,ht,ih]
    · simp [h,ev,ih]

theorem ev_normalize (f : Nat) (p : Poly) : ev f (normalize p) = ev f p := by
  unfold normalize
  rw [ev_filterZero, ev_mergeEqual]
  exact ev_sortFuel f _ _

theorem mask_subset (m f : Nat) : m &&& f = m ↔ ∀ i, m.testBit i = true → f.testBit i = true := by
  constructor
  · intro h i hi
    have hb := congrArg (fun x => Nat.testBit x i) h
    simpa [Nat.testBit_and,hi] using hb
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    cases hi : m.testBit i
    · simp
    · simp [h i hi]

theorem erase_at (m v : Nat) (h : m.testBit v = true) : (m ^^^ 2^v).testBit v = false := by
  simp [Nat.testBit_xor,h]

theorem erase_other (m v i : Nat) (h : i ≠ v) : (m ^^^ 2^v).testBit i = m.testBit i := by
  simp [Nat.testBit_xor,Ne.symm h]

theorem erase_subset (m f v : Nat) (hm : m.testBit v = true) (hf : f.testBit v = true) :
    (m ^^^ 2^v) &&& f = (m ^^^ 2^v) ↔ m &&& f = m := by
  rw [mask_subset,mask_subset]
  constructor
  · intro h i hi
    by_cases e : i = v
    · simpa [e] using hf
    · exact h i (by rwa [erase_other m v i e])
  · intro h i hi
    by_cases e : i = v
    · subst i
      rw [erase_at m v hm] at hi
      contradiction
    · rw [erase_other m v i e] at hi
      exact h i hi

def base (v : Nat) (p : Poly) : Poly := p.filter (fun t => !(t.1.testBit v))
def marginal (v : Nat) (p : Poly) : Poly := (p.filter (fun t => t.1.testBit v)).map (fun t => (t.1 ^^^ 2^v,t.2))

theorem ev_split (v f : Nat) (p : Poly) : ev f p = ev f (base v p) + (if f.testBit v then ev f (marginal v p) else 0) := by
  induction p with
  | nil => simp [base,marginal,ev]
  | cons t ts ih =>
    cases hm : t.1.testBit v
    · simp [base,marginal,hm,ev,ih,Int.add_assoc]
    · cases hf : f.testBit v
      · have ht : evTerm f t = 0 := by
          unfold evTerm
          have hn : t.1 &&& f ≠ t.1 := by
            intro hh
            have := (mask_subset _ _).mp hh v hm
            rw [hf] at this
            contradiction
          simp [hn]
        simp [base,hm,hf,ev,ih,ht]
      · have ht : evTerm f t = evTerm f (t.1 ^^^ 2^v,t.2) := by
          simp only [evTerm, erase_subset _ _ _ hm hf]
        simp [base,marginal,hm,hf,ev,ih,ht]
        omega

-- Each child retains the sorted-mask order: filtering preserves order and
-- clearing a shared present bit subtracts the same 2^v from every mask.
def child (v : Nat) (b : Bool) (p : Poly) : Poly :=
  if b then (mergeEqual (mergeFuel p.length (base v p) (marginal v p))).filter (fun t => t.2 != 0)
  else base v p

theorem ev_child_false (v f : Nat) (p : Poly) : ev f (child v false p) = ev f (base v p) := rfl

theorem ev_child_true (v f : Nat) (p : Poly) : ev f (child v true p) = ev f (base v p) + ev f (marginal v p) := by
  simp [child,ev_filterZero,ev_mergeEqual,ev_mergeFuel]

inductive Cert where
  | bound
  | mono (v : Nat) (b : Bool) (c : Cert)
  | branch (v : Nat) (lo hi : Cert)
  deriving Inhabited

def verify (p : Poly) (h : Int) : Cert → Bool
  | .bound => decide (upper p ≤ h)
  | .mono v b c =>
      let d := marginal v p
      (if b then decide (0 ≤ lower d) else decide (upper d ≤ 0)) && verify (child v b p) h c
  | .branch v lo hi => verify (child v false p) h lo && verify (child v true p) h hi

theorem verify_sound (p : Poly) (h : Int) (c : Cert) (hc : verify p h c = true) (f : Nat) : ev f p ≤ h := by
  induction c generalizing p with
  | bound => exact Int.le_trans (ev_bounds f p).2 (of_decide_eq_true hc)
  | mono v b c ih =>
    simp only [verify,Bool.and_eq_true] at hc
    have hb := ih _ hc.2
    have hd := ev_bounds f (marginal v p)
    have hs := ev_split v f p
    cases b
    · simp only [Bool.false_eq_true,ite_false] at hc
      have hh : upper (marginal v p) ≤ 0 := of_decide_eq_true hc.1
      rw [ev_child_false] at hb
      split at hs <;> omega
    · simp only [ite_true] at hc
      have hh : 0 ≤ lower (marginal v p) := of_decide_eq_true hc.1
      rw [ev_child_true] at hb
      split at hs <;> omega
  | branch v lo hi il ih =>
    simp only [verify,Bool.and_eq_true] at hc
    have hl := il _ hc.1
    have hh := ih _ hc.2
    rw [ev_child_false] at hl
    rw [ev_child_true] at hh
    have hs := ev_split v f p
    split at hs <;> omega

-- A prefix proof encoding: 0 is a bound; 1+3v splits; 2+3v
-- selects false by monotonicity; 3+3v selects true by monotonicity.
def decodeStep (stack : List Cert) (t : Nat) : Option (List Cert) :=
  if t = 0 then some (.bound :: stack) else
  let v := (t-1)/3
  match (t-1)%3, stack with
  | 0, lo :: hi :: rest => some (.branch v lo hi :: rest)
  | 1, c :: rest => some (.mono v false c :: rest)
  | 2, c :: rest => some (.mono v true c :: rest)
  | _, _ => none

def decode (xs : List Nat) : Option Cert := do
  let stack ← xs.reverse.foldlM decodeStep []
  match stack with
  | [c] => some c
  | _ => none

def intervalId (n i l : Nat) : Nat := (l-2)*(n-1) - (l-2)*(l-3)/2 + i

-- All tilings of a length-len interval, with r vertices covered by
-- nonsingleton blocks. The mask records those blocks and the weight is (-2)^k.
def gen (n : Nat) : Nat → Nat → Nat → Nat → Poly
  | 0, _, len, r => if len = 0 ∧ r = 0 then [(0,1)] else []
  | fuel+1, i, len, r =>
    if len = 0 then (if r = 0 then [(0,1)] else []) else
    if r > len then [] else
      gen n fuel (i+1) (len-1) r ++
      (List.range (min len r - 1)).flatMap (fun j =>
        let l := j+2
        (gen n fuel (i+l) (len-l) (r-l)).map
          (fun t => (t.1 ||| 2^(intervalId n i l), -2*t.2)))

def coeffPoly (n r : Nat) (negative : Bool) : Poly :=
  normalize ((gen n n 0 n r).map (fun t => (t.1, if negative then -t.2 else t.2)))

def check (n r : Nat) (negative : Bool) (h : Int) (xs : List Nat) : Bool :=
  match decode xs with
  | none => false
  | some c => verify (coeffPoly n r negative) h c

theorem check_sound (n r : Nat) (negative : Bool) (h : Int) (xs : List Nat)
    (ok : check n r negative h xs = true) (assignment : Nat) :
    ev assignment (coeffPoly n r negative) ≤ h := by
  unfold check at ok
  split at ok
  · contradiction
  · exact verify_sound _ _ _ ok _

theorem ev_flatMap (f : Nat) (xs : List Nat) (g : Nat → Poly) :
    ev f (xs.flatMap g) = ((xs.map (fun x => ev f (g x))).sum) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.flatMap_cons,ev_append,ih]

theorem or_subset (m f v : Nat) : (m ||| 2^v) &&& f = (m ||| 2^v) ↔ m &&& f = m ∧ f.testBit v = true := by
  rw [mask_subset,mask_subset]
  constructor
  · intro h
    constructor
    · intro i hi
      apply h i
      simp [Nat.testBit_or,hi]
    · apply h v
      simp [Nat.testBit_or]
  · intro h i hi
    rw [Nat.testBit_or] at hi
    by_cases e : i = v
    · simpa [e] using h.2
    · have hh : (2^v).testBit i = false := by simp [Ne.symm e]
      rw [hh] at hi
      exact h.1 i (by simpa using hi)

theorem ev_attach (f v : Nat) (p : Poly) :
    ev f (p.map (fun t => (t.1 ||| 2^v,-2*t.2))) = if f.testBit v then -2 * ev f p else 0 := by
  induction p with
  | nil => simp [ev]
  | cons t ts ih =>
    simp only [List.map_cons,ev,ih,evTerm,or_subset]
    cases h : f.testBit v <;> simp <;> split <;> omega

-- Direct first-interval determinant recurrence on endpoint matrices,
-- independently of the polynomial mask representation.
def directCoeff (n f : Nat) : Nat → Nat → Nat → Nat → Int
  | 0, _, len, r => if len = 0 ∧ r = 0 then 1 else 0
  | fuel+1, i, len, r =>
    if len = 0 then (if r = 0 then 1 else 0) else
    if r > len then 0 else
      directCoeff n f fuel (i+1) (len-1) r +
      ((List.range (min len r - 1)).map (fun j =>
        let l := j+2
        if f.testBit (intervalId n i l) then -2 * directCoeff n f fuel (i+l) (len-l) (r-l) else 0)).sum

theorem ev_gen (n f fuel i len r : Nat) : ev f (gen n fuel i len r) = directCoeff n f fuel i len r := by
  induction fuel generalizing i len r with
  | zero =>
    simp only [gen,directCoeff]
    split <;> simp [ev,evTerm]
  | succ fuel ih =>
    simp only [gen,directCoeff]
    split
    · split <;> simp [ev,evTerm]
    · split
      · rfl
      · simp only [ev_append,ev_flatMap,ev_attach,ih]

theorem ev_neg (f : Nat) (p : Poly) : ev f (p.map (fun t => (t.1,-t.2))) = -ev f p := by
  induction p with
  | nil => simp [ev]
  | cons t ts ih => simp only [List.map_cons,ev,ih,evTerm]; split <;> omega

theorem ev_coeffPoly (n r f : Nat) (negative : Bool) :
    ev f (coeffPoly n r negative) = if negative then -directCoeff n f n 0 n r else directCoeff n f n 0 n r := by
  cases negative
  · simp [coeffPoly,ev_normalize,ev_gen]
  · simp [coeffPoly,ev_normalize,ev_neg,ev_gen]

end Height107
