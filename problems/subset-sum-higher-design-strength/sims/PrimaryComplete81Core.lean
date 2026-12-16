import TopSocleInside81Core

namespace PrimaryComplete81

-- The three quotient carry polynomials differ by consecutive linear terms.
theorem carry_diff01 (s : Int) : (s+2)*(s+1)-(s+1)*s = 2*(s+1) := by grind
theorem carry_diff12 (s : Int) : (s+1)*s-s*(s-1) = 2*s := by grind

-- Adjacent t-residues on the boundary of the rank-one quotient.
theorem rank1_boundary (p s : Int) :
    (s+1)*(2+p*s)-s*(2*p+p*(s-1))=2*(s+1) := by grind

-- After extracting the alternating binomial prefix, put s=qJ+u.
theorem normalized_first_moment (m q J u d : Int) :
    (m-1)*(q*J+u+d)-q*m*J=(m-1)*(u+d)-q*J := by grind

-- The low coefficients have a simple affine dependence on the unit index.
theorem low_first (p r i B0 B : Int) :
    (r-i+1)*B0-(p-1-r+i)*B=(r-i+1)*(B0+B)-p*B := by grind
theorem low_second (p r i B B2 : Int) :
    -(p+r-i+1)*B+(i-r-1)*B2=(i-r-1)*(B+B2)-p*B := by grind
theorem gap_first (p B0 B : Int) :
    (p-2)*(B0+B)-p*B-(-p*B)=(p-2)*(B0+B) := by grind
theorem gap_second (p B B2 : Int) :
    (p-2)*(B+B2)-p*B-(-p*B)=(p-2)*(B+B2) := by grind

-- Scalar threshold inequalities for the additional rank-two margin.
theorem small_s2_margin : (2048 : Nat)-3 > 2*81 := by decide
theorem small_s3_margin : (2048 : Nat)^2 > 8*2*3*11^3 := by decide
theorem small_s4_margin : (2048 : Nat)^2 > 8*2*3*14^3 := by decide
theorem large_h_gap_margin : (2048 : Nat)^3 > 48*2*11*109^3 := by decide
theorem proper_s2_margin : (2048 : Nat) > 12+9*11^2 := by decide

def outResidue (p s r : Nat) : Bool :=
  (r == 0 && s%p == 0) || ((r == p-2 || r == p-1) && s%p == p-1)

def insideResidue (p s r : Nat) : Bool :=
  if r == 0 || (p >= 5 && r == 1) then s%p == 0 || s%p == 2
  else if r == p-2 || (p >= 5 && r == p-3) then s%p == p-1 || s%p == p-3
  else if r == p-1 then s%p == p-1
  else false

def outProfiles : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  profileTriples.flatMap fun (p,h,H) =>
    (List.range (H-1)).flatMap fun E0 =>
      let E := E0+2
      (List.range ((h-1)/2+1)).flatMap fun s =>
        if s < p-1 || (p >= 5 && h >= 140 && s >= 10) ||
            (p == 3 && h >= 243 && s >= 12) then [] else
          ((List.range p).filter fun r => outResidue p s r &&
            p*s+r <= (p*h-3)/2).map fun r => (p,h,H,E,s,r)

def properHigher (p h E s r : Nat) : Nat :=
  let n := p*h
  let k := p*s+r
  if E == 2 && h == p*p then 0 else
    let nu := n / p^(max E 3)
    ((List.range (E-1)).map fun j =>
      let q := p^(j+2)
      let g := q/p
      nu*g*((List.range (min (p-1) (k/g))).map fun u0 =>
        coeff n q (k-(u0+1)*g)).sum).sum

def rank2Higher (p h H E s r : Nat) : Nat :=
  let n := p*h
  let k := p*s+r
  let e := H+1-E
  ((List.range (E-1)).map fun j =>
    let q := p^(j+2)
    let g := q/p
    p^(j+1+min (j+1) e)*((List.range (min (p-1) (k/g))).map fun u0 =>
      coeff n q (k-(u0+1)*g)).sum).sum

def gap (p h s r : Nat) : Nat :=
  (p-2)*(choose (h-3) (s-1)+choose (h-3) (if r == 0 then s-2 else s))

def properPass (t : Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (p,h,_,E,s,r) := t
  (low p h s r).natAbs > properHigher p h E s r + 2*comparator p h E s r

def rank2Profiles : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  outProfiles.filter fun (_,_,H,E,_,_) => H+1-E <= E

def rank2Pass (t : Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (p,h,H,E,s,r) := t
  gap p h s r > 2*rank2Higher p h H E s r

def insideSmall : List (Nat × Nat × Nat × Nat) :=
  ([1,2] : List Nat).flatMap fun c =>
    ([3,5,7,11] : List Nat).flatMap fun p =>
      let h := p*p
      (List.range ((h-1)/2+1)).flatMap fun s =>
        if s < 2 || (c == 2 && s < p) then [] else
          ((List.range p).filter fun r => insideResidue p s r &&
            p*s+r <= (p*h-3)/2).map fun r => (c,p,s,r)

def insidePass (t : Nat × Nat × Nat × Nat) : Bool :=
  let (c,p,s,r) := t
  let h := p*p
  let k := p*s+r
  let J := if c == 1 then 0 else p*p*((List.range (min (p-1) (k/p))).map fun u0 =>
    coeff (p*h) (p*p) (k-(u0+1)*p)).sum
  15*(low p h s r).natAbs > 15*J+16*comparator p h 2 s r

-- Exact literal remainder on C9 x C3, with midpoint deletion +/- a.
def triangle (j k a1 a2 x1 x2 y1 y2 : Nat) : Nat :=
  ((List.range k).map fun t0 =>
    let t := t0+1
    ((List.range (k-t+1)).filter fun i =>
      let d := Int.ofNat k-Int.ofNat t-2*Int.ofNat i
      let phase1 := (Int.ofNat t)*(Int.ofNat y1)+(Int.ofNat a1)*d-Int.ofNat x1
      let phase2 := (Int.ofNat t)*(Int.ofNat y2)+(Int.ofNat a2)*d-Int.ofNat x2
      phase1 % (Int.ofNat (3^(min 2 j))) == 0 && phase2 % (Int.ofNat (3^(min 1 j))) == 0).length).sum

def charContrast (k a1 a2 x1 x2 y1 y2 : Nat) : Int :=
  ([1,2] : List Nat).map (fun j =>
    let q := 3^j
    ((List.range (k/q+1)).map fun l =>
      let d := k-q*l
      let sign : Int := if l%2 == 0 then 1 else -1
      sign*(Int.ofNat (choose (27/q) l)) *
        ((Int.ofNat (Didx j))*(Int.ofNat (triangle j d a1 a2 x1 x2 y1 y2))-
         (Int.ofNat (Didx (j-1)))*(Int.ofNat (triangle (j-1) d a1 a2 x1 x2 y1 y2)))).sum) |>.sum

def allowed (a1 a2 y1 y2 : Nat) : Bool :=
  !((a1 == y1 && a2 == y2) || ((a1+y1)%9 == 0 && (a2+y2)%3 == 0))

def witness (k a1 a2 x1 x2 : Nat) : Bool :=
  let v := charContrast k a1 a2 x1 x2 0 0
  ([(1,0),(0,1),(2,0),(1,1),(2,1),(0,2)] : List (Nat × Nat)).any (fun (y1,y2) =>
    allowed a1 a2 y1 y2 && charContrast k a1 a2 x1 x2 y1 y2 != v)

def literalRemainder (a1 a2 : Nat) : Bool :=
  (List.range 4).all fun k0 => (List.range 9).all fun x1 => (List.range 3).all fun x2 =>
    witness (k0+7) a1 a2 x1 x2

#print axioms carry_diff01
#print axioms carry_diff12
#print axioms rank1_boundary
#print axioms normalized_first_moment
#print axioms low_first
#print axioms low_second
#print axioms gap_first
#print axioms gap_second
#print axioms small_s2_margin
#print axioms small_s3_margin
#print axioms small_s4_margin
#print axioms large_h_gap_margin
#print axioms proper_s2_margin

end PrimaryComplete81
