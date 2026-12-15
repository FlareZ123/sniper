import AllEvenXray48
import OneHoleXray48

namespace EvenRatioXray48
open AllEvenXray48
open OneHoleXray48 (shift high_range high_sum_surjective)

-- A and B are rank coordinates; T is the desired sorted row index.
-- Correct range and surjectivity on equal finite sets imply permutations.
def XRay (n low a b : Int) (A B T : Int → Int) : Prop :=
  (∀ i, 0 ≤ i ∧ i < n →
    (0 ≤ A i ∧ A i < n) ∧ (0 ≤ B i ∧ B i < n) ∧
    (0 ≤ T i ∧ T i < n) ∧ A i+B i=T i+(if T i<low then a else b)) ∧
  (∀ x, 0 ≤ x ∧ x < n → ∃ i, (0 ≤ i ∧ i < n) ∧ A i=x) ∧
  (∀ x, 0 ≤ x ∧ x < n → ∃ i, (0 ≤ i ∧ i < n) ∧ B i=x) ∧
  (∀ x, 0 ≤ x ∧ x < n → ∃ i, (0 ≤ i ∧ i < n) ∧ T i=x)

def rankA (m LA : Int) (YA : Int → Int) (i : Int) : Int :=
  if i<m then m+YA i else if i<2*m then i-m else LA+i-2*m

def rankB (m LB h : Int) (YB : Int → Int) (i : Int) : Int :=
  if i<m then i else if i<2*m then m+YB (i-m) else LB+shift h (i-2*m)

def target (m h : Int) (SA SB : Int → Int) (i : Int) : Int :=
  if i<m then 2*SA i+1 else if i<2*m then 2*SB (i-m)
  else i+shift h (i-2*m)-h

theorem shift_surjective (h x : Int) (_hh : 0 ≤ h) (hx : 0 ≤ x ∧ x < 2*h+1) :
    ∃ i : Int, (0 ≤ i ∧ i < 2*h+1) ∧ shift h i=x := by
  by_cases hs : x<h
  · refine ⟨x+h+1, ?_⟩
    unfold shift; split <;> omega
  · refine ⟨x-h, ?_⟩
    unfold shift; split <;> omega

theorem assemble (m g h d LA LB b : Int) (hm : 0 ≤ m) (hh : 0 ≤ h)
    (hg : g=2*h+1) (hLA : m ≤ LA ∧ LA+g ≤ 2*m+g)
    (hLB : m ≤ LB ∧ LB+g ≤ 2*m+g) (hb : LA+LB+h=2*m+b)
    (YA SA YB SB : Int → Int)
    (ha : Good m (LA-m) g (d+1) YA SA)
    (hc : Good m (LB-m) g d YB SB) :
    XRay (2*m+g) (2*m) (m+d) b (rankA m LA YA) (rankB m LB h YB) (target m h SA SB) := by
  obtain ⟨har,hay,has⟩ := ha
  obtain ⟨hcr,hcy,hcs⟩ := hc
  constructor
  · intro i hi
    by_cases h1 : i<m
    · have hJ : 0 ≤ i ∧ i<m := by omega
      have H := har i hJ
      simp only [inY] at H
      have ht : 2*SA i+1<2*m := by omega
      simp [rankA,rankB,target,h1,ht]
      omega
    by_cases h2 : i<2*m
    · have hJ : 0 ≤ i-m ∧ i-m<m := by omega
      have H := hcr (i-m) hJ
      simp only [inY] at H
      simp [rankA,rankB,target,h1,h2]
      omega
    · have hJ : 0 ≤ i-2*m ∧ i-2*m<2*h+1 := by omega
      have H := high_range h (i-2*m) hh hJ
      have ht : ¬ i+shift h (i-2*m)-h<2*m := by omega
      simp [rankA,rankB,target,h1,h2,ht]
      omega
  constructor
  · intro x hx
    by_cases h1 : x<m
    · refine ⟨m+x,?_⟩
      have hn : ¬ m+x<m := by omega
      have hp : m+x<2*m := by omega
      simp [rankA,hn,hp]; omega
    by_cases h2 : x<LA ∨ LA+g≤x
    · have hY : inY m (LA-m) g (x-m) := by unfold inY; omega
      obtain ⟨i,hi,hY⟩ := hay (x-m) hY
      refine ⟨i,?_⟩
      have hp : i<m := by omega
      simp [rankA,hp,hY]; omega
    · refine ⟨2*m+x-LA,?_⟩
      have hn : ¬ 2*m+x-LA<m := by omega
      have hn2 : ¬ 2*m+x-LA<2*m := by omega
      simp [rankA,hn,hn2]; omega
  constructor
  · intro x hx
    by_cases h1 : x<m
    · refine ⟨x,?_⟩
      simp [rankB,h1]; omega
    by_cases h2 : x<LB ∨ LB+g≤x
    · have hY : inY m (LB-m) g (x-m) := by unfold inY; omega
      obtain ⟨i,hi,hY⟩ := hcy (x-m) hY
      refine ⟨m+i,?_⟩
      have hn : ¬ m+i<m := by omega
      have hp : m+i<2*m := by omega
      have hz : m+i-m=i := by omega
      simp [rankB,hn,hp,hz,hY]; omega
    · have hX : 0 ≤ x-LB ∧ x-LB<2*h+1 := by omega
      obtain ⟨i,hi,hY⟩ := shift_surjective h (x-LB) hh hX
      refine ⟨2*m+i,?_⟩
      have hn : ¬ 2*m+i<m := by omega
      have hn2 : ¬ 2*m+i<2*m := by omega
      have hz : 2*m+i-2*m=i := by omega
      simp [rankB,hn,hn2,hz,hY]; omega
  · intro x hx
    by_cases h1 : x<2*m
    · by_cases h2 : x%2=0
      · have hS : 0 ≤ x/2 ∧ x/2<m := by omega
        obtain ⟨i,hi,hSi⟩ := hcs (x/2) hS
        refine ⟨m+i,?_⟩
        have hn : ¬ m+i<m := by omega
        have hp : m+i<2*m := by omega
        have hz : m+i-m=i := by omega
        simp [target,hn,hp,hz,hSi]; omega
      · have hS : 0 ≤ x/2 ∧ x/2<m := by omega
        obtain ⟨i,hi,hSi⟩ := has (x/2) hS
        refine ⟨i,?_⟩
        have hp : i<m := by omega
        simp [target,hp,hSi]; omega
    · have hS : h ≤ x-2*m+h ∧ x-2*m+h≤3*h := by omega
      obtain ⟨i,hi,hSi⟩ := high_sum_surjective h (x-2*m+h) hh hS
      refine ⟨2*m+i,?_⟩
      have hn : ¬ 2*m+i<m := by omega
      have hn2 : ¬ 2*m+i<2*m := by omega
      have hz : 2*m+i-2*m=i := by omega
      simp [target,hn,hn2,hz]; omega

-- All natural r, with g=2h+1 and 0<=t<=h, the full admissible gap range.
theorem all_even_ratio (r : Nat) (h t : Int) (ht : 0 ≤ t) (hht : t ≤ h) :
    let g := 2*h+1
    let m := (r:Int)*g
    ∃ A B T : Int → Int, XRay (2*m+g) (2*m) (m+h-t) (m+h+2*(r:Int)*t) A B T := by
  dsimp only
  let g := 2*h+1
  let m := (r:Int)*g
  let LA := m+(r:Int)*(h+t)
  let LB := m+(r:Int)*(h+t+1)
  let b := m+h+2*(r:Int)*t
  have hr : 0 ≤ (r:Int) := by omega
  have hh : 0 ≤ h := by omega
  have hg : 0 ≤ g := by omega
  have hm : 0 ≤ m := Int.mul_nonneg hr hg
  obtain ⟨YA,SA,ha⟩ := middle_exists r (h-t+1) (h+t) (by omega) (by omega)
  obtain ⟨YB,SB,hc⟩ := middle_exists r (h-t) (h+t+1) (by omega) (by omega)
  have heA : h-t+1+(h+t)=g := by omega
  have heB : h-t+(h+t+1)=g := by omega
  rw [heA] at ha
  rw [heB] at hc
  have hLA0 : LA-m=(r:Int)*(h+t) := by omega
  have hLB0 : LB-m=(r:Int)*(h+t+1) := by omega
  have hLA1 : m ≤ LA ∧ LA+g ≤ 2*m+g := by
    have hl := Int.mul_nonneg hr (show 0 ≤ h+t by omega)
    have hu := Int.mul_le_mul_of_nonneg_left (show h+t ≤ g by omega) hr
    omega
  have hLB1 : m ≤ LB ∧ LB+g ≤ 2*m+g := by
    have hl := Int.mul_nonneg hr (show 0 ≤ h+t+1 by omega)
    have hu := Int.mul_le_mul_of_nonneg_left (show h+t+1 ≤ g by omega) hr
    omega
  have hHigh : LA+LB+h=2*m+b := by
    simp only [LA,LB,b,m,g,Int.mul_add,Int.mul_one,Int.mul_assoc]
    rw [← Int.mul_assoc (r:Int) 2 h, Int.mul_comm (r:Int) 2, Int.mul_assoc]
    omega
  have ha' : Good m (LA-m) g (h-t+1) YA SA := by rw [hLA0]; exact ha
  have hc' : Good m (LB-m) g (h-t) YB SB := by rw [hLB0]; exact hc
  refine ⟨rankA m LA YA,rankB m LB h YB,target m h SA SB,?_⟩
  have hResult := assemble m g h (h-t) LA LB b hm hh rfl hLA1 hLB1 hHigh YA SA YB SB ha' hc'
  have hEq : m+(h-t)=m+h-t := by omega
  rw [hEq] at hResult
  exact hResult

#print axioms assemble
#print axioms all_even_ratio
end EvenRatioXray48
