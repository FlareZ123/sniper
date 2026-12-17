import SingletonArms139

/-! Opposite-star bound, using A139's kernel-checked exterior-arm lemmas. -/
namespace SingletonTriangle115
open SingletonArms139
variable {V : Type} (G : V → V → Prop)

noncomputable def armList (univ : List V) (a b c x : V) : List V := by
  classical
  exact univ.filter (fun z => decide (Arm G a b c x z))

theorem mem_armList (univ : List V) (all : ∀ z, z ∈ univ) (a b c x z : V) :
    z ∈ armList G univ a b c x ↔ Arm G a b c x z := by
  classical
  simp [armList, all]

theorem armList_nodup (univ : List V) (nd : univ.Nodup) (a b c x : V) :
    (armList G univ a b c x).Nodup := by
  classical
  exact nd.filter _

-- The three exterior arm lists are disjoint, and the red list is their
-- complement after removing x. Every white vertex is served by S and x.
theorem opposite_star (univ : List V) (all : ∀ z, z ∈ univ) (nd : univ.Nodup)
    (a b c x : V) (hax : a ≠ x) (hbx : b ≠ x) (hcx : c ≠ x)
    (hab : Sole G a b x) (hac : Sole G a c x) (hbc : Sole G b c x) :
    ∃ R : List V, Serves G R [x] ∧
      R.length + 1 + (armList G univ a b c x).length +
        (armList G univ b c a x).length + (armList G univ c a b x).length = univ.length := by
  classical
  let L := armList G univ a b c x
  let K := armList G univ b c a x
  let M := armList G univ c a b x
  let U := L ++ K ++ M
  have ml : ∀ z, z ∈ L ↔ Arm G a b c x z := mem_armList G univ all a b c x
  have mk : ∀ z, z ∈ K ↔ Arm G b c a x z := mem_armList G univ all b c a x
  have mm : ∀ z, z ∈ M ↔ Arm G c a b x z := mem_armList G univ all c a b x
  have dlk : ∀ z, z ∈ L → z ∉ K := by
    intro z hz hk
    have hl := (ml z).mp hz
    have hk' := (mk z).mp hk
    exact hl.2.2.2.2.2 ((hab z).mp ⟨hl.1,hk'.1⟩)
  have dlm : ∀ z, z ∈ L → z ∉ M := by
    intro z hz hm
    have hl := (ml z).mp hz
    have hm' := (mm z).mp hm
    exact hl.2.2.2.2.2 ((hac z).mp ⟨hl.1,hm'.1⟩)
  have dkm : ∀ z, z ∈ K → z ∉ M := by
    intro z hz hm
    have hk := (mk z).mp hz
    have hm' := (mm z).mp hm
    exact hk.2.2.2.2.2 ((hbc z).mp ⟨hk.1,hm'.1⟩)
  have u_nd : U.Nodup := by
    have nl : L.Nodup := armList_nodup G univ nd a b c x
    have nk : K.Nodup := armList_nodup G univ nd b c a x
    have nm : M.Nodup := armList_nodup G univ nd c a b x
    simp only [U, List.nodup_append, List.mem_append] at *
    grind
  have not_mem_x : x ∉ U := by
    simp only [U, List.mem_append, ml, mk, mm, Arm]
    grind
  let R := univ.filter (fun z => decide (z ∉ U ∧ z ≠ x))
  have mr : ∀ z, z ∈ R ↔ z ∉ U ∧ z ≠ x := by
    intro z
    simp [R, all]
  have haR : a ∈ R := by
    apply (mr a).mpr
    simp only [U, List.mem_append, ml, mk, mm, Arm]
    grind
  have hbR : b ∈ R := by
    apply (mr b).mpr
    simp only [U, List.mem_append, ml, mk, mm, Arm]
    grind
  have hcR : c ∈ R := by
    apply (mr c).mpr
    simp only [U, List.mem_append, ml, mk, mm, Arm]
    grind
  refine ⟨R, ?_, ?_⟩
  · refine ⟨?_, by simp, ?_, ?_⟩
    · intro h
      simp [h] at haR
    · intro z hz
      simpa using (mr z).mp hz |>.2
    · intro z hzR hzx
      have hzx' : z ≠ x := by simpa using hzx
      have hzU : z ∈ U := by
        apply Classical.byContradiction
        intro hn
        exact hzR ((mr z).mpr ⟨hn,hzx'⟩)
      simp only [U, List.mem_append, ml, mk, mm] at hzU
      rcases hzU with (hl | hk) | hm
      · exact ⟨⟨a,haR,hl.1⟩,⟨x,by simp,hl.2.1⟩⟩
      · exact ⟨⟨b,hbR,hk.1⟩,⟨x,by simp,hk.2.1⟩⟩
      · exact ⟨⟨c,hcR,hm.1⟩,⟨x,by simp,hm.2.1⟩⟩
  · have nr : R.Nodup := nd.filter _
    have napp : (U ++ R ++ [x]).Nodup := by
      simp only [List.nodup_append, List.mem_append, List.nodup_cons,
        List.not_mem_nil, not_false_eq_true, List.nodup_nil, and_true, List.mem_singleton]
      grind
    have perm : (U ++ R ++ [x]).Perm univ := by
      apply (List.perm_ext_iff_of_nodup napp nd).mpr
      intro z
      simp only [List.mem_append, List.mem_singleton, all, iff_true, mr]
      grind
    have lens := perm.length_eq
    simp only [List.length_append, List.length_singleton, U] at lens
    change R.length + 1 + L.length + K.length + M.length = univ.length
    omega

-- The obstruction theorem includes the graph semantics, rather than only
-- checking the scalar inequalities. The input is a finite complete listing.
theorem triangle_obstruction (univ : List V) (all : ∀ z, z ∈ univ) (nd : univ.Nodup)
    (n6 : 6 ≤ univ.length) (A : Nat) (a b c x : V)
    (sym : ∀ {v w}, G v w → G w v) (loopless : ∀ v, ¬ G v v)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (sab : Sole G a b x) (sac : Sole G a c x) (sbc : Sole G b c x)
    (noFive : ∀ R B : List V, R.length + B.length ≤ 5 → ¬ Serves (Comp G) R B)
    (noBudget : ∀ R B : List V, R.length + B.length ≤ A → ¬ Serves G R B) :
    5*A ≤ 2*univ.length+4 := by
  classical
  have gxab := (sab x).mpr rfl
  have gxc := ((sac x).mpr rfl).2
  have hax : a ≠ x := by intro h; exact loopless x (h ▸ gxab.1)
  have hbx : b ≠ x := by intro h; exact loopless x (h ▸ gxab.2)
  have hcx : c ≠ x := by intro h; exact loopless x (h ▸ gxc)
  have sy : ∃ y : V, y ≠ a ∧ y ≠ b ∧ y ≠ c ∧ y ≠ x := by
    apply Classical.byContradiction
    intro houter
    have sub : ∀ y, y ∈ univ → y ∈ [a,b,c,x] := by
      intro y _
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      apply Classical.byContradiction
      intro hn
      apply houter
      exact ⟨y,fun h => hn (Or.inl h),fun h => hn (Or.inr (Or.inl h)),fun h => hn (Or.inr (Or.inr (Or.inl h))),fun h => hn (Or.inr (Or.inr (Or.inr h)))⟩
    have hlen := nd.length_le_of_subset sub
    simp at hlen
    omega
  obtain ⟨y,hya,hyb,hyc,hyx⟩ := sy
  let L := armList G univ a b c x
  let K := armList G univ b c a x
  let M := armList G univ c a b x
  have ml : ∀ z, z ∈ L ↔ Arm G a b c x z := mem_armList G univ all a b c x
  have mk : ∀ z, z ∈ K ↔ Arm G b c a x z := mem_armList G univ all b c a x
  have mm : ∀ z, z ∈ M ↔ Arm G c a b x z := mem_armList G univ all c a b x
  have ca : ∀ z, z ≠ a → z ≠ b → z ≠ c → z ≠ x → ∃ w, Arm G a b c x w ∧ G w z := by
    intro z za zb zc zx
    exact outside_arm G a b c x z hab hac hax (Ne.symm za) hbc hbx (Ne.symm zb) hcx (Ne.symm zc) (Ne.symm zx) sbc noFive
  have cb : ∀ z, z ≠ a → z ≠ b → z ≠ c → z ≠ x → ∃ w, Arm G b c a x w ∧ G w z := by
    intro z za zb zc zx
    have s : Sole G c a x := by intro w; rw [and_comm]; exact sac w
    exact outside_arm G b c a x z hbc hab.symm hbx zb.symm hac.symm hcx zc.symm hax za.symm zx.symm s noFive
  have cc : ∀ z, z ≠ a → z ≠ b → z ≠ c → z ≠ x → ∃ w, Arm G c a b x w ∧ G w z := by
    intro z za zb zc zx
    exact outside_arm G c a b x z hac.symm hbc.symm hcx zc.symm hab hax za.symm hbx zb.symm zx.symm sab noFive
  have nl : L ≠ [] := by
    obtain ⟨w,hw,_⟩ := ca y hya hyb hyc hyx
    have h := (ml w).mpr hw
    intro he
    simp [he] at h
  have nk : K ≠ [] := by
    obtain ⟨w,hw,_⟩ := cb y hya hyb hyc hyx
    have h := (mk w).mpr hw
    intro he
    simp [he] at h
  have nm : M ≠ [] := by
    obtain ⟨w,hw,_⟩ := cc y hya hyb hyc hyx
    have h := (mm w).mpr hw
    intro he
    simp [he] at h
  have pairLK : A < 3 + L.length + K.length := by
    have mk' : ∀ z, z ∈ K ↔ Arm G b a c x z := by
      intro z
      rw [mk]
      simp only [Arm]
      grind
    have cb' : ∀ z, z ≠ a → z ≠ b → z ≠ c → z ≠ x → ∃ w, Arm G b a c x w ∧ G w z := by
      intro z za zb zc zx
      obtain ⟨w,hw,hg⟩ := cb z za zb zc zx
      exact ⟨w,(mk' w).mp ((mk w).mpr hw),hg⟩
    have s := two_arm_colouring G a b c x L K sym sab ml mk' nl nk ca cb'
    apply Classical.byContradiction
    intro h
    exact noBudget _ _ (by simp only [List.length_cons]; omega) s
  have pairLM : A < 3 + L.length + M.length := by
    have ml' : ∀ z, z ∈ L ↔ Arm G a c b x z := by
      intro z; rw [ml]; simp only [Arm]; grind
    have ca' : ∀ z, z ≠ a → z ≠ c → z ≠ b → z ≠ x → ∃ w, Arm G a c b x w ∧ G w z := by
      intro z za zc zb zx
      obtain ⟨w,hw,hg⟩ := ca z za zb zc zx
      exact ⟨w,(ml' w).mp ((ml w).mpr hw),hg⟩
    have cc' : ∀ z, z ≠ a → z ≠ c → z ≠ b → z ≠ x → ∃ w, Arm G c a b x w ∧ G w z := by
      intro z za zc zb zx
      exact cc z za zb zc zx
    have s := two_arm_colouring G a c b x L M sym sac ml' mm nl nm ca' cc'
    apply Classical.byContradiction
    intro h
    exact noBudget _ _ (by simp only [List.length_cons]; omega) s
  have pairKM : A < 3 + K.length + M.length := by
    have mm' : ∀ z, z ∈ M ↔ Arm G c b a x z := by
      intro z; rw [mm]; simp only [Arm]; grind
    have cb' : ∀ z, z ≠ b → z ≠ c → z ≠ a → z ≠ x → ∃ w, Arm G b c a x w ∧ G w z := by
      intro z zb zc za zx
      exact cb z za zb zc zx
    have cc' : ∀ z, z ≠ b → z ≠ c → z ≠ a → z ≠ x → ∃ w, Arm G c b a x w ∧ G w z := by
      intro z zb zc za zx
      obtain ⟨w,hw,hg⟩ := cc z za zb zc zx
      exact ⟨w,(mm' w).mp ((mm w).mpr hw),hg⟩
    have s := two_arm_colouring G b c a x K M sym sbc mk mm' nk nm cb' cc'
    apply Classical.byContradiction
    intro h
    exact noBudget _ _ (by simp only [List.length_cons]; omega) s
  obtain ⟨R,serve,lens⟩ := opposite_star G univ all nd a b c x hax hbx hcx sab sac sbc
  have h : ¬ R.length + 1 ≤ A := by
    intro h
    exact noBudget R [x] (by simpa using h) serve
  change R.length + 1 + L.length + K.length + M.length = univ.length at lens
  omega

theorem triangle_coloring (univ : List V) (all : ∀ z, z ∈ univ) (nd : univ.Nodup)
    (n6 : 6 ≤ univ.length) (a b c x : V)
    (sym : ∀ {v w}, G v w → G w v) (loopless : ∀ v, ¬ G v v)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (sab : Sole G a b x) (sac : Sole G a c x) (sbc : Sole G b c x)
    (noFive : ∀ R B : List V, R.length + B.length ≤ 5 → ¬ Serves (Comp G) R B) :
    ∃ R B : List V, Serves G R B ∧ 5*(R.length+B.length) ≤ 2*univ.length+9 := by
  classical
  apply Classical.byContradiction
  intro hn
  let A := (2*univ.length+9)/5
  have noBudget : ∀ R B : List V, R.length + B.length ≤ A → ¬ Serves G R B := by
    intro R B hlen serve
    apply hn
    exact ⟨R,B,serve,by dsimp [A] at hlen; omega⟩
  have h := triangle_obstruction G univ all nd n6 A a b c x sym loopless hab hac hbc sab sac sbc noFive noBudget
  dsimp [A] at h
  omega

#print axioms opposite_star
#print axioms triangle_obstruction
#print axioms triangle_coloring
end SingletonTriangle115
