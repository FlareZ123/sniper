import Std
set_option autoImplicit false
namespace OneSetPower139

def rowAddr (L i s : Nat) : Nat := 1 + L*i + s

theorem rowAddr_injective (L i j s t : Nat) (hs : s < L) (ht : t < L)
    (h : rowAddr L i s = rowAddr L j t) : i = j ∧ s = t := by
  have hp : 0 < L := by omega
  have h' : s + L*i = t + L*j := by unfold rowAddr at h; omega
  have hmod := congrArg (fun x => x % L) h'
  simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hs, Nat.mod_eq_of_lt ht] at hmod
  have hmul : L*i = L*j := by omega
  exact ⟨Nat.mul_left_cancel hp hmul,hmod⟩

theorem rowAddr_bound (L m i s : Nat) (hi : i < m) (hs : s < L) :
    0 < rowAddr L i s ∧ rowAddr L i s < 1 + L*m := by
  have h := Nat.mul_le_mul_left L (show i+1 ≤ m by omega)
  rw [Nat.mul_add, Nat.mul_one] at h
  unfold rowAddr
  omega

theorem rowAddr_cover (L m x : Nat) (hL : 0 < L) (hx : 0 < x)
    (hxn : x < 1 + L*m) :
    ∃ i s, i < m ∧ s < L ∧ rowAddr L i s = x := by
  let i := (x-1)/L
  let s := (x-1)%L
  have hi : i < m := (Nat.div_lt_iff_lt_mul hL).2 (by rw [Nat.mul_comm]; omega)
  have hs : s < L := Nat.mod_lt _ hL
  have he := Nat.div_add_mod (x-1) L
  exact ⟨i,s,hi,hs,by unfold rowAddr i s; omega⟩

-- A first row/column marker and any track-data cell have disjoint support.
theorem marker_data_disjoint (L m i j s : Nat) (hi : i < m) (hj : j < m)
    (hs : s < L) (hL : 0 < L) :
    rowAddr L i s ≠ 0 ∧ rowAddr L j 0 ≠ 0 := by
  exact ⟨by have := (rowAddr_bound L m i s hi hs).1; omega,
    by have := (rowAddr_bound L m j 0 hj hL).1; omega⟩

def Tiled (L n : Nat) (S : Nat → Prop) : Prop :=
  (∀ a, S a → 1 ≤ a ∧ a+L ≤ n) ∧
  (∀ x, 1 ≤ x → x < n → ∃ a, S a ∧ a ≤ x ∧ x < a+L) ∧
  (∀ a b, S a → S b → a < b → a+L ≤ b)

-- Each start has exactly its predecessor start L places before it, except 1.
theorem tile_predecessor {L n : Nat} {S : Nat → Prop} (h : Tiled L n S)
    {r : Nat} (hr : S r) (hr1 : 1 < r) :
    ∃ a, S a ∧ a+L = r ∧ a < r := by
  have hbound := h.1 r hr
  obtain ⟨a,ha,hal,har⟩ := h.2.1 (r-1) (by omega) (by omega)
  have hlt : a < r := by omega
  have hsep := h.2.2 a r ha hr hlt
  exact ⟨a,ha,by omega,hlt⟩

theorem tile_start_form {L n : Nat} {S : Nat → Prop} (h : Tiled L n S) :
    ∀ r, S r → ∃ i, r = 1+L*i := by
  intro r
  induction r using Nat.strongRecOn with
  | ind r ih =>
    intro hr
    have hb := h.1 r hr
    by_cases h1 : r=1
    · exact ⟨0,by simp [h1]⟩
    · obtain ⟨a,ha,he,hal⟩ := tile_predecessor h hr (by omega)
      obtain ⟨i,hi⟩ := ih a hal ha
      exact ⟨i+1,by rw [Nat.mul_add, Nat.mul_one]; omega⟩

theorem tiled_length {L n : Nat} {S : Nat → Prop} (h : Tiled L n S)
    (hn : 1 < n) : ∃ m, 0 < m ∧ n = 1+L*m := by
  obtain ⟨a,ha,hal,har⟩ := h.2.1 (n-1) (by omega) (by omega)
  have hb := h.1 a ha
  obtain ⟨i,hi⟩ := tile_start_form h a ha
  refine ⟨i+1,by omega,?_⟩
  rw [Nat.mul_add, Nat.mul_one]
  omega

theorem tiled_starts_exact {L m : Nat} {S : Nat → Prop} (hL : 0 < L)
    (h : Tiled L (1+L*m) S) : ∀ a, S a ↔ ∃ i, i<m ∧ a=1+L*i := by
  intro a
  constructor
  · intro ha
    obtain ⟨i,hi⟩ := tile_start_form h a ha
    have hb := h.1 a ha
    have hil : i < m := by
      by_cases hlt : i<m
      · exact hlt
      · have hmul := Nat.mul_le_mul_left L (show m ≤ i by omega)
        omega
    exact ⟨i,hil,hi⟩
  · rintro ⟨i,hi,rfl⟩
    have hb := (rowAddr_bound L m i 0 hi hL)
    unfold rowAddr at hb
    obtain ⟨b,hbS,hbl,hbr⟩ := h.2.1 (1+L*i) (by omega) (by omega)
    obtain ⟨j,hj⟩ := tile_start_form h b hbS
    have hji : j = i := by
      by_cases hjlt : j<i
      · have hm := Nat.mul_le_mul_left L (show j+1 ≤ i by omega)
        rw [Nat.mul_add,Nat.mul_one] at hm
        omega
      · by_cases hilt : i<j
        · have hm := Nat.mul_lt_mul_of_pos_left hilt hL
          omega
        · omega
    rw [hji] at hj
    simpa [hj] using hbS

def starts (L m a : Nat) : Prop := ∃ i, i<m ∧ a=rowAddr L i 0

theorem canonical_tiled (L m : Nat) (hL : 0 < L) :
    Tiled L (1+L*m) (starts L m) := by
  refine ⟨?_,?_,?_⟩
  · rintro a ⟨i,hi,ha⟩
    have hb := rowAddr_bound L m i (L-1) hi (by omega)
    unfold rowAddr at ha hb
    omega
  · intro x hx hxn
    obtain ⟨i,s,hi,hs,he⟩ := rowAddr_cover L m x hL (by omega) hxn
    refine ⟨rowAddr L i 0,⟨i,hi,rfl⟩,?_,?_⟩ <;> unfold rowAddr at * <;> omega
  · rintro a b ⟨i,hi,ha⟩ ⟨j,hj,hb⟩ hab
    unfold rowAddr at ha hb
    have hij : i<j := by
      by_cases hlt : i<j
      · exact hlt
      · have hm := Nat.mul_le_mul_left L (show j≤i by omega)
        omega
    have hm := Nat.mul_le_mul_left L (show i+1≤j by omega)
    rw [Nat.mul_add,Nat.mul_one] at hm
    omega

-- The three regions share no cell: horizontal and vertical start markers,
-- and track data, placed at row offsets 0,...,L-1.
def encode (L m : Nat) (R : Nat → Nat → Nat → Prop) (a b : Nat) : Prop :=
  (b=0 ∧ starts L m a) ∨ (a=0 ∧ starts L m b) ∨
    (∃ i j s, i<m ∧ j<m ∧ s<L ∧ a=rowAddr L i s ∧ b=rowAddr L j 0 ∧ R s i j)

theorem read_row_marker (L m a : Nat) (hL : 0<L) (R : Nat → Nat → Nat → Prop) :
    encode L m R a 0 ↔ starts L m a := by
  constructor
  · intro h
    rcases h with ⟨_,hs⟩ | ⟨_,i,hi,he⟩ | ⟨i,j,s,hi,hj,hs,ha,hb,hR⟩
    · exact hs
    · unfold rowAddr at he; omega
    · unfold rowAddr at hb; omega
  · intro h
    exact Or.inl ⟨rfl,h⟩

theorem read_col_marker (L m b : Nat) (hL : 0<L) (R : Nat → Nat → Nat → Prop) :
    encode L m R 0 b ↔ starts L m b := by
  constructor
  · intro h
    rcases h with ⟨_,i,hi,he⟩ | ⟨_,hs⟩ | ⟨i,j,s,hi,hj,hs,ha,hb,hR⟩
    · unfold rowAddr at he; omega
    · exact hs
    · unfold rowAddr at ha; omega
  · intro h
    exact Or.inr (Or.inl ⟨rfl,h⟩)

theorem read_track (L m i j s : Nat) (hi : i<m) (hj : j<m) (hs : s<L)
    (R : Nat → Nat → Nat → Prop) :
    encode L m R (rowAddr L i s) (rowAddr L j 0) ↔ R s i j := by
  have hL : 0<L := by omega
  have hdis := marker_data_disjoint L m i j s hi hj hs hL
  constructor
  · intro h
    rcases h with ⟨h0,_⟩ | ⟨h0,_⟩ | ⟨i',j',s',hi',hj',hs',ha,hb,hR⟩
    · exact False.elim (hdis.2 h0)
    · exact False.elim (hdis.1 h0)
    · obtain ⟨hii,hss⟩ := rowAddr_injective L i i' s s' hs hs' ha
      obtain ⟨hjj,_⟩ := rowAddr_injective L j j' 0 0 hL hL hb
      simpa [← hii,← hjj,← hss] using hR
  · intro hR
    exact Or.inr (Or.inr ⟨i,j,s,hi,hj,hs,rfl,rfl,hR⟩)

-- A positive signal at time t is captured in the window [r,r^2-1] for r=t
-- whenever t>=2. No square-root estimates are needed for the hardness proof.
theorem signal_window (t : Nat) (ht : 2 ≤ t) : t ≤ t ∧ t < t*t := by
  have h := Nat.mul_le_mul_left t ht
  rw [Nat.mul_comm t 2, Nat.two_mul] at h
  omega

-- Fixed-period arithmetic progressions cannot lie in the stretched squares.
theorem square_gap (L r p : Nat) (hL : 0 < L) (hr : p ≤ r) (hp : 0 < p) :
    ∀ s, 1+L*r*r < 1+L*s*s → 1+L*r*r+p < 1+L*s*s := by
  intro s h
  have hsr : r < s := by
    by_cases hlt : r<s
    · exact hlt
    · have hsq := Nat.mul_self_le_mul_self (show s ≤ r by omega)
      have hmul := Nat.mul_le_mul_left L hsq
      simp only [← Nat.mul_assoc] at hmul
      omega
  have hh := Nat.mul_self_le_mul_self (show r+1 ≤ s by omega)
  have hh' := Nat.mul_le_mul_left L hh
  simp only [Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one] at hh'
  have hLr := Nat.mul_le_mul_right r (show 1 ≤ L by omega)
  rw [Nat.one_mul] at hLr
  have h := Nat.mul_le_mul_left L (show 1 ≤ L by omega)
  simp only [Nat.mul_one] at h
  simp only [← Nat.mul_assoc] at hh'
  omega

#print axioms rowAddr_injective
#print axioms rowAddr_bound
#print axioms rowAddr_cover
#print axioms marker_data_disjoint
#print axioms tile_predecessor
#print axioms tile_start_form
#print axioms tiled_length
#print axioms tiled_starts_exact
#print axioms canonical_tiled
#print axioms read_row_marker
#print axioms read_col_marker
#print axioms read_track
#print axioms signal_window
#print axioms square_gap
end OneSetPower139
