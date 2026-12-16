import Std.Tactic

namespace PaletteActiveQuartic36

-- h=4: a,b are free originals on the two shores; c is the center
-- indicator, p the number of its four pinned neighbors in Z.
def D (a b c p : Nat) : Nat :=
  c*(4-p)+(p+b)*(4-a-c)+a*(4-p-b)

def zeroScore (a b c p : Nat) : Int :=
  (max 2 ((D a b c p+1)/2) : Nat) + (2*(a+b) : Nat) - 4*(min p 2 : Nat)

def oneScore (a b c p : Nat) : Int :=
  (max 2 ((D a b c p+1)/2) : Nat) + (2*(a+b) : Nat) - 2*(p+c : Nat) + (2*c*(p-2) : Nat)

def smallProfiles (test : Nat -> Nat -> Nat -> Nat -> Bool) : Bool :=
  (List.range 3).all fun a => (List.range 3).all fun b =>
    (List.range 2).all fun c => (List.range 5).all fun p => test a b c p

theorem zero_equality : smallProfiles (fun a b c p =>
  zeroScore a b c p > -4 || (a=0 && b=0 && p=2)) = true := by decide

theorem one_small : smallProfiles (fun a b c p => oneScore a b c p >= -2) = true := by decide

-- The free-vertex correction and the minimum original-shore slack
-- dominate every larger profile; these bounds are unbounded in a,b.
theorem zero_large (a b c p : Nat) (hf : a+b >= 3) : zeroScore a b c p >= -2 := by
  have h1 : 2 <= max 2 ((D a b c p+1)/2) := Nat.le_max_left ..
  have h2 : min p 2 <= 2 := Nat.min_le_right ..
  unfold zeroScore
  omega

theorem one_large (a b c p : Nat) (hf : a+b >= 3) (hc : c <= 1) (hp : p <= 4) :
  oneScore a b c p >= -2 := by
  have h1 : 2 <= max 2 ((D a b c p+1)/2) := Nat.le_max_left ..
  unfold oneScore
  omega

-- In the full-original profile at least three free originals occur.
theorem one_full (f : Nat) (hf : f >= 3) : 0 <= (2*f : Int) - 10 + 4 := by omega

def sign (t : Bool) : Int := if t then 1 else -1
def w (b : Bool) (s : Int) : Int := ((if b then 4 else 0) + s) % 8
def target (b0 b1 neg t : Bool) : Int :=
  2 * sign t * (if b0=b1 then -1 else 1) * (if neg then -1 else 1)

-- Genuine same-parity edges have sign +. The fixed target is a
-- different weight at the common middle bit 1.
theorem genuine (b0 b1 t : Bool) :
  w b0 (2*sign t) != w b1 (target b0 b1 false t) := by
  cases b0 <;> cases b1 <;> cases t <;> decide

-- For a signed rigid even path, the singleton's B=beta is arbitrary.
-- The endpoint spin of the chain is 2 times the actual incidence.
-- For every pair-bit choice, one of the endpoints is a good defect.
theorem rigid_route (b0 b1 beta neg t bit : Bool) :
  w b0 (2*sign t) != w beta (2*sign bit) ||
  w b1 (target b0 b1 neg t) != w beta (2*sign bit*(if neg then -1 else 1)) := by
  cases b0 <;> cases b1 <;> cases beta <;> cases neg <;> cases t <;> cases bit <;> decide

-- Nonadverse pin costs increase by four. Loss of credit is at most
-- four for the center, two for each mixed neighbor.
theorem credit_loss (center x y : Bool) :
    (if center then 4 else 0 : Int) + (if x then 4 else 0) + (if y then 4 else 0) >=
      (if center || x then 2 else 0) + (if center || y then 2 else 0) := by
  cases center <;> cases x <;> cases y <;> decide

#print axioms zero_equality
#print axioms one_small
#print axioms zero_large
#print axioms one_large
#print axioms one_full
#print axioms genuine
#print axioms rigid_route
#print axioms credit_loss
end PaletteActiveQuartic36
