import Std

namespace SecondMinimumCore43

/-- Ranks 0,...,k are in bijection with the k+1 vertices of the central bag.
    Rank zero is the omitted vertex. -/
structure Arm (k : Nat) where
  len : Nat
  positive : 0 < len
  rank : Nat → Nat
  vertex : Nat → Nat
  rankBound : ∀ v, v ≤ k → rank v ≤ k
  vertexBound : ∀ r, r ≤ k → vertex r ≤ k
  rankVertex : ∀ r, r ≤ k → rank (vertex r) = r
  vertexRank : ∀ v, v ≤ k → vertex (rank v) = v

def omitted (A : Arm k) : Nat := A.vertex 0
def life (A : Arm k) (v : Nat) : Nat := min A.len (A.rank v)
def compatible (A B : Arm k) : Prop :=
  ∀ v w, v ≤ k → w ≤ k → ¬ (life A w < life A v ∧ life B w < life B v)

theorem omitBound (A : Arm k) : omitted A ≤ k := A.vertexBound 0 (Nat.zero_le k)
theorem lifeOmit (A : Arm k) : life A (omitted A) = 0 := by
  simp [life, omitted, A.rankVertex 0 (Nat.zero_le k)]

theorem lifePositive (A : Arm k) {v : Nat} (hv : v ≤ k) (hne : v ≠ omitted A) :
    0 < life A v := by
  have hr : 0 < A.rank v := by
    apply Classical.byContradiction
    intro h
    have hz : A.rank v = 0 := by omega
    have hvr := A.vertexRank v hv
    rw [hz] at hvr
    exact hne hvr.symm
  exact Nat.lt_min.mpr ⟨A.positive, hr⟩

theorem omitDistinct (A B : Arm k) (hk : 0 < k) (h : compatible A B) :
    omitted A ≠ omitted B := by
  intro he
  let v := A.vertex 1
  have hv : v ≤ k := A.vertexBound 1 (by omega)
  have hr : A.rank v = 1 := A.rankVertex 1 (by omega)
  have hne : v ≠ omitted A := by
    intro eq
    have z := A.rankVertex 0 (Nat.zero_le k)
    have : A.rank v = 0 := by simpa [eq, omitted] using z
    omega
  have ha := lifePositive A hv hne
  have hb := lifePositive B hv (by simpa [he] using hne)
  apply h v (omitted A) hv (omitBound A)
  rw [lifeOmit, he, lifeOmit]
  exact ⟨ha,hb⟩

theorem maxOtherOmit (A B : Arm k) (h : compatible A B) :
    life B (omitted A) = min B.len k := by
  have hle : life B (omitted A) ≤ min B.len k := by
    have hb := B.rankBound _ (omitBound A)
    unfold life
    omega
  apply Nat.le_antisymm hle
  apply Classical.byContradiction
  intro hn
  let v := B.vertex k
  have hv : v ≤ k := B.vertexBound k (Nat.le_refl k)
  have ht : life B v = min B.len k := by simp [v, life, B.rankVertex k (Nat.le_refl k)]
  have hlt : life B (omitted A) < life B v := by omega
  have hne : v ≠ omitted A := by
    intro e
    rw [e] at hlt
    omega
  have hp := lifePositive A hv hne
  apply h v (omitted A) hv (omitBound A)
  rw [lifeOmit]
  exact ⟨hp,hlt⟩

theorem symmCompat {A B : Arm k} (h : compatible A B) : compatible B A := by
  intro v w hv hw hc
  exact h v w hv hw ⟨hc.2,hc.1⟩

theorem lengthBelow (A B C : Arm k) (hk : 0 < k)
    (hab : compatible A B) (hac : compatible A C) (hbc : compatible B C) : A.len < k := by
  have hb := maxOtherOmit B A (symmCompat hab)
  have hc := maxOtherOmit C A (symmCompat hac)
  have hne := omitDistinct B C hk hbc
  apply Classical.byContradiction
  intro hn
  have hka : k ≤ A.len := by omega
  have br := A.rankBound (omitted B) (omitBound B)
  have cr := A.rankBound (omitted C) (omitBound C)
  simp [life, Nat.min_eq_right (Nat.le_trans br hka), Nat.min_eq_right (Nat.le_trans cr hka), Nat.min_eq_right hka] at hb hc
  apply hne
  calc
    omitted B = A.vertex (A.rank (omitted B)) := (A.vertexRank _ (omitBound B)).symm
    _ = A.vertex (A.rank (omitted C)) := by rw [hb,hc]
    _ = omitted C := A.vertexRank _ (omitBound C)

def low (A : Arm k) : List Nat := (List.range (A.len-1)).map (fun r => A.vertex (r+1))

theorem lowLength (A : Arm k) : (low A).length = A.len-1 := by simp [low]

theorem lowSpec (A : Arm k) (ha : A.len < k) {v : Nat} (hv : v ∈ low A) :
    v ≤ k ∧ 0 < life A v ∧ life A v < A.len := by
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hv
  have hrl := List.mem_range.mp hr
  have hrk : r+1 ≤ k := by omega
  have hrl' : r+1 < A.len := by omega
  have rV := A.rankVertex (r+1) hrk
  refine ⟨A.vertexBound _ hrk,?_,?_⟩ <;> simp [life,rV,Nat.min_eq_right (Nat.le_of_lt hrl')] <;> omega

theorem lowNodup (A : Arm k) (ha : A.len < k) : (low A).Nodup := by
  unfold low
  rw [List.Nodup, List.pairwise_map]
  have hh : (List.range (A.len-1)).Pairwise (fun a b : Nat => a ≠ b) := List.nodup_range
  -- A bounded injective map preserves pairwise distinctness.
  apply List.Pairwise.imp_of_mem _ hh
  intro r s hr hs hne he
  have hr' := List.mem_range.mp hr
  have hs' := List.mem_range.mp hs
  have h1 := A.rankVertex (r+1) (by omega)
  have h2 := A.rankVertex (s+1) (by omega)
  rw [he] at h1
  omega

theorem lowNotOmitSelf (A : Arm k) (ha : A.len < k) {v : Nat} (hv : v ∈ low A) : v ≠ omitted A := by
  have h := (lowSpec A ha hv).2.1
  intro e
  rw [e,lifeOmit] at h
  omega

theorem lowNotOmitOther (A B : Arm k) (ha : A.len < k) (h : compatible A B)
    {v : Nat} (hv : v ∈ low A) : v ≠ omitted B := by
  have hm := maxOtherOmit B A (symmCompat h)
  rw [Nat.min_eq_left (Nat.le_of_lt ha)] at hm
  have hl := (lowSpec A ha hv).2.2
  intro e
  rw [e,hm] at hl
  omega

theorem lowDisjoint (A B C : Arm k) (ha : A.len < k) (hb : B.len < k)
    (hab : compatible A B) (hac : compatible A C) (hbc : compatible B C)
    {v : Nat} (hva : v ∈ low A) (hvb : v ∈ low B) : False := by
  have hmA := maxOtherOmit C A (symmCompat hac)
  have hmB := maxOtherOmit C B (symmCompat hbc)
  rw [Nat.min_eq_left (Nat.le_of_lt ha)] at hmA
  rw [Nat.min_eq_left (Nat.le_of_lt hb)] at hmB
  have sa := lowSpec A ha hva
  have sb := lowSpec B hb hvb
  exact hab (omitted C) v (omitBound C) sa.1 ⟨by omega,by omega⟩

theorem length_le_of_bounded_nodup (xs : List Nat) (k : Nat)
    (hn : xs.Nodup) (hb : ∀ x ∈ xs, x ≤ k) : xs.length ≤ k+1 := by
  have aux : ∀ (l r : List Nat), l.Nodup → (∀ x ∈ l, x ∈ r) → l.length ≤ r.length := by
    intro l
    induction l with
    | nil => simp
    | cons a t ih =>
      intro r hnd hsub
      have ha : a ∈ r := hsub a (by simp)
      have hn' := List.nodup_cons.mp hnd
      have ht : ∀ x ∈ t, x ∈ r.erase a := by
        intro x hx
        have hne : x ≠ a := by
          intro h
          exact hn'.1 (h ▸ hx)
        exact (List.mem_erase_of_ne hne).2 (hsub x (by simp [hx]))
      have h := ih (r.erase a) hn'.2 ht
      rw [List.length_erase_of_mem ha] at h
      have hp : 0 < r.length := List.length_pos_of_mem ha
      simp only [List.length_cons]
      omega
  have h := aux xs (List.range (k+1)) hn (fun x hx => List.mem_range.mpr (by have := hb x hx; omega))
  simpa using h

/-- If all three pairwise clique-path arm unions have no strict lifetime containment,
    their total off-central order is at most k+1. -/
theorem threeArmOrder (A B C : Arm k) (hk : 0 < k)
    (hab : compatible A B) (hac : compatible A C) (hbc : compatible B C) :
    A.len+B.len+C.len ≤ k+1 := by
  have ha := lengthBelow A B C hk hab hac hbc
  have hb := lengthBelow B A C hk (symmCompat hab) hbc hac
  have hc := lengthBelow C A B hk (symmCompat hac) (symmCompat hbc) hab
  have na := lowNodup A ha
  have nb := lowNodup B hb
  have nc := lowNodup C hc
  have dab : ∀ x ∈ low A, ∀ y ∈ low B, x ≠ y := by
    intro x hx y hy he
    exact lowDisjoint A B C ha hb hab hac hbc hx (he.symm ▸ hy)
  have dac : ∀ x ∈ low A, ∀ y ∈ low C, x ≠ y := by
    intro x hx y hy he
    exact lowDisjoint A C B ha hc hac hab (symmCompat hbc) hx (he.symm ▸ hy)
  have dbc : ∀ x ∈ low B, ∀ y ∈ low C, x ≠ y := by
    intro x hx y hy he
    exact lowDisjoint B C A hb hc hbc (symmCompat hab) (symmCompat hac) hx (he.symm ▸ hy)
  have nd : (low A ++ low B ++ low C).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨List.nodup_append.mpr ⟨na,nb,dab⟩,nc,?_⟩
    intro x hx y hy
    rcases List.mem_append.mp hx with hx|hx
    · exact dac x hx y hy
    · exact dbc x hx y hy
  have oa := omitDistinct A B hk hab
  have ob := omitDistinct A C hk hac
  have oc := omitDistinct B C hk hbc
  have no : ([omitted A,omitted B,omitted C] : List Nat).Nodup := by simp [oa,ob,oc]
  let all := [omitted A,omitted B,omitted C] ++ (low A ++ low B ++ low C)
  have hn : all.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨no,nd,?_⟩
    intro x hx y hy
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases List.mem_append.mp hy with hy|hy
    · rcases List.mem_append.mp hy with hy|hy
      · rcases hx with rfl|rfl|rfl
        · exact Ne.symm (lowNotOmitSelf A ha hy)
        · exact Ne.symm (lowNotOmitOther A B ha hab hy)
        · exact Ne.symm (lowNotOmitOther A C ha hac hy)
      · rcases hx with rfl|rfl|rfl
        · exact Ne.symm (lowNotOmitOther B A hb (symmCompat hab) hy)
        · exact Ne.symm (lowNotOmitSelf B hb hy)
        · exact Ne.symm (lowNotOmitOther B C hb hbc hy)
    · rcases hx with rfl|rfl|rfl
      · exact Ne.symm (lowNotOmitOther C A hc (symmCompat hac) hy)
      · exact Ne.symm (lowNotOmitOther C B hc (symmCompat hbc) hy)
      · exact Ne.symm (lowNotOmitSelf C hc hy)
  have hbound : ∀ x ∈ all, x ≤ k := by
    intro x hx
    rcases List.mem_append.mp hx with hx|hx
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl|rfl|rfl <;> exact omitBound _
    · rcases List.mem_append.mp hx with hx|hx
      · rcases List.mem_append.mp hx with hx|hx
        · exact (lowSpec A ha hx).1
        · exact (lowSpec B hb hx).1
      · exact (lowSpec C hc hx).1
  have h := length_le_of_bounded_nodup all k hn hbound
  simp [all,lowLength] at h
  have pa := A.positive
  have pb := B.positive
  have pc := C.positive
  omega

#print axioms threeArmOrder
end SecondMinimumCore43
