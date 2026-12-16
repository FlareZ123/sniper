import Lean

/- Exact binary-weight moment identities and the two rank-one PSD rays.
   The manuscript identifies these moment matrices with the derivatives of
   an explicit integer-coefficient homogeneous form in every d >= 3. -/
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
namespace ApolarGap19
open Std Lean.Grind

def Good (n s : Nat) : Prop := ∃ j : Nat, j<n ∧ s=2^j
noncomputable def mom (n s : Nat) : Nat := by
  classical
  exact if Good n s then 1 else 0

def weight (n i : Nat) : Nat := if i<n then 2^(n-1-i) else 0

theorem weightLast (n : Nat) : weight n n=0 := by simp [weight]
theorem weightFirst (n : Nat) (hn:0<n) : weight n 0=2^(n-1) := by simp [weight,hn]
theorem weightPos (n i : Nat) (hi:i<n) : 0<weight n i := by
  simp [weight,hi,Nat.pow_pos (by decide : 0<2)]

theorem goodBound (n s : Nat) (h:Good n s) : s≤2^(n-1) := by
  obtain ⟨j,hj,rfl⟩:=h
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem momOne (n s : Nat) : mom n s=1 ↔ Good n s := by
  classical
  unfold mom
  split <;> simp_all

theorem momZero (n s : Nat) : mom n s=0 ↔ ¬Good n s := by
  classical
  unfold mom
  split <;> simp_all

theorem weightDouble (n i : Nat) (hi:0<i) (hin:i<n) :
    2*weight n i=weight n (i-1) := by
  have hprev:i-1<n := by omega
  simp [weight,hin,hprev]
  have he:n-1-(i-1)=(n-1-i)+1 := by omega
  rw [he,Nat.pow_succ]
  omega

theorem firstDoubleBad (n s : Nat) (hn:0<n) : mom n (s+2*weight n 0)=0 := by
  apply (momZero _ _).mpr
  intro h
  have hbound := goodBound _ _ h
  rw [weightFirst _ hn] at hbound
  have hp : 0<2^(n-1) := Nat.pow_pos (by decide)
  omega

theorem chainMoment (n i s : Nat) (hi:0<i) (hin:i<n) :
    mom n (s+weight n i+weight n i)=mom n (s+weight n (i-1)+weight n n) := by
  have h := weightDouble n i hi hin
  rw [weightLast]
  congr 1
  omega

theorem firstShift (n i j : Nat) (hn:0<n) (hi:i≤n) (hj:j≤n) :
    mom n (weight n 0+weight n i+weight n j)=if i=n ∧ j=n then 1 else 0 := by
  by_cases hh:i=n ∧ j=n
  · rcases hh with ⟨hi',hj'⟩
    rw [hi',hj',weightLast]
    simp
    apply (momOne _ _).mpr
    exact ⟨n-1,by omega,weightFirst _ hn⟩
  · simp [hh]
    apply (momZero _ _).mpr
    intro h
    have hb := goodBound _ _ h
    rw [weightFirst _ hn] at hb
    by_cases hI:i<n
    · have hp := weightPos n i hI
      omega
    · have hJ:j<n := by omega
      have hp := weightPos n j hJ
      omega

theorem distinctPowersBad (a b k : Nat) (hab:a<b) : 2^a+2^b≠2^k := by
  intro h
  have h1:2^a<2^b := Nat.pow_lt_pow_right (by decide) hab
  have h2:0<2^a := Nat.pow_pos (by decide)
  have hl:2^b<2^k := by omega
  have hr:2^k<2^(b+1) := by rw [Nat.pow_succ]; omega
  have hL := (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp hl
  have hR := (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp hr
  omega

theorem zeroshiftBlock (n i j : Nat) (hi:i<n) (hj:j<n) :
    mom n (weight n i+weight n j)=if i=j ∧ 0<i then 1 else 0 := by
  by_cases hij:i=j
  · subst j
    by_cases hp:0<i
    · simp [hp]
      apply (momOne _ _).mpr
      have hw := weightDouble n i hp hi
      refine ⟨n-1-(i-1),by omega,?_⟩
      have hprev:i-1<n := by omega
      have hw' : weight n (i-1)=2^(n-1-(i-1)) := by simp [weight,hprev]
      rw [hw'] at hw
      omega
    · have hz:i=0 := by omega
      subst i
      simp
      have h := firstDoubleBad n 0 hi
      simpa [Nat.two_mul] using h
  · simp [hij]
    apply (momZero _ _).mpr
    rintro ⟨k,hk,h⟩
    simp [weight,hi,hj] at h
    by_cases hh:i<j
    · exact distinctPowersBad (n-1-j) (n-1-i) k (by omega) (by omega)
    · exact distinctPowersBad (n-1-i) (n-1-j) k (by omega) h

/- These principal 1x1 and 2x2 minor conditions hold for every real
   symmetric PSD matrix. They are used only as necessary conditions. -/
universe u
variable {R : Type u} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def PSDLike (n : Nat) (A : Nat→Nat→R) : Prop :=
  (∀ i, i≤n → 0≤A i i) ∧
  (∀ i j, i≤n → j≤n → A i j=A j i) ∧
  (∀ i j, i≤n → j≤n → A i j*A i j≤A i i*A j j)

theorem sqNonneg (x : R) : 0≤x*x :=
  OrderedRing.mul_nonneg_iff.mpr ((le_total (a:=0) (b:=x)).elim
    (fun h => Or.inl ⟨h,h⟩) (fun h => Or.inr ⟨h,h⟩))

theorem sqZero {x : R} (h : x*x=0) : x=0 := by
  rcases LinearOrder.trichotomy 0 x with hx | hx | hx
  · have hp := OrderedRing.mul_pos hx hx
    grind
  · exact hx.symm
  · have hp := OrderedRing.mul_pos_of_neg_of_neg hx hx
    grind

theorem zeroRow {n : Nat} {A : Nat→Nat→R} (h : PSDLike n A)
    {i j : Nat} (hi:i≤n) (hj:j≤n) (hz:A i i=0) : A i j=0 := by
  have hminor := h.2.2 i j hi hj
  have hpos := sqNonneg (A i j)
  have hminor' : A i j*A i j≤0 := by grind
  exact sqZero (le_antisymm hminor' hpos)

theorem chainZeroRows {n : Nat} {A : Nat→Nat→R} (h : PSDLike n A)
    (h00 : A 0 0=0) (hchain:∀ i,0<i → i<n → A i i=A (i-1) n) :
    ∀ i, i<n → ∀ j, j≤n → A i j=0 := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi j hj
    apply zeroRow h (by omega) hj
    by_cases hz:i=0
    · simpa [hz] using h00
    · rw [hchain i (by omega) hi]
      exact ih (i-1) (by omega) (by omega) n (Nat.le_refl n)

theorem derivativeRay {n : Nat} {A : Nat→Nat→R} (h : PSDLike n A)
    (h00 : A 0 0=0) (hchain:∀ i,0<i → i<n → A i i=A (i-1) n) :
    0≤A n n ∧ ∀ i j, i≤n → j≤n → A i j=if i=n ∧ j=n then A n n else 0 := by
  refine ⟨h.1 n (Nat.le_refl n),?_⟩
  intro i j hi hj
  by_cases hI:i=n
  · by_cases hJ:j=n
    · simp [hI,hJ]
    · simp [hI,hJ]
      rw [h.2.1 n j (Nat.le_refl n) hj]
      exact chainZeroRows h h00 hchain j (by omega) n (Nat.le_refl n)
  · simp [hI]
    exact chainZeroRows h h00 hchain i (by omega) j hj

theorem sumNonneg (xs : List R) (h : ∀ x, x∈xs → 0≤x) : 0≤xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx=>h x (by simp [hx]))
    simp [List.sum_cons]
    grind

theorem allZeroOfSum (xs : List R) (h : ∀ x,x∈xs→0≤x)
    (hz:xs.sum=0) : ∀ x,x∈xs→x=0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have htH : ∀ x,x∈xs→0≤x := fun x hx=>h x (by simp [hx])
    have ht := sumNonneg xs htH
    simp only [List.sum_cons] at hz
    have ha0 : a=0 := by grind
    have ht0 : xs.sum=0 := by grind
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using ha0
    · exact ih htH ht0 x hx

theorem annihilatorRay {n : Nat} {A : Nat→Nat→R} (h : PSDLike n A)
    (hnn:A n n=0) (hsum:((List.range (n-1)).map (fun i=>A (i+1) (i+1))).sum=0) :
    0≤A 0 0 ∧ ∀ i j, i≤n → j≤n → A i j=if i=0 ∧ j=0 then A 0 0 else 0 := by
  have hN : ∀ x, x∈((List.range (n-1)).map (fun i=>A (i+1) (i+1))) → 0≤x := by
    intro x hx
    obtain ⟨k,hk,rfl⟩:=List.mem_map.mp hx
    have hk' := List.mem_range.mp hk
    exact h.1 (k+1) (by omega)
  have hz := allZeroOfSum _ hN hsum
  have hdiag : ∀ i,0<i→i≤n→A i i=0 := by
    intro i hi hin
    by_cases hh:i=n
    · simpa [hh] using hnn
    · apply hz
      apply List.mem_map.mpr
      refine ⟨i-1,List.mem_range.mpr (by omega),?_⟩
      have he:i-1+1=i:=by omega
      simp [he]
  refine ⟨h.1 0 (Nat.zero_le n),?_⟩
  intro i j hi hj
  by_cases hI:i=0
  · by_cases hJ:j=0
    · simp [hI,hJ]
    · simp [hI,hJ]
      rw [h.2.1 0 j (Nat.zero_le n) hj]
      exact zeroRow h hj (Nat.zero_le n) (hdiag j (by omega) hj)
  · simp [hI]
    exact zeroRow h hi hj (hdiag i (by omega) hi)

#print axioms weightDouble
#print axioms firstDoubleBad
#print axioms chainMoment
#print axioms firstShift
#print axioms zeroshiftBlock
#print axioms derivativeRay
#print axioms annihilatorRay
end ApolarGap19
