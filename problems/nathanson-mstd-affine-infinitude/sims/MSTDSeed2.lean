import Std

/- Finite arithmetic and endpoint geometry for the full symmetric-triple seed.
   No axioms or sorry. Integer case; rational cases are obtained by clearing
   denominators. The counting identity and quotient search remain in prose/C++. -/
namespace MSTDSeed2

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem n9_energy (delta sigma E : Int)
    (hM : sigma >= 2*delta+2)
    (hA : E >= 73-3*delta) (hB : E >= 111-6*delta)
    (hNoTriple : E <= 2*(45-sigma)) : delta = 13 ∧ sigma = 28 ∧ E = 34 := by omega

theorem n10_energy (delta sigma E : Int)
    (hM : sigma >= 2*delta+2)
    (hA : E >= 91-3*delta) (hB : E >= 138-6*delta)
    (hNoTriple : E <= 2*(55-sigma)) : False := by omega

theorem n9_multiplicities (m2 m3 : Nat)
    (hC : m2+m3=12) (hP : 2*m2+3*m3=35) : m2=1 ∧ m3=11 := by omega

theorem noncollinear_n9 (delta sigma E : Int)
    (hM : sigma >= 2*delta+2)
    (hA : E >= 74-3*delta) (hB : E >= 114-6*delta)
    (hNoTriple : E <= 2*(45-sigma)) : False := by omega

theorem noncollinear_n10 (delta sigma E : Int)
    (hM : sigma >= 2*delta+2)
    (hA : E >= 92-3*delta) (hB : E >= 141-6*delta)
    (hNoTriple : E <= 2*(55-sigma)) : False := by omega

theorem norm_minor_bound : (8 : Nat)^9 < 65521^2 := by decide

theorem trial_division : ∀ i : Fin 256, 2 ≤ i.val → 65521 % i.val ≠ 0 := by decide

theorem trial_division_radius : 255^2 < 65521 ∧ 65521 < (256 : Nat)^2 := by decide

abbrev I := Fin 9
abbrev Pair := I × I
private theorem fin_le7 : ∀ i:I, i≠8 → i≤7 := by decide
private theorem fin_le8 : ∀ i:I, i≤8 := by decide
private theorem fin_zero_le : ∀ i:I, 0≤i := by decide
private theorem fin_nonzero_ge1 : ∀ i:I, i≠0 → 1≤i := by decide
private theorem fin_nonzero_pos : ∀ i:I, i≠0 → 0<i := by decide
private theorem fin_lt2_le1 : ∀ i:I, i<2 → i≤1 := by decide
private theorem fin_two_lt : ∀ i:I, ¬ i<2 → i≠2 → 2<i := by decide
private theorem fin_one_lt : ∀ i:I, i≠0 → i≠1 → 1<i := by decide
private theorem fin_not78_le6 : ∀ i:I, i≠8 → i≠7 → i≤6 := by decide
private theorem fin_lt6_of_le_ne : ∀ i:I, i≤6 → i≠6 → i<6 := by decide
private theorem fin_equal : ∀ i j:I, i≤j → ¬i<j → i=j := by decide
private theorem fin_not_lt_eq : ∀ i j:I, ¬i<j → ¬j<i → i=j := by decide

def Rep (a : I → Int) (d : Int) (p : Pair) : Prop := p.1 < p.2 ∧ a p.2 - a p.1 = d

def Two (a : I → Int) (d : Int) : Prop :=
  ∃ p q : Pair, Rep a d p ∧ Rep a d q ∧ p ≠ q

def Three (a : I → Int) (d : Int) : Prop :=
  ∃ p q r : Pair, Rep a d p ∧ Rep a d q ∧ Rep a d r ∧ p ≠ q ∧ p ≠ r ∧ q ≠ r

def D (a : I → Int) := a 8 - a 0

def Left (a : I → Int) := a 8 - a 1

def Right (a : I → Int) := a 7 - a 0

def Strict (a : I → Int) := ∀ i j : I, i < j → a i < a j

theorem monotone (a : I → Int) (h : Strict a) {i j : I} (hij : i ≤ j) : a i ≤ a j := by
  by_cases hlt : i < j
  · exact Int.le_of_lt (h i j hlt)
  · have heq : i = j := fin_equal i j hij hlt
    rw [heq]
    exact Int.le_refl _

theorem equal_index (a : I → Int) (h : Strict a) {i j : I} (ha : a i = a j) : i = j := by
  by_cases hij : i < j
  · have hlt := h i j hij; omega
  · by_cases hji : j < i
    · have hlt := h j i hji; omega
    · exact fin_not_lt_eq i j hij hji

theorem left_unique (a : I → Int) (h : Strict a) (hlt : Right a < Left a)
    (p : Pair) (hp : Rep a (Left a) p) : p = (1,8) := by
  have h8 : p.2 = 8 := by
    apply Classical.byContradiction
    intro hn
    have hj : p.2 ≤ (7 : I) := fin_le7 p.2 hn
    have hi : (0 : I) ≤ p.1 := fin_zero_le p.1
    have hJ := monotone a h hj
    have hI := monotone a h hi
    unfold Rep Left at hp
    unfold Right Left at hlt
    omega
  have h1 : p.1 = 1 := by
    apply equal_index a h
    unfold Rep Left at hp
    rw [h8] at hp
    omega
  exact Prod.ext h1 h8

theorem right_unique (a : I → Int) (h : Strict a) (hlt : Left a < Right a)
    (p : Pair) (hp : Rep a (Right a) p) : p = (0,7) := by
  have h0 : p.1 = 0 := by
    apply Classical.byContradiction
    intro hn
    have hi : (1 : I) ≤ p.1 := fin_nonzero_ge1 p.1 hn
    have hj : p.2 ≤ (8 : I) := fin_le8 p.2
    have hJ := monotone a h hj
    have hI := monotone a h hi
    unfold Rep Right at hp
    unfold Left Right at hlt
    omega
  have h7 : p.2 = 7 := by
    apply equal_index a h
    unfold Rep Right at hp
    rw [h0] at hp
    omega
  exact Prod.ext h0 h7

theorem equal_second_extremes (a : I → Int) (h : Strict a)
    (noOtherSingleton : ∀ d : Int, 0 < d → d < D a → (∃ p, Rep a d p) → Two a d) :
    Left a = Right a := by
  have h01 := h 0 1 (by decide)
  have h18 := h 1 8 (by decide)
  have h07 := h 0 7 (by decide)
  have h78 := h 7 8 (by decide)
  have hLp : 0 < Left a := by unfold Left; omega
  have hLd : Left a < D a := by unfold Left D; omega
  have hRp : 0 < Right a := by unfold Right; omega
  have hRd : Right a < D a := by unfold Right D; omega
  by_cases hlt : Right a < Left a
  · obtain ⟨p,q,hp,hq,hne⟩ := noOtherSingleton (Left a) hLp hLd ⟨(1,8),by decide, rfl⟩
    exact False.elim (hne ((left_unique a h hlt p hp).trans (left_unique a h hlt q hq).symm))
  · by_cases hgt : Left a < Right a
    · obtain ⟨p,q,hp,hq,hne⟩ := noOtherSingleton (Right a) hRp hRd ⟨(0,7),by decide, rfl⟩
      exact False.elim (hne ((right_unique a h hgt p hp).trans (right_unique a h hgt q hq).symm))
    · omega

theorem second_only_two (a : I → Int) (h : Strict a) (he : Left a = Right a)
    (p : Pair) (hp : Rep a (Left a) p) : p=(1,8) ∨ p=(0,7) := by
  by_cases h8 : p.2=8
  · left
    have h1 : p.1=1 := by
      apply equal_index a h
      unfold Rep Left at hp
      rw [h8] at hp
      omega
    exact Prod.ext h1 h8
  · right
    have hj : p.2 ≤ (7 : I) := fin_le7 p.2 h8
    have hJ := monotone a h hj
    have h0 : p.1=0 := by
      apply Classical.byContradiction
      intro hn
      have hi : (0 : I)<p.1 := fin_nonzero_pos p.1 hn
      have hI := h 0 p.1 hi
      unfold Rep Left at hp
      unfold Left Right at he
      omega
    have h7 : p.2=7 := by
      apply equal_index a h
      unfold Rep Left at hp
      unfold Left Right at he
      rw [h0] at hp
      omega
    exact Prod.ext h0 h7

theorem second_not_three (a : I → Int) (h : Strict a) (he : Left a = Right a) : ¬Three a (Left a) := by
  rintro ⟨p,q,r,hp,hq,hr,hpq,hpr,hqr⟩
  rcases second_only_two a h he p hp with h1|h1 <;>
  rcases second_only_two a h he q hq with h2|h2 <;>
  rcases second_only_two a h he r hr with h3|h3 <;> simp_all

def D20 (a : I → Int) := a 8-a 2

def D11 (a : I → Int) := a 7-a 1

def D02 (a : I → Int) := a 6-a 0

def Third (a : I → Int) := max (D20 a) (max (D11 a) (D02 a))

theorem third_only_three (a : I → Int) (h : Strict a) (he : Left a = Right a)
    (p : Pair) (hp : Rep a (Third a) p) : p=(2,8) ∨ p=(1,7) ∨ p=(0,6) := by
  have hA : D20 a ≤ Third a := by unfold Third; omega
  have hB : D11 a ≤ Third a := by unfold Third; omega
  have hC : D02 a ≤ Third a := by unfold Third; omega
  have h12 := h 1 2 (by decide)
  have h01 := h 0 1 (by decide)
  have h67 := h 6 7 (by decide)
  have h78 := h 7 8 (by decide)
  have h28 := h 2 8 (by decide)
  have hThirdL : Third a < Left a := by
    unfold Third D20 D11 D02 Left Right at *
    omega
  have hThirdR : Third a < Right a := by omega
  by_cases h8 : p.2=8
  · left
    have h2 : p.1=2 := by
      by_cases hlt : p.1 < (2:I)
      · have hi : p.1 ≤ (1:I) := fin_lt2_le1 p.1 hlt
        have ha := monotone a h hi
        unfold Rep Left at *
        rw [h8] at hp
        omega
      · apply Classical.byContradiction
        intro hn
        have hi : (2:I) < p.1 := fin_two_lt p.1 hlt hn
        have ha := h 2 p.1 hi
        unfold Rep D20 at *
        rw [h8] at hp
        omega
    exact Prod.ext h2 h8
  · by_cases h7 : p.2=7
    · right; left
      have h1 : p.1=1 := by
        by_cases h0 : p.1=0
        · unfold Rep Right at *
          rw [h7,h0] at hp
          omega
        · apply Classical.byContradiction
          intro hn
          have hi : (1:I)<p.1 := fin_one_lt p.1 h0 hn
          have ha := h 1 p.1 hi
          unfold Rep D11 at *
          rw [h7] at hp
          omega
      exact Prod.ext h1 h7
    · right; right
      have hj : p.2 ≤ (6:I) := fin_not78_le6 p.2 h8 h7
      have hJ := monotone a h hj
      have h0 : p.1=0 := by
        apply Classical.byContradiction
        intro hn
        have hi : (0:I)<p.1 := fin_nonzero_pos p.1 hn
        have hI := h 0 p.1 hi
        unfold Rep D02 at *
        omega
      have h6 : p.2=6 := by
        apply Classical.byContradiction
        intro hn
        have hj' : p.2 < (6:I) := fin_lt6_of_le_ne p.2 hj hn
        have hJ' := h p.2 6 hj'
        unfold Rep D02 at *
        rw [h0] at hp
        omega
      exact Prod.ext h0 h6

theorem three_force_third_pairs (a : I → Int) (h : Strict a) (he : Left a = Right a)
    (ht : Three a (Third a)) : D20 a = D11 a ∧ D11 a = D02 a := by
  obtain ⟨p,q,r,hp,hq,hr,hpq,hpr,hqr⟩ := ht
  rcases third_only_three a h he p hp with hp1|hp1|hp1 <;>
  rcases third_only_three a h he q hq with hq1|hq1|hq1 <;>
  rcases third_only_three a h he r hr with hr1|hr1|hr1 <;>
  subst p <;> subst q <;> subst r <;> simp_all [Rep, D20, D11, D02]

theorem endpoint_triple (a : I → Int) (h : Strict a)
    (noOtherSingleton : ∀ d : Int, 0 < d → d < D a → (∃ p, Rep a d p) → Two a d)
    (onlyOneDouble : ∀ d e : Int, Two a d → ¬Three a d → Two a e → ¬Three a e → d=e) :
    a 0+a 8 = a 1+a 7 ∧ a 1+a 7 = a 2+a 6 := by
  have he := equal_second_extremes a h noOtherSingleton
  have hThirdPos : 0 < Third a := by
    have h28 := h 2 8 (by decide)
    unfold Third D20 D11 D02
    omega
  have hThirdL : Third a < Left a := by
    have h12 := h 1 2 (by decide)
    have h01 := h 0 1 (by decide)
    have h67 := h 6 7 (by decide)
    have h78 := h 7 8 (by decide)
    unfold Third D20 D11 D02 Left Right at *
    omega
  have hThirdD : Third a < D a := by
    have h01 := h 0 1 (by decide)
    unfold Left D at *
    omega
  have hRep : ∃ p, Rep a (Third a) p := by
    have hcases : Third a = D20 a ∨ Third a = D11 a ∨ Third a = D02 a := by
      unfold Third; omega
    rcases hcases with h1|h2|h3
    · exact ⟨(2,8),by decide,by rw [h1];rfl⟩
    · exact ⟨(1,7),by decide,by rw [h2];rfl⟩
    · exact ⟨(0,6),by decide,by rw [h3];rfl⟩
  have ht2 := noOtherSingleton (Third a) hThirdPos hThirdD hRep
  have hl2 : Two a (Left a) := ⟨(1,8),(0,7),⟨by decide,rfl⟩,⟨by decide,by rw [he];rfl⟩,by decide⟩
  have ht3 : Three a (Third a) := by
    apply Classical.byContradiction
    intro hn
    have heq := onlyOneDouble (Third a) (Left a) ht2 hn hl2 (second_not_three a h he)
    omega
  have hhh := three_force_third_pairs a h he ht3
  unfold Left Right at he
  unfold D20 D11 D02 at hhh
  omega

#print axioms n9_energy
#print axioms n10_energy
#print axioms n9_multiplicities
#print axioms noncollinear_n9
#print axioms noncollinear_n10
#print axioms norm_minor_bound
#print axioms trial_division
#print axioms trial_division_radius
#print axioms endpoint_triple
end MSTDSeed2
