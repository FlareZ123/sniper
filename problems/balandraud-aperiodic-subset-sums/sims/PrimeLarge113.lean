import Std

namespace PrimeLarge113
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def need (m : Nat) : Nat := (m+1)^2/4+1
def tri (m : Nat) : Nat := m*(m+1)/2

theorem square_factor (p : Nat) (hp : 4<=p) : 8*(p-2)<=p*p := by
  obtain ⟨s,rfl⟩ : ∃ s,p=s+4 := ⟨p-4,by omega⟩
  rw [show s+4-2=s+2 by omega]
  simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul]
  omega

theorem dense_line_product (p a c : Nat)
    (ha : a*a+2*a+5<=4*p) (hc : p<=c) (hpa : 2*a+5<=p) :
    (a+c)*(a+c+2)+4<=c*c+p*c+2*p+2 := by
  have h := Nat.mul_le_mul_right c hpa
  simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul] at *
  rw [Nat.mul_comm c a, Nat.mul_comm c 2] at *
  rw [show 2*a*c=2*(a*c) by ac_rfl] at h
  omega

theorem pair_count (n p : Nat) (h : 2*p<=n) : n*n<=2*n*(n-p) := by
  have h1 : n<=2*(n-p) := by omega
  have h2 := Nat.mul_le_mul_left n h1
  simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h2

-- All small odd p (including nonprimes), cubic-density cardinality regime.
def rmax (p : Nat) : Nat := (List.range p).foldl (fun r j => if j*(j+1)<=p-1 then j else r) 0

def row (p m a : Nat) : Bool :=
  let b := max ((p+1)/2) (need a)
  if m < 2*p-1 || need m > (p^3+1)/2 || a=0 || b>=p || 2^a<(p+1)/2 then true else
    let k := m-a
    let q := k/(p-2)
    let s := k%(p-2)
    let z := 1+(p-2-s)*tri q+s*tri (q+1)
    decide (q+(if s>0 then 1 else 0)<=p-rmax p ∧ b*z>=need m)

def checkP (p : Nat) : Bool := (List.range (p*p+1)).all fun m =>
  (List.range (2*p+1)).all fun a => row p m a

theorem small_cubic : ([5,7,9,11,13,15,17,19,21,23] : List Nat).all checkP = true := by decide

end PrimeLarge113

#print axioms PrimeLarge113.square_factor
#print axioms PrimeLarge113.dense_line_product
#print axioms PrimeLarge113.pair_count
#print axioms PrimeLarge113.small_cubic
