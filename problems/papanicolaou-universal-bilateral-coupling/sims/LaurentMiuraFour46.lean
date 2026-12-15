namespace LaurentMiuraFour46
open LaurentMiura46
-- Extend the free differential algebra to weight ten (through delta^9 W).
def deriv9 (p : Poly) : Poly := norm (p.flatMap fun (m,c) =>
  (List.range 9).filterMap fun j =>
    let b := 16^j
    let a := m/b%16
    if a==0 then none else some (m-b+16*b,Int.ofNat a*c))
def riccati9 (N : Nat) : List Poly :=
  (List.range (N-1)).foldl (fun ws j =>
    let k := j+1
    let prod := (List.range (k-1)).flatMap (fun a => mul ws[a+1]! ws[k-a-1]!)
    ws ++ [norm (scale (-1) (deriv9 ws[k]! ++ prod))])
    [[],[(2,1),(16,-1)]]
def density9 : Poly := [(131072,1),(544,-102),(769,-40),(8194,18),(66,-266),(516,126),(38,420),(10,14)]
def primitive9 : Poly := [(4294967296,-9),(1048832,18),(768,1626),(4368,6804),(65568,1890),(268435457,18),(8193,1242),(65793,1980),(1048593,972),(529,-3564),(4129,-2484),(65,-7182),(16777218,126),(4354,-2772),(65554,-1440),(290,-24732),(1048579,-252),(515,-4788),(4115,-7056),(51,8088),(65540,-630),(276,9072),(4101,1260),(37,6300),(262,1260),(23,-2520),(9,-70)]
theorem density9_identity : norm (scale 9 ((riccati9 9)[9]! ++ scale (-1) density9)) = deriv9 primitive9 := by decide
-- Exact arithmetic in the degree-four and degree-six moment reductions.
theorem degree4_weight (q2 q3 q4 q6 : Int) :
  72*(q3*q3-q6)+51*q2*(q2*q2-2*q4)-80*(q2*q2*q2-3*q2*q4+2*q6) =
  72*q3*q3-29*q2*q2*q2+138*q2*q4-232*q6 := by grind
theorem degree6_weight (q2 q4 : Int) :
  252*(q2*q2-q4)-133*(q2*q2-2*q4) = 119*q2*q2+14*q4 := by grind
-- H9 coefficients for D>=4, scaled by 240 and divided by multinomial.
def weight9 (d : Nat) (Q2 Q3 Q4 Q6 : Int) : Int :=
  match d with
  | 4 => 5*(72*Q3*Q3-29*Q2*Q2*Q2+138*Q2*Q4-232*Q6)
  | 6 => 4*(119*Q2*Q2+14*Q4)
  | 8 => -1800*Q2
  | 10 => 3360
  | _ => 0
-- Solve the last two counts from total degree and frequency, rather than
-- enumerating all weak compositions. Distinct last frequencies ensure a
-- nonzero denominator. Every balanced multiset appears once.
def balancedRows (s : List Int) (d : Nat) : List (List Nat) :=
  (List.range (d+1)).flatMap fun a =>
    (List.range (d-a+1)).filterMap fun b =>
      let r := d-a-b
      let den := s[2]!-s[3]!
      let num := -s[0]!*Int.ofNat a-s[1]!*Int.ofNat b-s[3]!*Int.ofNat r
      let c := num/den
      if den != 0 && den*c == num && 0 ≤ c && c ≤ Int.ofNat r then some [a,b,c.toNat,r-c.toNat] else none
def scaledSmall (s : List Int) (j : Nat) : Poly :=
  norm (([4,6,8].filter (· ≤ j+1)).flatMap fun d =>
    (balancedRows s d).filterMap fun m =>
      let c := multinomial m * weight j d (moment s m 2) (moment s m 4) (moment s m 6)
      if c==0 then none else some (packList m,c))
def scaledMean9 (s : List Int) : Poly :=
  norm ([4,6,8,10].flatMap fun d =>
    (balancedRows s d).filterMap fun m =>
      let c := multinomial m * weight9 d (moment s m 2) (moment s m 3) (moment s m 4) (moment s m 6)
      if c==0 then none else some (packList m,c))
def normalize3 (h : Poly) : Poly :=
  let a := (h.map (fun t => t.1%64)).foldl min 63
  let b := (h.map (fun t => t.1/64%64)).foldl min 63
  let c := (h.map (fun t => t.1/4096%64)).foldl min 63
  let g := (h.map (fun t => t.2.natAbs)).foldl Nat.gcd 0
  norm (h.map (fun (m,v) => (m%262144-pack a b c 0,v / Int.ofNat g)))
def fourInputs (s : List Int) : List Poly :=
  let hs := [scaledSmall s 3,scaledSmall s 5,scaledSmall s 7,scaledMean9 s]
  [(0,-1),(pack 1 1 1 1,1)] :: (hs.filter (fun h => !h.isEmpty)).map normalize3

-- Exact rational monomial coordinate map; only within-mean differences
-- matter. D*(m-anchor) = sum_i (n_i+shift_i)*B_i.
def transformRow (D : Int) (B : List (List Int)) (anchor : Nat)
    (shift : List Int) (p q : Poly) (pairs : List (Nat × Nat)) : Bool :=
  let ed := fun m => (digits m).map Int.ofNat
  D > 0 && B.length ≤ 3 && B.all (fun b => b.length == 4) &&
  shift.length == B.length && pairs.map Prod.fst == p.map Prod.fst &&
  (pairs.all fun (m,n) =>
    m < 262144 && n < 262144 && anchor < 262144 &&
    ((digits n).drop B.length).all (· == 0) &&
    (List.range 4).all fun j =>
      D*((ed m)[j]!-(ed anchor)[j]!) ==
      ((List.range B.length).map fun i => ((ed n)[i]!+shift[i]!)*B[i]![j]!).foldl (· + ·) 0) &&
  norm ((p.zip pairs).map fun ((_,v),(_,n)) => (n,v)) == q
abbrev Row := Nat × List Int × List (Nat × Nat)
def transformAll (D : Int) (B : List (List Int)) (F R : List Poly)
    (rows : List Row) : Bool :=
  F.head? == some [(0,-1),(pack 1 1 1 1,1)] && R.head? == F.head? &&
  F.length == R.length && F.length == rows.length+1 &&
  (((F.drop 1).zip (R.drop 1)).zip rows).all fun ((p,q),anchor,shift,ps) =>
    transformRow D B anchor shift p q ps

-- Independent finite signed-minor census for return-row lengths 4,4,4/6.
def det3 (a b c : List Int) : Int :=
  a[0]!*(b[1]!*c[2]!-b[2]!*c[1]!) - a[1]!*(b[0]!*c[2]!-b[2]!*c[0]!) + a[2]!*(b[0]!*c[1]!-b[1]!*c[0]!)
def cross (u v w : List Nat) : List Int := (List.range 4).map fun i =>
  let rem := fun (x : List Nat) => (x.take i ++ x.drop (i+1)).map Int.ofNat
  (if i%2 == 0 then 1 else -1) * det3 (rem u) (rem v) (rem w)
def canon (s : List Int) : Option (List Int) :=
  let g := s.foldl (fun x a => Nat.gcd x a.natAbs) 0
  if g == 0 || s.contains 0 || s.eraseDups.length != 4 || !(s.any (· < 0)) || !(s.any (· > 0)) then none else
  let p := (s.map (fun x => x / Int.ofNat g)).mergeSort (· ≤ ·)
  let q := p.reverse.map (fun x => -x)
  some (if p.lex q then p else q)
def uniqueSorted (xs : List (List Int)) : List (List Int) :=
  ((xs.mergeSort (fun a b => !b.lex a)).foldl (fun acc x =>
    if acc.head? == some x then acc else x::acc) []).reverse
def census4 : List (List Int) :=
  let r := (rows 4).filter (fun m => m.all (· < 4))
  let nxt := (rows 6).filter (fun m => m.all (· < 6))
  (uniqueSorted (r.flatMap fun u => r.flatMap fun v => (r++nxt).filterMap fun w => canon (cross u v w))).filter fun s =>
    (rows 2).all (fun m => dot s m != 0) && r.any (fun m => dot s m == 0)
end LaurentMiuraFour46
