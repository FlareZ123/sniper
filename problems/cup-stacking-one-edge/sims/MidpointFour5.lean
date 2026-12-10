import ThreeEdges5
namespace MidpointFour5
open ThreeEdges5

-- Graph distance hypotheses and single-edge metric formula, following
-- Agent32's CupEdge32.lean (blob a8021df13047b21cd172c1a6d59eb855776ae9ff).
structure Metric {V : Type u} (D : V → V → Nat) : Prop where
  diag : ∀ x, D x x = 0
  pos : ∀ x y, x ≠ y → 0 < D x y
  sym : ∀ x y, D x y = D y x
  tri : ∀ x y z, D x z ≤ D x y + D y z

def newDist {V : Type u} (D : V → V → Nat) (a b x y : V) : Nat :=
  min (D x y) (min (D x a + 1 + D b y) (D x b + 1 + D a y))
variable {V : Type u} {D : V → V → Nat} {a b t : V}
theorem dist_zero (h : Metric D) {x y : V} (hz : D x y=0) : x=y := by
  by_cases he : x=y
  · exact he
  · have hp := h.pos x y he; omega

theorem new_pos (h : Metric D) {x y : V} (hne : x ≠ y) : 0 < newDist D a b x y := by
  have hp := h.pos x y hne
  unfold newDist; omega

theorem one_preserved {x y : V} (h : D x y=1) : newDist D a b x y=1 := by
  unfold newDist; omega

theorem balanced_target (h : Metric D) (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (x : V) :
    newDist D a b x t=D x t := by
  have h1 := h.tri x a t
  have h2 := h.tri x b t
  unfold newDist; omega

theorem changed_two (h : Metric D) {x y : V}
    (hd : D x y=2) (hc : newDist D a b x y≠2) : (x=a ∧ y=b) ∨ (x=b ∧ y=a) := by
  unfold newDist at hc
  by_cases h1 : D x a+1+D b y < 2
  · exact Or.inl ⟨dist_zero h (by omega),(dist_zero h (show D b y=0 by omega)).symm⟩
  · have h2 : D x b+1+D a y < 2 := by omega
    exact Or.inr ⟨dist_zero h (by omega),(dist_zero h (show D a y=0 by omega)).symm⟩

theorem changed_three_near (h : Metric D) {x y : V}
    (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    (hd : D x y=3) (hc : newDist D a b x y≠3) : D y t≤3 := by
  unfold newDist at hc
  by_cases h1 : D x a+1+D b y < 3
  · have ht1 := h.tri a x b
    have ht2 := h.tri x y b
    have ht3 := h.tri y b t
    have hs1 := h.sym a x
    have hs2 := h.sym y b
    omega
  · have h2 : D x b+1+D a y < 3 := by omega
    have ht1 := h.tri b x a
    have ht2 := h.tri x y a
    have ht3 := h.tri y a t
    have hs1 := h.sym b x
    have hs2 := h.sym y a
    have hs3 := h.sym b a
    omega

-- A gatherable triple can always be regathered at the same root after
-- one edge addition, if its two-cup jump shortens. The label order may change.
theorem transfer_small (hM : Metric D) {g : Group V} (hg : Good D g) (hs : size g ≤ 3) :
    ∃ g' : Group V, Good (newDist D a b) g' ∧ root g' = root g ∧ (labels g').Perm (labels g) := by
  rcases small_shapes g hs with ⟨x,rfl⟩ | ⟨x,y,rfl⟩ | ⟨x,y,z,rfl⟩ | ⟨x,y,z,rfl⟩
  · exact ⟨.leaf x,True.intro,rfl,.refl _⟩
  · obtain ⟨_,_,hne,hd⟩ := hg
    exact ⟨.join (.leaf x) (.leaf y),⟨True.intro,True.intro,hne,one_preserved hd⟩,rfl,.refl _⟩
  · obtain ⟨_,⟨_,_,hyn,hyd⟩,hxn,hxd⟩ := hg
    exact ⟨.join (.leaf x) (.join (.leaf y) (.leaf z)),⟨True.intro,⟨True.intro,True.intro,hyn,one_preserved hyd⟩,hxn,one_preserved hxd⟩,rfl,.refl _⟩
  · obtain ⟨⟨_,_,hxn,hxd⟩,_,hyn,hyd⟩ := hg
    change D x y = 1 at hxd
    change D y z = 2 at hyd
    change x ≠ y at hxn
    change y ≠ z at hyn
    by_cases hnew : newDist D a b y z = 2
    · exact ⟨.join (.join (.leaf x) (.leaf y)) (.leaf z),⟨⟨True.intro,True.intro,hxn,one_preserved hxd⟩,True.intro,hyn,hnew⟩,rfl,.refl _⟩
    · have hnew1 : newDist D a b y z = 1 := by
        unfold newDist at hnew ⊢; omega
      have hxz : x ≠ z := by
        intro e
        subst z
        have hs := hM.sym x y
        omega
      have hpos : 0 < newDist D a b x z := new_pos hM hxz
      have hclose : newDist D a b x z ≤ 2 := by
        rcases changed_two hM hyd hnew with ⟨hy,hz⟩ | ⟨hy,hz⟩
        · subst y; subst z
          have hdiag := hM.diag b
          unfold newDist; omega
        · subst y; subst z
          have hdiag := hM.diag a
          unfold newDist; omega
      by_cases h1 : newDist D a b x z = 1
      · exact ⟨.join (.leaf x) (.join (.leaf y) (.leaf z)),⟨True.intro,⟨True.intro,True.intro,hyn,hnew1⟩,hxz,h1⟩,rfl,.refl _⟩
      · have h2 : newDist D a b x z = 2 := by omega
        have hyx : D y x = 1 := (hM.sym y x).trans hxd
        refine ⟨.join (.join (.leaf y) (.leaf x)) (.leaf z),⟨⟨True.intro,True.intro,Ne.symm hxn,one_preserved hyx⟩,True.intro,hxz,h2⟩,rfl,?_⟩
        exact List.Perm.swap x y [z]

-- Root-preserving transfer of all legal final groups of size at most four.
-- Only their internal top merge can have size two or three; the balanced
-- midpoint bounds rule out any shortening of that top merge.
theorem transfer_final_four (hM : Metric D)
    (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    {g : Group V} (hg : Final D t g) (hs : size g ≤ 4) :
    ∃ g' : Group V, Final (newDist D a b) t g' ∧ (labels g').Perm (labels g) := by
  have ht := balanced_target hM ha hb
  cases g with
  | leaf x =>
    refine ⟨.leaf x,⟨True.intro,hg.2.1,?_⟩,.refl _⟩
    rw [ht]; exact hg.2.2
  | join p q =>
    obtain ⟨⟨hp,hq,hne,hjump⟩,hrt,hr⟩ := hg
    have hpp := size_pos p
    have hqq := size_pos q
    change size p + size q ≤ 4 at hs
    change D (root q) t = size p + size q at hr
    obtain ⟨p',hp',hrp,hpl⟩ := transfer_small (a:=a) (b:=b) hM hp (by omega)
    obtain ⟨q',hq',hrq,hql⟩ := transfer_small (a:=a) (b:=b) hM hq (by omega)
    have hps : size p' = size p := by simpa [labels_length] using hpl.length_eq
    have hqs : size q' = size q := by simpa [labels_length] using hql.length_eq
    have hstay : newDist D a b (root p) (root q) = size p := by
      by_cases h1 : size p = 1
      · rw [h1]; exact one_preserved (hjump.trans h1)
      · by_cases h2 : size p = 2
        · rw [h2]
          by_cases h : newDist D a b (root p) (root q) = 2
          · exact h
          · rcases changed_two hM (hjump.trans h2) h with ⟨he,hf⟩ | ⟨he,hf⟩
            · rw [he,hf] at hjump
              rw [hf] at hr
              omega
            · rw [he,hf] at hjump
              rw [hf] at hr
              have hsym := hM.sym a b
              omega
        · have h3 : size p = 3 := by omega
          rw [h3]
          by_cases h : newDist D a b (root p) (root q) = 3
          · exact h
          · have hh := changed_three_near hM ha hb hm (hjump.trans h3) h
            omega
    refine ⟨.join p' q',⟨⟨hp',hq',?_,?_⟩,?_,?_⟩,?_⟩
    · rwa [hrp,hrq]
    · rwa [hrp,hrq,hps]
    · change root q' ≠ t
      rwa [hrq]
    · change newDist D a b (root q') t = size p' + size q'
      rw [hrq,ht,hps,hqs]; exact hr
    · exact hpl.append hql

theorem transfer_list (hM : Metric D) (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    (he : ∀ x, newDist D a b x t ≤ 4) (gs : List (Group V)) (hg : ∀ g ∈ gs, Final D t g) :
    ∃ gs' : List (Group V), (starts gs').Perm (starts gs) ∧ ∀ g ∈ gs', Final (newDist D a b) t g := by
  induction gs with
  | nil => exact ⟨[],.refl _,by simp⟩
  | cons g gs ih =>
    have hg' := hg g (by simp)
    have hs := he (root g)
    rw [balanced_target hM ha hb,hg'.2.2] at hs
    obtain ⟨g',hf,hp⟩ := transfer_final_four hM ha hb hm hg' hs
    obtain ⟨gs',hps,hfs⟩ := ih (fun z hz => hg z (by simp [hz]))
    refine ⟨g'::gs',?_,?_⟩
    · change (start g' ++ starts gs').Perm (start g ++ starts gs)
      exact (hp.map (fun v => (v,1))).append hps
    · intro z hz
      simp only [List.mem_cons] at hz
      rcases hz with rfl | hz
      · exact hf
      · exact hfs z hz

-- Full literal-game statement, with no restriction on old shortcut length.
theorem midpoint_survives_four (hM : Metric D) (ha : D a t≤D b t+1) (hb : D b t≤D a t+1) (hm : D a t+D b t=D a b)
    (he : ∀ x, newDist D a b x t ≤ 4) (vs : List V) :
    Reach D (vs.map fun v => (v,1)) [(t,vs.length)] → Reach (newDist D a b) (vs.map fun v => (v,1)) [(t,vs.length)] := by
  intro h
  obtain ⟨gs,hp,hg⟩ := successful_groups vs t vs.length h
  obtain ⟨gs',hps,hg'⟩ := transfer_list hM ha hb hm he gs hg
  exact stack_from_groups vs t gs' (hp.trans (hps.symm.append_right [(t,1)])) hg'

#print axioms transfer_small
#print axioms transfer_final_four
#print axioms midpoint_survives_four
end MidpointFour5
