import Std

-- Carry differences are independent of the high quotient.
theorem carry_polynomial (p s z A0 A1 A2 : Int)
    (h1 : A0+A1+A2=p-1) (h2 : 2*(A0-A2)=2*z-(p-1)) :
    A0*(s+2)*(s+1)+A1*(s+1)*s+A2*s*(s-1) =
      (p-1)*s*s+2*s*z+2*A0 := by grind

-- The doubled carry polynomial changes by a multiple of p when the
-- high-order binomial transform shifts s by a multiple of p.
theorem carry_shift (p s z A0 j : Int) :
    (p-1)*(s-p*j)*(s-p*j)+2*(s-p*j)*z+2*A0 -
      ((p-1)*s*s+2*s*z+2*A0) =
      p*((p-1)*j*(p*j-2*s)-2*j*z) := by grind

theorem signal_residue (r s : Int) :
    (-2 : Int)*(r*(r+1)*(-1-s)+(-2-r)*(-1-r)*s) =
      -2*(r+1)*(2*s-r) := by grind

-- Integer margins used in the analytic range split.
theorem large_odd_margin : (4 : Nat)*3^7*140^2 > 4^7*5040 := by decide
theorem large_three_margin : (4 : Nat)*243^3 > 9*2^7*5040 := by decide
theorem small_s2_margin : (2048 : Nat) > 6*11^2+12 := by decide
theorem small_H3_margin : (2048 : Nat)^2 > 24*109^2 := by decide
theorem small_p3_s4_margin : (2048 : Nat) > 4*14^2 := by decide
theorem small_p3_s3_margin : (2048 : Nat) > 8*11^2 := by decide
theorem large_p_s2_ratio : (13 : Nat) > 7 := by decide
theorem cos_margin : (8 : Nat)*22^2 < 63^2 := by decide

-- The binomial recurrence here evaluates exact integers in the kernel.
def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun c j => c*(n-j)/(j+1)) 1

def chooseI (n : Nat) (k : Int) : Int :=
  if k < 0 then 0 else Int.ofNat (choose n k.toNat)

def allowedResidue (p s r : Nat) : Bool :=
  if r == 0 || (p >= 5 && r == 1) then s%p == 0 || s%p == 2
  else if r == p-2 || (p >= 5 && r == p-3) then s%p == p-1 || s%p == p-3
  else if r == p-1 then s%p == p-1
  else false

def low (p h s r : Nat) : Int :=
  let pi : Int := p
  let ri : Int := r
  let si : Int := s
  let b0 := ri*(ri+1)/2
  let b2 := (pi-2-ri)*(pi-1-ri)/2
  let b1 := pi*(pi-1)-b0-b2
  b0*chooseI (h-3) si-b1*chooseI (h-3) (si-1)+b2*chooseI (h-3) (si-2)

def coeff (n q d : Nat) : Nat := min q (d+1) * choose (n/q-2) (d/q)

def higher (p h E s r : Nat) : Nat :=
  let n := p*h
  let k := p*s+r
  let nu := n / p^(max 3 E)
  ((List.range (E-1)).map fun j =>
    let q := p^(j+2)
    let g := q/p
    nu*g*((List.range (min (p-1) (k/g))).map fun u0 =>
      coeff n q (k-(u0+1)*g)).sum).sum

def comparator (p h E s r : Nat) : Nat :=
  let n := p*h
  let k := p*s+r
  let q := p^E
  ((List.range (min k (q-1))).map fun i0 =>
    let i := i0+1
    if i%p == 0 then 0 else coeff n q (k-i)).sum

def profileTriples : List (Nat × Nat × Nat) :=
  [(3,27,3),(3,81,4),(3,243,5),(3,729,6),
   (5,125,3),(5,625,4),(7,343,3),(11,1331,3)]

def profiles : List (Nat × Nat × Nat × Nat × Nat) :=
  profileTriples.flatMap fun (p,h,H) =>
    (List.range (H-1)).flatMap fun E0 =>
      let E := E0+2
      (List.range ((h-1)/2+1)).flatMap fun s =>
        if s < 2 || (p >= 5 && h >= 140 && s >= 10) ||
            (p == 3 && h >= 243 && s >= 12) then [] else
          ((List.range p).filter fun r => allowedResidue p s r &&
            p*s+r <= (p*h-3)/2).map fun r => (p,h,E,s,r)

def passes (t : Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (p,h,E,s,r) := t
  15*(low p h s r).natAbs > 15*higher p h E s r + 16*comparator p h E s r

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_profile_count : profiles.length = 695 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_exp2_count : (profiles.filter (fun t => t.2.2.1 == 2)).length = 262 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_all_margins : profiles.all passes = true := by decide

#print axioms carry_polynomial
#print axioms carry_shift
#print axioms signal_residue
#print axioms large_odd_margin
#print axioms large_three_margin
#print axioms small_s2_margin
#print axioms small_H3_margin
#print axioms small_p3_s4_margin
#print axioms small_p3_s3_margin
#print axioms large_p_s2_ratio
#print axioms cos_margin
#print axioms finite_profile_count
#print axioms finite_exp2_count
#print axioms finite_all_margins
