import Std

/- Arithmetic and logical core of the two residual exclusions. The graph
   hypotheses and reduction are specified in the accompanying manuscript. -/
namespace StrictSeedFourClosure13

theorem twoPairRankUpper (F T G f C U : Int)
    (hr : F+2*T+G+f ≤ 2*C+3*U)
    (hu : 8*U ≤ 3*T+2*G)
    (ht : 0 ≤ T) (hg : 4 ≤ G) (hf : 2 ≤ f) :
    F ≤ 2*C-3 := by omega

theorem productComponents (a b : Int) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    a+b ≤ a*b := by
  have h := Int.mul_nonneg (show 0 ≤ a-2 by omega) (show 0 ≤ b-2 by omega)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at h
  omega

theorem twoPairBothDisconnected (F a b N : Int)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hN : 2*a ≤ N)
    (hl : N*b ≤ F) (hu : F ≤ 2*(a+b)-3) : False := by
  have h := productComponents a b ha hb
  have hm := Int.mul_le_mul_of_nonneg_right hN (show 0 ≤ b by omega)
  rw [Int.mul_assoc] at hm
  omega

theorem twoPairOneDisconnected (F c N : Int)
    (hN : 2*c ≤ N) (hl : N ≤ F)
    (hu : F ≤ 2*(1+c)-3) : False := by omega

theorem twoPairBothConnected (F N u : Int)
    (hN : 4 ≤ N) (hu : u ≤ 2) (hl : N-u ≤ F)
    (hr : F ≤ 2*(1+1)-3) : False := by omega

theorem fullMaskCost (T G U : Int) (h : 8*U ≤ 3*T+2*G)
    (hG : G ≤ U) : 5*U ≤ 2*T+G := by omega

theorem onePairRankUpper (F T G U N C D : Int)
    (hr : F+2*T+G ≤ N+2*C+D+3*U-2)
    (hu : 8*U ≤ 3*T+2*G) (hg : G ≤ U) :
    F+2*U ≤ N+2*C+D-2 := by
  have h := fullMaskCost T G U hu hg
  omega

-- Matching residual: both unpaired groups choose their two centers on the
-- opposite side. M is their matching edge count, N their total size.
theorem matchingSaturation (F T G U N C M : Int)
    (hU : 1 ≤ U) (hN : 4 ≤ N) (hC : 1 ≤ C) (hM : 0 ≤ M)
    (hr : F+2*T+G ≤ 2*N+2*C-M+3*U-2)
    (hu : 8*U ≤ 3*T+2*G) (hg : G ≤ U)
    (hcenters : 2*N ≤ F) (hcover : N*C ≤ F) :
    C=2 ∧ U=1 ∧ M=0 ∧ F=2*N ∧ G=1 ∧ T=2 := by
  have hcost := fullMaskCost T G U hu hg
  have hup : F+2*U ≤ 2*N+2*C-M-2 := by omega
  have hc2 : 2 ≤ C := by omega
  have hc3 : C < 3 := by
    by_cases h : C < 3
    · exact h
    · have hc : 3 ≤ C := by omega
      have hmul := Int.mul_le_mul_of_nonneg_right hc (show 0 ≤ N-2 by omega)
      rw [Int.mul_sub, Int.mul_sub, Int.mul_comm C N] at hmul
      omega
  have hc : C=2 := by omega
  subst C
  have hu1 : U=1 := by omega
  have hm0 : M=0 := by omega
  have hf : F=2*N := by omega
  exact ⟨rfl,hu1,hm0,hf,by omega,by omega⟩

theorem matchingContradiction (N T : Int) (hn : 4 ≤ N)
    (ht : T=2) (hprivate : N ≤ T) : False := by omega

-- One-directional star residual: A vertices of one group join a universal
-- vertex of the B group, and B has both centers on the opposite side.
theorem starSaturation (F T G U A B C : Int)
    (hU : 1 ≤ U) (hA : 2 ≤ A) (hB : 2 ≤ B) (hC : 1 ≤ C)
    (hr : F+2*T+G ≤ A+2*B+2*C+3*U-2)
    (hu : 8*U ≤ 3*T+2*G) (hg : G ≤ U)
    (hcenters : A+2*B ≤ F) (hcover : (A+B-1)*C ≤ F) :
    C=2 ∧ A=2 ∧ U=1 ∧ F=A+2*B ∧ G=1 ∧ T=2 := by
  have hcost := fullMaskCost T G U hu hg
  have hup : F+2*U ≤ A+2*B+2*C-2 := by omega
  have hc2 : 2 ≤ C := by omega
  have hc3 : C < 3 := by
    by_cases h : C < 3
    · exact h
    · have hc : 3 ≤ C := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hc (show 0 ≤ A+B-3 by omega)
      simp only [Int.sub_mul, Int.add_mul] at hmul hcover
      omega
  have hc : C=2 := by omega
  subst C
  rw [Int.sub_mul, Int.add_mul] at hcover
  exact ⟨rfl,by omega,by omega,by omega,by omega,by omega⟩

theorem starContradiction (A B T : Int) (hA : A=2)
    (hB : 2 ≤ B) (ht : T=2) (hprivate : A+B-1 ≤ T) : False := by omega

theorem doubleStarLower (F N C : Int) (hn : 4 ≤ N) (hc : 1 ≤ C)
    (hcover : (N-2)*C+2 ≤ F) : N+2*C-2 ≤ F := by
  have h := Int.mul_nonneg (show 0 ≤ N-4 by omega) (show 0 ≤ C-1 by omega)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at h
  rw [Int.sub_mul] at hcover
  omega

theorem doubleStarContradiction (F T G U N C : Int)
    (hU : 1 ≤ U) (hN : 4 ≤ N) (hC : 1 ≤ C)
    (hr : F+2*T+G ≤ N+2*C+3*U-1)
    (hu : 8*U ≤ 3*T+2*G) (hg : G ≤ U)
    (hcover : (N-2)*C+2 ≤ F) : False := by
  have hcost := fullMaskCost T G U hu hg
  have hlow := doubleStarLower F N C hN hC hcover
  omega

/- A fully quantified logical fragment of the transversal component lemma.
   C is the opposite-side component predicate. If x misses all of C, an
   independent triple x,y,z must have a witness w in C adjacent x. Therefore
   y joins all of C, contradicting triangle freeness on any edge in C. The
   witness property below is exactly the fourth-class implication derived
   from the original independent-triple axiom in the manuscript. -/
theorem transversalComponent {V : Type} (Adj : V → V → Prop)
    (C : V → Prop) (x y z w : V)
    (hxy : ¬ Adj x y) (hz : C z) (hw : C w) (hzw : Adj z w)
    (htriangle : ¬ (Adj y z ∧ Adj y w ∧ Adj z w))
    (hwitness : ∀ t, C t → ¬ Adj x y → ¬ Adj x t → ¬ Adj y t →
       ∃ s, C s ∧ Adj x s) : ∃ t, C t ∧ Adj x t := by
  classical
  by_cases h : ∃ t, C t ∧ Adj x t
  · exact h
  · have hx : ∀ t, C t → ¬ Adj x t := by
      intro t ht hxt
      exact h ⟨t,ht,hxt⟩
    have hy : ∀ t, C t → Adj y t := by
      intro t ht
      by_cases hyt : Adj y t
      · exact hyt
      · exact False.elim (h (hwitness t ht hxy (hx t ht) hyt))
    exact False.elim (htriangle ⟨hy z hz,hy w hw,hzw⟩)

#print axioms twoPairRankUpper
#print axioms productComponents
#print axioms twoPairBothDisconnected
#print axioms twoPairOneDisconnected
#print axioms twoPairBothConnected
#print axioms fullMaskCost
#print axioms onePairRankUpper
#print axioms matchingSaturation
#print axioms matchingContradiction
#print axioms starSaturation
#print axioms starContradiction
#print axioms doubleStarLower
#print axioms doubleStarContradiction
#print axioms transversalComponent
end StrictSeedFourClosure13
