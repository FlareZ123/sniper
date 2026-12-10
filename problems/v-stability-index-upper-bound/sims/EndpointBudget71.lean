import Std
namespace EndpointBudget71
theorem axis_carry (Q t v : Int) (hQ : Q>=4)
    (ht : Q-2<=t ∧ t<=Q-1) (hv : 0<=v)
    (hDirect : t≠Q-2) (hDrop : t=Q-1 → v≤0) :
    t=Q-1 ∧ v=0 := by omega
theorem low_shift_geometry (P Q : Int) (hp : P>=Q) (hq : Q>=4) :
    0 < P-1 ∧ 0 < Q-1 ∧ Q-1<=P-1 ∧ P<2*P-2 := by omega
theorem odd_deficit (A B U V : Int)
    (ha : A>=1) (hb : B>=1) (hu : 0<=U ∧ U<=A+1)
    (hv : 0<=V ∧ V<=B+1) (hzero : U=0 ∨ V=0) :
    0<=A+B-U-V := by omega
theorem even_shared_deficit (A B U V : Int)
    (ha : A>=1) (hb : B>=1) (hu : 0<=U ∧ U<=A)
    (hv : 0<=V ∧ V<=B) (hzero : U=0 ∨ V=0) :
    1<=A+B-U-V := by omega
theorem odd_zero_shape (A B U V : Int)
    (ha : A>=1) (hb : B>=1) (hu : U=0)
    (hv : V<=B+1) (hzero : A+B-U-V=0) :
    A=1 ∧ V=B+1 := by omega
theorem phase_conflict (d alpha beta theta : Int)
    (h : alpha<=beta) (hzero : d-2*alpha<=2*theta)
    (hup : 2*theta<d-2*beta) : False := by omega
theorem free_rows (f p deficit : Int)
    (h : p<=2) (hdef : deficit>= -p) (hs : f+deficit<=2) : f<=4 := by omega
theorem finite_threshold (P Q n R K : Int)
    (hP : P>=Q) (hQ : Q>=4) (hn : n>=4)
    (hR : R=2*P+Q-2) (hK : K=2*P+2*Q-6) :
    R<=K ∧ R+Q-4*n+5<=K := by omega
#print axioms axis_carry
#print axioms low_shift_geometry
#print axioms odd_deficit
#print axioms even_shared_deficit
#print axioms odd_zero_shape
#print axioms phase_conflict
#print axioms free_rows
#print axioms finite_threshold
end EndpointBudget71
