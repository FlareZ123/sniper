import Std

-- Twice the signed unit/nonunit raw contrast, after subtracting the
-- unit-t triangle total. This identity holds for all integer arguments.
theorem small_slice_contrast (p s r A0 C : Int) :
    p*((p-1)*s*s+2*s*(r+1)+2*A0-2*C) -
      (p*(p-1)*s*s+2*(p-1)*(r+1)*s+r*(r+1)) =
      2*((r+1)*s+p*(A0-C))-r*(r+1) := by grind

theorem penultimate_full_units (p s : Int) :
    2*(p-1)*s+p*((p-1)-2*s)-(p-2)*(p-1) = 2*(p-1-s) := by grind

theorem penultimate_missing_unit (p : Int) :
    2*(p-1)^2+p*((p-3)-2*(p-2))-(p-2)*(p-1) = 0 := by grind

theorem last_residue_contrast (p s : Int) :
    2*p*s+p*((p-1)-2*s)-p*(p-1) = 0 := by grind

theorem third_last_contrast (p : Int) :
    2*(p-2)*(p-1)+p*((p-3)-2*(p-2))-(p-3)*(p-2) = -2 := by grind

theorem penultimate_margin_polynomial (p : Int) :
    (p-2)*(p*p-2)-2*p*(p-1)-2*(p-2) = (p-4)*p*p-2*p+8 := by grind

theorem low_signal_modp (r s : Int) :
    (-2 : Int)*(r*(r+1)*(-1-s)+(-2-r)*(-1-r)*s) =
      -2*(r+1)*(2*s-r) := by grind

theorem large_odd_margin : (4 : Nat)*3^7*140^2 > 4^7*5040 := by decide
theorem large_three_margin : (4 : Nat)*243^3 > 9*2^7*5040 := by decide
theorem small_H3_margin : (2048 : Nat)^2 > 24*109^2 := by decide
theorem small_p3_s4_margin : (2048 : Nat) > 4*14^2 := by decide
theorem small_p3_s3_margin : (2048 : Nat) > 8*11^2 := by decide
theorem low_r1_margin : (9 : Nat)*5 > 32 := by decide

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun c j => c*(n-j)/(j+1)) 1

def chooseI (n : Nat) (k : Int) : Int :=
  if k < 0 then 0 else Int.ofNat (choose n k.toNat)

def allowedResidue (p s r : Nat) : Bool :=
  if p == 3 || r == 0 || r == p-2 || r == p-1 then true
  else if r == 1 || r == p-3 then s%p == 0 || s%p == p-1
  else false

def low (p h s r : Nat) : Int :=
  let pi : Int := p
  let ri : Int := r
  let si : Int := s
  let b0 := ri*(ri+1)/2
  let b2 := (pi-2-ri)*(pi-1-ri)/2
  let b1 := pi*(pi-1)-b0-b2
  b0*chooseI (h-3) si-b1*chooseI (h-3) (si-1)+b2*chooseI (h-3) (si-2)

theorem low_c27_s1 : low 3 9 1 1 = 1 := by decide
theorem low_c27_s2 : low 3 9 2 1 = -15 := by decide

def coeff (n q d : Nat) : Nat := min q (d+1) * choose (n/q-2) (d/q)

def higher (p h H E s r : Nat) : Nat :=
  let n := p*h
  let k := p*s+r
  let mu := n / p^E
  let e := min (E-1) (H+1-E)
  ((List.range (e-1)).map fun j =>
    let q := p^(j+2)
    let g := q/p
    mu*g*((List.range (min (p-1) (k/g))).map fun u0 =>
      coeff n q (k-(u0+1)*g)).sum).sum

def comparator (p h E s r : Nat) : Nat :=
  let n := p*h
  let k := p*s+r
  let q := p^E
  ((List.range (min k (q-1))).map fun i0 =>
    let i := i0+1
    if i%p == 0 then 0 else coeff n q (k-i)).sum

def profileTriples : List (Nat × Nat × Nat) :=
  [(3,9,2),(3,27,3),(3,81,4),(3,243,5),(3,729,6),
   (5,25,2),(5,125,3),(5,625,4),(7,49,2),(7,343,3),(11,121,2),(11,1331,3)]

def profiles : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  profileTriples.flatMap fun (p,h,H) =>
    (List.range (H-1)).flatMap fun E0 =>
      let E := E0+2
      (List.range ((h-1)/2+1)).flatMap fun s =>
        if s < max p (p^(E-2)) || (p >= 5 && h >= 140 && s >= 10) ||
            (p == 3 && h >= 243 && s >= 12) then [] else
          ((List.range p).filter fun r => allowedResidue p s r &&
            p*s+r <= (p*h-3)/2).map fun r => (p,h,H,E,s,r)

def passes (t : Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (p,h,H,E,s,r) := t
  (low p h s r).natAbs > higher p h H E s r + 2*comparator p h E s r

-- Exact characters summed by order on G=C9 x C3, midpoint deletion +/- (3,0).
-- D_j = |G / 3^j G| for j=0,1,2.
def Didx (j : Nat) : Nat := 3^(min 2 j+min 1 j)

def triangle (j k X y1 y2 : Nat) : Nat :=
  ((List.range k).map fun t0 =>
    let t := t0+1
    ((List.range (k-t+1)).filter fun i =>
      let phase := (Int.ofNat t)*(Int.ofNat y1)+3*(Int.ofNat k-Int.ofNat t-2*Int.ofNat i)-3*Int.ofNat X
      phase % (Int.ofNat (3^(min 2 j))) == 0 && (t*y2)%(3^(min 1 j)) == 0).length).sum

def characterContrast (k X y1 y2 : Nat) : Int :=
  ([1,2] : List Nat).map (fun j =>
    let q := 3^j
    ((List.range (k/q+1)).map fun l =>
      let d := k-q*l
      let sign : Int := if l%2 == 0 then 1 else -1
      sign*(Int.ofNat (choose (27/q) l)) *
        ((Int.ofNat (Didx j))*(Int.ofNat (triangle j d X y1 y2))-
         (Int.ofNat (Didx (j-1)))*(Int.ofNat (triangle (j-1) d X y1 y2)))).sum) |>.sum

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_c9_c3 :
    (List.range 11).all (fun k0 => (List.range 3).all (fun X =>
      let k := k0+2
      let v := characterContrast k X 0 0
      characterContrast k X 1 0 != v || characterContrast k X 0 1 != v)) = true := by decide

#print axioms small_slice_contrast
#print axioms penultimate_full_units
#print axioms penultimate_missing_unit
#print axioms last_residue_contrast
#print axioms third_last_contrast
#print axioms penultimate_margin_polynomial
#print axioms low_signal_modp
#print axioms large_odd_margin
#print axioms large_three_margin
#print axioms small_H3_margin
#print axioms small_p3_s4_margin
#print axioms small_p3_s3_margin
#print axioms low_r1_margin
#print axioms low_c27_s1
#print axioms low_c27_s2
#print axioms literal_c9_c3
