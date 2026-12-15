import Std

namespace MSTDAffine143

abbrev Point := Int × Int

def pairSum (a b : Point) : Point := (a.1+b.1, a.2+b.2)
def pairDiff (a b : Point) : Point := (a.1-b.1, a.2-b.2)
def pairs {α β : Type} (f : α → α → β) (A B : List α) : List β :=
  A.flatMap fun a => B.map fun b => f a b

def count {α : Type} [BEq α] (A : List α) : Nat := A.eraseDups.length

def H : List Int := [0,2,3,4,7,11,12,14]

def fringes : List (List Int × List Int) := [
  ([0,2,3],[11,12,14]),
  ([11,12,14],[0,2,3,4]),
  ([0,2,3,7],[7,11,12,14]),
  ([7,11,12,14],[0,2,3,4,7]),
  ([0,2,3,7,11],[3,7,11,12,14]),
  ([3,7,11,12,14],[0,2,3,4,7,11]),
  ([0,2,3,7,11,12],[2,3,7,11,12,14]),
  ([2,3,7,11,12,14],[0,2,3,4,7,11,12])]

def fringeCounts (LR : List Int × List Int) : List Nat :=
  let L := LR.1; let R := LR.2
  [L.length+R.length, count (pairs Int.add L L), count (pairs Int.add L H),
    count (pairs Int.add H R), count (pairs Int.add R R),
    count (pairs Int.sub H L ++ pairs Int.sub R H), count (pairs Int.sub R L)]

theorem baseCounts : count (pairs Int.add H H) = 26 ∧ count (pairs Int.sub H H) = 25 := by decide +kernel

theorem fringeCertificate : fringes.map fringeCounts = [
  [6,6,16,16,6,16,6], [7,6,16,18,8,17,7],
  [8,10,19,19,10,19,10], [9,10,19,20,12,19,11],
  [10,14,22,22,14,22,14], [11,14,22,23,16,22,15],
  [12,19,24,24,19,24,19], [13,19,24,25,21,24,20]] := by decide +kernel

theorem fringeSubsets : fringes.all (fun LR =>
  !LR.1.isEmpty && !LR.2.isEmpty && LR.1.all (fun x => H.contains x) &&
  LR.2.all (fun x => H.contains x) &&
  decide (LR.1.Nodup) && decide (LR.2.Nodup)) = true := by decide +kernel

def P11 : List Point := [(1,0),(1,2),(2,1),(3,2),(3,3),(3,4),(4,0),(4,1),(5,3),(6,2),(6,4)]
def P12 : List Point := [(0,0),(0,2),(1,2),(3,0),(4,2),(4,4),(5,2),(6,0),(7,4),(9,2),(10,2),(10,4)]
def P13 : List Point := [(2,2),(2,3),(2,4),(3,1),(3,3),(3,4),(4,1),(4,5),(5,2),(5,5),(6,2),(6,3),(6,4)]

def planeCounts (A : List Point) : Nat × Nat × Nat :=
  (count A, count (pairs pairSum A A), count (pairs pairDiff A A))

theorem plane11 : planeCounts P11 = (11,52,51) := by decide +kernel
theorem plane12 : planeCounts P12 = (12,58,57) := by decide +kernel
theorem plane13 : planeCounts P13 = (13,60,59) := by decide +kernel

def eval (M : Int) (a : Point) : Int := a.1 + M*a.2

theorem noCarry {M a b c d : Int} (hM : 0 < M) (hlo : -M < a-c)
    (hhi : a-c < M) (h : a+M*b = c+M*d) : a=c ∧ b=d := by
  have he : M*(b-d) = c-a := by rw [Int.mul_sub]; omega
  by_cases hbd : b=d
  · subst d; exact ⟨by omega, rfl⟩
  · have hb : b-d ≤ -1 ∨ 1 ≤ b-d := by omega
    rcases hb with hn | hp
    · have hmul := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt hM)
      simp at hmul
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left hp (Int.le_of_lt hM)
      simp at hmul
      omega

theorem projectionAdd (M : Int) (a b : Point) : eval M (pairSum a b) = eval M a + eval M b := by
  simp [eval,pairSum,Int.mul_add]; omega

theorem projectionSub (M : Int) (a b : Point) : eval M (pairDiff a b) = eval M a - eval M b := by
  simp [eval,pairDiff,Int.mul_sub]; omega

theorem allResidues (k : Nat) (hk : 14 ≤ k) : ∃ ell q : Nat, 1 ≤ ell ∧ 6 ≤ q ∧ q ≤ 13 ∧ k = 8*ell+q := by
  refine ⟨(k-6)/8, (k-6)%8+6, ?_, ?_, ?_, ?_⟩ <;> omega

theorem positiveExcess (ell : Nat) (c : Int) (h : 1 ≤ ell) (hc : 0 ≤ c) : 0 < 2*(ell:Int)-1+c := by omega

theorem affineDiameter11 (M N : Int) (h : M < N) : 4*M+5 < 4*N+5 := by omega
theorem affineDiameter12 (M N : Int) (h : M < N) : 4*M+10 < 4*N+10 := by omega
theorem affineDiameter13 (M N : Int) (h : M < N) : 4*M+2 < 4*N+2 := by omega

#print axioms baseCounts
#print axioms fringeCertificate
#print axioms fringeSubsets
#print axioms plane11
#print axioms plane12
#print axioms plane13
#print axioms noCarry
#print axioms projectionAdd
#print axioms projectionSub
#print axioms allResidues
#print axioms positiveExcess
#print axioms affineDiameter11
#print axioms affineDiameter12
#print axioms affineDiameter13

end MSTDAffine143
