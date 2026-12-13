import Std
namespace ToughDeficiency22
theorem supermodular_gain (ds dt du di es et eu ei x r q : Int)
    (hd : du + di = ds + dt + r - q)
    (he : eu + ei = es + et + x)
    (hr : r ≤ x) (hq : 0 ≤ q) :
    0 ≤ (eu-du) + (ei-di) - (es-ds) - (et-dt) := by omega
theorem max_overlap (M dT dU dI eI : Int)
    (hU : dU ≤ M) (hI : dI ≤ eI) (hE : eI ≤ dT)
    (hs : M+dT ≤ dU+dI) : dU=M ∧ dI=dT ∧ eI=dT := by omega
theorem disjoint_bound (M dW dU : Int) (hu : dU ≤ M)
    (hs : M+dW ≤ dU+1) : dW≤1 := by omega
theorem disjoint_witness_step (dS dT dU dI : Int)
    (hs : dS=1) (ht : 0≤dT) (hu : dU≤1) (hi : dI≤0)
    (h : dS+dT≤dU+dI) : dT=0 ∧ dU=1 ∧ dI=0 := by omega
theorem outside_cut_localization (M dU : Int) (h1 : M-1≤dU)
    (h2 : dU<M) : dU=M-1 := by omega
theorem reverse_degree (deg j k outInt inInt : Nat)
    (hdeg : outInt+inInt+j=deg) (hout : outInt+j=k)
    (hh : deg≥k+2) : inInt≥2 := by omega
theorem maximum_two_overlap (dU dI : Int) (hu : dU≤2) (hi : dI≤0)
    (h : 2≤dU+dI) : dU=2 ∧ dI=0 := by omega
theorem density_bound (m H k b D : Nat)
    (hM : k*b+3≤H+m) (hD : D+m=k*b) : D+3≤H := by omega
theorem quotient_object_bound (total internal p k n s : Nat)
    (hs : s≤n) (hd : internal+p+k*n≤total+k*s) :
    internal+p+k*(n-s)≤total := by
  have h : k*n = k*(n-s)+k*s := by rw [← Nat.mul_add]; congr 1; omega
  omega
#print axioms supermodular_gain
#print axioms max_overlap
#print axioms disjoint_bound
#print axioms disjoint_witness_step
#print axioms outside_cut_localization
#print axioms reverse_degree
#print axioms maximum_two_overlap
#print axioms density_bound
#print axioms quotient_object_bound
end ToughDeficiency22
