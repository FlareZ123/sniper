import Std

theorem carry_total (p s r d A0 A1 A2 : Int)
    (h1 : A0+A1+A2=p-1) (h2 : 2*(A0-A2)=2*(r+d)-(p-1)) :
    A0*(s+2)*(s+1)+A1*(s+1)*s+A2*s*(s-1)+s*(s-1)+2*s*(1-d) =
      p*s*s+s*(2*r+1)+2*A0 := by grind

theorem raw_slice_difference (p s r A0 C : Int) :
    (p*s*s+s*(2*r+1)+2*A0)-(s*(s-1)+2*C) =
      p*s*s-s*s+2*s*(r+1)+2*(A0-C) := by grind

theorem signal_residue (r s : Int) :
    (-2 : Int)*(r*(r+1)*(-1-s)+(-2-r)*(-1-r)*s) =
      -2*(r+1)*(2*s-r) := by grind

theorem first_order_expansion (a b p : Int) (n : Nat) :
    ∃ z : Int, (a+p*b)^(n+1) = a^(n+1)+p*(Int.ofNat (n+1))*a^n*b+p*p*z := by
  induction n with
  | zero => exact ⟨0, by simp; grind⟩
  | succ n ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨(Int.ofNat (n+1))*a^n*b*b+z*(a+p*b), ?_⟩
    rw [show n+1+1 = n+1+1 by rfl, Int.pow_succ (a+p*b) (n+1), hz]
    simp only [Int.pow_succ]
    grind

theorem power_congruence (a b p : Int) (m : Nat) (q : Int)
    (hp : Int.ofNat m = p*q) : ∃ z : Int, (a+p*b)^m-a^m=p*p*z := by
  cases m with
  | zero => exact ⟨0, by simp⟩
  | succ n =>
    obtain ⟨z,hz⟩ := first_order_expansion a b p n
    refine ⟨q*a^n*b+z, ?_⟩
    rw [hz, hp]
    grind

theorem large_odd_margin : (4 : Nat)*3^7*140^2 > 4^7*5040 := by decide
theorem large_three_margin : (4 : Nat)*243^3 > 9*2^7*5040 := by decide
theorem small_s2_margin : (2048 : Nat) > 9*11^2+12 := by decide
theorem small_s3_odd_margin : (2048 : Nat) > 16*11^2 ∧ (2048 : Nat) > 56 := by decide
theorem small_H3_margin : (2048 : Nat)^2 > 24*109^2 := by decide
theorem small_p3_s4_margin : (2048 : Nat) > 4*14^2 := by decide
theorem small_p3_s3_margin : (2048 : Nat) > 8*11^2 := by decide
theorem large_p_low_margin : (13 : Nat)*12*(2*11-3) > 600 ∧ 200*(169-3)>145*169 := by decide

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun c j => c*(n-j)/(j+1)) 1

def chooseI (n : Nat) (k : Int) : Int :=
  if k < 0 then 0 else Int.ofNat (choose n k.toNat)

def allowedResidue (p s r : Nat) : Bool :=
  let u := s%p
  let S := (s/p)%p
  let e := u == 0 || u == p-1
  let I := if u == p-1 then 1 else 0
  let congr (A0 C : Nat) : Bool :=
    let ui : Int := u
    ((-ui*ui+2*ui*(Int.ofNat r+1)+2*Int.ofNat A0-2*Int.ofNat C) % (Int.ofNat p)) == 0
  if r == 0 then congr 0 S || (e && congr 0 (S+I))
  else if p >= 5 && r == 1 then e && congr 0 (2*S+I)
  else if p >= 5 && r == p-3 then e && congr ((p-3)/2) ((p-2)*S+u-I)
  else if r == p-2 then congr ((p-1)/2) ((p-1)*S+u) ||
    (e && congr ((p-3)/2) ((p-1)*S+u-I))
  else if r == p-1 then u == p-1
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

def higher (p h H E s r : Nat) : Nat :=
  let n := p*h
  let k := p*s+r
  let nu := n / p^E
  let f := min (E-1) (H+1-E)
  ((List.range (f-1)).map fun j =>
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
  [(3,9,2),(3,27,3),(3,81,4),(3,243,5),(3,729,6),
   (5,25,2),(5,125,3),(5,625,4),(7,49,2),(7,343,3),
   (11,121,2),(11,1331,3)]

def profiles : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  profileTriples.flatMap fun (p,h,H) =>
    (List.range (H-1)).flatMap fun E0 =>
      let E := E0+2
      (List.range ((h-1)/2+1)).flatMap fun s =>
        if s < 2 || (p >= 5 && h >= 140 && s >= 10) ||
            (p == 3 && h >= 243 && s >= 12) then [] else
          ((List.range p).filter fun r =>
            allowedResidue p s r && p*s+r <= (p*h-3)/2).map fun r => (p,h,H,E,s,r)

def passes (t : Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (p,h,H,E,s,r) := t
  (low p h s r).natAbs > higher p h H E s r + 2*comparator p h E s r

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_profile_count : profiles.length = 452 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_exceptions : profiles.filter (fun t => !passes t) =
    [(3,9,2,2,2,0),(3,9,2,2,2,2)] := by decide

def combinedProfiles := profiles.filter fun t =>
  let (p,_,_,E,s,_) := t
  s >= max p (p^(E-2))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem combined_count : combinedProfiles.length = 330 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem combined_all_margins : combinedProfiles.all passes = true := by decide

def rawDiffA (K : Nat) : Nat :=
  ((List.range K).map fun t0 => let t := t0+1; if t%3 == 0 then 0 else K-t+1).sum

def rawDiffZero (K X : Nat) : Nat :=
  ((List.range K).map fun t0 =>
    let t := t0+1
    if t%3 == 0 then 0 else
      ((List.range (K-t+1)).filter fun i => (2*i+3-(K-t)%3)%3 == X).length).sum

def contrast27 (k X : Nat) : Int :=
  27*Int.ofNat (rawDiffZero k X) + 9*((List.range (k/3)).map fun l0 =>
    let l := l0+1
    (-1 : Int)^l * Int.ofNat (choose 9 l) * Int.ofNat (rawDiffA (k-3*l))).sum

theorem literal_small_remainder :
    contrast27 4 0 = 27 ∧ contrast27 6 0 = -297 ∧
    ((List.range 3).all fun X => contrast27 8 X == 243) = true := by decide

#print axioms carry_total
#print axioms raw_slice_difference
#print axioms signal_residue
#print axioms first_order_expansion
#print axioms power_congruence
#print axioms large_odd_margin
#print axioms large_three_margin
#print axioms small_s2_margin
#print axioms small_s3_odd_margin
#print axioms small_H3_margin
#print axioms small_p3_s4_margin
#print axioms small_p3_s3_margin
#print axioms large_p_low_margin
#print axioms finite_profile_count
#print axioms exact_exceptions
#print axioms combined_count
#print axioms combined_all_margins
#print axioms literal_small_remainder
