import Std
namespace DecoratedTriangle92

def facets : List Nat := [7,11,21,41,49,38,26,50,28,44]
def subsetMask (a b : Nat) : Bool := (a &&& b) == a
def bits (a : Nat) : Nat := ((List.range 6).filter (fun i => a.testBit i)).length
def multiplicity (a : Nat) : Nat := (facets.filter (fun b => subsetMask a b)).length

theorem pair_twice : ((List.range 64).filter (fun a => bits a == 2)).all
    (fun a => multiplicity a == 2) = true := by decide

theorem small_faces_not_unique : ((List.range 64).filter (fun a => bits a <= 2)).all
    (fun a => 2 <= multiplicity a) = true := by decide

theorem no_tetrahedron : ((List.range 64).filter (fun a => bits a == 4)).all
    (fun a => !(((List.range 64).filter (fun b => bits b == 3 && subsetMask b a)).all
      (fun b => facets.contains b))) = true := by decide

theorem boundary_kernel (a b c d e f g h i j : Int)
    (h12 : a+b=0) (h13 : -a+c=0) (h14 : -b+d=0)
    (h15 : -c+e=0) (h16 : -d-e=0) (h23 : a+f=0)
    (h24 : b+g=0) (h25 : -g+h=0) (h34 : i+j=0)
    (h35 : c-i=0) (h46 : d+j=0) :
    a=0 /\ b=0 /\ c=0 /\ d=0 /\ e=0 /\ f=0 /\ g=0 /\ h=0 /\ i=0 /\ j=0 := by omega

theorem parity_path (a b c : Nat) (h1 : (a+b)%2=1) (h2 : (a+c)%2=1) :
    1<=a \/ (1<=b /\ 1<=c) := by omega

theorem x_degree_no_extra (k q r : Nat) (hq : q+2<=k) (hr : r<=3) :
    2*q+r<2*k := by omega

theorem slice_witness_lower (k q r y : Nat)
    (hc : (q+1=k /\ r=2 /\ 6<=y) \/
          (q+1=k /\ r=1 /\ 9<=y) \/
          (q+2=k /\ r=3 /\ 9<=y)) :
    2*k+6<=2*q+r+y := by omega

theorem reg_slice_bound (k t m h q r1 r3 : Nat)
    (ht : 1<=t) (hp : 1<=h) (hq : q+h=k) (hc : m+r1+r3<=t) :
    2*q+2*m+r1+r3+(5*m+h-1)<=2*k+7*t-2 := by omega

theorem reg_empty_slice_bound (k t m h q r1 r3 : Nat)
    (ht : 1<=t) (hp : m<h) (hq : q+h=k) (hc : m+r1+r3<=t) :
    2*q+2*m+r1+r3<=2*k+7*t-2 := by omega

theorem reg_attain (k t q : Nat) (ht : 1<=t) (hq : q+1=k) :
    2*q+2*t+5*t=2*k+7*t-2 := by omega

theorem sum_witness_count (k t total : Nat) (h : total+1=k+t) :
    2*total+6*t=2*k+8*t-2 := by omega

theorem linear_padding (k j t : Nat) (hj : 1<=j) (hjk : j<=k) (ht : 1<=t) :
    k+8*t-1<=k-j+(2*j+8*t-2) /\ k-j+(2*j+7*t-1)<=2*k+7*t-1 := by omega

theorem intercept_excess (t : Nat) (ht : 2<=t) :
    (8*t-1)-(7*t-1)=t /\ 8*t-1>7*t := by omega

#print axioms pair_twice
#print axioms small_faces_not_unique
#print axioms no_tetrahedron
#print axioms boundary_kernel
#print axioms parity_path
#print axioms x_degree_no_extra
#print axioms slice_witness_lower
#print axioms reg_slice_bound
#print axioms reg_empty_slice_bound
#print axioms reg_attain
#print axioms sum_witness_count
#print axioms linear_padding
#print axioms intercept_excess
end DecoratedTriangle92
