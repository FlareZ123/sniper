import Std

namespace RootCertificate
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def B : List Nat := [6,8,10,11,13,14,15,17,40,44,47,66,98,105,128,130,131,132,134,135,136,137,139]

def plusCycles : List (Nat × Nat) := [(2,0),(2,11),(2,13),(2,15),(2,17),(2,26),(2,30),(2,32),(2,34),(2,47),(3,10),(3,40),(3,60),(3,66),(5,6),(7,8),(7,14)]

def minusCycles : List (Nat × Nat) := [(3,34),(3,48),(5,26),(5,32),(5,38),(7,0)]

def cycle (pi : Nat × Nat) : List Nat := (List.range pi.1).map (fun j => pi.2+j*(210/pi.1))
def coefficients (cs : List (Nat × Nat)) (i : Nat) : Nat := ((cs.map cycle).map (fun xs => xs.count i)).sum

theorem B_size : B.length = 23 := by decide
theorem B_distinct : B.Nodup := by decide
theorem B_short : ∀ i ∈ B, i < 140 := by decide

theorem valid_cycles : ∀ pi ∈ plusCycles ++ minusCycles, pi.1 ∈ [2,3,5,7] ∧ pi.2 < 210/pi.1 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem exact_certificate : ∀ i : Fin 210,
    (coefficients plusCycles i : Int) - (coefficients minusCycles i : Int) =
    if B.contains i then 1 else 0 := by decide

-- The complement of B+70 contains the first seventy indices.
def A : List Nat := (List.range 210).filter (fun i => !(B.map (fun b => b+70)).contains i)

theorem A_size : A.length = 187 := by decide
theorem A_distinct : A.Nodup := by decide
set_option maxHeartbeats 0 in
theorem A_prefix : ∀ i : Fin 70, A.contains i = true := by decide

def Tri (l k i : Nat) : Prop := i=k ∨ i=k+2*l ∨ i=k+4*l

def Candidate (l k : Nat) (pairs : Nat → Prop) (i : Nat) : Prop :=
  Tri l k i ∨ ∃ j, j<3*l ∧ pairs j ∧ (i=j ∨ i=j+3*l)

-- Every possible union of one triangle and disjoint antipodal pairs misses
-- an index below n/3. No assumption of greedy choice is needed.
theorem candidate_gap (l k : Nat) (hl : 0<l) (hk : k<2*l)
    (pairs : Nat → Prop)
    (hd : ∀ j, j<3*l → pairs j → ¬Tri l k j ∧ ¬Tri l k (j+3*l)) :
    ∃ i, i<2*l ∧ ¬Candidate l k pairs i := by
  by_cases h : k<l
  · refine ⟨k+l, by omega, ?_⟩
    intro hc
    rcases hc with ht | ⟨j,hj,hp,he⟩
    · unfold Tri at ht; omega
    · have hje : j=k+l := by omega
      have hd' := (hd j hj hp).2
      apply hd'
      unfold Tri
      omega
  · refine ⟨k-l, by omega, ?_⟩
    intro hc
    rcases hc with ht | ⟨j,hj,hp,he⟩
    · unfold Tri at ht; omega
    · have hje : j=k-l := by omega
      have hd' := (hd j hj hp).2
      apply hd'
      unfold Tri
      omega

-- General scaling: every excluded index is at least 70t.
theorem dilated_short (t : Nat) (ht : 0<t) (i : Nat) (hi : i ∈ B) :
    70*t ≤ (i+70)*t ∧ (i+70)*t < 210*t := by
  have h := B_short i hi
  constructor
  · exact Nat.mul_le_mul_right t (by omega)
  · exact Nat.mul_lt_mul_of_pos_right (by omega) ht

end RootCertificate

#print axioms RootCertificate.exact_certificate
#print axioms RootCertificate.A_size
#print axioms RootCertificate.A_prefix
#print axioms RootCertificate.candidate_gap
#print axioms RootCertificate.dilated_short
