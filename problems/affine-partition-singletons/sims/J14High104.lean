import Std
namespace J14High104
theorem e_bound (e J S E : Int) (hJ : J <= 14) (hS : 0 <= S) (hE : 0 <= E)
    (he : E = 1596 - 136*e + 17*(J-S)) : e <= 13 := by omega
theorem new_histogram_extremal (J S d : Int) (hJ : 0 <= J ∧ J <= 14)
    (hS : 0 <= S) (hd : d=J-S) (hpar : J%2=0 ∧ S%2=0)
    (hnew : 14 <= d) : J=14 ∧ S=0 ∧ d=14 := by omega
theorem signed_line_value (g u : Int) (hl : -11 <= g)
    (h : g = 7+17*u) : -1 <= u := by omega
theorem signed_nonnegative (g u : Int) (hl : -9 <= g)
    (h : g=7+17*u) : 0 <= u := by omega
theorem unique_negative (N m n c : Nat) (hN : N<=11)
    (hm : 10<=m) (hn : 10<=n) (hc : c<=1)
    (hUnion : m+n<=N+c) : False := by omega
theorem signed_totals (K G U c : Int) (hG : G=772-17*K)
    (hU : 17*U=18*G-2149) (hc : 17*c=G-126) :
    (K=36 → G=160 ∧ U=43 ∧ c=2) ∧
    (K=37 → G=143 ∧ U=25 ∧ c=1) ∧
    (K=38 → G=126 ∧ U=7 ∧ c=0) := by omega
theorem seven_mass_double (Dg Du : Int) (hDg : Dg=110)
    (h : Dg=17*Du+42) : Du=4 := by omega
theorem eight_positive_mass (Dg Du Dpos : Int) (hDg : Dg=280)
    (h : Dg=17*Du+42) (hp : Du=Dpos+2) : Dpos=12 := by omega
def partitions : List (Nat × Nat × Nat × Nat) :=
  (List.range 9).flatMap fun a => (List.range 5).flatMap fun b =>
  (List.range 3).flatMap fun c => (List.range 3).filterMap fun d =>
    if a+2*b+3*c+4*d=8 ∧ 2*b+6*c+12*d=12 then some (a,b,c,d) else none
theorem partitions_exact : partitions = [(2,0,2,0),(4,0,0,1)] := by decide +kernel
theorem partition_characterization (a b c d : Nat)
    (hm : a+2*b+3*c+4*d=8) (hj : 2*b+6*c+12*d=12) :
    (a=2 ∧ b=0 ∧ c=2 ∧ d=0) ∨ (a=4 ∧ b=0 ∧ c=0 ∧ d=1) := by
  have hd : d=0 ∨ d=1 := by omega
  rcases hd with hd|hd
  · have hc : c<=2 := by omega
    have hcc : c=0 ∨ c=1 ∨ c=2 := by omega
    rcases hcc with hc|hc|hc <;> omega
  · omega
theorem parity_obstruction (u sum : Int) (he : u%2=0) (hs : sum%2=0)
    (h : sum=7+17*u) : False := by omega
theorem tight_directions (a R tight : Nat) (ha : a<=2)
    (hR : R<=a+10) (ht : R+tight=18) : 6<=tight := by omega
theorem repair_impossible (added tightInc deficient : Nat)
    (ha : added=3) (hd : deficient=6)
    (hmin : added*6<=tightInc) (hunique : tightInc<=deficient) : False := by omega
#print axioms e_bound
#print axioms new_histogram_extremal
#print axioms signed_totals
#print axioms partitions_exact
#print axioms partition_characterization
#print axioms parity_obstruction
#print axioms tight_directions
#print axioms repair_impossible
end J14High104
