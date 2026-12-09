import JetCoverAgent55

namespace JetCoverAgent55

-- A cover of the chosen fixed subclutter cannot contain an isolated vertex.
theorem ordinary_incident {n} (F : List (Edge n)) (u : Vec n)
    (hu : ordinary (uniform F 1) u) (v : Fin n) (hv : 0 < u v) :
    ∃ e ∈ F, v ∈ e := by
  classical
  apply Classical.byContradiction
  intro hn
  let b : Vec n := fun w => if w = v then 0 else u w
  have hba : leV b u := by
    intro w
    unfold b
    split <;> omega
  have hb : feasible (unitDemands (uniform F 1)) b := by
    apply (unit_feasible_iff _ _).mpr
    intro p hp hpos
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hp
    have hepos := (unit_feasible_iff _ _).mp hu.1.1 (e,1)
      (List.mem_map.mpr ⟨e,he,rfl⟩) (by simp)
    have heq : mass u e ≤ mass b e := by
      apply mass_mono_on
      intro w hw
      have hne : w ≠ v := by
        intro h
        exact hn ⟨e,he,h ▸ hw⟩
      simp [b,hne]
    simp at hepos 
    simp
    omega
  have h := hu.1.2 b hb hba v
  simp [b] at h
  omega

def oneV {n : Nat} : Vec n := fun _ => 1

theorem mass_one {n} (e : Edge n) : mass oneV e = e.length := by
  induction e with
  | nil => simp [mass]
  | cons v e ih => simp [mass,oneV] at ih ⊢; omega

theorem mass_strict_on {n} {a b : Vec n} (e : Edge n)
    (h : ∀ v ∈ e, a v ≤ b v) (v : Fin n) (hv : v ∈ e) (hstrict : a v < b v) :
    mass a e < mass b e := by
  induction e with
  | nil => simp at hv
  | cons w e ih =>
    have hw := h w (by simp)
    have ht : ∀ x ∈ e, a x ≤ b x := fun x hx => h x (by simp [hx])
    simp only [List.mem_cons] at hv
    rcases hv with rfl | hv
    · have htail := mass_mono_on e ht
      simp [mass] at htail ⊢
      omega
    · have htail := ih ht hv
      simp [mass] at htail ⊢
      omega

theorem one_minimal_uniform {n} (E : List (Edge n)) (k : Nat)
    (hLen : ∀ e ∈ E, e.length = k) (hCover : ∀ v : Fin n, ∃ e ∈ E, v ∈ e) :
    minimal (feasible (uniform E k)) oneV := by
  classical
  refine ⟨?_,?_⟩
  · intro p hp
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hp
    simp [mass_one,hLen e he]
  · intro b hb hba v
    apply Classical.byContradiction
    intro hn
    obtain ⟨e,he,hve⟩ := hCover v
    have ht : b v < oneV v := by omega
    have hstrict := mass_strict_on e (fun w _ => hba w) v hve ht
    have hf := hb (e,k) (List.mem_map.mpr ⟨e,he,rfl⟩)
    rw [mass_one,hLen e he] at hstrict
    simp at hf
    omega

-- Fixed-subclutter three-cover decomposition, no assumption about which
-- edges are retained, and covers are required to be inclusion-minimal.
def fixedTriple {n} (E : List (Edge n)) (a : Vec n) : Prop :=
  ∃ F : List (Edge n), (∀ e ∈ F, e ∈ E) ∧
    ∃ x y z : Vec n, ordinary (uniform F 1) x ∧ ordinary (uniform F 1) y ∧
      ordinary (uniform F 1) z ∧ ∀ v, a v = x v + y v + z v

-- Every original K4 edge has its own private pendant vertex.
def K4pad : List (Edge 10) :=
  [[0,1,4],[0,2,5],[0,3,6],[1,2,7],[1,3,8],[2,3,9]]

theorem K4pad_minimal : minimal (feasible (uniform K4pad 3)) oneV := by
  apply one_minimal_uniform
  · intro e he
    simp [K4pad] at he
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  · decide

theorem selected_edge_mandatory {n} (E F : List (Edge n)) (x y z : Vec n)
    (hsub : ∀ e ∈ F, e ∈ E)
    (hx : ordinary (uniform F 1) x) (hy : ordinary (uniform F 1) y)
    (hz : ordinary (uniform F 1) z) (hsum : ∀ v, 1 = x v + y v + z v)
    (v : Fin n) (e : Edge n) (hpriv : ∀ f ∈ E, v ∈ f → f = e) : e ∈ F := by
  have hv := hsum v
  have hi : ∃ f ∈ F, v ∈ f := by
    by_cases h : 0 < x v
    · exact ordinary_incident F x hx v h
    · by_cases h' : 0 < y v
      · exact ordinary_incident F y hy v h'
      · exact ordinary_incident F z hz v (by omega)
  obtain ⟨f,hf,hvf⟩ := hi
  exact hpriv f (hsub f hf) hvf ▸ hf

-- Each selected edge of size 3 has exactly one member in each color.
theorem edge_pair_bound {n} (F : List (Edge n)) (x y z : Vec n)
    (hx : ordinary (uniform F 1) x) (hy : ordinary (uniform F 1) y)
    (hz : ordinary (uniform F 1) z) (hsum : ∀ v, 1 = x v + y v + z v)
    (a b c : Fin n) (he : [a,b,c] ∈ F) : x a + x b ≤ 1 := by
  have hX := (unit_feasible_iff _ _).mp hx.1.1 ([a,b,c],1)
    (List.mem_map.mpr ⟨[a,b,c],he,rfl⟩) (by simp)
  have hY := (unit_feasible_iff _ _).mp hy.1.1 ([a,b,c],1)
    (List.mem_map.mpr ⟨[a,b,c],he,rfl⟩) (by simp)
  have hZ := (unit_feasible_iff _ _).mp hz.1.1 ([a,b,c],1)
    (List.mem_map.mpr ⟨[a,b,c],he,rfl⟩) (by simp)
  have hA := hsum a
  have hB := hsum b
  have hC := hsum c
  simp [mass] at hX hY hZ
  omega

theorem four_pair_bound (a b c d : Nat)
    (hab : a+b ≤ 1) (hac : a+c ≤ 1) (had : a+d ≤ 1)
    (hbc : b+c ≤ 1) (hbd : b+d ≤ 1) (hcd : c+d ≤ 1) : a+b+c+d ≤ 1 := by
  by_cases ha : a = 0
  · by_cases hb : b = 0
    · omega
    · omega
  · omega

-- Literal six-edge counterexample; all original edges are required because
-- each has a private vertex.  Each of the three colors can cover at most
-- one of the four core vertices, contradicting their total mass four.
theorem K4pad_no_fixedTriple : ¬ fixedTriple K4pad oneV := by
  rintro ⟨F,hsub,x,y,z,hx,hy,hz,hs⟩
  have hsum : ∀ v, 1 = x v + y v + z v := hs
  have hmandatory := selected_edge_mandatory K4pad F x y z hsub hx hy hz hsum
  have h01 : [0,1,4] ∈ F := hmandatory 4 [0,1,4] (by
    intro f hf hv
    simp [K4pad] at hf
    rcases hf with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hv ⊢ <;> decide)
  have h02 : [0,2,5] ∈ F := hmandatory 5 [0,2,5] (by
    intro f hf hv
    simp [K4pad] at hf
    rcases hf with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hv ⊢ <;> decide)
  have h03 : [0,3,6] ∈ F := hmandatory 6 [0,3,6] (by
    intro f hf hv
    simp [K4pad] at hf
    rcases hf with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hv ⊢ <;> decide)
  have h12 : [1,2,7] ∈ F := hmandatory 7 [1,2,7] (by
    intro f hf hv
    simp [K4pad] at hf
    rcases hf with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hv ⊢ <;> decide)
  have h13 : [1,3,8] ∈ F := hmandatory 8 [1,3,8] (by
    intro f hf hv
    simp [K4pad] at hf
    rcases hf with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hv ⊢ <;> decide)
  have h23 : [2,3,9] ∈ F := hmandatory 9 [2,3,9] (by
    intro f hf hv
    simp [K4pad] at hf
    rcases hf with rfl | rfl | rfl | rfl | rfl | rfl <;> simp at hv ⊢ <;> decide)
  have bx := edge_pair_bound F x y z hx hy hz hsum
  have hyx : ∀ v, 1 = y v + x v + z v := by intro v; have h := hsum v; omega
  have by' := edge_pair_bound F y x z hy hx hz hyx
  have hzx : ∀ v, 1 = z v + x v + y v := by intro v; have h := hsum v; omega
  have bz := edge_pair_bound F z x y hz hx hy hzx
  have hX := four_pair_bound (x 0) (x 1) (x 2) (x 3)
    (bx 0 1 4 h01) (bx 0 2 5 h02) (bx 0 3 6 h03) (bx 1 2 7 h12) (bx 1 3 8 h13) (bx 2 3 9 h23)
  have hY := four_pair_bound (y 0) (y 1) (y 2) (y 3)
    (by' 0 1 4 h01) (by' 0 2 5 h02) (by' 0 3 6 h03) (by' 1 2 7 h12) (by' 1 3 8 h13) (by' 2 3 9 h23)
  have hZ := four_pair_bound (z 0) (z 1) (z 2) (z 3)
    (bz 0 1 4 h01) (bz 0 2 5 h02) (bz 0 3 6 h03) (bz 1 2 7 h12) (bz 1 3 8 h13) (bz 2 3 9 h23)
  have h0 := hsum 0
  have h1 := hsum 1
  have h2 := hsum 2
  have h3 := hsum 3
  omega

-- Source-order s=2 jet cover, not merely a surrogate integer system.
theorem K4pad_jet_no_fixedTriple :
    minimalJet K4pad 2 (pref oneV) ∧ ¬ fixedTriple K4pad oneV :=
  ⟨(prefix_minimal_iff K4pad 2 oneV).mpr K4pad_minimal, K4pad_no_fixedTriple⟩

#print axioms K4pad_jet_no_fixedTriple

end JetCoverAgent55
