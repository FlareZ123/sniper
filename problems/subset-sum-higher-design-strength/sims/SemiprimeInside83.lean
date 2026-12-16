import Lean

/-! Scalar nonresonance for the even-semiprime spectator contrast.
The variables P=p-1, Q=q-1, d=k mod p (in 1..p), s=floor((k-1)/p).
The doubled short coefficients are d*(d+1), (P-d)*(P-d-1).
This lemma proves the two cleared scalar equations cannot coexist
in the nonmiddle even-d branch. -/

theorem no_simultaneous_scalar_zero
    (P Q d s : Int)
    (hP : 0 < P) (hQ : 0 < Q) (hs : 0 < s)
    (hd : 0 < d) (hdP : d < P)
    (he : Q*d = P*s)
    (ho : Q*(d*(d+1)*(2*Q+1-s) + (P-d)*(P-d-1)*s) =
          (P+1)*P*s*(2*Q+1-s)) : False := by
  have hA : Q*d*(d+1)*(2*Q+1-s) = P*s*(d+1)*(2*Q+1-s) := by
    rw [he]
  have hB : Q*(P-d)*(P-d-1)*s = P*s*(P-d)*(2*Q+1-s) := by
    grind
  have hC : (P-d)*s*(Q*(P-d-1) - P*(2*Q+1-s)) = 0 := by
    grind
  have hpos : (P-d)*s ≠ 0 := by
    exact Int.ne_of_gt (Int.mul_pos (by omega) hs)
  have hD : Q*(P-d-1) = P*(2*Q+1-s) := by
    have := (Int.mul_eq_zero.mp hC).resolve_left hpos
    omega
  have hE : P*Q + P + Q = 0 := by
    grind
  have hPQ : 0 < P*Q := Int.mul_pos hP hQ
  omega

#print axioms no_simultaneous_scalar_zero

namespace InsideSemiprime83

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun c i => c * (n-i) / (i+1)) 1

def signedChoose (n : Nat) (k : Int) : Int :=
  if k < 0 then 0 else Int.ofNat (choose n k.toNat)

def paritySign (i : Nat) : Int := if i % 2 = 0 then 1 else -1

def scalarData (p q k : Nat) : Int × Int × Int × Int :=
  let j := k / 2
  let s := (k-1)/p
  let d := k-p*s
  let t := (j-1)/p
  let w := j-p*t
  let a := d*(d+1)/2 - (if d = p then 1 else 0)
  let b := if d ≤ p-2 then (p-d-1)*(p-d-2)/2 else 0
  let c := p*(p-1)-a-b
  let ae := min w (p-1)
  let O := paritySign s * (Int.ofNat a * signedChoose (2*q-3) s -
     Int.ofNat c * signedChoose (2*q-3) (Int.ofNat s-1) +
     Int.ofNat b * signedChoose (2*q-3) (Int.ofNat s-2))
  let E := paritySign t * (Int.ofNat ae * signedChoose (q-2) t -
     Int.ofNat (p-1-ae) * signedChoose (q-2) (Int.ofNat t-1))
  let N := k/p
  let Lo := Int.ofNat (k*(k+1)/2) - Int.ofNat (N*(k+1)) + Int.ofNat (p*N*(N+1)/2)
  let Le := Int.ofNat (j-j/p)
  (O,E,Lo,Le)

def rawCount (p q k v x : Nat) : Nat :=
  (List.range k).foldl (fun acc r0 =>
    let r := r0+1
    let i0 := (x+2*q-(r*v)%(2*q))%(2*q)
    if r%p=0 || i0 > k-r then acc else acc + 1 + (k-r-i0)/(2*q)) 0

def rejectsParity (p q k delta : Nat) : Bool :=
  let (O,E,Lo,Le) := scalarData p q k
  let e := paritySign delta
  let z := Lo+e*Le-O-e*E
  if z < 0 || (O+e*E).natAbs ≥ 2*q*k+k/2 || z % (Int.ofNat (2*q)) != 0 then true
  else
    let b := z.toNat/(2*q)
    (List.range q).all fun u =>
      let x := 2*u+delta
      ([q,q+1,2,3,4,2*q-1] ++ (List.range (2*q-2)).map (·+2)).any
        (fun v => rawCount p q k v x != b)

def rejectsQ (p q : Nat) : Bool :=
  (List.range ((p*q-1)/2)).all fun j =>
    let k := 2*j
    if k < 4 || k < p then true
    else rejectsParity p q k 0 && rejectsParity p q k 1

def primeTest (n : Nat) : Bool :=
  n ≥ 2 && (List.range (n-2)).all (fun i => n%(i+2) != 0)

def finiteTail (p : Nat) : Bool :=
  (List.range (26*p)).all fun q =>
    if q < 5 || q = p || !primeTest q then true else rejectsQ p q

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem p3_tail : finiteTail 3 = true := by decide
#print axioms p3_tail

end InsideSemiprime83
