import Std

namespace ChainCubicTransition15

-- All weights in the finite certificates can be scaled to nonnegative integers.
-- A monotone baseline pays the complete far contribution and leaves the
-- required minimum of the two near contributions.
theorem match_baseline (c C x B : Nat) (h : c <= C) :
    c + min x B <= min (c+x) (C+B) := by omega

theorem match_baseline_sum (xs : List (Nat × Nat)) (c C : Nat) (h : c <= C) :
    xs.length * c + (xs.map (fun x => min x.1 x.2)).sum <=
      (xs.map (fun x => min (c+x.1) (C+x.2))).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := match_baseline c C x.1 x.2 h
    simp only [List.length_cons,List.map_cons,List.sum_cons,Nat.add_mul,Nat.one_mul]
    omega

-- Truncating both marginals at the demand never destroys a covered demand.
theorem match_clip (a b demand : Nat) :
    min (min a demand) (min b demand) = min (min a b) demand := by omega

theorem clip_sum (xs : List Nat) (demand : Nat) :
    min xs.sum demand <= (xs.map (fun x => min x demand)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons,List.map_cons]
    omega

-- A terminal ramp plus remaining near mass bounds the P-envelope.
theorem ramp_envelope (demand far nearUsed nearTotal deficit : Nat)
    (h : nearTotal + deficit = demand) (hu : nearUsed <= nearTotal) :
    demand - (far+nearUsed) <= (nearTotal-nearUsed) + (deficit-far) := by omega

theorem residual_ramp (demand decay mass slack deficit B : Nat)
    (h : mass + deficit <= demand + slack)
    (hc : demand <= decay + mass + B) :
    deficit - (slack+decay) <= B := by omega

-- Subtracting the reserved baseline from the terminal column.
theorem terminal_split (a b c : Nat) : min a b <= min (a-c) b + c := by omega

-- If the near contribution is allowed only up to the target, either the
-- truncated-height inverse or the residual diagonal ramp pays what remains.
theorem cover_residual (demand far nearTotal nearMatched P : Nat)
    (hnear : min nearTotal (demand-far) <= nearMatched)
    (hp : demand - (far+nearTotal) <= P) :
    demand <= far + nearMatched + P := by omega

-- Concentration below row budget two can only consume final-column mass.
theorem deficit_clip (u : Nat) : 3-u <= min 1 (3-u) + (2-u) := by omega

theorem deficit_clip_sum (us : List Nat) :
    (us.map (fun u => 3-u)).sum <=
    (us.map (fun u => min 1 (3-u))).sum + (us.map (fun u => 2-u)).sum := by
  induction us with
  | nil => simp
  | cons u us ih =>
    have h := deficit_clip u
    simp only [List.map_cons,List.sum_cons]
    omega

-- Scalar polynomial identity underlying the local-column capacity integral:
-- d = a*t + b*t^2, q=t^2, so the primitive of q dd is a*t^3/3+b*t^4/2.
-- Use a common multiplier 6 for the exact identity on finite increments.
theorem capacity_polynomial (a b t h : Int) :
    2*a*((t+h)^3-t^3)+3*b*((t+h)^4-t^4) =
      6*a*t^2*h + 6*a*t*h^2 + 2*a*h^3 +
      12*b*t^3*h + 18*b*t^2*h^2 + 12*b*t*h^3 + 3*b*h^4 := by
  grind

-- The rational common-denominator form of completing the square in the
-- two-scale energy.  The rhs is the square of a signed integer.
theorem energy_square (l z s mu : Int) :
    l^2*z^2 + 2*l*z*(s-mu)+(mu-s)^2 = (l*z+s-mu)^2 := by grind

#print axioms match_baseline
#print axioms match_baseline_sum
#print axioms match_clip
#print axioms clip_sum
#print axioms ramp_envelope
#print axioms residual_ramp
#print axioms terminal_split
#print axioms cover_residual
#print axioms deficit_clip
#print axioms deficit_clip_sum
#print axioms capacity_polynomial
#print axioms energy_square

end ChainCubicTransition15
