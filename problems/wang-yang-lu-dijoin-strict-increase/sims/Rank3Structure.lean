import Rank3Words
namespace Rank3Words
set_option linter.unusedSimpArgs false

/-- Ordered cuts are represented by their positions. The suffix after the
    last cut is unchanged. No compression is assumed available on <=4 cuts. -/
def NoCompression (w : Nat → U) (n : Nat) : Prop :=
  (∀ i j k, i < j → j < k → k < n → good (w i) (w j) (w k) = false) ∧
  (∀ i j k l, i < j → j < k → k < l → l < n → can [w i,w j,w k,w l] = false)

theorem det_nonzero (a b c : U) (h : det a b c = true) :
  a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  simp [det] at h
  exact ⟨h.1.1.1.1.1.1, h.1.1.1.1.1.2, h.1.1.1.1.2, h.1.1.1.2, h.1.1.2, h.1.2⟩

set_option maxHeartbeats 0 in
theorem four_labels (w : Nat → U) (n : Nat) (h : NoCompression w n)
    (i j k l : Nat) (hij : i < j) (hjk : j < k) (hkl : k < l) (hln : l < n)
    (hd : distinct4 (w i) (w j) (w k) (w l) = true)
    (hb : hasBasis4 (w i) (w j) (w k) (w l) = true) : False := by
  have hh := four_distinct _ _ _ _ hd hb
  rw [h.1 i j k hij hjk (by omega), h.1 i j l hij (by omega) hln,
    h.1 i k l (by omega) hkl hln, h.1 j k l hjk hkl hln] at hh
  contradiction

/- Once a basis triple is fixed, no fourth nonzero label is possible. -/
set_option maxHeartbeats 0 in
theorem only_types (w : Nat → U) (n : Nat) (h : NoCompression w n)
    (i j k : Nat) (hij : i < j) (hjk : j < k) (hkn : k < n)
    (hb : det (w i) (w j) (w k) = true) (x : Nat) (hxn : x < n) :
    w x = 0 ∨ w x = w i ∨ w x = w j ∨ w x = w k := by
  obtain ⟨hi,hj,hk,hij',hik',hjk'⟩ := det_nonzero _ _ _ hb
  apply Classical.byContradiction
  intro he
  simp only [not_or] at he
  obtain ⟨hx,hxi,hxj,hxk⟩ := he
  have hne_i : x ≠ i := fun e => hxi (congrArg w e)
  have hne_j : x ≠ j := fun e => hxj (congrArg w e)
  have hne_k : x ≠ k := fun e => hxk (congrArg w e)
  by_cases hxi' : x < i
  · apply four_labels w n h x i j k hxi' hij hjk hkn
    · simp [distinct4,hij',hik',hjk',hxi,hxj,hxk]
      exact ⟨⟨⟨hx,hi⟩,hj⟩,hk⟩
    · simp [hasBasis4,hb]
  · by_cases hxj' : x < j
    · apply four_labels w n h i x j k (by omega) hxj' hjk hkn
      · simp [distinct4,hij',hik',hjk',hxi,hxj,hxk,Ne.symm hxi]
        exact ⟨⟨⟨hi,hx⟩,hj⟩,hk⟩
      · simp [hasBasis4,hb]
    · by_cases hxk' : x < k
      · apply four_labels w n h i j x k hij (by omega) hxk' hkn
        · simp [distinct4,hij',hik',hjk',hxi,hxj,hxk,Ne.symm hxi,Ne.symm hxj]
          exact ⟨⟨⟨hi,hj⟩,hx⟩,hk⟩
        · simp [hasBasis4,hb]
      · apply four_labels w n h i j k x hij hjk (by omega) hxn
        · simp [distinct4,hij',hik',hjk',hxi,hxj,hxk,Ne.symm hxi,Ne.symm hxj,Ne.symm hxk]
          exact ⟨⟨⟨hi,hj⟩,hk⟩,hx⟩
        · simp [hasBasis4,hb]

/- The nonzero types occur monotonically: no second type before first, no
    third before second, and no third before first. -/
set_option maxHeartbeats 0 in
theorem ordered_types (w : Nat → U) (n : Nat) (h : NoCompression w n)
    (i j k : Nat) (hij : i < j) (hjk : j < k) (hkn : k < n)
    (hb : det (w i) (w j) (w k) = true) :
    (∀ x y, x < y → y < n → w x = w j → w y = w i → False) ∧
    (∀ x y, x < y → y < n → w x = w k → w y = w j → False) ∧
    (∀ x y, x < y → y < n → w x = w k → w y = w i → False) := by
  obtain ⟨hi,hj,hk,hab,hac,hbc⟩ := det_nonzero _ _ _ hb
  obtain ⟨gacb,gbac,gbca,gcab⟩ := other_orders _ _ _ hb (h.1 i j k hij hjk hkn)
  have forb_acb (x y z : Nat) (hxy : x < y) (hyz : y < z) (hzn : z < n)
      (ha : w x = w i) (hc : w y = w k) (hb : w z = w j) : False := by
    have e := h.1 x y z hxy hyz hzn
    rw [ha,hc,hb,gacb] at e
    contradiction
  have forb_bac (x y z : Nat) (hxy : x < y) (hyz : y < z) (hzn : z < n)
      (hb : w x = w j) (ha : w y = w i) (hc : w z = w k) : False := by
    have e := h.1 x y z hxy hyz hzn
    rw [hb,ha,hc,gbac] at e
    contradiction
  have forb_bca (x y z : Nat) (hxy : x < y) (hyz : y < z) (hzn : z < n)
      (hb : w x = w j) (hc : w y = w k) (ha : w z = w i) : False := by
    have e := h.1 x y z hxy hyz hzn
    rw [hb,hc,ha,gbca] at e
    contradiction
  have forb_cab (x y z : Nat) (hxy : x < y) (hyz : y < z) (hzn : z < n)
      (hc : w x = w k) (ha : w y = w i) (hb : w z = w j) : False := by
    have e := h.1 x y z hxy hyz hzn
    rw [hc,ha,hb,gcab] at e
    contradiction
  have a_before_j : ∀ x, x < n → w x = w i → x < j := by
    intro x hxn hxi
    apply Classical.byContradiction
    intro hh
    have hne_j : x ≠ j := by intro e; subst x; exact hab hxi.symm
    have hne_k : x ≠ k := by intro e; subst x; exact hac hxi.symm
    by_cases h : x < k
    · exact forb_bac j x k (by omega) h hkn rfl hxi rfl
    · exact forb_bca j k x hjk (by omega) hxn rfl rfl hxi
  have b_after_i : ∀ x, x < n → w x = w j → i < x := by
    intro x hxn hxj
    apply Classical.byContradiction
    intro hh
    have hne : x ≠ i := by intro e; subst x; exact hab hxj
    exact forb_bac x i k (by omega) (by omega) hkn hxj rfl rfl
  have b_before_k : ∀ x, x < n → w x = w j → x < k := by
    intro x hxn hxj
    apply Classical.byContradiction
    intro hh
    have hne : x ≠ k := by intro e; subst x; exact hbc hxj.symm
    exact forb_acb i k x (by omega) (by omega) hxn rfl rfl hxj
  have c_after_j : ∀ x, x < n → w x = w k → j < x := by
    intro x hxn hxk
    apply Classical.byContradiction
    intro hh
    have hne_i : x ≠ i := by intro e; subst x; exact hac hxk
    have hne_j : x ≠ j := by intro e; subst x; exact hbc hxk
    by_cases hxi : x < i
    · exact forb_cab x i j hxi hij (by omega) hxk rfl rfl
    · exact forb_acb i x j (by omega) (by omega) (by omega) rfl hxk rfl
  refine ⟨?_,?_,?_⟩
  · intro x y hxy hyn hxj hyi
    exact forb_bac x y k hxy (by have := a_before_j y hyn hyi; omega) hkn hxj hyi rfl
  · intro x y hxy hyn hxk hyj
    exact forb_acb i x y (by have := c_after_j x (by omega) hxk; omega) hxy hyn rfl hxk hyj
  · intro x y hxy hyn hxk hyi
    have h1 := c_after_j x (by omega) hxk
    have h2 := a_before_j y hyn hyi
    omega

-- No zero can lie strictly between a first-type and second-type representative,
-- or between a second-type and third-type representative, when both remaining
-- basis types are present. The final theorem gives all possible internal zeros.
set_option maxHeartbeats 0 in
theorem no_gap (w : Nat → U) (n : Nat) (h : NoCompression w n)
    (i j k : Nat) (hij : i < j) (hjk : j < k) (hkn : k < n)
    (hb : det (w i) (w j) (w k) = true)
    (x y z : Nat) (hxy : x < y) (hyz : y < z) (hzn : z < n)
    (hx : w x ≠ 0) (hy : w y = 0) (hz : w z ≠ 0) : False := by
  obtain ⟨hi,hj,hk,hab,hac,hbc⟩ := det_nonzero _ _ _ hb
  obtain ⟨nBA,nCB,nCA⟩ := ordered_types w n h i j k hij hjk hkn hb
  have a_lt_b : ∀ p q, p<n → q<n → w p=w i → w q=w j → p<q := by
    intro p q hp hq ha hb
    apply Classical.byContradiction
    intro hh
    have he : p ≠ q := by intro e; subst p; exact hab (ha.symm.trans hb)
    exact nBA q p (by omega) hp hb ha
  have b_lt_c : ∀ p q, p<n → q<n → w p=w j → w q=w k → p<q := by
    intro p q hp hq ha hb
    apply Classical.byContradiction
    intro hh
    have he : p ≠ q := by intro e; subst p; exact hbc (ha.symm.trans hb)
    exact nCB q p (by omega) hp hb ha
  have a_lt_c : ∀ p q, p<n → q<n → w p=w i → w q=w k → p<q := by
    intro p q hp hq ha hb
    apply Classical.byContradiction
    intro hh
    have he : p ≠ q := by intro e; subst p; exact hac (ha.symm.trans hb)
    exact nCA q p (by omega) hp hb ha
  have forb1 (p q r s : Nat) (hpq : p<q) (hqr : q<r) (hrs : r<s) (hs : s<n)
      (ha : w p=w i) (h0 : w q=0) (hb' : w r=w j) (hc : w s=w k) : False := by
    have hh := h.2 p q r s hpq hqr hrs hs
    rw [ha,h0,hb',hc,zero_gap1 _ _ _ hb] at hh
    contradiction
  have forb2 (p q r s : Nat) (hpq : p<q) (hqr : q<r) (hrs : r<s) (hs : s<n)
      (ha : w p=w i) (hb' : w q=w j) (h0 : w r=0) (hc : w s=w k) : False := by
    have hh := h.2 p q r s hpq hqr hrs hs
    rw [ha,hb',h0,hc,zero_gap2 _ _ _ hb] at hh
    contradiction
  rcases only_types w n h i j k hij hjk hkn hb x (by omega) with hx0|hxa|hxb|hxc
  · exact hx hx0
  · rcases only_types w n h i j k hij hjk hkn hb z hzn with hz0|hza|hzb|hzc
    · exact hz hz0
    · exact forb1 x y j k hxy (by have := a_lt_b z j hzn (by omega) hza rfl; omega) hjk hkn hxa hy rfl rfl
    · exact forb1 x y z k hxy hyz (b_lt_c z k hzn hkn hzb rfl) hkn hxa hy hzb rfl
    · by_cases hyj : y < j
      · exact forb1 x y j z hxy hyj (b_lt_c j z (by omega) hzn rfl hzc) hzn hxa hy rfl hzc
      · have hyne : y ≠ j := by intro e; subst y; exact hj hy
        exact forb2 x j y z (a_lt_b x j (by omega) (by omega) hxa rfl) (by omega) hyz hzn hxa rfl hy hzc
  · rcases only_types w n h i j k hij hjk hkn hb z hzn with hz0|hza|hzb|hzc
    · exact hz hz0
    · exact nBA x z (by omega) hzn hxb hza
    · exact forb2 i x y k (a_lt_b i x (by omega) (by omega) rfl hxb) hxy (by have := b_lt_c z k hzn hkn hzb rfl; omega) hkn rfl hxb hy rfl
    · exact forb2 i x y z (a_lt_b i x (by omega) (by omega) rfl hxb) hxy hyz hzn rfl hxb hy hzc
  · rcases only_types w n h i j k hij hjk hkn hb z hzn with hz0|hza|hzb|hzc
    · exact hz hz0
    · exact nCA x z (by omega) hzn hxc hza
    · exact nCB x z (by omega) hzn hxc hzb
    · exact forb2 i j y z hij (by have := b_lt_c j x (by omega) (by omega) rfl hxc; omega) hyz hzn rfl rfl hy hzc

#print axioms only_types
#print axioms ordered_types
#print axioms no_gap
end Rank3Words
