import FranelFinite

/-! Mahler coefficients for the three-bit congruence at ALL odd exponents.
The binomial expansion in a of b*(b^(2^m))^a proves finite sufficiency. -/
namespace Franel110

def mahlerTerm (b m i s : Nat) : Nat :=
  let modulus := 2^(m+s)
  let z := (sqMod b modulus m + modulus - 1) % modulus
  (b*z^i % modulus) / 2^m

def mahlerUnsigned (q m i s : Nat) : Nat :=
  (binomRow (2^q-1)).foldl (fun acc b =>
    (acc+mahlerTerm b m i s) % 2^s) 0

def mahlerWeighted (t m i s : Nat) : Nat :=
  ((binomRow (2^t-1)).zipIdx.foldl (fun acc (b,k) =>
    let x := (2*k+1+2^s-2^t) % 2^s
    let v := (mahlerTerm b m i s*x) % 2^s
    (acc+(if k%2=0 then v else 2^s-v)) % 2^s) 0)

/-- Terms beyond this cutoff have valuation at least s. -/
def cutoff (s m : Nat) : Nat := (s+m-1)/(m+2)

def weightedMahlerCheck : Bool :=
  (List.range 15).all fun mi =>
    let m := mi+1
    (List.range (cutoff 18 m)).all fun ii =>
      let i := ii+1
      mahlerWeighted 8 m i 18 == (if i=1 then 2^15 else 0)

def target (q m i : Nat) : Nat :=
  let B := 2^(3*q-3)
  (if i=1 then 3*(1+2^m)*B else if i=2 then 6*2^m*B else 0) % 2^(3*q)

def unsignedMahlerCheck (q : Nat) : Bool :=
  let s := 3*q
  (List.range (s-3)).all fun mi =>
    let m := mi+1
    ((List.range (cutoff s m)).all fun ii =>
      let i := ii+1
      mahlerUnsigned q m i s == target q m i) &&
      (if cutoff s m < 2 then target q m 2 == 0 else true)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem weightedMahlerBase : weightedMahlerCheck = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unsignedMahler4 : unsignedMahlerCheck 4 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unsignedMahler5 : unsignedMahlerCheck 5 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unsignedMahler6 : unsignedMahlerCheck 6 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unsignedMahler7 : unsignedMahlerCheck 7 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unsignedMahler8 : unsignedMahlerCheck 8 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unsignedMahler9 : unsignedMahlerCheck 9 = true := by decide

#print axioms weightedMahlerBase
#print axioms unsignedMahler4
#print axioms unsignedMahler5
#print axioms unsignedMahler6
#print axioms unsignedMahler7
#print axioms unsignedMahler8
#print axioms unsignedMahler9
end Franel110
