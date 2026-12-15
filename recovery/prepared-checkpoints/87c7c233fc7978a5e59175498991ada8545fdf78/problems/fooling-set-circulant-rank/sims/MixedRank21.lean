import Std

namespace MixedRank21

-- All rational values in the finite problem can be multiplied by a common
-- nonzero denominator. Thus this integral paired-row lemma applies to the
-- rational Fourier-inversion rows without division.
theorem paired_row {Y : Type} (neg : Y → Y) (y0 : Y)
    (hn : ∀ y, neg (neg y) = y) (h0 : neg y0 = y0)
    (T : Y → Int) (a b g h : Int)
    (ho : ∃ y, T y ≠ T (neg y))
    (he : ∃ y, T y + T (neg y) ≠ 2*T y0)
    (cross : ∀ y, (T y + a)*h + g*(T (neg y)+b) = 0)
    (prod : ∀ y, (T y+a)*(T (neg y)+b) + g*h = 0) :
    g = 0 ∧ h = 0 ∧ a=b ∧ T y0+a=0 := by
  obtain ⟨yo, hyo⟩ := ho
  obtain ⟨ye, hye⟩ := he
  have c1 := cross yo
  have c2 := cross (neg yo)
  rw [hn yo] at c2
  have hh : (h-g)*(T yo-T (neg yo))=0 := by
    grind
  have hg : h = g := by
    rcases Int.mul_eq_zero.mp hh with h1 | h2
    · omega
    · omega
  subst h
  have c3 := cross ye
  have c0 := cross y0
  rw [h0] at c0
  have hgg : g*(T ye+T (neg ye)-2*T y0)=0 := by
    grind
  have hg0 : g=0 := by
    rcases Int.mul_eq_zero.mp hgg with h1 | h2
    · exact h1
    · omega
  subst g
  have p1 := prod yo
  have p2 := prod (neg yo)
  rw [hn yo] at p2
  have hab : (b-a)*(T yo-T (neg yo))=0 := by
    grind
  have hba : b=a := by
    rcases Int.mul_eq_zero.mp hab with h1 | h2
    · omega
    · omega
  subst b
  have p0 := prod y0
  rw [h0] at p0
  simp at p0
  have hz : T y0+a=0 := by
    have hs : (T y0+a)*(T y0+a)=0 := by omega
    rcases Int.mul_eq_zero.mp hs with h1 | h1 <;> exact h1
  exact ⟨rfl,rfl,rfl,hz⟩

-- Nonzero mean of the x-only row correction on the first subgroup.
-- Clearing denominator 2*m gives m - h*(m-1), never zero for m>=3.
theorem subgroup_trivial_nonzero (m h : Nat) (hm : 3 ≤ m) (hh : 1 ≤ h) :
    (m:Int)-(h:Int)*((m:Int)-1) ≠ 0 := by
  by_cases h1 : h=1
  · subst h
    omega
  · have hh2 : (2:Int) ≤ h := by omega
    have hm2 : 2 ≤ (m:Int)-1 := by omega
    have hp := Int.mul_le_mul_of_nonneg_right hh2 (show 0 ≤ (m:Int)-1 by omega)
    intro hz
    omega

-- The exact extra cost of a highest nontrivial x-conductor d=2*k.
-- Once all higher conductors have been paid for at e=1, its cost can
-- fit the remaining budget d-2 only when phi(e)=2 and no slack remains.
theorem maximal_budget (k w cost rest : Nat) (hk : 2 ≤ k) (hw : 2 ≤ w)
    (hc : k ≤ cost) (hb : (cost-1)*w+rest ≤ 2*k-2) :
    w=2 ∧ cost=k ∧ rest=0 := by
  have hk1 : 1 ≤ k-1 := by omega
  have hc1 : k-1 ≤ cost-1 := by omega
  have hlow : (k-1)*2 ≤ (cost-1)*w :=
    Nat.mul_le_mul hc1 hw
  have htight : (cost-1)*w = 2*k-2 := by omega
  have hw2 : w=2 := by
    by_cases hw2 : w=2
    · exact hw2
    · have hw3 : 3 ≤ w := by omega
      have hh := Nat.mul_le_mul hc1 hw3
      omega
  subst w
  have heq : cost=k := by omega
  exact ⟨rfl,heq,by omega⟩

-- A nonzero rational Fourier coefficient at order two on the second
-- subgroup is 1/2 - 2*h/m; its numerator cannot vanish for m odd.
theorem boundary_order_two_nonzero (m h : Nat) (hm : m%2=1) :
    (m:Int)-4*(h:Int) ≠ 0 := by omega

-- The two low x-conductor coefficients in the simple case are
-- nonzero by parity, irrespective of the sign pattern of y strata.
theorem simple_low_nonzero (m c : Nat) (s : Int)
    (hm : m%2=1) (hc : c%2=0) (hs : s%2=0) :
    2*(m:Int) - (c:Int)*((m:Int)-1+s) ≠ 0 ∧
    2*(m:Int) - (c:Int)*((m:Int)-1-s) ≠ 0 := by
  have hce : (c:Int)%2=0 := by omega
  have hme : ((m:Int)-1)%2=0 := by omega
  have even_mul (u v : Int) (hu : u%2=0) (hv : v%2=0) : u*v%4=0 := by
    have hu' : u=2*(u/2) := by omega
    have hv' : v=2*(v/2) := by omega
    have he : u*v=4*((u/2)*(v/2)) := by grind
    rw [he]
    simp
  have hp := even_mul (c:Int) ((m:Int)-1+s) hce (by omega)
  have hn := even_mul (c:Int) ((m:Int)-1-s) hce (by omega)
  constructor <;> omega

#print axioms paired_row
#print axioms subgroup_trivial_nonzero
#print axioms maximal_budget
#print axioms boundary_order_two_nonzero
#print axioms simple_low_nonzero

end MixedRank21
