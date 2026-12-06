import Std

namespace LettericityCode66

/-- Hamming distance, with the intended inputs of equal length. -/
def hd : List Bool → List Bool → Nat
  | a :: as, b :: bs => (if a = b then 0 else 1) + hd as bs
  | _, _ => 0

/-- Sylvester-Hadamard binary code: the truth table of a linear form.
    Appending a new coordinate doubles the table, complementing the
    second half exactly when the new coefficient is true. -/
def code : List Bool → List Bool
  | [] => [false]
  | b :: bs => code bs ++ (if b then (code bs).map (! ·) else code bs)

theorem codeLength (xs : List Bool) : (code xs).length = 2 ^ xs.length := by
  induction xs with
  | nil => simp [code]
  | cons b bs ih =>
    cases b <;> simp [code, ih, Nat.pow_succ, Nat.mul_two]

theorem hdAppend (a b c d : List Bool) (h : a.length = c.length) :
    hd (a ++ b) (c ++ d) = hd a c + hd b d := by
  induction a generalizing c with
  | nil =>
    cases c with
    | nil => simp [hd]
    | cons x xs => simp at h
  | cons x xs ih =>
    cases c with
    | nil => simp at h
    | cons y ys =>
      have hh : xs.length = ys.length := by simpa using h
      simp [hd, ih ys hh, Nat.add_assoc]

theorem hdBothNot (a b : List Bool) :
    hd (a.map (! ·)) (b.map (! ·)) = hd a b := by
  induction a generalizing b with
  | nil => cases b <;> rfl
  | cons x xs ih =>
    cases b with
    | nil => rfl
    | cons y ys => cases x <;> cases y <;> simp [hd, ih]

theorem hdOneNot (a b : List Bool) (h : a.length = b.length) :
    hd a b + hd a (b.map (! ·)) = a.length := by
  induction a generalizing b with
  | nil => cases b <;> simp [hd] at *
  | cons x xs ih =>
    cases b with
    | nil => simp at h
    | cons y ys =>
      have hh : xs.length = ys.length := by simpa using h
      have hsum := ih ys hh
      cases x <;> cases y <;> simp [hd] <;> omega

theorem hdFirstNot (a b : List Bool) (h : a.length = b.length) :
    hd a b + hd (a.map (! ·)) b = a.length := by
  induction a generalizing b with
  | nil => cases b <;> simp [hd] at *
  | cons x xs ih =>
    cases b with
    | nil => simp at h
    | cons y ys =>
      have hh : xs.length = ys.length := by simpa using h
      have hsum := ih ys hh
      cases x <;> cases y <;> simp [hd] <;> omega

/-- Any two distinct equal-length coefficient vectors have codewords
    differing in exactly half their positions. -/
theorem codeDistance (xs ys : List Bool) (hlen : xs.length = ys.length) (hne : xs ≠ ys) :
    2 * hd (code xs) (code ys) = (code xs).length := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => exact False.elim (hne rfl)
    | cons y ys => simp at hlen
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hh : xs.length = ys.length := by simpa using hlen
      have hclen : (code xs).length = (code ys).length := by rw [codeLength, codeLength, hh]
      have htail (hxy : x = y) : xs ≠ ys := by
        intro h; exact hne (by simp [hxy, h])
      cases x <;> cases y
      · have hdist := ih ys hh (htail rfl)
        simp [code, hdAppend _ _ _ _ hclen]
        omega
      · have hsum := hdOneNot (code xs) (code ys) hclen
        simp [code, hdAppend _ _ _ _ hclen]
        omega
      · have hsum := hdFirstNot (code xs) (code ys) hclen
        simp [code, hdAppend _ _ _ _ hclen]
        omega
      · have hdist := ih ys hh (htail rfl)
        simp [code, hdAppend _ _ _ _ hclen, hdBothNot]
        omega

/-- Number of coordinates marked as bad. -/
def numBad : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + numBad bs

/-- Agree outside a supplied bad-coordinate mask. -/
def agreeOutside : List Bool → List Bool → List Bool → Prop
  | a :: as, b :: bs, z :: zs => (z = false → a = b) ∧ agreeOutside as bs zs
  | [], [], [] => True
  | _, _, _ => False

theorem badBoundsDistance (a b mask : List Bool) (h : agreeOutside a b mask) :
    hd a b ≤ numBad mask := by
  induction a generalizing b mask with
  | nil => cases b <;> cases mask <;> simp [agreeOutside, hd, numBad] at *
  | cons x xs ih =>
    cases b with
    | nil => simp [agreeOutside] at h
    | cons y ys =>
      cases mask with
      | nil => simp [agreeOutside] at h
      | cons z zs =>
        have hp : (z = false → x = y) ∧ agreeOutside xs ys zs := by simpa [agreeOutside] using h
        have hr := ih ys zs hp.2
        cases z with
        | false => have he := hp.1 rfl; simp [hd, numBad, he, hr]
        | true => cases x <;> cases y <;> simp [hd, numBad] <;> omega

/-- Erasing fewer than k coordinates cannot identify codewords at
    Hamming distance at least k. -/
theorem erasureSeparation (a b mask : List Bool) (k : Nat)
    (hDist : k ≤ hd a b) (hBad : numBad mask < k) : ¬ agreeOutside a b mask := by
  intro h; have hb := badBoundsDistance a b mask h; omega

/-- A single mixed decoder pair cannot give two vertices of one
    letter incomparable neighborhoods in the other letter. The four
    literal edges form a 2K2 between the two classes. -/
theorem incomparableRows (x y p q : Nat) (d : Bool)
    (hxp : decide (x < p) = (d == true))
    (hxq : decide (x < q) = (d == false))
    (hyp : decide (y < p) = (d == false))
    (hyq : decide (y < q) = (d == true)) : False := by
  cases d <;> simp at hxp hxq hyp hyq <;> omega

/-- Marker budget: each marker costs a loop-one letter, each bad
    marker costs one more, and a nonempty target needs loop zero.
    Thus there are fewer than k bad markers. -/
theorem fewBadMarkers (k r bad loopOne loopZero : Nat)
    (hBudget : loopOne + loopZero ≤ k + r)
    (hMarkers : r + bad ≤ loopOne) (hTarget : 1 ≤ loopZero) : bad < k := by omega

/-- Once the good marker coordinates distinguish all k target types,
    they require k loop-zero letters. All markers are then good and
    the two letter budgets are exactly saturated. -/
theorem saturatedBudget (k r bad loopOne loopZero : Nat)
    (hBudget : loopOne + loopZero ≤ k + r)
    (hMarkers : r + bad ≤ loopOne) (hTarget : k ≤ loopZero) :
    bad = 0 ∧ loopOne = r ∧ loopZero = k := by omega

#print axioms codeLength
#print axioms hdAppend
#print axioms hdBothNot
#print axioms hdOneNot
#print axioms hdFirstNot
#print axioms codeDistance
#print axioms badBoundsDistance
#print axioms erasureSeparation
#print axioms incomparableRows
#print axioms fewBadMarkers
#print axioms saturatedBudget

end LettericityCode66
