import SixBowtie90
import SixComplete90

set_option warningAsError true
namespace SixFinite90
open SixBowtie90

theorem generalized_slack (p n C H D s eA K Hc A Bc Ba beta c eF L ell : Int)
    (hH : H=s+Hc) (hC : C=H+D)
    (hF : eF=eA+K+Hc-c+beta)
    (hdeg : A+Bc+Ba+L=3*H+D-2*eF)
    (hp : 2*p=2*H+4*D-A-2*Bc-2*Ba-6*L)
    (hEll : 2*ell=2*(D-s+eA+K-c+beta)-Bc)
    (hn : n=2*(C-L)-p) :
    C=2*p-2*ell+Ba+5*L ∧ n=3*p-4*ell+2*Ba+8*L := by omega

theorem anomalous_pair_parity (Bc Ba : Int)
    (hBc : Bc%2=0) (hB : (Bc+Ba)%2=0) (h0 : 0≤Ba) (h2 : Ba≤2) : Ba=0 ∨ Ba=2 := by omega

theorem special_no_paired_blocks (wDegree L Ba m : Int)
    (hm : 0≤m) (hs : 1≤L+Ba) (hneed : 2*m+L+Ba≤wDegree)
    (hmax : m>0 → wDegree=4) (hpair : m≠1) : m=0 := by omega

def onset (r : Nat) : Nat := [12,37,38,27,16,41,18,43,32,9,34,35][r%12]!

def targetDefect (n : Nat) : Nat := if n=15 then 5 else SixComplete90.offset n

-- Computation of the exact 40 finite lower-defect cases, with pure-triangle
-- cases already excluded analytically, and p=0 excluded by equality rigidity.
def cases : List (Nat × Nat × Nat × Nat × Nat) :=
  ((List.range 32).filter (fun n => 8≤n && n<onset n)).flatMap fun n =>
    ((List.range (targetDefect n)).filter (fun p => 0<p && (p+n)%4=0)).flatMap fun p =>
      ([(0,0),(0,2),(1,0)] : List (Nat × Nat)).filterMap fun (l,b) =>
        let t := 3*p+2*b+8*l
        if n≤t && (t-n)%4=0 then some (n,p,l,b,(t-n)/4) else none

theorem cases_count : cases.length = 40 := by decide

def Q13 : Edges := [(0,2),(0,3),(0,5),(0,7),(1,4),(1,6),(1,8),(1,9),(2,3),(2,10),(3,4),(4,11),(5,6),(5,12),(6,7),(7,11),(8,9),(8,12),(9,10)]
def Q15 : Edges := [(0,2),(0,3),(0,4),(0,8),(1,5),(1,6),(1,7),(1,8),(2,3),(2,9),(3,10),(4,5),(4,11),(5,12),(6,7),(6,13),(7,14),(9,11),(10,13),(12,14)]

theorem Q13_data : Valid 13 Q13 ∧ Q13.length=19 := by unfold Valid; decide
theorem Q15_data : Valid 15 Q15 ∧ Q15.length=20 := by unfold Valid; decide

#print axioms generalized_slack
#print axioms anomalous_pair_parity
#print axioms special_no_paired_blocks
#print axioms cases_count
#print axioms Q13_data
#print axioms Q15_data
end SixFinite90
