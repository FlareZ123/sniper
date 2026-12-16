import Std

-- Carry polynomial and the exact reduction modulo the least prime.
theorem carry_polynomial (p s z A0 A1 A2 : Int)
    (h1 : A0+A1+A2=p-1) (h2 : 2*(A0-A2)=2*z-(p-1)) :
    A0*(s+2)*(s+1)+A1*(s+1)*s+A2*s*(s-1) =
      (p-1)*s*s+2*s*z+2*A0 := by grind

theorem lower_residue_factor (s delta : Int) :
    -s*s+2*s*delta = s*(2*delta-s) := by grind

theorem upper_residue_factor (s : Int) :
    -s*s-4*s-3 = -(s+1)*(s+3) := by grind

theorem last_residue_factor (s : Int) :
    -s*s-2*s-1 = -(s+1)*(s+1) := by grind

theorem low_signal_modp (r s : Int) :
    (-2 : Int)*(r*(r+1)*(-1-s)+(-2-r)*(-1-r)*s) =
      -2*(r+1)*(2*s-r) := by grind

-- Twice the signed low character term for s=2; b0,b2 are doubled.
theorem second_quotient_r0 (p h : Int) :
    (h-2)*(p-2)*(p-1)-2*(h-3)*p*(p-1) =
      -(p-1)*((p+2)*h-4*(p+1)) := by grind

theorem second_quotient_r1 (p h : Int) :
    (h-3)*(h-2)+(h-2)*(p-3)*(p-2)-2*(h-3)*p*(p-1) =
      h*h-(p*p+3*p-1)*h+4*p*p+4*p-6 := by grind

theorem second_quotient_r1_square (p : Int) :
    p^4-(p*p+3*p-1)*p*p+4*p*p+4*p-6 =
      -(p-1)*(3*p*p-2*p-6) := by grind

-- Uniform margins after Vandermonde and integer denominator bounds.
theorem large_odd_margin : (4 : Nat)*3^7*140^2 > 4^7*5040 := by decide

theorem large_three_margin : (4 : Nat)*243^3 > 9*2^7*5040 := by decide

theorem small_quotient_margin : (1364 : Nat)*1363/2 > 13*109^2 := by decide

theorem small_three_q3_margin : (1364 : Nat) > 5*11^2 := by decide

theorem small_q2_margin : (2045 : Nat) > 12*11^2 := by decide

theorem cos_margin : (8 : Nat)*22^2 < 63^2 := by decide

-- Integer binomial evaluation; product/division uses C(n,j+1)=C(n,j)*(n-j)/(j+1).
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

def higher (p h s r : Nat) : Nat :=
  let n := p*h
  let k := p*s+r
  -- All checked h are <= 1331; n<=14641, p>=3, hence 9 exponents suffice.
  ((List.range 9).map fun j =>
    let q := p^(j+2)
    if q > n || q/p > k then 0 else
      let g := q/p
      let m := n/q
      ((List.range (min (p-1) (k/g))).map fun u0 =>
        let d := k-(u0+1)*g
        g*(if m == 1 then d+1 else min q (d+1)*choose (m-2) (d/q))).sum).sum

def profilePairs : List (Nat × Nat) :=
  [(3,9),(3,27),(3,81),(3,243),(3,729),
   (5,25),(5,125),(5,625),(7,49),(7,343),(11,121),(11,1331)]

def profiles : List (Nat × Nat × Nat × Nat) :=
  profilePairs.flatMap fun (p,h) =>
    (List.range ((h-1)/2+1)).flatMap fun s =>
      if s < 2 || (p >= 5 && h >= 140 && s >= 10) ||
          (p == 3 && h >= 243 && s >= 12) then [] else
        ((List.range p).filter fun r => allowedResidue p s r &&
          p*s+r <= (p*h-3)/2).map fun r => (p,h,s,r)

def passes (t : Nat × Nat × Nat × Nat) : Bool :=
  let (p,h,s,r) := t
  let k := p*s+r
  15*(low p h s r).natAbs > 15*higher p h s r + 8*k*(k+1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_profile_count : profiles.length = 363 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_margin_remainder :
    profiles.filter (fun t => !(passes t)) =
      [(3,9,2,0),(3,9,2,1),(3,9,2,2),(3,9,3,0),(3,9,3,1)] := by decide

-- Literal raw congruence counts for C27, with deleted points +/-3.
def triangleExact (q k x y : Nat) : Nat :=
  ((List.range k).map fun t0 =>
    let t := t0+1
    ((List.range (k-t+1)).filter fun j =>
      ((Int.ofNat t)*(Int.ofNat y)+3*(Int.ofNat k-Int.ofNat t-2*Int.ofNat j)-Int.ofNat x)
        % (Int.ofNat q) == 0).length).sum

def characterContrast (k x y : Nat) : Int :=
  ([3,9,27] : List Nat).map (fun q =>
    ((List.range (k/q+1)).map fun l =>
      let d := k-q*l
      let sign : Int := if l%2 == 0 then 1 else -1
      sign*(Int.ofNat (choose (27/q) l)) *
        ((Int.ofNat q)*(Int.ofNat (triangleExact q d x y))-
         (Int.ofNat (q/3))*(Int.ofNat (triangleExact (q/3) d x y)))).sum) |>.sum

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_c27_remainder :
    (List.range 5).all (fun k0 => (List.range 9).all (fun x0 =>
      let k := k0+6
      let x := 3*x0
      let v := characterContrast k x 0
      characterContrast k x 1 != v || characterContrast k x 2 != v)) = true := by decide

#print axioms carry_polynomial
#print axioms lower_residue_factor
#print axioms upper_residue_factor
#print axioms last_residue_factor
#print axioms low_signal_modp
#print axioms second_quotient_r0
#print axioms second_quotient_r1
#print axioms second_quotient_r1_square
#print axioms large_odd_margin
#print axioms large_three_margin
#print axioms small_quotient_margin
#print axioms small_three_q3_margin
#print axioms small_q2_margin
#print axioms cos_margin
#print axioms finite_profile_count
#print axioms finite_margin_remainder
#print axioms literal_c27_remainder
