import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace CuspShell51

/-- Actual six half-open sides of the integer Eisenstein hexagon. -/
def side (i : Nat) (m j : Int) : Int × Int :=
  match i with
  | 0 => (m-j,j)
  | 1 => (-j,m)
  | 2 => (-m,m-j)
  | 3 => (j-m,-j)
  | 4 => (j,-m)
  | _ => (m,j-m)

def shell (m c d : Int) : Prop :=
  -m ≤ c ∧ c ≤ m ∧ -m ≤ d ∧ d ≤ m ∧
  -m ≤ c+d ∧ c+d ≤ m ∧
  (c=m ∨ c= -m ∨ d=m ∨ d= -m ∨ c+d=m ∨ c+d= -m)

def normSq (p : Int × Int) : Int := p.1^2+p.1*p.2+p.2^2

theorem shell_partition (m c d : Int) (hm : 0<m) :
    shell m c d ↔ ∃ i : Nat, ∃ j : Int, i<6 ∧ 0≤j ∧ j<m ∧ side i m j=(c,d) := by
  constructor
  · intro h
    unfold shell at h
    by_cases h0 : c+d=m ∧ 0<c ∧ 0≤d
    · refine ⟨0,d,by omega,by omega,by omega,?_⟩
      simp [side]; omega
    by_cases h1 : d=m ∧ -m<c ∧ c≤0
    · refine ⟨1,-c,by omega,by omega,by omega,?_⟩
      simp [side]; omega
    by_cases h2 : c= -m ∧ 0<d ∧ d≤m
    · refine ⟨2,m-d,by omega,by omega,by omega,?_⟩
      simp [side]; omega
    by_cases h3 : c+d= -m ∧ c<0 ∧ d≤0
    · refine ⟨3,-d,by omega,by omega,by omega,?_⟩
      simp [side]; omega
    by_cases h4 : d= -m ∧ 0≤c ∧ c<m
    · refine ⟨4,c,by omega,by omega,by omega,?_⟩
      simp [side]; omega
    by_cases h5 : c=m ∧ -m≤d ∧ d<0
    · refine ⟨5,m+d,by omega,by omega,by omega,?_⟩
      simp [side]; omega
    omega
  · rintro ⟨i,j,hi,hj,hjm,he⟩
    have hic : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
    rcases hic with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp only [side,Prod.mk.injEq] at he <;> unfold shell <;> omega

theorem side_unique (m j j' : Int) (i i' : Nat)
    (hi : i<6) (hi' : i'<6) (hj : 0≤j) (hjm : j<m) (hj' : 0≤j') (hjm' : j'<m)
    (he : side i m j=side i' m j') : i=i' ∧ j=j' := by
  have h : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
  have h' : i'=0 ∨ i'=1 ∨ i'=2 ∨ i'=3 ∨ i'=4 ∨ i'=5 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases h' with rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp only [side,Prod.mk.injEq] at he <;> omega

theorem side_norm (i : Nat) (m j : Int) (hi : i<6) :
    normSq (side i m j)=m^2-m*j+j^2 := by
  have h : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl <;> simp [normSq,side] <;> grind

/-- Side sum, including all six sides, through j=k-1. -/
def sideSum (m : Int) : Nat → Int
  | 0 => 0
  | k+1 => sideSum m k + 6*(m^2-m*(k : Int)+(k : Int)^2)^8

/-- Integer-scaled polynomial antidifference; its proof does not use a numerical fit. -/
def partialPoly (m k : Int) : Int :=
  k^1 * (72930*m^16 + 291720*m^15 + 437580*m^14 - 646646*m^12 + 1361360*m^10 - 2691117*m^8 + 4331600*m^6 - 4910246*m^4 + 3063060*m^2 - 517231) +
  k^2 * (-291720*m^15 - 1312740*m^14 - 2042040*m^13 + 3063060*m^11 - 6174740*m^9 + 11114532*m^7 - 15315300*m^5 + 13438568*m^3 - 5105100*m) +
  k^3 * (875160*m^14 + 4084080*m^13 + 6466460*m^12 - 9529520*m^10 + 17940780*m^8 - 28588560*m^6 + 32332300*m^4 - 20157852*m^2 + 3403400) +
  k^4 * (-2042040*m^13 - 9699690*m^12 - 15315300*m^11 + 21611590*m^9 - 37048440*m^7 + 50540490*m^5 - 44244200*m^3 + 16798210*m) +
  k^5 * (3879876*m^12 + 18378360*m^11 + 28588560*m^10 - 37675638*m^8 + 57177120*m^6 - 64017954*m^4 + 39819780*m^2 - 6719284) +
  k^6 * (-6126120*m^11 - 28588560*m^10 - 43223180*m^9 + 51867816*m^7 - 67387320*m^5 + 58402344*m^3 - 22122100*m) +
  k^7 * (8168160*m^10 + 37048440*m^9 + 53822340*m^8 - 57177120*m^6 + 60969480*m^4 - 37544364*m^2 + 6320600) +
  k^8 * (-9262110*m^9 - 40366755*m^8 - 55572660*m^7 + 50540490*m^5 - 41715960*m^3 + 15643485*m) +
  k^9 * (8970390*m^8 + 37048440*m^7 + 47647600*m^6 - 35565530*m^4 + 20857980*m^2 - 3476330) +
  k^10 * (-7409688*m^7 - 28588560*m^6 - 33693660*m^5 + 19467448*m^3 - 6952660*m) +
  k^11 * (5197920*m^6 + 18378360*m^5 + 19399380*m^4 - 7963956*m^2 + 1264120) +
  k^12 * (-3063060*m^5 - 9699690*m^4 - 8848840*m^3 + 2212210*m) +
  k^13 * (1492260*m^4 + 4084080*m^3 + 3063060*m^2 - 340340) +
  k^14 * (-583440*m^3 - 1312740*m^2 - 729300*m) +
  k^15 * (175032*m^2 + 291720*m + 97240) +
  k^16 * (-36465*m - 36465) +
  k^17 * (4290)

def shellPoly (m : Int) : Int :=
  21375*m^17 + 97240*m^15 - 136136*m^13 + 291720*m^11 - 617474*m^9 + 1122680*m^7 - 1550604*m^5 + 1361360*m^3 - 517231*m

theorem partial_zero (m : Int) : partialPoly m 0=0 := by
  simp [partialPoly]

theorem partial_step (m k : Int) :
    partialPoly m (k+1)-partialPoly m k=12155*6*(m^2-m*k+k^2)^8 := by
  unfold partialPoly
  grind

theorem partial_exact (m : Int) (k : Nat) :
    12155*sideSum m k=partialPoly m (k : Int) := by
  induction k with
  | zero => simp [sideSum,partial_zero]
  | succ k ih =>
    have h := partial_step m (k : Int)
    simp only [sideSum, Int.natCast_succ]
    grind

theorem diagonal (m : Int) : partialPoly m m=shellPoly m := by
  unfold partialPoly shellPoly
  grind

theorem shell_exact (m : Nat) : 12155*sideSum (m : Int) m=shellPoly (m : Int) := by
  rw [partial_exact,diagonal]

#print axioms shell_partition
#print axioms side_unique
#print axioms side_norm
#print axioms partial_step
#print axioms partial_exact
#print axioms diagonal
#print axioms shell_exact
end CuspShell51
