import Std

namespace Hartle125

-- Exact size recurrence. Index t = N-3; the initial tree is the 3-path.
-- The graph-to-orbit derivation is in the accompanying manuscript.
def star (a : Rat) : Nat -> Rat
  | 0 => 1
  | t+1 => star a t * ((t : Rat)+a+1) / ((t : Rat)+2*a+1)

def two (a : Rat) : Nat -> Rat
  | 0 => 0
  | t+1 => two a t * ((t : Rat)+1+2*a) / ((t : Rat)+1+4*a)
          + star a t * a / ((t : Rat)+1+2*a)

-- Index convention: harmonic n = 1 + 1/2 + ... + 1/n.
def harmonic : Nat -> Rat
  | 0 => 0
  | n+1 => harmonic n + 1 / (n+1 : Nat)

def unshiftedTwo (t : Nat) : Rat :=
  (2*((t : Rat)+1)+8*harmonic (t+1)-8-4/((t : Rat)+2)) /
  (((t : Rat)+3)*((t : Rat)+4))

theorem exitWeightSplit (r : Rat) (h : 0 < r) :
    2*(r+3)*(r+4)/((r+1)*(r+2)) = 2+12/(r+1)-4/(r+2) := by
  have h1 : r+1 ≠ 0 := by grind
  have h2 : r+2 ≠ 0 := by grind
  grind [Rat.div_def, Rat.mul_inv_cancel]

theorem star_unshifted (t : Nat) : star 1 t = 2/((t : Rat)+2) := by
  induction t with
  | zero => decide +kernel
  | succ t ih =>
    rw [star, ih]
    have h : (0 : Rat) <= (t : Rat) := by exact Rat.natCast_nonneg
    grind [Rat.div_def, Rat.mul_inv_cancel]

theorem two_unshifted (t : Nat) : two 1 t = unshiftedTwo t := by
  induction t with
  | zero => decide +kernel
  | succ t ih =>
    rw [two, ih, star_unshifted]
    unfold unshiftedTwo
    rw [show harmonic (t+1+1) = harmonic (t+1)+1/((t+1+1 : Nat) : Rat) by rfl]
    have h : (0 : Rat) <= (t : Rat) := by exact Rat.natCast_nonneg
    simp only [Rat.div_def, Rat.inv_mul_rev, Rat.mul_one, Rat.one_mul, Rat.natCast_add, Rat.natCast_ofNat]
    have h2 : (t : Rat)+2 ≠ 0 := by grind
    have h3 : (t : Rat)+3 ≠ 0 := by grind
    have h4 : (t : Rat)+4 ≠ 0 := by grind
    have h5 : (t : Rat)+5 ≠ 0 := by grind
    have e3 : (t : Rat)+1+2 = (t : Rat)+3 := by grind
    have e4 : (t : Rat)+1+3 = (t : Rat)+4 := by grind
    have e5 : (t : Rat)+1+4 = (t : Rat)+5 := by grind
    try rw [e3]
    try rw [e4]
    try rw [e5]
    have e2 : (t : Rat)+1+1 = (t : Rat)+2 := by grind
    try rw [e2]
    grind [Rat.mul_inv_cancel]

-- A marked hub-only path, with a constant excluded (killing) weight c.
-- true denotes attachment to the old hub, false to the new hub.
def rise (x : Rat) : Nat -> Rat
  | 0 => 1
  | n+1 => x * rise (x+1) n

def oldCount : List Bool -> Nat
  | [] => 0
  | true::xs => oldCount xs + 1
  | false::xs => oldCount xs

def newCount : List Bool -> Nat
  | [] => 0
  | true::xs => newCount xs
  | false::xs => newCount xs + 1

def pathWeight (x y c : Rat) : List Bool -> Rat
  | [] => 1
  | true::xs => x/(x+y+c) * pathWeight (x+1) y c xs
  | false::xs => y/(x+y+c) * pathWeight x (y+1) c xs

theorem rise_pos (x : Rat) (hx : 0 < x) (n : Nat) : 0 < rise x n := by
  induction n generalizing x with
  | zero => simp [rise]; decide +kernel
  | succ n ih =>
    rw [rise]
    exact Rat.mul_pos hx (ih (x+1) (by grind))

theorem pathWeight_exact (xs : List Bool) (x y c : Rat)
    (hx : 0 < x) (hy : 0 < y) (hc : 0 <= c) :
    pathWeight x y c xs = rise x (oldCount xs) * rise y (newCount xs) / rise (x+y+c) xs.length := by
  induction xs generalizing x y with
  | nil => simp [pathWeight, oldCount, newCount, rise]; decide +kernel
  | cons b xs ih =>
    have hp : 0 < x+y+c := by grind
    have hp' : 0 < x+y+c+1 := by grind
    have h0 : x+y+c ≠ 0 := by grind
    have h1 : rise (x+y+c+1) xs.length ≠ 0 := by have := rise_pos (x+y+c+1) hp' xs.length; grind
    cases b with
    | false =>
      rw [pathWeight, ih x (y+1) hx (by grind), oldCount, newCount]
      simp only [List.length_cons, rise]
      have he : x+(y+1)+c = x+y+c+1 := by grind
      rw [he]
      simp only [Rat.div_def, Rat.inv_mul_rev]
      grind [Rat.mul_inv_cancel]
    | true =>
      rw [pathWeight, ih (x+1) y (by grind) hy, oldCount, newCount]
      simp only [List.length_cons, rise]
      have he : x+1+y+c = x+y+c+1 := by grind
      rw [he]
      simp only [Rat.div_def, Rat.inv_mul_rev]
      grind [Rat.mul_inv_cancel]

-- Index t = k-1 for the limiting smaller-hub tail P(K >= k).
def tailWeight (a : Rat) : Nat -> Rat
  | 0 => 1
  | t+1 => tailWeight a t * ((t : Rat)+1+a) / ((t : Rat)+1+2*a)

def mass (a : Rat) (t : Nat) : Rat := tailWeight a t * a / ((t : Rat)+1+2*a)

def partialMass (a : Rat) : Nat -> Rat
  | 0 => 0
  | t+1 => partialMass a t + mass a t

theorem tailStep (a : Rat) (ha : 0 < a) (t : Nat) :
    tailWeight a t = mass a t + tailWeight a (t+1) := by
  rw [mass, tailWeight]
  have hn : (0 : Rat) <= (t : Rat) := Rat.natCast_nonneg
  have hd : (t : Rat)+1+2*a ≠ 0 := by grind
  grind [Rat.div_def, Rat.mul_inv_cancel]

theorem tailPartition (a : Rat) (ha : 0 < a) (t : Nat) :
    partialMass a t + tailWeight a t = 1 := by
  induction t with
  | zero => simp [partialMass, tailWeight, Rat.zero_add]
  | succ t ih => rw [partialMass]; have ht := tailStep a ha t; grind

theorem tail_unshifted (t : Nat) : tailWeight 1 t = 2/((t : Rat)+2) := by
  induction t with
  | zero => decide +kernel
  | succ t ih =>
    rw [tailWeight, ih]
    have hn : (0 : Rat) <= (t : Rat) := Rat.natCast_nonneg
    grind [Rat.div_def, Rat.mul_inv_cancel]

theorem mass_unshifted (t : Nat) : mass 1 t = 2/(((t : Rat)+2)*((t : Rat)+3)) := by
  rw [mass, tail_unshifted]
  have hn : (0 : Rat) <= (t : Rat) := Rat.natCast_nonneg
  simp only [Rat.div_def, Rat.inv_mul_rev, Rat.mul_one]
  grind

-- Frozen a=1 ordered probability numerator, written with leaf total s.
def orderedNumerator (s n : Rat) : Rat :=
  40*(s-n)+20*(s-n)*(s-n-1)/(n+1)+4*(s-n)*(s-n-1)*(s-n-2)/((n+1)*(n+2))

theorem orderedNumeratorSplit (s n : Rat) (hn : 0 <= n) :
  orderedNumerator s n = 4*s*(s+1)*((s+4)/(n+1)-(s+2)/(n+2)) + 12*(s-2*n) := by
  unfold orderedNumerator
  have h1 : n+1 ≠ 0 := by grind
  have h2 : n+2 ≠ 0 := by grind
  simp only [Rat.div_def, Rat.inv_mul_rev]
  grind [Rat.mul_inv_cancel]

-- Sum over n=k,...,k+t-1. Empty interval when t=0.
def sumNumerator (s : Rat) (k : Nat) : Nat -> Rat
  | 0 => 0
  | t+1 => sumNumerator s k t + orderedNumerator s ((k+t : Nat) : Rat)

theorem sumNumeratorExact (s : Rat) (k t : Nat) :
  sumNumerator s k t =
    4*s*(s+1)*((s+4)*(harmonic (k+t)-harmonic k) - (s+2)*(harmonic (k+t+1)-harmonic (k+1))) +
    12*(t : Rat)*(s-2*(k : Rat)-(t : Rat)+1) := by
  induction t with
  | zero => simp [sumNumerator, Rat.sub_self, Rat.mul_zero, Rat.zero_mul, Rat.add_zero]
  | succ t ih =>
    rw [sumNumerator, ih, orderedNumeratorSplit s ((k+t : Nat) : Rat) Rat.natCast_nonneg]
    rw [show harmonic (k+(t+1)) = harmonic (k+t)+1/((k+t+1 : Nat) : Rat) by rfl]
    rw [show harmonic (k+(t+1)+1) = harmonic (k+t+1)+1/((k+t+1+1 : Nat) : Rat) by rfl]
    simp only [Rat.natCast_add, Rat.natCast_ofNat]
    have he : (k : Rat)+(t : Rat)+1+1 = (k : Rat)+(t : Rat)+2 := by grind
    rw [he]
    grind

-- The exact mass at both hub counts >= k, s=2*k+t, for k>=1.
def symmetricMass (k t : Nat) : Rat :=
  let s : Rat := (2*k+t : Nat)
  sumNumerator s k (t+1) / (s*(s+1)*(s+2)*(s+3))

theorem symmetricTailExact (k t : Nat) (hk : 0 < k) :
  symmetricMass k t =
    let s : Rat := (2*k+t : Nat)
    4/((s+2)*(s+3)) *
      (2*(harmonic (k+t+1)-harmonic k) + (s+2)*(1/((k+1 : Nat) : Rat) - 1/((k+t+2 : Nat) : Rat))) := by
  dsimp [symmetricMass]
  rw [sumNumeratorExact]
  rw [show k+(t+1)=k+t+1 by omega, show k+t+1+1=k+t+2 by omega]
  rw [show harmonic (k+t+2)=harmonic (k+t+1)+1/((k+t+2 : Nat) : Rat) by rfl]
  rw [show harmonic (k+1)=harmonic k+1/((k+1 : Nat) : Rat) by rfl]
  have hkn : (0 : Rat) < (k : Rat) := Rat.natCast_pos.mpr hk
  have htn : (0 : Rat) <= (t : Rat) := Rat.natCast_nonneg
  simp only [Rat.natCast_add, Rat.natCast_mul, Rat.natCast_ofNat, Rat.div_def, Rat.inv_mul_rev, Rat.one_mul]
  have hs : (0 : Rat) < 2*(k : Rat)+(t : Rat) := by grind
  have h1 : 2*(k : Rat)+(t : Rat) ≠ 0 := by grind
  have h2 : 2*(k : Rat)+(t : Rat)+1 ≠ 0 := by grind
  have h3 : 2*(k : Rat)+(t : Rat)+2 ≠ 0 := by grind
  have h4 : 2*(k : Rat)+(t : Rat)+3 ≠ 0 := by grind
  grind [Rat.mul_inv_cancel]

#print axioms exitWeightSplit
#print axioms star_unshifted
#print axioms two_unshifted
#print axioms rise_pos
#print axioms pathWeight_exact
#print axioms tailStep
#print axioms tailPartition
#print axioms tail_unshifted
#print axioms mass_unshifted
#print axioms orderedNumeratorSplit
#print axioms sumNumeratorExact
#print axioms symmetricTailExact
end Hartle125
