import Std

/-!
Independent check of the matching-augmentation core.  The graph universe is a
nodup finite list.  A perfect complement matching is represented literally by
a fixed-point-free involution on that universe with no original edges.
No external graph or set library is needed.
-/
namespace IndependentMm

universe u
variable {α : Type u}

structure Graph (α : Type u) where
  adj : α → α → Prop
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x

structure Sparse (G : Graph α) : Prop where
  noTriangle : ∀ {x y z}, G.adj x y → G.adj y z → G.adj z x → False
  oneCommon : ∀ {x y z w}, x ≠ y → z ≠ w →
    G.adj x z → G.adj y z → G.adj x w → G.adj y w → False

def Independent (G : Graph α) (D : List α) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, ¬ G.adj x y

def Dominates (G : Graph α) (D : List α) (x : α) : Prop :=
  x ∈ D ∨ ∃ d ∈ D, G.adj d x

def Universal (G : Graph α) (V : List α) (z : α) : Prop :=
  z ∈ V ∧ ∀ x ∈ V, x ≠ z → G.adj z x

def Perfect (G : Graph α) (V : List α) (m : α → α) : Prop :=
  ∀ x ∈ V, m x ∈ V ∧ m x ≠ x ∧ m (m x) = x ∧ ¬ G.adj x (m x)

def HasPerfect (G : Graph α) (V : List α) : Prop := ∃ m, Perfect G V m

def AugIndependentDominating (G : Graph α) (V D : List α) (m : α → α) : Prop :=
  D.Nodup ∧ D ⊆ V ∧ Independent G D ∧
  (∀ d ∈ D, m d ∉ D) ∧
  (∀ v ∈ V, Dominates G D v ∨ ∃ d ∈ D, m d = v)

theorem not_adj_symm (G : Graph α) {x y : α} (h : ¬ G.adj x y) : ¬ G.adj y x :=
  fun h' => h (G.symm h')

theorem perm_from_mem {A B : List α} (hA : A.Nodup) (hB : B.Nodup)
    (h : ∀ x, x ∈ A ↔ x ∈ B) : A.Perm B :=
  (List.perm_ext_iff_of_nodup hA hB).2 h

theorem perfect_perm {G : Graph α} {A B : List α} (h : A.Perm B) :
    HasPerfect G A → HasPerfect G B := by
  rintro ⟨m, hm⟩
  refine ⟨m, ?_⟩
  intro x hx
  obtain ⟨hy, hne, hi, he⟩ := hm x (h.mem_iff.mpr hx)
  exact ⟨h.mem_iff.mp hy, hne, hi, he⟩

theorem universal_perm {G : Graph α} {A B : List α} (h : A.Perm B) (z : α) :
    Universal G A z ↔ Universal G B z := by
  constructor <;> rintro ⟨hz, hu⟩
  · exact ⟨h.mem_iff.mp hz, fun x hx hne => hu x (h.mem_iff.mpr hx) hne⟩
  · exact ⟨h.mem_iff.mpr hz, fun x hx hne => hu x (h.mem_iff.mp hx) hne⟩

theorem pair_add {G : Graph α} {x y : α} {R : List α}
    (hxy : x ≠ y) (hx : x ∉ R) (hy : y ∉ R) (he : ¬ G.adj x y)
    (hr : HasPerfect G R) : HasPerfect G (x :: y :: R) := by
  classical
  obtain ⟨m, hm⟩ := hr
  let f (z : α) := if z = x then y else if z = y then x else m z
  have fx : f x = y := by simp [f]
  have fy : f y = x := by simp [f, Ne.symm hxy]
  refine ⟨f, ?_⟩
  intro z hz
  simp only [List.mem_cons] at hz
  rcases hz with rfl | rfl | hz
  · rw [fx, fy]
    exact ⟨by simp, Ne.symm hxy, rfl, he⟩
  · rw [fy, fx]
    exact ⟨by simp, hxy, rfl, not_adj_symm G he⟩
  · obtain ⟨hmem, hne, hinv, hed⟩ := hm z hz
    have zx : z ≠ x := fun h => hx (h ▸ hz)
    have zy : z ≠ y := fun h => hy (h ▸ hz)
    have mx : m z ≠ x := fun h => hx (h ▸ hmem)
    have my : m z ≠ y := fun h => hy (h ▸ hmem)
    simp [f, zx, zy, mx, my, hinv, hne, hed, hmem]

theorem empty_perfect (G : Graph α) : HasPerfect G [] :=
  ⟨id, by simp [Perfect]⟩

theorem independent_even_pairing {G : Graph α} (V : List α)
    (hn : V.Nodup) (hi : Independent G V) (he : V.length % 2 = 0) :
    HasPerfect G V := by
  match V with
  | [] => exact empty_perfect G
  | [x] => simp at he
  | x :: y :: ys =>
    have hn' := List.nodup_cons.mp hn
    have hn'' := List.nodup_cons.mp hn'.2
    have hxy : x ≠ y := by intro h; exact hn'.1 (by simp [h])
    have hx : x ∉ ys := fun h => hn'.1 (by simp [h])
    have hs : Independent G ys := by
      intro a ha b hb
      exact hi a (by simp [ha]) b (by simp [hb])
    have htail := independent_even_pairing ys hn''.2 hs (by simp at he; omega)
    exact pair_add hxy hx hn''.1 (hi x (by simp) y (by simp)) htail
termination_by V.length

theorem neighbors_independent {G : Graph α} (sp : Sparse G) {z : α} {L : List α}
    (h : ∀ x ∈ L, G.adj z x) : Independent G L := by
  intro x hx y hy hxy
  exact sp.noTriangle (h x hx) hxy (G.symm (h y hy))

theorem nodup_two_or_short {L : List α} (h : L.Nodup) (hl : 2 ≤ L.length) :
    ∃ x ∈ L, ∃ y ∈ L, x ≠ y := by
  cases L with
  | nil => simp at hl
  | cons x t =>
    cases t with
    | nil => simp at hl
    | cons y r =>
      refine ⟨x, by simp, y, by simp, ?_⟩
      exact fun he => (List.nodup_cons.mp h).1 (by simp [he])

-- If z is adjacent to every vertex in L, no other vertex can be adjacent
-- to all of two distinct members of L.
theorem common_forces_short {G : Graph α} (sp : Sparse G) {z b : α} {L : List α}
    (hne : z ≠ b) (hn : L.Nodup)
    (hz : ∀ x ∈ L, G.adj z x) (hb : ∀ x ∈ L, G.adj b x) : L.length ≤ 1 := by
  by_cases h : L.length ≤ 1
  · exact h
  · exfalso
    obtain ⟨x,hx,y,hy,hxy⟩ := nodup_two_or_short hn (by omega)
    exact sp.oneCommon hne hxy (hz x hx) (hb x hx) (hz y hy) (hb y hy)

theorem pair_add_nd {G : Graph α} {x y : α} {R : List α}
    (hn : (x :: y :: R).Nodup) (he : ¬ G.adj x y)
    (hr : HasPerfect G R) : HasPerfect G (x :: y :: R) := by
  have h := List.nodup_cons.mp hn
  have h' := List.nodup_cons.mp h.2
  exact pair_add (fun e => h.1 (by simp [e])) (fun e => h.1 (by simp [e])) h'.1 he hr

theorem no_universal_nonedge {G : Graph α} {V : List α}
    (hu : ¬ ∃ z, Universal G V z) {a : α} (ha : a ∈ V) :
    ∃ b ∈ V, b ≠ a ∧ ¬ G.adj a b := by
  classical
  by_cases h : ∃ b ∈ V, b ≠ a ∧ ¬ G.adj a b
  · exact h
  · exfalso
    apply hu
    refine ⟨a, ha, ?_⟩
    intro b hb hne
    by_cases he : G.adj a b
    · exact he
    · exact False.elim (h ⟨b,hb,hne,he⟩)

-- A short inductive complement-pairing proof, independent of Tutte.
-- The only obstruction is a universal vertex, for any triangle/C4-free graph.
theorem repair_star_one {G : Graph α} (sp : Sparse G) {a b z : α} {L : List α}
    (hn : (a :: b :: z :: L).Nodup)
    (hu : ¬ ∃ v, Universal G (a :: b :: z :: L) v)
    (hz : ∀ l ∈ L, G.adj z l) (hod : L.length % 2 = 1)
    (hza : ¬ G.adj z a) : HasPerfect G (a :: b :: z :: L) := by
  classical
  have na := List.nodup_cons.mp hn
  have nb := List.nodup_cons.mp na.2
  have nz := List.nodup_cons.mp nb.2
  have hL : L.Nodup := nz.2
  have hi := neighbors_independent sp hz
  have hzb : z ≠ b := fun e => nb.1 (by simp [e])
  by_cases h : ∃ l ∈ L, ¬ G.adj b l
  · obtain ⟨l,hl,hbl⟩ := h
    let L' := L.erase l
    have hlp : L.Perm (l :: L') := List.perm_cons_erase hl
    have p : (a :: b :: z :: L).Perm (z :: a :: b :: l :: L') := by
      exact ((hlp.cons z |>.cons b |>.cons a).trans ((List.Perm.swap z b _).cons a)).trans (List.Perm.swap z a _)
    have hpnd := p.nodup hn
    have hL' := hL.erase l
    have hind : Independent G L' := fun x hx y hy => hi x (List.mem_of_mem_erase hx) y (List.mem_of_mem_erase hy)
    have hel : L'.length % 2 = 0 := by
      have hp := hlp.length_eq
      simp only [List.length_cons] at hp
      omega
    have htail := independent_even_pairing L' hL' hind hel
    have hblp := pair_add_nd (List.nodup_cons.mp (List.nodup_cons.mp hpnd).2).2 hbl htail
    exact perfect_perm p.symm (pair_add_nd hpnd hza hblp)
  · have hb : ∀ l ∈ L, G.adj b l := by
      intro l hl
      by_cases he : G.adj b l
      · exact he
      · exact False.elim (h ⟨l,hl,he⟩)
    have hshort := common_forces_short sp hzb hL hz hb
    have hlen : L.length = 1 := by omega
    match L with
    | [] => simp at hlen
    | l :: ls =>
      have hls : ls = [] := by simpa using hlen
      subst ls
      have hzl := hz l (by simp)
      have hbl := hb l (by simp)
      have hznb : ¬ G.adj z b := fun he => sp.noTriangle he hbl (G.symm hzl)
      have hal : ¬ G.adj a l := by
        intro he
        apply hu
        refine ⟨l, by simp, ?_⟩
        intro x hx hne
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl
        · exact G.symm he
        · exact G.symm hbl
        · exact G.symm hzl
        · exact False.elim (hne rfl)
      have p : (a :: b :: z :: [l]).Perm (z :: b :: a :: [l]) := by
        exact ((List.Perm.swap b a _).trans ((List.Perm.swap z a _).cons b)).trans (List.Perm.swap z b _)
      have hpnd := p.nodup hn
      have ht := pair_add_nd (List.nodup_cons.mp (List.nodup_cons.mp hpnd).2).2 hal (empty_perfect G)
      exact perfect_perm p.symm (pair_add_nd hpnd hznb ht)

theorem repair_star {G : Graph α} (sp : Sparse G) {a b z : α} {L : List α}
    (hn : (a :: b :: z :: L).Nodup)
    (hu : ¬ ∃ v, Universal G (a :: b :: z :: L) v)
    (hz : ∀ l ∈ L, G.adj z l) (hod : L.length % 2 = 1) :
    HasPerfect G (a :: b :: z :: L) := by
  classical
  by_cases ha : G.adj z a
  · have hb : ¬ G.adj z b := by
      intro hb
      apply hu
      refine ⟨z, by simp, ?_⟩
      intro x hx hne
      simp only [List.mem_cons] at hx
      rcases hx with rfl | rfl | rfl | hx
      · exact ha
      · exact hb
      · exact False.elim (hne rfl)
      · exact hz x hx
    have p : (a :: b :: z :: L).Perm (b :: a :: z :: L) := List.Perm.swap b a _
    have hnew : ¬ ∃ v, Universal G (b :: a :: z :: L) v := by
      rintro ⟨v,hv⟩
      exact hu ⟨v,(universal_perm p v).mpr hv⟩
    exact perfect_perm p.symm (repair_star_one sp (p.nodup hn) hnew hz hod hb)
  · exact repair_star_one sp hn hu hz hod ha

theorem complement_pairing_aux {G : Graph α} (sp : Sparse G) (n : Nat) :
    ∀ (V : List α), V.length = n → V.Nodup → V.length % 2 = 0 →
      (¬ ∃ z, Universal G V z) → HasPerfect G V := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
   intro V hv hn he hu
   match V with
    | [] => exact empty_perfect G
    | a :: T =>
      obtain ⟨b,hb,hba,hab⟩ := no_universal_nonedge hu (a := a) (by simp)
      have hbT : b ∈ T := by simpa [hba] using hb
      let R := T.erase b
      have p : (a :: T).Perm (a :: b :: R) := (List.perm_cons_erase hbT).cons a
      have hpnd := p.nodup hn
      have hrnd := (List.nodup_cons.mp (List.nodup_cons.mp hpnd).2).2
      have hpLen := p.length_eq
      have hrlen : R.length + 2 = (a :: T).length := by simp only [List.length_cons] at hpLen ⊢; omega
      have hre : R.length % 2 = 0 := by omega
      by_cases hstar : ∃ z, Universal G R z
      · obtain ⟨z,hzm,hzu⟩ := hstar
        let L := R.erase z
        have p2 : (a :: b :: R).Perm (a :: b :: z :: L) := (List.perm_cons_erase hzm).cons b |>.cons a
        have p3 := p.trans p2
        have hnd := p3.nodup hn
        have hnu : ¬ ∃ w, Universal G (a :: b :: z :: L) w := by
          rintro ⟨w,hw⟩
          exact hu ⟨w,(universal_perm p3 w).mpr hw⟩
        have hLz : ∀ l ∈ L, G.adj z l := by
          intro l hl
          have hl' := (List.Nodup.mem_erase_iff hrnd).mp hl
          exact hzu l hl'.2 hl'.1
        have hll : L.length % 2 = 1 := by
          have hp2l := p2.length_eq
          simp only [List.length_cons] at hp2l
          omega
        exact perfect_perm p3.symm (repair_star sp hnd hnu hLz hll)
      · have htail := ih R.length (by omega) R rfl hrnd hre hstar
        exact perfect_perm p.symm (pair_add_nd hpnd hab htail)

theorem complement_pairing {G : Graph α} (sp : Sparse G) (V : List α)
    (hn : V.Nodup) (he : V.length % 2 = 0)
    (hu : ¬ ∃ z, Universal G V z) : HasPerfect G V :=
  complement_pairing_aux sp V.length V rfl hn he hu


noncomputable def cut (V : List α) (p : α → Prop) : List α := by
  classical exact V.filter (fun x => decide (p x))

@[simp] theorem mem_cut {V : List α} {p : α → Prop} {x : α} :
    x ∈ cut V p ↔ x ∈ V ∧ p x := by
  classical simp [cut]

theorem cut_nodup {V : List α} (hn : V.Nodup) (p : α → Prop) : (cut V p).Nodup := by
  classical exact List.Nodup.sublist List.filter_sublist hn

theorem partition_cut (V : List α) (p : α → Prop) :
    (cut V p ++ cut V (fun x => ¬ p x)).Perm V := by
  classical
  unfold cut
  have h := List.filter_append_perm (fun x => decide (p x)) V
  simpa only [decide_not] using h

theorem difference_partition {A B : List α} (ha : A.Nodup) (hb : B.Nodup) (hab : A ⊆ B) :
    (A ++ cut B (fun x => x ∉ A)).Perm B := by
  classical
  have hnd : (A ++ cut B (fun x => x ∉ A)).Nodup := List.nodup_append.mpr ⟨ha, cut_nodup hb _, by
    intro a ha b hb he
    exact (mem_cut.mp hb).2 (he ▸ ha)⟩
  apply perm_from_mem hnd hb
  intro x
  simp only [List.mem_append, mem_cut]
  constructor
  · rintro (h | ⟨h,_⟩)
    · exact hab h
    · exact h
  · intro h
    by_cases h' : x ∈ A
    · exact Or.inl h'
    · exact Or.inr ⟨h,h'⟩

-- Cross matchings have explicit partner functions with injectivity on their domain.
def Cross (G : Graph α) (D Q : List α) (f : α → α) : Prop :=
  (∀ d ∈ D, f d ∈ Q ∧ ¬ G.adj d (f d)) ∧
  (∀ d ∈ D, ∀ e ∈ D, f d = f e → d = e)

theorem map_nodup_of_inj {D : List α} {f : α → α} (hn : D.Nodup)
    (hi : ∀ d ∈ D, ∀ e ∈ D, f d = f e → d = e) : (D.map f).Nodup := by
  change List.Pairwise (· ≠ ·) (D.map f)
  apply List.pairwise_map.mpr
  exact List.Pairwise.imp_of_mem (fun hd he hne h => hne (hi _ hd _ he h)) hn

theorem cross_extend_free {G : Graph α} {D Q : List α} {d y : α} {f : α → α}
    (hd : d ∉ D) (hf : Cross G D Q f) (hy : y ∈ Q) (hdy : ¬ G.adj d y)
    (hyfree : y ∉ D.map f) : ∃ g, Cross G (d::D) Q g := by
  classical
  let g (x : α) := if x = d then y else f x
  have gd : g d = y := by simp [g]
  have gD : ∀ x ∈ D, g x = f x := by
    intro x hx
    have hne : x ≠ d := fun e => hd (e ▸ hx)
    simp [g,hne]
  refine ⟨g, ?_, ?_⟩
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · rw [gd]; exact ⟨hy,hdy⟩
    · rw [gD _ hx]; exact hf.1 _ hx
  · intro x hx z hz he
    simp only [List.mem_cons] at hx hz
    rcases hx with hx | hx <;> rcases hz with hz | hz
    · exact hx.trans hz.symm
    · subst x
      rw [gd, gD _ hz] at he
      exact False.elim (hyfree (List.mem_map.mpr ⟨z,hz,he.symm⟩))
    · subst z
      rw [gD _ hx, gd] at he
      exact False.elim (hyfree (List.mem_map.mpr ⟨x,hx,he⟩))
    · rw [gD _ hx, gD _ hz] at he
      exact hf.2 _ hx _ hz he

theorem cross_extend_swap {G : Graph α} {D Q : List α} {d e y : α} {f : α → α}
    (hd : d ∉ D) (he : e ∈ D) (hf : Cross G D Q f)
    (hy : y ∈ Q) (hey : ¬ G.adj e y) (hyfree : y ∉ D.map f)
    (hdx : ¬ G.adj d (f e)) : ∃ g, Cross G (d::D) Q g := by
  classical
  let g (v : α) := if v = e then y else f v
  have ge : g e = y := by simp [g]
  have gne : ∀ x, x ≠ e → g x = f x := by intro x h; simp [g,h]
  have hg : Cross G D Q g := by
    constructor
    · intro v hv
      by_cases h : v = e
      · subst v; rw [ge]; exact ⟨hy,hey⟩
      · rw [gne v h]; exact hf.1 v hv
    · intro v hv w hw heq
      by_cases hve : v=e
      · subst v
        by_cases hwe : w=e
        · exact hwe.symm
        · rw [ge,gne w hwe] at heq
          exact False.elim (hyfree (List.mem_map.mpr ⟨w,hw,heq.symm⟩))
      · by_cases hwe : w=e
        · subst w; rw [gne v hve,ge] at heq
          exact False.elim (hyfree (List.mem_map.mpr ⟨v,hv,heq⟩))
        · rw [gne v hve,gne w hwe] at heq
          exact hf.2 _ hv _ hw heq
  have hx : f e ∉ D.map g := by
    intro hm
    obtain ⟨v,hv,hv'⟩ := List.mem_map.mp hm
    by_cases h : v=e
    · subst v; rw [ge] at hv'
      exact hyfree (List.mem_map.mpr ⟨e,he,hv'.symm⟩)
    · rw [gne v h] at hv'
      exact h (hf.2 _ hv _ he hv')
  exact cross_extend_free hd hg (hf.1 e he).1 hdx hx

-- A constructive Hall substitute: one unit of surplus suffices, because
-- two distinct centres cannot share two original neighbours.
theorem cross_exists {G : Graph α} (sp : Sparse G) (D Q : List α)
    (hd : D.Nodup) (hq : Q.Nodup) (hlen : D.length+1 ≤ Q.length)
    (hN : ∀ d ∈ D, ∃ q ∈ Q, ¬ G.adj d q) : ∃ f, Cross G D Q f := by
  classical
  induction D with
  | nil => exact ⟨id,by simp [Cross]⟩
  | cons d D ih =>
    obtain ⟨hd0,hd1⟩ := List.nodup_cons.mp hd
    obtain ⟨f,hf⟩ := ih hd1 (by simp at hlen; omega) (fun d hd => hN d (by simp [hd]))
    let R := cut Q (fun x => x ∉ D.map f)
    have hp := difference_partition (map_nodup_of_inj hd1 hf.2) hq (by
      intro x hx
      obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx
      exact (hf.1 e he).1)
    have hrl : R.length ≥ 2 := by
      have hl := hp.length_eq
      simp only [List.length_append,List.length_map] at hl
      simp only [List.length_cons] at hlen
      change 2 ≤ (cut Q (fun x => x ∉ D.map f)).length
      omega
    by_cases hfree : ∃ y ∈ R, ¬ G.adj d y
    · obtain ⟨y,hy,hdy⟩ := hfree
      obtain ⟨hy,hyr⟩ := mem_cut.mp hy
      exact cross_extend_free hd0 hf hy hdy hyr
    · obtain ⟨x,hx,hdx⟩ := hN d (by simp)
      have hxused : x ∈ D.map f := by
        by_cases h : x ∈ D.map f
        · exact h
        · exact False.elim (hfree ⟨x,mem_cut.mpr ⟨hx,h⟩,hdx⟩)
      obtain ⟨e,he,heq⟩ := List.mem_map.mp hxused
      have hR : ∀ y ∈ R, G.adj d y := by
        intro y hy
        by_cases h : G.adj d y
        · exact h
        · exact False.elim (hfree ⟨y,hy,h⟩)
      have hOther : ∃ y ∈ R, ¬ G.adj e y := by
        by_cases h : ∃ y ∈ R, ¬ G.adj e y
        · exact h
        · exfalso
          have hall : ∀ y ∈ R, G.adj e y := by
            intro y hy
            by_cases h' : G.adj e y
            · exact h'
            · exact False.elim (h ⟨y,hy,h'⟩)
          have hde : d ≠ e := fun h => hd0 (h ▸ he)
          have hsmall : R.length ≤ 1 := common_forces_short sp hde (cut_nodup hq _) hR hall
          omega
      obtain ⟨y,hy,hey⟩ := hOther
      obtain ⟨hy,hyfree⟩ := mem_cut.mp hy
      rw [← heq] at hdx
      exact cross_extend_swap hd0 he hf hy hey hyfree hdx


-- A cross assignment may also be required to use every vertex of U.
def CoversCross (G : Graph α) (D U Q : List α) (f : α → α) : Prop :=
  Cross G D (U ++ Q) f ∧ U ⊆ D.map f

theorem cross_mono {G : Graph α} {D A B : List α} {f : α → α}
    (h : Cross G D A f) (hsub : A ⊆ B) : Cross G D B f :=
  ⟨fun d hd => ⟨hsub (h.1 d hd).1, (h.1 d hd).2⟩, h.2⟩

theorem cross_prepend_cover {G : Graph α} {D U Q : List α} {d u : α} {f : α → α}
    (hd : d ∉ D) (hu : u ∉ U ++ Q) (hdu : ¬ G.adj d u)
    (hf : CoversCross G D U Q f) : ∃ g, CoversCross G (d::D) (u::U) Q g := by
  classical
  let g (x : α) := if x = d then u else f x
  have gd : g d = u := by simp [g]
  have gD : ∀ x ∈ D, g x = f x := by
    intro x hx
    have hne : x ≠ d := fun e => hd (e ▸ hx)
    simp [g,hne]
  refine ⟨g, ⟨?_, ?_⟩, ?_⟩
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · rw [gd]; exact ⟨by simp,hdu⟩
    · rw [gD _ hx]; exact ⟨by simpa using Or.inr (hf.1.1 _ hx).1, (hf.1.1 _ hx).2⟩
  · intro x hx y hy he
    simp only [List.mem_cons] at hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact hx.trans hy.symm
    · subst x
      rw [gd,gD _ hy] at he
      exact False.elim (hu (he ▸ (hf.1.1 _ hy).1))
    · subst y
      rw [gD _ hx,gd] at he
      exact False.elim (hu (he ▸ (hf.1.1 _ hx).1))
    · rw [gD _ hx,gD _ hy] at he
      exact hf.1.2 _ hx _ hy he
  · intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact List.mem_map.mpr ⟨d,by simp,gd⟩
    · obtain ⟨x,hx,hxy⟩ := List.mem_map.mp (hf.2 hy)
      exact List.mem_map.mpr ⟨x,by simp [hx],(gD x hx).trans hxy⟩

theorem cross_cover {G : Graph α} (sp : Sparse G) (U D Q : List α)
    (hd : D.Nodup) (huq : (U++Q).Nodup)
    (hlen : U.length ≤ D.length) (hql : D.length+1 ≤ U.length+Q.length)
    (hq2 : 2 ≤ Q.length)
    (hNU : ∀ d ∈ D, ∀ u ∈ U, ¬ G.adj d u)
    (hNQ : U = [] → ∀ d ∈ D, ∃ q ∈ Q, ¬ G.adj d q) :
    ∃ f, CoversCross G D U Q f := by
  classical
  induction U generalizing D with
  | nil =>
    simp only [List.length_nil,Nat.zero_add,List.nil_append] at hql huq
    obtain ⟨f,hf⟩ := cross_exists sp D Q hd huq hql (hNQ rfl)
    exact ⟨f,by simpa [CoversCross] using hf⟩
  | cons u U ih =>
    have hUlen : 0 < D.length := by simp only [List.length_cons] at hlen; omega
    obtain ⟨d,hdD,hgood⟩ : ∃ d ∈ D, ∀ e ∈ D, e ≠ d → ∃ q ∈ Q, ¬ G.adj e q := by
      by_cases hbad : ∃ d ∈ D, ∀ q ∈ Q, G.adj d q
      · obtain ⟨d,hdD,hdall⟩ := hbad
        refine ⟨d,hdD,?_⟩
        intro e he hne
        by_cases h : ∃ q ∈ Q, ¬ G.adj e q
        · exact h
        · exfalso
          have heall : ∀ q ∈ Q, G.adj e q := by
            intro q hq
            by_cases h' : G.adj e q
            · exact h'
            · exact False.elim (h ⟨q,hq,h'⟩)
          have hsmall := common_forces_short sp hne (List.nodup_append.mp huq).2.1 heall hdall
          omega
      · cases D with
        | nil => simp at hUlen
        | cons d ds =>
          refine ⟨d,by simp,?_⟩
          intro e he _
          by_cases h : ∃ q ∈ Q, ¬ G.adj e q
          · exact h
          · exfalso
            apply hbad
            refine ⟨e,he,?_⟩
            intro q hq
            by_cases h' : G.adj e q
            · exact h'
            · exact False.elim (h ⟨q,hq,h'⟩)
    let D' := D.erase d
    have hp : D.Perm (d :: D') := List.perm_cons_erase hdD
    have hd' := List.nodup_cons.mp (hp.nodup hd)
    have hu' := List.nodup_cons.mp huq
    have hlen' : D'.length+1 = D.length := by
      have hl := hp.length_eq
      simpa only [List.length_cons] using hl.symm
    have hnew : ∀ e ∈ D', ∃ q ∈ Q, ¬ G.adj e q := by
      intro e he
      obtain ⟨hne,heD⟩ := (List.Nodup.mem_erase_iff hd).mp he
      exact hgood e heD hne
    obtain ⟨f,hf⟩ := ih D' hd'.2 hu'.2 (by simp only [List.length_cons] at hlen; omega)
      (by simp only [List.length_cons] at hql; omega)
      (fun e he v hv => hNU e (List.mem_of_mem_erase he) v (by simp [hv]))
      (fun _ => hnew)
    obtain ⟨g,hg⟩ := cross_prepend_cover hd'.1 hu'.1 (hNU d hdD u (by simp)) hf
    refine ⟨g, ⟨?_,?_⟩,?_⟩
    · intro e he
      exact hg.1.1 e (hp.mem_iff.mp he)
    · intro e he v hv eq
      exact hg.1.2 e (hp.mem_iff.mp he) v (hp.mem_iff.mp hv) eq
    · intro v hv
      obtain ⟨e,he,eq⟩ := List.mem_map.mp (hg.2 hv)
      exact List.mem_map.mpr ⟨e,hp.mem_iff.mpr he,eq⟩

-- Gluing an injective cross assignment to the involution on the residue.
theorem glue_cross {G : Graph α} {V D R : List α} {f : α → α}
    (hv : V.Nodup) (hp : V.Perm (D ++ D.map f ++ R))
    (hcross : ∀ d ∈ D, ¬ G.adj d (f d))
    (hinj : ∀ d ∈ D, ∀ e ∈ D, f d = f e → d = e)
    (hr : HasPerfect G R) : ∃ m, Perfect G V m ∧ ∀ d ∈ D, m d = f d := by
  classical
  obtain ⟨r,hr⟩ := hr
  let P := D.map f
  have hnd : (D++P++R).Nodup := hp.nodup hv
  obtain ⟨hDP,hRn,hDPR⟩ := List.nodup_append.mp hnd
  obtain ⟨hD,hP,hsep⟩ := List.nodup_append.mp hDP
  have hfP : ∀ d ∈ D, f d ∈ P := fun d hd => List.mem_map.mpr ⟨d,hd,rfl⟩
  have hdR : ∀ d ∈ D, d ∉ R := fun d hd hdr => hDPR d (by simp [hd]) d hdr rfl
  have hpR : ∀ p ∈ P, p ∉ R := fun p hp hpr => hDPR p (by simp [hp]) p hpr rfl
  have hpD : ∀ p ∈ P, p ∉ D := fun p hp hpd => hsep p hpd p hp rfl
  have hdP : ∀ d ∈ D, d ∉ P := fun d hd hdp => hsep d hd d hdp rfl
  let inv (x : α) := if h : x ∈ P then Classical.choose (List.mem_map.mp h) else x
  have hinv : ∀ p ∈ P, inv p ∈ D ∧ f (inv p) = p := by
    intro p h
    simpa [inv,h] using Classical.choose_spec (List.mem_map.mp h)
  have hinvf : ∀ d ∈ D, inv (f d) = d := by
    intro d hd
    obtain ⟨hm,he⟩ := hinv (f d) (hfP d hd)
    exact hinj _ hm _ hd he
  let m (x : α) := if x ∈ D then f x else if x ∈ P then inv x else r x
  have hmD : ∀ d ∈ D, m d = f d := by intro d hd; simp [m,hd]
  have hmP : ∀ p ∈ P, m p = inv p := by intro p h; simp [m,h,hpD p h]
  have hmR : ∀ x ∈ R, m x = r x := by
    intro x hx
    have hxd : x ∉ D := fun h => hdR x h hx
    have hxp : x ∉ P := fun h => hpR x h hx
    simp [m,hxd,hxp]
  refine ⟨m,?_,hmD⟩
  intro x hx
  have hmem : ∀ y, y ∈ V ↔ y ∈ D ∨ y ∈ P ∨ y ∈ R := by
    intro y
    rw [hp.mem_iff]
    simp only [List.mem_append,P,or_assoc]
  rw [hmem] at hx
  rcases hx with hx | hx | hx
  · rw [hmD x hx,hmP _ (hfP x hx),hinvf x hx]
    refine ⟨(hmem _).mpr (Or.inr (Or.inl (hfP x hx))),?_,rfl,hcross x hx⟩
    intro he
    exact hdP x hx (he ▸ hfP x hx)
  · obtain ⟨hi,hfi⟩ := hinv x hx
    rw [hmP x hx,hmD _ hi,hfi]
    refine ⟨(hmem _).mpr (Or.inl hi),?_,rfl,?_⟩
    · intro he; exact hpD x hx (he ▸ hi)
    · have h := hcross (inv x) hi
      rw [hfi] at h
      exact not_adj_symm G h
  · obtain ⟨hrr,hne,hri,hre⟩ := hr x hx
    rw [hmR x hx,hmR _ hrr]
    exact ⟨(hmem _).mpr (Or.inr (Or.inr hrr)),hne,hri,hre⟩


theorem cross_reroute {G : Graph α} {D U Q : List α} {f : α → α} {d e z : α}
    (hf : CoversCross G D U Q f) (hd : d ∈ D) (he : e ∈ D)
    (hz : z ∈ Q) (hzfree : z ∉ D.map f) (hdz : ¬ G.adj d z)
    (hed : ¬ G.adj e (f d)) (hfe : f e ∉ U) :
    ∃ g, CoversCross G D U Q g ∧
      ∀ v, v ∈ D.map g ↔ v = z ∨ (v ∈ D.map f ∧ v ≠ f e) := by
  classical
  let source (v : α) := if v=e then d else v
  let g (v : α) := if v=d then z else f (source v)
  have gd : g d = z := by simp [g]
  have gs : ∀ v, v ≠ d → g v = f (source v) := by intro v h; simp [g,h]
  have hs : ∀ v ∈ D, v ≠ d → source v ∈ D ∧ source v ≠ e := by
    intro v hv hne
    by_cases h : v=e
    · subst v; simp [source,hd,Ne.symm hne]
    · simp [source,h,hv]
  have hsi : ∀ v w, v ≠ d → w ≠ d → source v = source w → v=w := by
    intro v w hv hw h
    by_cases hve : v=e <;> by_cases hwe : w=e
    · exact hve.trans hwe.symm
    · simp [source,hve,hwe] at h
      exact False.elim (hw h.symm)
    · simp [source,hve,hwe] at h
      exact False.elim (hv h)
    · simpa [source,hve,hwe] using h
  have himg : ∀ v, v ∈ D.map g ↔ v = z ∨ (v ∈ D.map f ∧ v ≠ f e) := by
    intro v
    constructor
    · intro hv
      obtain ⟨x,hx,hxg⟩ := List.mem_map.mp hv
      by_cases h : x=d
      · subst x; rw [gd] at hxg; exact Or.inl hxg.symm
      · rw [gs x h] at hxg
        obtain ⟨hmem,hne⟩ := hs x hx h
        refine Or.inr ⟨List.mem_map.mpr ⟨source x,hmem,hxg⟩,?_⟩
        intro eq
        exact hne (hf.1.2 _ hmem _ he (hxg.trans eq))
    · rintro (rfl | ⟨hv,hne⟩)
      · exact List.mem_map.mpr ⟨d,hd,gd⟩
      · obtain ⟨x,hx,hfx⟩ := List.mem_map.mp hv
        have hxne : x ≠ e := fun h => hne (h ▸ hfx.symm)
        by_cases hxd : x=d
        · subst x
          have hed' : e ≠ d := Ne.symm hxne
          exact List.mem_map.mpr ⟨e,he,by simp [g,source,hed',hfx]⟩
        · exact List.mem_map.mpr ⟨x,hx,by simp [g,source,hxd,hxne,hfx]⟩
  refine ⟨g,⟨⟨?_,?_⟩,?_⟩,himg⟩
  · intro v hv
    by_cases h : v=d
    · subst v; rw [gd]; exact ⟨List.mem_append.mpr (Or.inr hz),hdz⟩
    · rw [gs v h]
      by_cases hv' : v=e
      · subst v; simpa [source] using And.intro (hf.1.1 d hd).1 hed
      · simpa [source,hv'] using hf.1.1 v hv
  · intro v hv w hw heq
    by_cases hv' : v=d <;> by_cases hw' : w=d
    · exact hv'.trans hw'.symm
    · subst v; rw [gd,gs w hw'] at heq
      exact False.elim (hzfree (List.mem_map.mpr ⟨source w,(hs w hw hw').1,heq.symm⟩))
    · subst w; rw [gs v hv',gd] at heq
      exact False.elim (hzfree (List.mem_map.mpr ⟨source v,(hs v hv hv').1,heq⟩))
    · rw [gs v hv',gs w hw'] at heq
      exact hsi v w hv' hw' (hf.1.2 _ (hs v hv hv').1 _ (hs w hw hw').1 heq)
  · intro u hu
    exact (himg u).mpr (Or.inr ⟨hf.2 hu,fun h => hfe (h ▸ hu)⟩)

-- If an induced star has at least three leaves, replacing its centre by
-- any outside vertex cannot create a universal vertex.
theorem no_universal_replace_star {G : Graph α} (sp : Sparse G) {z x : α} {L R : List α}
    (hn : L.Nodup) (hl : 3 ≤ L.length) (hz : ∀ l ∈ L, G.adj z l)
    (hx : x ≠ z) (hmem : ∀ v, v ∈ R ↔ v = x ∨ v ∈ L) :
    ¬ ∃ w, Universal G R w := by
  classical
  rintro ⟨w,hw,hall⟩
  rcases (hmem w).mp hw with h | h
  · subst w
    have hlx : ∀ l ∈ L, G.adj x l := by
      intro l hmemL
      by_cases hne : l = x
      · subst l
        -- x in the original leaf list would itself have to be adjacent
        -- to another original leaf, contradicting triangle freeness.
        obtain ⟨a,ha,b,hb,hab⟩ := nodup_two_or_short hn (by omega)
        have hbad : ∃ v ∈ L, v ≠ x := by
          by_cases hax : a = x
          · exact ⟨b,hb,fun hbx => hab (hax.trans hbx.symm)⟩
          · exact ⟨a,ha,hax⟩
        obtain ⟨v,hv,hne⟩ := hbad
        exact False.elim (neighbors_independent sp hz x hmemL v hv (hall v ((hmem v).mpr (Or.inr hv)) hne))
      · exact hall l ((hmem l).mpr (Or.inr hmemL)) hne
    have hsmall := common_forces_short sp (Ne.symm hx) hn hz hlx
    omega
  · obtain ⟨a,ha,b,hb,hab⟩ := nodup_two_or_short hn (by omega)
    have hex : ∃ v ∈ L, v ≠ w := by
      by_cases haw : a=w
      · exact ⟨b,hb,fun hbw => hab (haw.trans hbw.symm)⟩
      · exact ⟨a,ha,haw⟩
    obtain ⟨v,hv,hne⟩ := hex
    exact neighbors_independent sp hz w h v hv (hall v ((hmem v).mpr (Or.inr hv)) hne)

noncomputable def residue (D U Q : List α) (f : α → α) :=
  cut (U++Q) (fun v => v ∉ D.map f)

theorem residue_partition {G : Graph α} {V D U Q : List α} {f : α → α}
    (hv : V.Nodup) (hp : V.Perm (D++U++Q)) (hf : CoversCross G D U Q f) :
    V.Perm (D++D.map f++residue D U Q f) := by
  have hn := hp.nodup hv
  rw [List.append_assoc] at hn hp
  obtain ⟨hd,huq,_⟩ := List.nodup_append.mp hn
  have hP : D.map f ⊆ U++Q := by
    intro x hx
    obtain ⟨d,hd,he⟩ := List.mem_map.mp hx
    rw [← he]
    exact (hf.1.1 d hd).1
  have hdiff := difference_partition (map_nodup_of_inj hd hf.1.2) huq hP
  rw [List.append_assoc]
  exact hp.trans (hdiff.symm.append_left D)

theorem residue_mem_Q {G : Graph α} {D U Q : List α} {f : α → α}
    (hf : CoversCross G D U Q f) {v : α} (hv : v ∈ residue D U Q f) : v ∈ Q := by
  obtain ⟨h,hn⟩ := mem_cut.mp hv
  rcases List.mem_append.mp h with h | h
  · exact False.elim (hn (hf.2 h))
  · exact h

theorem finish_assignment {G : Graph α} {V D U Q : List α} {f : α → α}
    (hv : V.Nodup) (hp : V.Perm (D++U++Q)) (hi : Independent G D)
    (hQ : ∀ q ∈ Q, Dominates G D q)
    (hf : CoversCross G D U Q f) (hr : HasPerfect G (residue D U Q f)) :
    ∃ m, Perfect G V m ∧ AugIndependentDominating G V D m := by
  have hp' := residue_partition hv hp hf
  obtain ⟨m,hm,hmf⟩ := glue_cross hv hp' (fun d hd => (hf.1.1 d hd).2) hf.1.2 hr
  have hnd := List.nodup_append.mp (hp.nodup hv)
  have hd := (List.nodup_append.mp hnd.1).1
  refine ⟨m,hm,hd,?_,hi,?_,?_⟩
  · intro d h
    exact hp.mem_iff.mpr (by simp [h])
  · intro d h
    rw [hmf d h]
    intro h'
    have hmem := (hf.1.1 d h).1
    rcases List.mem_append.mp hmem with hu | hq
    · exact (List.nodup_append.mp hnd.1).2.2 (f d) h' (f d) hu rfl
    · exact hnd.2.2 (f d) (by simp [h']) (f d) hq rfl
  · intro v h
    have hv' := hp.mem_iff.mp h
    simp only [List.mem_append] at hv'
    rcases hv' with (hd | hu) | hq
    · exact Or.inl (Or.inl hd)
    · obtain ⟨d,hd,he⟩ := List.mem_map.mp (hf.2 hu)
      exact Or.inr ⟨d,hd,(hmf d hd).trans he⟩
    · exact Or.inl (hQ v hq)

noncomputable def degree (G : Graph α) (V : List α) (v : α) : Nat :=
  (cut V (G.adj v)).length

theorem degree_ge {G : Graph α} {V L : List α} {v : α}
    (hn : L.Nodup) (hsub : L ⊆ V) (hall : ∀ x ∈ L, G.adj v x) :
    L.length ≤ degree G V v := by
  apply List.Nodup.length_le_of_subset hn
  intro x hx
  exact mem_cut.mpr ⟨hsub hx,hall x hx⟩

-- Strict slack: every genuinely uncovered vertex can be matched to a
-- centre, with at least one centre available for a dominated vertex.
theorem strict_completion {G : Graph α} (sp : Sparse G) {V D U Q : List α}
    (hv : V.Nodup) (hp : V.Perm (D++U++Q)) (hev : V.length % 2 = 0)
    (hi : Independent G D) (hQ : ∀ q ∈ Q, Dominates G D q)
    (hU : ∀ u ∈ U, ¬ Dominates G D u)
    (hlt : U.length < D.length) (hspace : 2*D.length+4 ≤ V.length)
    (hNQ : U=[] → ∀ d ∈ D, ∃ q ∈ Q, ¬ G.adj d q)
    (hdegree : ∀ z ∈ V, (∀ d ∈ D, G.adj z d) → degree G V z + D.length + 2 ≤ V.length) :
    ∃ m, Perfect G V m ∧ AugIndependentDominating G V D m := by
  classical
  have hnd := hp.nodup hv
  have hlen := hp.length_eq
  simp only [List.length_append] at hlen
  have hduq := hnd
  rw [List.append_assoc] at hduq
  obtain ⟨hd,huq,hsep⟩ := List.nodup_append.mp hduq
  have hNU : ∀ d ∈ D, ∀ u ∈ U, ¬ G.adj d u := by
    intro d hd u hu ha
    exact hU u hu (Or.inr ⟨d,hd,ha⟩)
  obtain ⟨f,hf⟩ := cross_cover sp U D Q hd huq (by omega) (by omega) (by omega) hNU hNQ
  let R := residue D U Q f
  have hp' := residue_partition hv hp hf
  have hrnd := (List.nodup_append.mp (hp'.nodup hv)).2.1
  have hrlen := hp'.length_eq
  simp only [List.length_append,List.length_map] at hrlen
  have hr4 : 4 ≤ R.length := by change 4 ≤ (residue D U Q f).length; omega
  have hre : R.length % 2 = 0 := by change (residue D U Q f).length % 2 = 0; omega
  by_cases hstar : ∃ z, Universal G R z
  · obtain ⟨z,hz,hzu⟩ := hstar
    let L := R.erase z
    have hLp : R.Perm (z::L) := List.perm_cons_erase hz
    have hLn := List.nodup_cons.mp (hLp.nodup hrnd)
    have hLlen : L.length+1 = R.length := by simpa only [List.length_cons] using hLp.length_eq.symm
    have hLz : ∀ l ∈ L, G.adj z l := by
      intro l hl
      obtain ⟨hne,hm⟩ := (List.Nodup.mem_erase_iff hrnd).mp hl
      exact hzu l hm hne
    have hzV : z ∈ V := hp'.mem_iff.mpr (by simp [show z ∈ residue D U Q f from hz])
    have hDnon : ∃ d ∈ D, ¬ G.adj d z := by
      by_cases h : ∃ d ∈ D, ¬ G.adj d z
      · exact h
      · exfalso
        have hDz : ∀ d ∈ D, G.adj z d := by
          intro d hd
          by_cases h' : G.adj d z
          · exact G.symm h'
          · exact False.elim (h ⟨d,hd,h'⟩)
        have hsub : D++L ⊆ V := by
          intro x hx
          rcases List.mem_append.mp hx with hx | hx
          · exact hp'.mem_iff.mpr (by simp [hx])
          · exact hp'.mem_iff.mpr (by simp [show x ∈ residue D U Q f from List.mem_of_mem_erase hx])
        have hDL : (D++L).Nodup := by
          apply List.nodup_append.mpr
          refine ⟨hd,hLn.2,?_⟩
          intro d hd l hl he
          have hn' := List.nodup_append.mp (hp'.nodup hv)
          exact hn'.2.2 d (by simp [hd]) l (List.mem_of_mem_erase hl) he
        have hg := degree_ge hDL hsub (by
          intro x hx
          rcases List.mem_append.mp hx with hx | hx
          · exact hDz x hx
          · exact hLz x hx)
        simp only [List.length_append] at hg
        have hbad := hdegree z hzV hDz
        change V.length = D.length + D.length + R.length at hrlen
        omega
    obtain ⟨d,hdD,hdz⟩ := hDnon
    have hQpartner : ∃ e ∈ D, f e ∈ Q := by
      by_cases h : ∃ e ∈ D, f e ∈ Q
      · exact h
      · exfalso
        have hsub : D.map f ⊆ U := by
          intro x hx
          obtain ⟨e,he,eq⟩ := List.mem_map.mp hx
          rw [← eq]
          rcases List.mem_append.mp (hf.1.1 e he).1 with hu | hq
          · exact hu
          · exact False.elim (h ⟨e,he,hq⟩)
        have hsize := List.Nodup.length_le_of_subset (map_nodup_of_inj hd hf.1.2) hsub
        simp only [List.length_map] at hsize
        omega
    obtain ⟨e,he,hfe,hed⟩ : ∃ e ∈ D, f e ∈ Q ∧ ¬ G.adj e (f d) := by
      rcases List.mem_append.mp (hf.1.1 d hdD).1 with hu | hq
      · obtain ⟨e,he,hq⟩ := hQpartner
        exact ⟨e,he,hq,hNU e he (f d) hu⟩
      · exact ⟨d,hdD,hq,(hf.1.1 d hdD).2⟩
    have hfeU : f e ∉ U := by
      intro hu
      exact (List.nodup_append.mp huq).2.2 (f e) hu (f e) hfe rfl
    have hzQ := residue_mem_Q hf hz
    have hzfree := (mem_cut.mp hz).2
    obtain ⟨g,hg,himg⟩ := cross_reroute hf hdD he hzQ hzfree hdz hed hfeU
    let R' := residue D U Q g
    have hp'' := residue_partition hv hp hg
    have hrnd' := (List.nodup_append.mp (hp''.nodup hv)).2.1
    have hrlen' := hp''.length_eq
    simp only [List.length_append,List.length_map] at hrlen'
    have hmem : ∀ v, v ∈ R' ↔ v=f e ∨ v∈L := by
      intro v
      change v ∈ cut (U++Q) (fun x => x ∉ D.map g) ↔ _
      rw [mem_cut,himg]
      have hRmem : v ∈ L ↔ v ≠ z ∧ v ∈ U++Q ∧ v ∉ D.map f := by
        rw [List.Nodup.mem_erase_iff hrnd]
        change (v ≠ z ∧ v ∈ cut (U++Q) (fun x => x ∉ D.map f)) ↔ _
        rw [mem_cut]
      rw [hRmem]
      constructor
      · rintro ⟨hv,hn⟩
        have hvz : v ≠ z := fun eq => hn (Or.inl eq)
        by_cases heq : v=f e
        · exact Or.inl heq
        · exact Or.inr ⟨hvz,hv,fun hm => hn (Or.inr ⟨hm,heq⟩)⟩
      · rintro (rfl | ⟨hne,hv,hn⟩)
        · refine ⟨(hf.1.1 e he).1,?_⟩
          rintro (eq | ⟨_,eq⟩)
          · exact hzfree (List.mem_map.mpr ⟨e,he,eq⟩)
          · exact eq rfl
        · exact ⟨hv,fun h => h.elim hne (fun h => hn h.1)⟩
    have hnew := no_universal_replace_star sp hLn.2 (by omega) hLz
      (fun h => hzfree (List.mem_map.mpr ⟨e,he,h⟩)) hmem
    have hperf := complement_pairing sp R' hrnd' (by change (residue D U Q g).length % 2 = 0; omega) hnew
    exact finish_assignment hv hp hi hQ hg hperf
  · exact finish_assignment hv hp hi hQ hf (complement_pairing sp R hrnd hre hstar)


structure IsCover (G : Graph α) (V D : List α) : Prop where
  nodup : D.Nodup
  subset : D ⊆ V
  independent : Independent G D

noncomputable def uncovered (G : Graph α) (V D : List α) : List α :=
  cut V (fun x => ¬ Dominates G D x)

noncomputable def coveredOutside (G : Graph α) (V D : List α) : List α :=
  cut V (fun x => x ∉ D ∧ Dominates G D x)

@[simp] theorem mem_uncovered {G : Graph α} {V D : List α} {x : α} :
    x ∈ uncovered G V D ↔ x ∈ V ∧ ¬ Dominates G D x := mem_cut

@[simp] theorem mem_coveredOutside {G : Graph α} {V D : List α} {x : α} :
    x ∈ coveredOutside G V D ↔ x ∈ V ∧ x ∉ D ∧ Dominates G D x := mem_cut

theorem dom_mono {G : Graph α} {D E : List α} (h : D ⊆ E) {x : α} :
    Dominates G D x → Dominates G E x := by
  rintro (hd | ⟨d,hd,ha⟩)
  · exact Or.inl (h hd)
  · exact Or.inr ⟨d,h hd,ha⟩

theorem cover_partition {G : Graph α} {V D : List α} (hv : V.Nodup) (hc : IsCover G V D) :
    V.Perm (D++uncovered G V D++coveredOutside G V D) := by
  classical
  let U := uncovered G V D
  let Q := coveredOutside G V D
  have hnd : (D++U++Q).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨List.nodup_append.mpr ⟨hc.nodup,cut_nodup hv _,?_⟩,cut_nodup hv _,?_⟩
    · intro d hd u hu eq
      exact (mem_uncovered.mp hu).2 (Or.inl (eq ▸ hd))
    · intro x hx q hq eq
      subst q
      rcases List.mem_append.mp hx with hd | hu
      · exact (mem_coveredOutside.mp hq).2.1 hd
      · exact (mem_uncovered.mp hu).2 (mem_coveredOutside.mp hq).2.2
  apply perm_from_mem hv hnd
  intro x
  simp only [List.mem_append]
  constructor
  · intro hx
    by_cases h : x ∈ D
    · exact Or.inl (Or.inl h)
    · by_cases h' : Dominates G D x
      · exact Or.inr (mem_coveredOutside.mpr ⟨hx,h,h'⟩)
      · exact Or.inl (Or.inr (mem_uncovered.mpr ⟨hx,h'⟩))
  · rintro ((hd | hu) | hq)
    · exact hc.subset hd
    · exact (mem_uncovered.mp hu).1
    · exact (mem_coveredOutside.mp hq).1

theorem add_uncovered {G : Graph α} {V D : List α} (hc : IsCover G V D) {u : α}
    (hu : u ∈ uncovered G V D) : IsCover G V (u::D) := by
  obtain ⟨hm,hno⟩ := mem_uncovered.mp hu
  have hnd : u ∉ D := fun h => hno (Or.inl h)
  refine ⟨List.nodup_cons.mpr ⟨hnd,hc.nodup⟩,?_,?_⟩
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hm
    · exact hc.subset hx
  · intro x hx y hy he
    simp only [List.mem_cons] at hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · subst x; subst y; exact G.loopless u he
    · subst x; exact hno (Or.inr ⟨y,hy,G.symm he⟩)
    · subst y; exact hno (Or.inr ⟨x,hx,he⟩)
    · exact hc.independent x hx y hy he

theorem add_uncovered_decreases {G : Graph α} {V D : List α} (hv : V.Nodup) {u : α}
    (hu : u ∈ uncovered G V D) :
    (uncovered G V (u::D)).length+1 ≤ (uncovered G V D).length := by
  have hnd : (u::uncovered G V (u::D)).Nodup := List.nodup_cons.mpr ⟨by
    intro h
    exact (mem_uncovered.mp h).2 (Or.inl (by simp)),cut_nodup hv _⟩
  have hs : (u::uncovered G V (u::D)) ⊆ uncovered G V D := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hu
    · obtain ⟨hm,hn⟩ := mem_uncovered.mp hx
      exact mem_uncovered.mpr ⟨hm,fun h => hn (dom_mono (fun _ hx => List.mem_cons_of_mem _ hx) h)⟩
  exact List.Nodup.length_le_of_subset hnd hs

-- A cover can be enlarged to strict slack without passing its budget.  The
-- optional forbidden list lets the high-degree case reserve a non-neighbour.
theorem fill_strict {G : Graph α} {V B : List α} (hv : V.Nodup) (K : Nat)
    (D : List α) (hc : IsCover G V D)
    (hs : D.length ≤ K) (hbal : (uncovered G V D).length+D.length < 2*K)
    (hb : B.length ≤ D.length) (havoid : ∀ d ∈ D, d ∉ B)
    (hgood : (uncovered G V D).length < D.length ∨ B.length < (uncovered G V D).length) :
    ∃ E, IsCover G V E ∧ D ⊆ E ∧ E.length ≤ K ∧
      (uncovered G V E).length < E.length ∧ ∀ e ∈ E, e ∉ B := by
  classical
  by_cases hstrict : (uncovered G V D).length < D.length
  · exact ⟨D,hc,fun _ h => h,hs,hstrict,havoid⟩
  · have hsize : B.length < (uncovered G V D).length := hgood.resolve_left hstrict
    have hnew : ∃ u ∈ uncovered G V D, u ∉ B := by
      by_cases h : ∃ u ∈ uncovered G V D, u ∉ B
      · exact h
      · exfalso
        have hsub : uncovered G V D ⊆ B := by
          intro u hu
          by_cases h' : u ∈ B
          · exact h'
          · exact False.elim (h ⟨u,hu,h'⟩)
        have hle := List.Nodup.length_le_of_subset (cut_nodup hv _) hsub
        change (uncovered G V D).length ≤ B.length at hle
        omega
    obtain ⟨u,hu,huB⟩ := hnew
    have hc' := add_uncovered hc hu
    have hdec := add_uncovered_decreases hv hu
    have hs' : (u::D).length ≤ K := by simp only [List.length_cons]; omega
    have hbal' : (uncovered G V (u::D)).length+(u::D).length < 2*K := by simp only [List.length_cons]; omega
    have hb' : B.length ≤ (u::D).length := by simp only [List.length_cons]; omega
    have hav' : ∀ d ∈ u::D, d ∉ B := by
      intro d hd
      rcases List.mem_cons.mp hd with rfl | hd
      · exact huB
      · exact havoid d hd
    have hgood' : (uncovered G V (u::D)).length < (u::D).length ∨ B.length < (uncovered G V (u::D)).length := by
      simp only [List.length_cons]; omega
    obtain ⟨E,hE,hsub,hElen,hEstr,hEB⟩ := fill_strict hv K (u::D) hc' hs' hbal' hb' hav' hgood'
    exact ⟨E,hE,fun _ h => hsub (List.mem_cons_of_mem _ h),hElen,hEstr,hEB⟩
termination_by K-D.length
decreasing_by simp only [List.length_cons]; omega

theorem equal_length_subset {A B : List α} (ha : A.Nodup) (hb : B.Nodup)
    (hsub : A ⊆ B) (hlen : A.length = B.length) : ∀ x, x ∈ A ↔ x ∈ B := by
  classical
  have h := difference_partition ha hb hsub
  have hl := h.length_eq
  simp only [List.length_append] at hl
  have he : cut B (fun x => x ∉ A) = [] := List.length_eq_zero_iff.mp (by omega)
  rw [he,List.append_nil] at h
  intro x; exact h.mem_iff

theorem equal_completion_no_star {G : Graph α} (sp : Sparse G) {V D : List α}
    (hv : V.Nodup) (hc : IsCover G V D) (hev : V.length % 2 = 0)
    (heq : (uncovered G V D).length=D.length) (hspace : 2*D.length+4≤V.length)
    (hstar : ¬∃ z, Universal G (coveredOutside G V D) z) :
    ∃ m, Perfect G V m ∧ AugIndependentDominating G V D m := by
  classical
  let U := uncovered G V D
  let Q := coveredOutside G V D
  have hp := cover_partition hv hc
  change V.Perm (D++U++Q) at hp
  have hlen := hp.length_eq
  simp only [List.length_append] at hlen
  change U.length=D.length at heq
  have hnd := hp.nodup hv
  rw [List.append_assoc] at hnd
  have hNU : ∀ d ∈ D, ∀ u ∈ U, ¬ G.adj d u := by
    intro d hd u hu ha
    exact (mem_uncovered.mp hu).2 (Or.inr ⟨d,hd,ha⟩)
  obtain ⟨f,hf⟩ := cross_cover sp U D Q hc.nodup (List.nodup_append.mp hnd).2.1
    (by omega) (by omega) (by omega) hNU (by
      intro hu d hd
      have hdlen : D.length=0 := by rw [hu] at heq; simpa using heq.symm
      have hnil := List.length_eq_zero_iff.mp hdlen
      simp [hnil] at hd)
  have hP := map_nodup_of_inj hc.nodup hf.1.2
  have hUP : ∀ x, x ∈ U ↔ x ∈ D.map f := equal_length_subset (cut_nodup hv _) hP hf.2 (by simpa using heq)
  have hR : ∀ x, x ∈ residue D U Q f ↔ x ∈ Q := by
    intro x
    constructor
    · exact residue_mem_Q hf
    · intro hx
      apply mem_cut.mpr
      refine ⟨List.mem_append.mpr (Or.inr hx),?_⟩
      intro hp
      exact (mem_uncovered.mp ((hUP x).mpr hp)).2 (mem_coveredOutside.mp hx).2.2
  have hRperm := perm_from_mem (cut_nodup (List.nodup_append.mp hnd).2.1 _) (cut_nodup hv _) hR
  have hQe : Q.length % 2 = 0 := by omega
  have hr := perfect_perm hRperm.symm (complement_pairing sp Q (cut_nodup hv _) hQe hstar)
  exact finish_assignment hv hp hc.independent (fun q hq => (mem_coveredOutside.mp hq).2.2) hf hr

theorem degree_sum_le {G : Graph α} (sp : Sparse G) {V : List α} (hv : V.Nodup)
    {a b : α} (ha : a ∈ V) (hb : b ∈ V) (hne : a ≠ b) :
    degree G V a + degree G V b ≤ V.length := by
  classical
  let A := cut V (G.adj a)
  let B := cut V (G.adj b)
  have haN := cut_nodup hv (G.adj a)
  have hbN := cut_nodup hv (G.adj b)
  by_cases hcommon : ∃ c ∈ A, c ∈ B
  · obtain ⟨c,hcA,hcB⟩ := hcommon
    have hac := (mem_cut.mp hcA).2
    have hbc := (mem_cut.mp hcB).2
    have hab : ¬ G.adj a b := fun he => sp.noTriangle he hbc (G.symm hac)
    let B' := B.erase c
    have hb' := hbN.erase c
    have hsep : ∀ x ∈ A, ∀ y ∈ B', x ≠ y := by
      intro x hx y hy eq
      subst y
      obtain ⟨hxc,hxB⟩ := (List.Nodup.mem_erase_iff hbN).mp hy
      exact sp.oneCommon hne hxc (mem_cut.mp hx).2 (mem_cut.mp hxB).2 hac hbc
    have hn : (a::(A++B')).Nodup := by
      apply List.nodup_cons.mpr
      refine ⟨?_,List.nodup_append.mpr ⟨haN,hb',hsep⟩⟩
      intro hm
      rcases List.mem_append.mp hm with hm | hm
      · exact G.loopless a (mem_cut.mp hm).2
      · exact hab (G.symm (mem_cut.mp (List.mem_of_mem_erase hm)).2)
    have hsub : (a::(A++B')) ⊆ V := by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact ha
      · rcases List.mem_append.mp hx with hx | hx
        · exact (mem_cut.mp hx).1
        · exact (mem_cut.mp (List.mem_of_mem_erase hx)).1
    have hlen := List.Nodup.length_le_of_subset hn hsub
    simp only [List.length_cons,List.length_append] at hlen
    have hp : B.Perm (c::B') := List.perm_cons_erase hcB
    have hlenB := hp.length_eq
    simp only [List.length_cons] at hlenB
    change A.length+B.length ≤ V.length
    omega
  · have hsep : ∀ x ∈ A, ∀ y ∈ B, x ≠ y := by
      intro x hx y hy he
      exact hcommon ⟨x,hx,he ▸ hy⟩
    have hn : (A++B).Nodup := List.nodup_append.mpr ⟨haN,hbN,hsep⟩
    have hsub : (A++B) ⊆ V := by
      intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · exact (mem_cut.mp hx).1
      · exact (mem_cut.mp hx).1
    have hlen := List.Nodup.length_le_of_subset hn hsub
    simpa [degree,A,B] using hlen


def CanAugment (G : Graph α) (V : List α) (K : Nat) : Prop :=
  ∃ D m, D.length ≤ K ∧ Perfect G V m ∧ AugIndependentDominating G V D m

theorem strict_low_degree {G : Graph α} (sp : Sparse G) {V D : List α} {K : Nat}
    (hv : V.Nodup) (hc : IsCover G V D) (hev : V.length % 2 = 0)
    (hspace : 2*K+4 ≤ V.length) (hsize : D.length ≤ K)
    (hj : (uncovered G V D).length < D.length)
    (hmax : ∀ z ∈ V, degree G V z+K+2 ≤ V.length) : CanAugment G V K := by
  classical
  let U := uncovered G V D
  let Q := coveredOutside G V D
  have hp := cover_partition hv hc
  change V.Perm (D++U++Q) at hp
  have hlen := hp.length_eq
  simp only [List.length_append] at hlen
  have hNQ : U=[] → ∀ d ∈ D, ∃ q ∈ Q, ¬ G.adj d q := by
    intro hu d hd
    have hl : U.length=0 := by simp [hu]
    by_cases h : ∃ q ∈ Q, ¬ G.adj d q
    · exact h
    · exfalso
      have hall : ∀ q ∈ Q, G.adj d q := by
        intro q hq
        by_cases he : G.adj d q
        · exact he
        · exact False.elim (h ⟨q,hq,he⟩)
      have hge := degree_ge (cut_nodup hv _) (fun q hq => (mem_coveredOutside.mp hq).1) hall
      change Q.length ≤ degree G V d at hge
      change V.length=D.length+U.length+Q.length at hlen
      have hm := hmax d (hc.subset hd)
      omega
  obtain ⟨m,hm,ha⟩ := strict_completion sp hv hp hev hc.independent
    (fun q hq => (mem_coveredOutside.mp hq).2.2) (fun u hu => (mem_uncovered.mp hu).2)
    hj (by omega) hNQ (fun z hz _ => by have h := hmax z hz; omega)
  exact ⟨D,m,hsize,hm,ha⟩

-- The zero-slack star case can be repaired by replacing the neighbours
-- of its centre in the independent set by the centre itself.
theorem low_degree_completion {G : Graph α} (sp : Sparse G) {V D : List α} {K : Nat}
    (hv : V.Nodup) (hc : IsCover G V D) (hev : V.length % 2=0)
    (hspace : 2*K+4≤V.length) (hsize : D.length≤K)
    (hj : (uncovered G V D).length≤D.length)
    (hmax : ∀ z∈V, degree G V z+K+2≤V.length) : CanAugment G V K := by
  classical
  by_cases hs : (uncovered G V D).length<D.length
  · exact strict_low_degree sp hv hc hev hspace hsize hs hmax
  · have heq : (uncovered G V D).length=D.length := by omega
    by_cases hstar : ∃ z, Universal G (coveredOutside G V D) z
    · obtain ⟨z,hz,hzu⟩ := hstar
      let U := uncovered G V D
      let Q := coveredOutside G V D
      let X := cut D (G.adj z)
      let Y := cut D (fun d => ¬ G.adj z d)
      let E := z::Y
      have hzV := (mem_coveredOutside.mp hz).1
      have hzD := (mem_coveredOutside.mp hz).2.1
      have hdom := (mem_coveredOutside.mp hz).2.2
      have hXpos : 0 < X.length := by
        rcases hdom with h | ⟨d,hd,hda⟩
        · exact False.elim (hzD h)
        · have hm : d ∈ X := mem_cut.mpr ⟨hd,G.symm hda⟩
          exact List.length_pos_iff.mpr (fun h => by rw [h] at hm; simp at hm)
      have hXY := (partition_cut D (G.adj z)).length_eq
      change (X++Y).length=D.length at hXY
      simp only [List.length_append] at hXY
      have hElen : E.length+X.length=D.length+1 := by
        simp only [E,List.length_cons]; omega
      have hEc : IsCover G V E := by
        refine ⟨List.nodup_cons.mpr ⟨fun h => hzD (mem_cut.mp h).1,cut_nodup hc.nodup _⟩,?_,?_⟩
        · intro x hx
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hzV
          · exact hc.subset (mem_cut.mp hx).1
        · intro x hx y hy ha
          change x ∈ z::Y at hx
          change y ∈ z::Y at hy
          simp only [List.mem_cons] at hx hy
          rcases hx with hx | hx <;> rcases hy with hy | hy
          · subst x; subst y; exact G.loopless z ha
          · subst x; exact (mem_cut.mp hy).2 ha
          · subst y; exact (mem_cut.mp hx).2 (G.symm ha)
          · exact hc.independent x (mem_cut.mp hx).1 y (mem_cut.mp hy).1 ha
      have hUsub : uncovered G V E ⊆ U := by
        intro x hx
        obtain ⟨hxV,hno⟩ := mem_uncovered.mp hx
        refine mem_uncovered.mpr ⟨hxV,?_⟩
        intro hd
        by_cases hxD : x ∈ D
        · by_cases ha : G.adj z x
          · exact hno (Or.inr ⟨z,by simp [E],ha⟩)
          · exact hno (Or.inl (List.mem_cons_of_mem _ (mem_cut.mpr ⟨hxD,ha⟩)))
        · have hxQ : x ∈ Q := mem_coveredOutside.mpr ⟨hxV,hxD,hd⟩
          by_cases he : x=z
          · subst x; exact hno (Or.inl (by simp [E]))
          · exact hno (Or.inr ⟨z,by simp [E],hzu x hxQ he⟩)
      have hUle := List.Nodup.length_le_of_subset (cut_nodup hv _) hUsub
      change (uncovered G V E).length≤(uncovered G V D).length at hUle
      have hEsize : E.length≤K := by omega
      by_cases hstrict : (uncovered G V E).length<E.length
      · exact strict_low_degree sp hv hEc hev hspace hEsize hstrict hmax
      · by_cases hXmany : 2≤X.length
        · obtain ⟨F,hFc,_,hFsize,hFstrict,_⟩ := fill_strict (B := []) hv K E hEc hEsize
            (by omega) (by simp) (by simp) (by simp only [List.length_nil]; omega)
          exact strict_low_degree sp hv hFc hev hspace hFsize hFstrict hmax
        · have hXone : X.length=1 := by omega
          obtain ⟨x,hXeq⟩ := List.length_eq_one_iff.mp hXone
          have hxX : x∈X := by simp [hXeq]
          obtain ⟨hxD,hzx⟩ := mem_cut.mp hxX
          have hxz : x≠z := fun h => hzD (h ▸ hxD)
          have hUE : (uncovered G V E).length=E.length := by omega
          have hUeq : ∀ y, y∈uncovered G V E ↔ y∈U :=
            equal_length_subset (cut_nodup hv _) (cut_nodup hv _) hUsub (by change _ = (uncovered G V D).length; omega)
          let L := Q.erase z
          have hQnd := cut_nodup hv (fun x => x ∉ D ∧ Dominates G D x)
          have hQp : Q.Perm (z::L) := List.perm_cons_erase hz
          have hQlen := hQp.length_eq
          simp only [List.length_cons] at hQlen
          have hplen := (cover_partition hv hc).length_eq
          simp only [List.length_append] at hplen
          change V.length=D.length+(uncovered G V D).length+Q.length at hplen
          have hL3 : 3≤L.length := by omega
          have hLz : ∀ l∈L, G.adj z l := by
            intro l hl
            obtain ⟨hne,hm⟩ := (List.Nodup.mem_erase_iff hQnd).mp hl
            exact hzu l hm hne
          have hQ1 : ∀ v, v∈coveredOutside G V E ↔ v=x ∨ v∈L := by
            intro v
            constructor
            · intro hv'
              obtain ⟨hvV,hvE,hvdom⟩ := mem_coveredOutside.mp hv'
              have hvz : v≠z := fun h => hvE (h ▸ (by simp [E] : z∈E))
              by_cases hvD : v∈D
              · have ha : G.adj z v := by
                  by_cases h : G.adj z v
                  · exact h
                  · exact False.elim (hvE (List.mem_cons_of_mem _ (mem_cut.mpr ⟨hvD,h⟩)))
                have hm : v∈X := mem_cut.mpr ⟨hvD,ha⟩
                rw [hXeq] at hm
                exact Or.inl (by simpa using hm)
              · have hvU : v∉U := fun h => (mem_uncovered.mp ((hUeq v).mpr h)).2 hvdom
                have hvdomD : Dominates G D v := by
                  by_cases h : Dominates G D v
                  · exact h
                  · exact False.elim (hvU (mem_uncovered.mpr ⟨hvV,h⟩))
                have hvQ : v∈Q := mem_coveredOutside.mpr ⟨hvV,hvD,hvdomD⟩
                exact Or.inr ((List.Nodup.mem_erase_iff hQnd).mpr ⟨hvz,hvQ⟩)
            · intro hv
              rcases hv with he | hvL
              · subst v
                have hnot : x∉E := by simp [E,hxz,Y,hzx]
                exact mem_coveredOutside.mpr ⟨hc.subset hxD,hnot,Or.inr ⟨z,by simp [E],hzx⟩⟩
              · obtain ⟨hne,hm⟩ := (List.Nodup.mem_erase_iff hQnd).mp hvL
                obtain ⟨hvV,hvD,_⟩ := mem_coveredOutside.mp hm
                have hnot : v∉E := by simp [E,hne,Y,hvD]
                exact mem_coveredOutside.mpr ⟨hvV,hnot,Or.inr ⟨z,by simp [E],hLz v hvL⟩⟩
          have hn := no_universal_replace_star sp (hQnd.erase z) hL3 hLz hxz hQ1
          obtain ⟨m,hm,ha⟩ := equal_completion_no_star sp hv hEc hev hUE (by omega) hn
          exact ⟨E,m,hEsize,hm,ha⟩
    · obtain ⟨m,hm,ha⟩ := equal_completion_no_star sp hv hc hev heq (by omega) hstar
      exact ⟨D,m,hsize,hm,ha⟩

theorem high_degree_completion {G : Graph α} (sp : Sparse G) {V : List α} {K : Nat}
    (hv : V.Nodup) (hev : V.length % 2=0) (hK : 2≤K) (hspace : 2*K+4≤V.length)
    (hnu : ¬∃ z, Universal G V z) {z : α} (hz : z∈V)
    (hlarge : V.length≤degree G V z+K+1) : CanAugment G V K := by
  classical
  let D := [z]
  let U := uncovered G V D
  let Q := coveredOutside G V D
  have hc : IsCover G V D := by
    refine ⟨by simp [D],?_,?_⟩
    · intro d hd
      have he : d=z := by simpa [D] using hd
      exact he ▸ hz
    · intro x hx y hy ha
      have hx' : x=z := by simpa [D] using hx
      have hy' : y=z := by simpa [D] using hy
      subst x; subst y; exact G.loopless z ha
  have hQeq : ∀ x, x∈Q ↔ x∈cut V (G.adj z) := by
    intro x
    rw [mem_coveredOutside,mem_cut]
    constructor
    · rintro ⟨hx,hnot,hd⟩
      rcases hd with hd | ⟨d,hd,ha⟩
      · exact False.elim (hnot hd)
      · have he : d=z := by simpa [D] using hd
        exact ⟨hx,he ▸ ha⟩
    · rintro ⟨hx,ha⟩
      refine ⟨hx,?_,Or.inr ⟨z,by simp [D],ha⟩⟩
      intro h
      have he : x=z := by simpa [D] using h
      exact G.loopless z (he ▸ ha)
  have hQlen : Q.length=degree G V z :=
    (perm_from_mem (cut_nodup hv _) (cut_nodup hv _) hQeq).length_eq
  have hpart := cover_partition hv hc
  change V.Perm (D++U++Q) at hpart
  have hplen := hpart.length_eq
  simp only [List.length_append,D,List.length_cons,List.length_nil,Nat.zero_add] at hplen
  have hUle : U.length≤K := by omega
  obtain ⟨w,hwV,hwz,hnzw⟩ := no_universal_nonedge hnu hz
  have hwU : w∈U := by
    refine mem_uncovered.mpr ⟨hwV,?_⟩
    intro h
    rcases h with h | ⟨d,hd,ha⟩
    · exact hwz (by simpa [D] using h)
    · have he : d=z := by simpa [D] using hd
      exact hnzw (he ▸ ha)
  have hUpos : 0<U.length := List.length_pos_iff.mpr (fun h => by rw [h] at hwU; simp at hwU)
  by_cases hUone : U.length=1
  · have hQind : Independent G Q := neighbors_independent sp (fun x hx => (mem_cut.mp ((hQeq x).mp hx)).2)
    have hQnu : ¬∃ x, Universal G Q x := by
      rintro ⟨x,hx,hxu⟩
      have htwo : 2≤Q.length := by omega
      obtain ⟨a,ha,b,hb,hab⟩ := nodup_two_or_short (cut_nodup hv _) htwo
      by_cases he : a=x
      · subst a
        exact hQind x hx b hb (hxu b hb (Ne.symm hab))
      · exact hQind x hx a ha (hxu a ha he)
    obtain ⟨m,hm,ha⟩ := equal_completion_no_star sp hv hc hev
      (by change U.length=D.length; simpa [D] using hUone) (by simp [D]; omega) hQnu
    exact ⟨D,m,by simp [D]; omega,hm,ha⟩
  · obtain ⟨E,hEc,hDE,hEsize,hEstrict,havoid⟩ := fill_strict (B := [w]) hv K D hc
      (by simp [D]; omega) (by change U.length+D.length<2*K; simp [D]; omega)
      (by simp [D]) (by
        intro d hd
        have he : d=z := by simpa [D] using hd
        simp [he,Ne.symm hwz])
      (by change U.length<D.length ∨ [w].length<U.length; simp [D]; omega)
    have hzE : z∈E := hDE (by simp [D])
    have hwE : w∉E := by intro h; exact havoid w h (by simp)
    have hps := cover_partition hv hEc
    let U' := uncovered G V E
    let Q' := coveredOutside G V E
    change V.Perm (E++U'++Q') at hps
    have hlen := hps.length_eq
    simp only [List.length_append] at hlen
    have hNQ : U'=[] → ∀ d∈E, ∃ q∈Q', ¬G.adj d q := by
      intro hu d hd
      by_cases h : d=z
      · subst d
        have hwdom : Dominates G E w := by
          by_cases h : Dominates G E w
          · exact h
          · have hwU' : w∈U' := mem_uncovered.mpr ⟨hwV,h⟩
            rw [hu] at hwU'; simp at hwU'
        exact ⟨w,mem_coveredOutside.mpr ⟨hwV,hwE,hwdom⟩,hnzw⟩
      · by_cases hex : ∃ q∈Q', ¬G.adj d q
        · exact hex
        · exfalso
          have hall : ∀ q∈Q', G.adj d q := by
            intro q hq
            by_cases h : G.adj d q
            · exact h
            · exact False.elim (hex ⟨q,hq,h⟩)
          have hge := degree_ge (cut_nodup hv _) (fun q hq => (mem_coveredOutside.mp hq).1) hall
          have hsum := degree_sum_le sp hv (hEc.subset hd) hz h
          have hzero : U'.length=0 := by simp [hu]
          change Q'.length ≤ degree G V d at hge
          change V.length=E.length+U'.length+Q'.length at hlen
          omega
    have hdegree : ∀ y∈V, (∀ d∈E, G.adj y d) → degree G V y+E.length+2≤V.length := by
      intro y hy hall
      have hne : y≠z := fun h => G.loopless z (h ▸ hall z hzE)
      have hsum := degree_sum_le sp hv hy hz hne
      omega
    obtain ⟨m,hm,ha⟩ := strict_completion sp hv hps hev hEc.independent
      (fun q hq => (mem_coveredOutside.mp hq).2.2) (fun u hu => (mem_uncovered.mp hu).2)
      hEstrict (by omega) hNQ hdegree
    exact ⟨E,m,hEsize,hm,ha⟩

-- Main completion theorem, with the original budget and no connectedness
-- or bipartiteness assumption.  In particular it applies to every tree.
theorem completion {G : Graph α} (sp : Sparse G) {V D : List α} {K : Nat}
    (hv : V.Nodup) (hc : IsCover G V D) (hev : V.length % 2=0)
    (hK : 2≤K) (hspace : 2*K+4≤V.length)
    (hsize : D.length≤K) (hj : (uncovered G V D).length≤D.length)
    (hnu : ¬∃ z, Universal G V z) : CanAugment G V K := by
  classical
  by_cases hmax : ∀ z∈V, degree G V z+K+2≤V.length
  · exact low_degree_completion sp hv hc hev hspace hsize hj hmax
  · have hex : ∃ z∈V, V.length≤degree G V z+K+1 := by
      by_cases h : ∃ z∈V, V.length≤degree G V z+K+1
      · exact h
      · exfalso
        apply hmax
        intro z hz
        by_cases h' : V.length≤degree G V z+K+1
        · exact False.elim (h ⟨z,hz,h'⟩)
        · omega
    obtain ⟨z,hz,hzlarge⟩ := hex
    exact high_degree_completion sp hv hev hK hspace hnu hz hzlarge


-- Open-neighbour coverage of one side of a bipartition.  This second
-- argument avoids choosing private-neighbour groups of a minimum cover.
noncomputable def misses (G : Graph α) (B D : List α) : List α :=
  cut B (fun b => ∀ d ∈ D, ¬ G.adj d b)

@[simp] theorem mem_misses {G : Graph α} {B D : List α} {b : α} :
    b ∈ misses G B D ↔ b∈B ∧ ∀ d∈D, ¬ G.adj d b := mem_cut

theorem misses_mono {G : Graph α} {B D E : List α} (h : D⊆E) :
    misses G B E ⊆ misses G B D := by
  intro x hx
  obtain ⟨hb,hn⟩ := mem_misses.mp hx
  exact mem_misses.mpr ⟨hb,fun d hd => hn d (h hd)⟩

theorem misses_add_one {G : Graph α} {B D : List α} (hb : B.Nodup)
    {d x : α} (hx : x∈misses G B D) (ha : G.adj d x) :
    (misses G B (d::D)).length+1≤(misses G B D).length := by
  have hn : (x::misses G B (d::D)).Nodup := List.nodup_cons.mpr ⟨by
    intro h; exact (mem_misses.mp h).2 d (by simp) ha,cut_nodup hb _⟩
  have hs : (x::misses G B (d::D)) ⊆ misses G B D := by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hx
    · exact misses_mono (fun _ h => List.mem_cons_of_mem _ h) hy
  exact List.Nodup.length_le_of_subset hn hs

theorem misses_add_two {G : Graph α} {B D : List α} (hb : B.Nodup)
    {d x y : α} (hx : x∈misses G B D) (hy : y∈misses G B D)
    (hne : x≠y) (hax : G.adj d x) (hay : G.adj d y) :
    (misses G B (d::D)).length+2≤(misses G B D).length := by
  have hn : (x::y::misses G B (d::D)).Nodup := List.nodup_cons.mpr ⟨by
    intro h
    rcases List.mem_cons.mp h with he | he
    · exact hne he
    · exact (mem_misses.mp he).2 d (by simp) hax,
    List.nodup_cons.mpr ⟨by intro h; exact (mem_misses.mp h).2 d (by simp) hay,cut_nodup hb _⟩⟩
  have hs : (x::y::misses G B (d::D)) ⊆ misses G B D := by
    intro v hv
    simp only [List.mem_cons] at hv
    rcases hv with rfl | rfl | hv
    · exact hx
    · exact hy
    · exact misses_mono (fun _ h => List.mem_cons_of_mem _ h) hv
  exact List.Nodup.length_le_of_subset hn hs

-- Fill a specified cardinality while reducing the number missed by at
-- least one at every nonsaturated step.
theorem fill_side {G : Graph α} {A B : List α} (hb : B.Nodup)
    (hall : ∀ b∈B, ∃ a∈A, G.adj a b) (k : Nat) (D : List α)
    (hd : D.Nodup) (hsub : D⊆A) (hsize : D.length≤k) (hk : k≤A.length)
    (ha : A.Nodup) :
    ∃ E, E.Nodup ∧ E⊆A ∧ E.length=k ∧
      (misses G B E).length ≤ (misses G B D).length-(k-D.length) := by
  classical
  by_cases hdone : D.length=k
  · exact ⟨D,hd,hsub,hdone,by simp [hdone]⟩
  · have hnew : ∃ a∈A, a∉D ∧
        ((misses G B D).length=0 ∨ ∃ b∈misses G B D, G.adj a b) := by
      by_cases hempty : misses G B D = []
      · have hex : ∃ a∈A, a∉D := by
          by_cases h : ∃ a∈A, a∉D
          · exact h
          · exfalso
            have hA : A⊆D := by
              intro a ha
              by_cases h' : a∈D
              · exact h'
              · exact False.elim (h ⟨a,ha,h'⟩)
            have hlen := List.Nodup.length_le_of_subset ha hA
            omega
        obtain ⟨a,ha,han⟩ := hex
        exact ⟨a,ha,han,Or.inl (by simp [hempty])⟩
      · have hex : ∃ b, b∈misses G B D := by
          cases hh : misses G B D with
          | nil => exact False.elim (hempty hh)
          | cons b l => exact ⟨b,by simp [hh]⟩
        obtain ⟨b,hb'⟩ := hex
        obtain ⟨a,ha,hax⟩ := hall b (mem_misses.mp hb').1
        exact ⟨a,ha,fun h => (mem_misses.mp hb').2 a h hax,Or.inr ⟨b,hb',hax⟩⟩
    obtain ⟨a,haA,han,hnew⟩ := hnew
    have hnd := List.nodup_cons.mpr ⟨han,hd⟩
    have hsub' : a::D⊆A := by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact haA
      · exact hsub hx
    have hsize' : (a::D).length≤k := by simp only [List.length_cons]; omega
    obtain ⟨E,hEn,hEsub,hEl,hEbound⟩ := fill_side hb hall k (a::D) hnd hsub' hsize' hk ha
    refine ⟨E,hEn,hEsub,hEl,?_⟩
    rcases hnew with hzero | ⟨b,hb',hab⟩
    · have hmono := List.Nodup.length_le_of_subset (cut_nodup hb _) (misses_mono (G := G) (B := B) (D := D) (E := a::D) (fun _ h => List.mem_cons_of_mem _ h))
      change (misses G B (a::D)).length≤(misses G B D).length at hmono
      omega
    · have hdec := misses_add_one hb hb' hab
      simp only [List.length_cons] at hEbound
      omega
termination_by k-D.length
decreasing_by simp only [List.length_cons]; omega

-- First phase: take a centre covering two new opposite-side vertices
-- whenever possible, until the budget is used.
theorem two_greedy {G : Graph α} {C B : List α} (hb : B.Nodup)
    (k : Nat) (D : List α) (hd : D.Nodup) (hsub : D⊆C)
    (hsize : D.length≤k) (hbal : (misses G B D).length+2*D.length≤B.length) :
    ∃ E, E.Nodup ∧ E⊆C ∧ E.length≤k ∧
      (misses G B E).length+2*E.length≤B.length ∧
      (E.length=k ∨ ∀ c∈C, ∀ x∈misses G B E, ∀ y∈misses G B E,
        G.adj c x → G.adj c y → x=y) := by
  classical
  by_cases hdone : D.length=k
  · exact ⟨D,hd,hsub,hsize,hbal,Or.inl hdone⟩
  · by_cases hex : ∃ c∈C, ∃ x∈misses G B D, ∃ y∈misses G B D,
      x≠y ∧ G.adj c x ∧ G.adj c y
    · obtain ⟨c,hc,x,hx,y,hy,hne,hcx,hcy⟩ := hex
      have hcD : c∉D := fun h => (mem_misses.mp hx).2 c h hcx
      have hnd := List.nodup_cons.mpr ⟨hcD,hd⟩
      have hsub' : c::D⊆C := by
        intro v hv
        rcases List.mem_cons.mp hv with rfl | hv
        · exact hc
        · exact hsub hv
      have hdec := misses_add_two hb hx hy hne hcx hcy
      exact two_greedy hb k (c::D) hnd hsub' (by simp only [List.length_cons]; omega)
        (by simp only [List.length_cons]; omega)
    · refine ⟨D,hd,hsub,hsize,hbal,Or.inr ?_⟩
      intro c hc x hx y hy hcx hcy
      by_cases h : x=y
      · exact h
      · exact False.elim (hex ⟨c,hc,x,hx,y,hy,h,hcx,hcy⟩)
termination_by k-D.length
decreasing_by simp only [List.length_cons]; omega

theorem stalled_bound {G : Graph α} {C B D : List α} (hb : B.Nodup) (hc : C.Nodup)
    (hd : D.Nodup) (hsub : D⊆C) (hcover : ∀ b∈B, ∃ c∈C, G.adj c b)
    (hstall : ∀ c∈C, ∀ x∈misses G B D, ∀ y∈misses G B D,
        G.adj c x → G.adj c y → x=y) :
    (misses G B D).length+D.length≤C.length := by
  classical
  let M := misses G B D
  let R := cut C (fun c => c∉D)
  let f (b : α) := if h : b∈M then Classical.choose (hcover b (mem_misses.mp h).1) else b
  have hf : ∀ b∈M, f b∈C ∧ G.adj (f b) b := by
    intro b hb
    simpa [f,hb] using Classical.choose_spec (hcover b (mem_misses.mp hb).1)
  have hi : ∀ b∈M, ∀ b'∈M, f b=f b' → b=b' := by
    intro b hb b' hb' he
    have hfb := hf b hb
    have hfb' := hf b' hb'
    rw [← he] at hfb'
    exact hstall (f b) hfb.1 b hb b' hb' hfb.2 hfb'.2
  have hmap := map_nodup_of_inj (cut_nodup hb _) hi
  have hMR : M.map f⊆R := by
    intro x hx
    obtain ⟨b,hb',rfl⟩ := List.mem_map.mp hx
    obtain ⟨hfc,hfa⟩ := hf b hb'
    exact mem_cut.mpr ⟨hfc,fun h => (mem_misses.mp hb').2 _ h hfa⟩
  have hle := List.Nodup.length_le_of_subset hmap hMR
  simp only [List.length_map] at hle
  have hl := (difference_partition hd hc hsub).length_eq
  simp only [List.length_append] at hl
  change D.length+R.length=C.length at hl
  change M.length≤R.length at hle
  change M.length+D.length≤C.length
  omega

theorem side_coverage {G : Graph α} {A B C : List α} (ha : A.Nodup) (hb : B.Nodup)
    (hc : C.Nodup) (hCA : C⊆A) (hcover : ∀ b∈B, ∃ c∈C, G.adj c b)
    {k : Nat} (hk : k≤A.length) :
    ∃ D, D.Nodup ∧ D⊆A ∧ D.length=k ∧
      ((misses G B D).length+2*k≤B.length ∨ (misses G B D).length≤C.length-k) := by
  classical
  have h0 : (misses G B ([] : List α)).length+2*([ ] : List α).length≤B.length := by
    simp only [List.length_nil,Nat.mul_zero,Nat.add_zero,misses]
    unfold cut
    exact List.length_filter_le _ _
  obtain ⟨E,hEn,hEC,hEl,hbal,hstop⟩ := two_greedy (C := C) hb k [] (by simp) (by simp) (by simp) h0
  have hEA : E⊆A := fun _ h => hCA (hEC h)
  rcases hstop with hdone | hstall
  · exact ⟨E,hEn,hEA,hdone,Or.inl (by omega)⟩
  · have hbound := stalled_bound hb hc hEn hEC hcover hstall
    obtain ⟨D,hDn,hDA,hDl,hDmiss⟩ := fill_side hb (fun b hb => by
      obtain ⟨c,hc,ha⟩ := hcover b hb; exact ⟨c,hCA hc,ha⟩) k E hEn hEA hEl hk ha
    exact ⟨D,hDn,hDA,hDl,Or.inr (by omega)⟩


structure Bipartition (G : Graph α) (V A B : List α) : Prop where
  perm : V.Perm (A++B)
  independentA : Independent G A
  independentB : Independent G B

theorem Bipartition.swap {G : Graph α} {V A B : List α} (h : Bipartition G V A B) :
    Bipartition G V B A := ⟨h.perm.trans List.perm_append_comm,h.independentB,h.independentA⟩

structure TotalDominating (G : Graph α) (V S : List α) : Prop where
  nodup : S.Nodup
  subset : S⊆V
  cover : ∀ v∈V, ∃ d∈S, G.adj d v

theorem total_split {G : Graph α} {V A B S : List α} (h : Bipartition G V A B)
    (ht : TotalDominating G V S) :
    ∃ C E, C.Nodup ∧ E.Nodup ∧ C⊆A ∧ E⊆B ∧ C.length+E.length=S.length ∧
      (∀ b∈B, ∃ c∈C, G.adj c b) ∧ (∀ a∈A, ∃ e∈E, G.adj e a) := by
  classical
  let C := cut S (fun s => s∈A)
  let E := cut S (fun s => s∉A)
  have hlen := (partition_cut S (fun s => s∈A)).length_eq
  change (C++E).length=S.length at hlen
  simp only [List.length_append] at hlen
  refine ⟨C,E,cut_nodup ht.nodup _,cut_nodup ht.nodup _,?_,?_,hlen,?_,?_⟩
  · intro c hc; exact (mem_cut.mp hc).2
  · intro e he
    obtain ⟨hm,hn⟩ := mem_cut.mp he
    have hV := h.perm.mem_iff.mp (ht.subset hm)
    exact (List.mem_append.mp hV).resolve_left hn
  · intro b hb
    obtain ⟨s,hs,hsa⟩ := ht.cover b (h.perm.mem_iff.mpr (List.mem_append.mpr (Or.inr hb)))
    have hV := h.perm.mem_iff.mp (ht.subset hs)
    rcases List.mem_append.mp hV with hA | hB
    · exact ⟨s,mem_cut.mpr ⟨hs,hA⟩,hsa⟩
    · exact False.elim (h.independentB s hB b hb hsa)
  · intro a ha
    obtain ⟨s,hs,hsa⟩ := ht.cover a (h.perm.mem_iff.mpr (List.mem_append.mpr (Or.inl ha)))
    exact ⟨s,mem_cut.mpr ⟨hs,fun hA => h.independentA s hA a ha hsa⟩,hsa⟩

theorem partial_from_side {G : Graph α} {V A B D : List α}
    (hv : V.Nodup) (h : Bipartition G V A B) (hd : D.Nodup) (hDA : D⊆A)
    (hmiss : (misses G B D).length + V.length ≤ 2*D.length+B.length) :
    IsCover G V D ∧ (uncovered G V D).length≤D.length := by
  have hn := List.nodup_append.mp (h.perm.nodup hv)
  have hc : IsCover G V D := ⟨hd,fun _ hd => h.perm.mem_iff.mpr (List.mem_append.mpr (Or.inl (hDA hd))),
    fun x hx y hy => h.independentA x (hDA hx) y (hDA hy)⟩
  refine ⟨hc,?_⟩
  let A' := cut A (fun x => x∉D)
  let M := misses G B D
  have hsub : uncovered G V D ⊆ A'++M := by
    intro x hx
    obtain ⟨hxV,hno⟩ := mem_uncovered.mp hx
    rcases List.mem_append.mp (h.perm.mem_iff.mp hxV) with hA | hB
    · exact List.mem_append.mpr (Or.inl (mem_cut.mpr ⟨hA,fun h => hno (Or.inl h)⟩))
    · exact List.mem_append.mpr (Or.inr (mem_misses.mpr ⟨hB,fun d hd ha => hno (Or.inr ⟨d,hd,ha⟩)⟩))
  have hle := List.Nodup.length_le_of_subset (cut_nodup hv _) hsub
  change (uncovered G V D).length≤(A'++M).length at hle
  simp only [List.length_append] at hle
  have hA := (difference_partition hd hn.1 hDA).length_eq
  change (D++A').length=A.length at hA
  simp only [List.length_append] at hA
  have hlen := h.perm.length_eq
  simp only [List.length_append] at hlen
  change M.length+V.length≤2*D.length+B.length at hmiss
  omega

theorem whole_side_cover {G : Graph α} {V A B C : List α} (hv : V.Nodup) (h : Bipartition G V A B)
    (hCA : C⊆A) (hcover : ∀ b∈B, ∃ c∈C, G.adj c b) :
    IsCover G V A ∧ (uncovered G V A).length=0 := by
  refine ⟨⟨(List.nodup_append.mp (h.perm.nodup hv)).1,fun _ ha =>
    h.perm.mem_iff.mpr (List.mem_append.mpr (Or.inl ha)),h.independentA⟩,?_⟩
  have hs : uncovered G V A ⊆ ([] : List α) := by
    intro x hx
    obtain ⟨hxV,hno⟩ := mem_uncovered.mp hx
    rcases List.mem_append.mp (h.perm.mem_iff.mp hxV) with hA | hB
    · exact False.elim (hno (Or.inl hA))
    · obtain ⟨c,hc,ha⟩ := hcover x hB
      exact False.elim (hno (Or.inr ⟨c,hCA hc,ha⟩))
  have hle := List.Nodup.length_le_of_subset (cut_nodup hv _) hs
  change (uncovered G V A).length ≤ ([] : List α).length at hle
  simp only [List.length_nil] at hle
  omega

theorem choose_large_side {G : Graph α} {V A B C : List α} (hv : V.Nodup) (h : Bipartition G V A B)
    (hc : C.Nodup) (hCA : C⊆A) (hcover : ∀ b∈B, ∃ c∈C, G.adj c b)
    {k t : Nat} (hkt : V.length=2*k+t) (h2 : t≤2*k) (h3 : 2*t≤3*k+2)
    (ha : k≤A.length) (hb : t≤B.length) (hsmall : 3*C.length≤2*B.length) :
    ∃ D, IsCover G V D ∧ D.length=k ∧ (uncovered G V D).length≤D.length := by
  have hn := List.nodup_append.mp (h.perm.nodup hv)
  obtain ⟨D,hDn,hDA,hDl,hmiss⟩ := side_coverage hn.1 hn.2.1 hc hCA hcover ha
  have hmiss' : (misses G B D).length+V.length≤2*D.length+B.length := by
    rcases hmiss with h1 | h2'
    · omega
    · omega
  obtain ⟨hDc,hDU⟩ := partial_from_side hv h hDn hDA hmiss'
  exact ⟨D,hDc,hDl,hDU⟩

theorem choose_small_side {G : Graph α} {V A B C : List α} (hv : V.Nodup) (h : Bipartition G V A B)
    (hCA : C⊆A) (hcover : ∀ b∈B, ∃ c∈C, G.adj c b)
    {k t : Nat} (hkt : V.length=2*k+t) (h2 : t≤2*k)
    (h7 : 2*V.length≤7*k+2) (ha : k≤A.length) (hsmall : A.length<t) :
    ∃ D, IsCover G V D ∧ D.length=k ∧ (uncovered G V D).length≤D.length := by
  have hn := List.nodup_append.mp (h.perm.nodup hv)
  have hlen := h.perm.length_eq
  simp only [List.length_append] at hlen
  obtain ⟨D,hDn,hDA,hDl,hmiss⟩ := side_coverage hn.1 hn.2.1 hn.1 (fun _ h => h)
    (fun b hb => by obtain ⟨c,hc,he⟩ := hcover b hb; exact ⟨c,hCA hc,he⟩) ha
  have hmiss' : (misses G B D).length+V.length≤2*D.length+B.length := by
    rcases hmiss with h1 | h2'
    · omega
    · omega
  obtain ⟨hDc,hDU⟩ := partial_from_side hv h hDn hDA hmiss'
  exact ⟨D,hDc,hDl,hDU⟩

-- The total-domination theorem of Cockayne--Dawes--Hedetniemi is the
-- explicit external input.  Everything after that input is checked here.
theorem partial_cover_bound {G : Graph α} {V A B S : List α} (hv : V.Nodup)
    (h : Bipartition G V A B) (ht : TotalDominating G V S)
    (htbound : 3*S.length≤2*V.length) {k t : Nat}
    (hkt : V.length=2*k+t) (h2 : t≤2*k) (h3 : 2*t≤3*k+2)
    (h7 : 2*V.length≤7*k+2) :
    ∃ D, IsCover G V D ∧ D.length≤k ∧ (uncovered G V D).length≤D.length := by
  classical
  obtain ⟨C,E,hCn,hEn,hCA,hEB,hCE,hCcover,hEcover⟩ := total_split h ht
  by_cases ha : A.length≤k
  · obtain ⟨hAc,hAu⟩ := whole_side_cover hv h hCA hCcover
    exact ⟨A,hAc,ha,by omega⟩
  · by_cases hb : B.length≤k
    · obtain ⟨hBc,hBu⟩ := whole_side_cover hv h.swap hEB hEcover
      exact ⟨B,hBc,hb,by omega⟩
    · by_cases hAt : A.length<t
      · obtain ⟨D,hDc,hDl,hDU⟩ := choose_small_side hv h hCA hCcover hkt h2 h7 (by omega) hAt
        exact ⟨D,hDc,by omega,hDU⟩
      · by_cases hBt : B.length<t
        · obtain ⟨D,hDc,hDl,hDU⟩ := choose_small_side hv h.swap hEB hEcover hkt h2 h7 (by omega) hBt
          exact ⟨D,hDc,by omega,hDU⟩
        · have hlen := h.perm.length_eq
          simp only [List.length_append] at hlen
          by_cases hC : 3*C.length≤2*B.length
          · obtain ⟨D,hDc,hDl,hDU⟩ := choose_large_side hv h hCn hCA hCcover hkt h2 h3 (by omega) (by omega) hC
            exact ⟨D,hDc,by omega,hDU⟩
          · have hE : 3*E.length≤2*A.length := by omega
            obtain ⟨D,hDc,hDl,hDU⟩ := choose_large_side hv h.swap hEn hEB hEcover hkt h2 h3 (by omega) (by omega) hE
            exact ⟨D,hDc,by omega,hDU⟩

-- Exact arithmetic (including all boundary values n=8,10).
theorem bound_arithmetic (n : Nat) (hn : 8≤n) (hev : n%2=0) :
    let k := (2*n+4)/7
    let t := n-2*k
    2≤k ∧ 2*k+4≤n ∧ n=2*k+t ∧ t≤2*k ∧ 2*t≤3*k+2 ∧ 2*n≤7*k+2 := by
  dsimp
  omega

-- All new upper-bound steps for the exact original theorem, with the
-- classical 2n/3 total domination bound supplied as a hypothesis.
theorem sharp_upper {G : Graph α} (sp : Sparse G) {V A B S : List α}
    (hv : V.Nodup) (h : Bipartition G V A B) (ht : TotalDominating G V S)
    (htbound : 3*S.length≤2*V.length) (hn : 8≤V.length) (hev : V.length%2=0)
    (hnu : ¬∃ z, Universal G V z) : CanAugment G V ((2*V.length+4)/7) := by
  obtain ⟨hk,hs,hkt,h2,h3,h7⟩ := bound_arithmetic V.length hn hev
  obtain ⟨D,hDc,hDl,hDU⟩ := partial_cover_bound hv h ht htbound hkt h2 h3 h7
  exact completion sp hv hDc hev hk hs hDl hDU hnu


-- Cardinality bound for domination by bounded-capacity centres.
def AugCovers (G : Graph α) (m : α → α) (d x : α) : Prop :=
  x=d ∨ G.adj d x ∨ m d=x

theorem aug_covers_exists {G : Graph α} {V D : List α} {m : α→α}
    (ha : AugIndependentDominating G V D m) {x : α} (hx : x∈V) :
    ∃ d∈D, AugCovers G m d x := by
  rcases ha.2.2.2.2 x hx with hd | ⟨d,hd,he⟩
  · rcases hd with hd | ⟨d,hd,he⟩
    · exact ⟨x,hd,Or.inl rfl⟩
    · exact ⟨d,hd,Or.inr (Or.inl he)⟩
  · exact ⟨d,hd,Or.inr (Or.inr he)⟩

theorem flatMap_length_bound (D : List α) (f : α→List α) (c : Nat)
    (hb : ∀ d∈D, (f d).length≤c) : (D.flatMap f).length≤c*D.length := by
  induction D with
  | nil => simp
  | cons d D ih =>
    have h1 := hb d (by simp)
    have h2 := ih (fun d hd => hb d (by simp [hd]))
    simp only [List.flatMap_cons,List.length_append,List.length_cons,Nat.mul_succ]
    omega

theorem cover_capacity {G : Graph α} {W D : List α} {m : α→α} (hw : W.Nodup)
    {c : Nat} (hcover : ∀ x∈W, ∃ d∈D, AugCovers G m d x)
    (hb : ∀ d∈D, (cut W (AugCovers G m d)).length≤c) : W.length≤c*D.length := by
  have hs : W⊆D.flatMap (fun d => cut W (AugCovers G m d)) := by
    intro x hx
    obtain ⟨d,hd,hda⟩ := hcover x hx
    exact List.mem_flatMap.mpr ⟨d,hd,mem_cut.mpr ⟨hx,hda⟩⟩
  exact Nat.le_trans (List.Nodup.length_le_of_subset hw hs) (flatMap_length_bound D _ c hb)

theorem capacity_two {G : Graph α} {W : List α} {m : α→α} (hw : W.Nodup)
    {d : α} (hn : ∀ x∈W, ¬ G.adj d x) :
    (cut W (AugCovers G m d)).length≤2 := by
  have hs : cut W (AugCovers G m d) ⊆ [d,m d] := by
    intro x hx
    obtain ⟨hx,hd⟩ := mem_cut.mp hx
    rcases hd with rfl | ha | he
    · simp
    · exact False.elim (hn x hx ha)
    · simp [he]
  have h := List.Nodup.length_le_of_subset (cut_nodup hw _) hs
  simpa using h

theorem capacity_three {G : Graph α} {W : List α} {m : α→α} (hw : W.Nodup)
    {d a : α} (hn : ∀ x∈W, G.adj d x → x=a) :
    (cut W (AugCovers G m d)).length≤3 := by
  have hs : cut W (AugCovers G m d) ⊆ [d,m d,a] := by
    intro x hx
    obtain ⟨hx,hd⟩ := mem_cut.mp hx
    rcases hd with rfl | ha | he
    · simp
    · simp [hn x hx ha]
    · simp [he]
  have h := List.Nodup.length_le_of_subset (cut_nodup hw _) hs
  simpa using h

theorem selected_not_hit_by_pivot {G : Graph α} {V D : List α} {m : α→α}
    (hp : Perfect G V m) (ha : AugIndependentDominating G V D m) {v d : α}
    (hv : v∈D) (hd : d∈D) (hne : d≠v) : ¬ AugCovers G m v d := by
  rintro (he | he | he)
  · exact hne he
  · exact ha.2.2.1 v hv d hd he
  · exact ha.2.2.2.1 v hv (he ▸ hd)

theorem cover_without_pivot [DecidableEq α] {G : Graph α} {V D W : List α} {m : α→α}
    (ha : AugIndependentDominating G V D m) {v : α} (hv : v∈D)
    (hW : W⊆V) (hn : ∀ x∈W, ¬ AugCovers G m v x) :
    ∀ x∈W, ∃ d∈D.erase v, AugCovers G m d x := by
  classical
  intro x hx
  obtain ⟨d,hd,hda⟩ := aug_covers_exists ha (hW hx)
  have hne : d≠v := fun he => hn x hx (he ▸ hda)
  exact ⟨d,(List.Nodup.mem_erase_iff ha.1).mpr ⟨hne,hd⟩,hda⟩

-- Concrete double-hub tree: hub 0 joined to hub 1 and p internal arm
-- vertices 2,...,p+1; arm i is joined to i+p; hub 1 has l leaves.
def HubForward (p l x y : Nat) : Prop :=
  (x=0 ∧ (y=1 ∨ (2≤y ∧ y<p+2))) ∨
  (2≤x ∧ x<p+2 ∧ y=x+p) ∨
  (x=1 ∧ 2*p+2≤y ∧ y<2*p+l+2)

def hubGraph (p l : Nat) : Graph Nat where
  adj x y := HubForward p l x y ∨ HubForward p l y x
  symm := fun h => h.elim Or.inr Or.inl
  loopless := by intro x h; unfold HubForward at h; omega

@[simp] theorem hub_adj (p l x y : Nat) : (hubGraph p l).adj x y ↔
    HubForward p l x y ∨ HubForward p l y x := Iff.rfl

theorem hub_edge_bounds {p l x y : Nat} (h : (hubGraph p l).adj x y) :
    x<2*p+l+2 ∧ y<2*p+l+2 := by
  simp only [hub_adj,HubForward] at h
  omega

theorem hub_parent_unique {p l x y z : Nat} (hx : x<y) (hz : z<y)
    (hxy : (hubGraph p l).adj x y) (hzy : (hubGraph p l).adj z y) : x=z := by
  simp only [hub_adj,HubForward] at hxy hzy
  omega

theorem hub_parent_exists (p l y : Nat) (hy0 : 0<y) (hy : y<2*p+l+2) :
    ∃ x, x<y ∧ (hubGraph p l).adj x y := by
  by_cases h : y<p+2
  · refine ⟨0,hy0,Or.inl (Or.inl ⟨rfl,?_⟩)⟩
    by_cases he : y=1
    · exact Or.inl he
    · exact Or.inr ⟨by omega,h⟩
  · by_cases h' : y<2*p+2
    · exact ⟨y-p,by omega,Or.inl (Or.inr (Or.inl ⟨by omega,by omega,by omega⟩))⟩
    · exact ⟨1,by omega,Or.inl (Or.inr (Or.inr ⟨rfl,by omega,hy⟩))⟩

theorem increasing_sparse {G : Graph Nat} (hp : ∀ {x y z}, x<y → z<y → G.adj x y → G.adj z y → x=z) : Sparse G := by
  have hne : ∀ {x y}, G.adj x y → x≠y := by
    intro x y he h; subst y; exact G.loopless x he
  constructor
  · intro x y z hxy hyz hzx
    have hxy' := hne hxy
    have hyz' := hne hyz
    have hzx' := hne hzx
    by_cases h : y<x ∧ z<x
    · exact hyz' (hp h.1 h.2 (G.symm hxy) hzx)
    · by_cases h' : x<y ∧ z<y
      · exact (Ne.symm hzx') (hp h'.1 h'.2 hxy (G.symm hyz))
      · exact hxy' (hp (by omega) (by omega) (G.symm hzx) hyz)
  · intro x y z w hxy hzw hxz hyz hxw hyw
    have hxz' := hne hxz
    have hyz' := hne hyz
    have hxw' := hne hxw
    have hyw' := hne hyw
    by_cases h1 : y<x ∧ z<x ∧ w<x
    · exact hzw (hp h1.2.1 h1.2.2 (G.symm hxz) (G.symm hxw))
    · by_cases h2 : x<y ∧ z<y ∧ w<y
      · exact hzw (hp h2.2.1 h2.2.2 (G.symm hyz) (G.symm hyw))
      · by_cases h3 : x<z ∧ y<z ∧ w<z
        · exact hxy (hp h3.1 h3.2.1 hxz hyz)
        · exact hxy (hp (by omega) (by omega) hxw hyw)

theorem hub_sparse (p l : Nat) : Sparse (hubGraph p l) :=
  increasing_sparse (fun h1 h2 h3 h4 => hub_parent_unique h1 h2 h3 h4)

theorem mem_interval {x a b : Nat} : x∈List.range' a b ↔ a≤x ∧ x<a+b := by
  rw [List.mem_range']
  constructor
  · rintro ⟨i,hi,he⟩; omega
  · rintro ⟨h1,h2⟩; exact ⟨x-a,by omega,by omega⟩

def hubV (p l : Nat) := List.range (2*p+l+2)
def hubOuter (p l : Nat) := List.range' (p+2) (p+l)
def hubArms (p : Nat) := List.range' 2 (2*p)
def hubNonhubs (p l : Nat) := List.range' 2 (2*p+l)

theorem hub_outer_independent (p l : Nat) : Independent (hubGraph p l) (hubOuter p l) := by
  intro x hx y hy ha
  rw [hubOuter,mem_interval] at hx hy
  simp only [hub_adj,HubForward] at ha
  omega

theorem hub_nonhub_neighbor {p l d x : Nat} (hd : 2≤d) (hx : 2≤x)
    (ha : (hubGraph p l).adj d x) : x=(if d<p+2 then d+p else d-p) := by
  simp only [hub_adj,HubForward] at ha
  split <;> omega

theorem hub_not_universal {p l : Nat} (hp : 1≤p) : ¬∃ z, Universal (hubGraph p l) (hubV p l) z := by
  rintro ⟨z,hz,hall⟩
  have h0 : 0∈hubV p l := by simp [hubV]
  have h1 : 1∈hubV p l := by simp [hubV]
  have h01 : (hubGraph p l).adj 0 1 := by simp [HubForward]
  by_cases h : z=0
  · subst z
    have hmem : p+2∈hubV p l := by simp [hubV]; omega
    have ha := hall (p+2) hmem (by omega)
    simp only [hub_adj,HubForward] at ha
    omega
  · by_cases h' : z=1
    · subst z
      have hmem : 2∈hubV p l := by simp [hubV]; omega
      have ha := hall 2 hmem (by omega)
      simp only [hub_adj,HubForward] at ha
      omega
    · exact (hub_sparse p l).noTriangle (hall 0 h0 (Ne.symm h)) h01 ((hubGraph p l).symm (hall 1 h1 (Ne.symm h')))

-- In the first pivot case, the residual consists of outer arm vertices
-- and leaves at hub 1, with at most one deletion by the added matching.
theorem hub_v_case {p l : Nat} {D : List Nat} {m : Nat→Nat}
    (hp : Perfect (hubGraph p l) (hubV p l) m)
    (ha : AugIndependentDominating (hubGraph p l) (hubV p l) D m) (hv : 0∈D) :
    p+l+1≤2*D.length := by
  let E := D.erase 0
  let W := (hubOuter p l).erase (m 0)
  have hWn : W.Nodup := (List.nodup_range' 1).erase _
  have hW : W⊆hubV p l := by
    intro x hx
    have hm := List.mem_of_mem_erase hx
    change x∈hubOuter p l at hm
    rw [hubOuter,mem_interval] at hm
    rw [hubV,List.mem_range]
    omega
  have hWout : ∀ x∈W, ¬ AugCovers (hubGraph p l) m 0 x := by
    intro x hx he
    obtain ⟨hn,hm⟩ := (List.Nodup.mem_erase_iff (List.nodup_range' 1)).mp hx
    change x∈hubOuter p l at hm
    rw [hubOuter,mem_interval] at hm
    rcases he with he | he | he
    · omega
    · simp only [hub_adj,HubForward] at he; omega
    · exact hn he.symm
  have hEout : E⊆W := by
    intro d hd
    obtain ⟨hne,hD⟩ := (List.Nodup.mem_erase_iff ha.1).mp hd
    have hnot := selected_not_hit_by_pivot hp ha hv hD hne
    have hdV := ha.2.1 hD
    rw [hubV,List.mem_range] at hdV
    have hno : ¬ (hubGraph p l).adj 0 d := fun he => hnot (Or.inr (Or.inl he))
    simp only [hub_adj,HubForward] at hno
    have hout : d∈hubOuter p l := by
      change d≠0 at hne
      rw [hubOuter,mem_interval]
      refine ⟨?_,by omega⟩
      by_cases h : d=1
      · exact False.elim (hno (Or.inl (Or.inl ⟨True.intro,Or.inl h⟩)))
      · by_cases h' : p+2≤d
        · exact h'
        · exact False.elim (hno (Or.inl (Or.inl ⟨True.intro,Or.inr ⟨by omega,by omega⟩⟩)))
    have hmatch : d≠m 0 := fun he => hnot (Or.inr (Or.inr he.symm))
    exact (List.Nodup.mem_erase_iff (List.nodup_range' 1)).mpr ⟨hmatch,hout⟩
  have hcap : W.length≤2*E.length := cover_capacity (G := hubGraph p l) (m := m) (D := E) hWn (cover_without_pivot ha hv hW hWout) (by
    intro d hd
    apply capacity_two (m := m) hWn
    intro x hx
    exact hub_outer_independent p l d (List.mem_of_mem_erase (hEout hd)) x (List.mem_of_mem_erase hx))
  have hbase : (hubOuter p l).length≤W.length+1 := by
    by_cases h : m 0∈hubOuter p l
    · have hlen := List.length_erase_of_mem h
      change W.length=(hubOuter p l).length-1 at hlen
      omega
    · have hs : hubOuter p l⊆W := by
        intro x hx
        exact (List.Nodup.mem_erase_iff (List.nodup_range' 1)).mpr ⟨fun he => h (he ▸ hx),hx⟩
      have hlen := List.Nodup.length_le_of_subset (List.nodup_range' 1) hs
      change (hubOuter p l).length≤W.length at hlen
      omega
  have he := (List.perm_cons_erase hv).length_eq
  change D.length=E.length+1 at he
  simp only [hubOuter,List.length_range'] at hbase
  omega

theorem hub_w_case {p l : Nat} {D : List Nat} {m : Nat→Nat}
    (hp : Perfect (hubGraph p l) (hubV p l) m)
    (ha : AugIndependentDominating (hubGraph p l) (hubV p l) D m) (hv : 1∈D) :
    2*p+2≤3*D.length := by
  let E := D.erase 1
  let W := (hubArms p).erase (m 1)
  have hWn : W.Nodup := (List.nodup_range' 1).erase _
  have hW : W⊆hubV p l := by
    intro x hx
    have hm := List.mem_of_mem_erase hx
    change x∈hubArms p at hm
    rw [hubArms,mem_interval] at hm
    rw [hubV,List.mem_range]
    omega
  have hWout : ∀ x∈W, ¬ AugCovers (hubGraph p l) m 1 x := by
    intro x hx he
    obtain ⟨hn,hm⟩ := (List.Nodup.mem_erase_iff (List.nodup_range' 1)).mp hx
    change x∈hubArms p at hm
    rw [hubArms,mem_interval] at hm
    rcases he with he | he | he
    · omega
    · simp only [hub_adj,HubForward] at he; omega
    · exact hn he.symm
  have hEout : E⊆W := by
    intro d hd
    obtain ⟨hne,hD⟩ := (List.Nodup.mem_erase_iff ha.1).mp hd
    have hnot := selected_not_hit_by_pivot hp ha hv hD hne
    have hdV := ha.2.1 hD
    rw [hubV,List.mem_range] at hdV
    have hno : ¬ (hubGraph p l).adj 1 d := fun he => hnot (Or.inr (Or.inl he))
    simp only [hub_adj,HubForward] at hno
    have hout : d∈hubArms p := by
      change d≠1 at hne
      rw [hubArms,mem_interval]
      have hd0 : d≠0 := by
        intro he
        apply hno
        exact Or.inr (Or.inl ⟨he,Or.inl True.intro⟩)
      refine ⟨by omega,?_⟩
      by_cases h : d<2*p+2
      · omega
      · exact False.elim (hno (Or.inl (Or.inr (Or.inr ⟨True.intro,by omega,hdV⟩))))
    have hmatch : d≠m 1 := fun he => hnot (Or.inr (Or.inr he.symm))
    exact (List.Nodup.mem_erase_iff (List.nodup_range' 1)).mpr ⟨hmatch,hout⟩
  have hcap : W.length≤3*E.length := cover_capacity (G := hubGraph p l) (m := m) (D := E) hWn (cover_without_pivot ha hv hW hWout) (by
    intro d hd
    have hdm := List.mem_of_mem_erase (hEout hd)
    rw [hubArms,mem_interval] at hdm
    apply capacity_three (m := m) (a := if d<p+2 then d+p else d-p) hWn
    intro x hx he
    have hxm := List.mem_of_mem_erase hx
    rw [hubArms,mem_interval] at hxm
    exact hub_nonhub_neighbor hdm.1 hxm.1 he)
  have hbase : (hubArms p).length≤W.length+1 := by
    by_cases h : m 1∈hubArms p
    · have hlen := List.length_erase_of_mem h
      change W.length=(hubArms p).length-1 at hlen
      omega
    · have hs : hubArms p⊆W := by
        intro x hx
        exact (List.Nodup.mem_erase_iff (List.nodup_range' 1)).mpr ⟨fun he => h (he ▸ hx),hx⟩
      have hlen := List.Nodup.length_le_of_subset (List.nodup_range' 1) hs
      change (hubArms p).length≤W.length at hlen
      omega
  have he := (List.perm_cons_erase hv).length_eq
  change D.length=E.length+1 at he
  simp only [hubArms,List.length_range'] at hbase
  omega

theorem hub_no_pivot_case {p l : Nat} {D : List Nat} {m : Nat→Nat}
    (ha : AugIndependentDominating (hubGraph p l) (hubV p l) D m)
    (h0 : 0∉D) (h1 : 1∉D) : 2*p+l≤3*D.length := by
  let W := hubNonhubs p l
  have hWn : W.Nodup := List.nodup_range' 1
  have hW : W⊆hubV p l := by
    intro x hx
    change x∈hubNonhubs p l at hx
    rw [hubNonhubs,mem_interval] at hx
    rw [hubV,List.mem_range]
    omega
  have hD : D⊆W := by
    intro d hd
    have hdV := ha.2.1 hd
    have hd0 : d≠0 := fun he => h0 (he ▸ hd)
    have hd1 : d≠1 := fun he => h1 (he ▸ hd)
    rw [hubV,List.mem_range] at hdV
    change d∈hubNonhubs p l
    rw [hubNonhubs,mem_interval]
    omega
  have hcap : W.length≤3*D.length := cover_capacity (G := hubGraph p l) (m := m) (D := D) hWn (fun x hx => aug_covers_exists ha (hW hx)) (by
    intro d hd
    have hdm := hD hd
    change d∈hubNonhubs p l at hdm
    rw [hubNonhubs,mem_interval] at hdm
    apply capacity_three (m := m) (a := if d<p+2 then d+p else d-p) hWn
    intro x hx he
    change x∈hubNonhubs p l at hx
    rw [hubNonhubs,mem_interval] at hx
    exact hub_nonhub_neighbor hdm.1 hx.1 he)
  simpa [W,hubNonhubs] using hcap

theorem sharp_lower_arithmetic (n : Nat) (hn : 4≤n) (hev : n%2=0) :
    let k := (2*n+4)/7
    let p := max 1 ((3*k-3)/2)
    let l := n-2*p-2
    1≤p ∧ n=2*p+l+2 ∧ 3*k≤n ∧ p+2*k≤n ∧ 3*k≤2*p+4 := by
  dsimp
  simp only [Nat.max_def]
  split <;> omega

theorem hub_lower (p l k : Nat) (hn : 3*k≤2*p+l+2)
    (h1 : p+2*k≤2*p+l+2) (h2 : 3*k≤2*p+4)
    {D : List Nat} {m : Nat→Nat}
    (hp : Perfect (hubGraph p l) (hubV p l) m)
    (ha : AugIndependentDominating (hubGraph p l) (hubV p l) D m) : k≤D.length := by
  by_cases h0 : 0∈D
  · have h := hub_v_case hp ha h0
    omega
  · by_cases hw : 1∈D
    · have h := hub_w_case hp ha hw
      omega
    · have h := hub_no_pivot_case ha h0 hw
      omega


-- A finite rooted tree in parent/depth form.  Every nonroot has its
-- specified earlier parent, and every original edge within V is a
-- parent edge.  This is equivalent to a finite connected acyclic graph
-- after choosing a root and orienting its unique paths to the root.
structure RootedTree (G : Graph α) (V : List α) (r : α) (p : α→α) (dep : α→Nat) : Prop where
  root_mem : r∈V
  root_depth : dep r=0
  positive : ∀ x∈V, x≠r → 0<dep x
  parent : ∀ x∈V, x≠r → p x∈V ∧ dep (p x)+1=dep x ∧ G.adj (p x) x
  edge_parent : ∀ x∈V, ∀ y∈V, G.adj x y → (x≠r ∧ p x=y) ∨ (y≠r ∧ p y=x)

def ClosedGraph (G : Graph α) (V : List α) : Prop :=
  ∀ x y, G.adj x y → x∈V ∧ y∈V

theorem root_of_depth_zero {G : Graph α} {V : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) {x : α} (hx : x∈V) (hd : dep x=0) : x=r := by
  classical
  by_cases h : x=r
  · exact h
  · have hp := ht.positive x hx h; omega

theorem rooted_bipartite {G : Graph α} {V : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) : ∃ A B, Bipartition G V A B := by
  let A := cut V (fun x => dep x % 2=0)
  let B := cut V (fun x => ¬dep x % 2=0)
  refine ⟨A,B,(partition_cut V (fun x => dep x % 2=0)).symm,?_,?_⟩
  · intro x hx y hy he
    obtain ⟨hxV,hxp⟩ := mem_cut.mp hx
    obtain ⟨hyV,hyp⟩ := mem_cut.mp hy
    rcases ht.edge_parent x hxV y hyV he with ⟨hn,heq⟩ | ⟨hn,heq⟩
    · have h := (ht.parent x hxV hn).2.1; rw [heq] at h; omega
    · have h := (ht.parent y hyV hn).2.1; rw [heq] at h; omega
  · intro x hx y hy he
    obtain ⟨hxV,hxp⟩ := mem_cut.mp hx
    obtain ⟨hyV,hyp⟩ := mem_cut.mp hy
    rcases ht.edge_parent x hxV y hyV he with ⟨hn,heq⟩ | ⟨hn,heq⟩
    · have h := (ht.parent x hxV hn).2.1; rw [heq] at h; omega
    · have h := (ht.parent y hyV hn).2.1; rw [heq] at h; omega

theorem rooted_lower_neighbor {G : Graph α} {V : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) {x y : α} (hx : x∈V) (hy : y∈V)
    (he : G.adj x y) (hd : dep x≤dep y) : p y=x := by
  rcases ht.edge_parent x hx y hy he with ⟨hn,heq⟩ | ⟨_,heq⟩
  · have h := (ht.parent x hx hn).2.1; rw [heq] at h; omega
  · exact heq

theorem rooted_sparse {G : Graph α} {V : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) (hclosed : ClosedGraph G V) : Sparse G := by
  have hu : ∀ {x y z}, dep x≤dep y → dep z≤dep y → G.adj x y → G.adj z y → x=z := by
    intro x y z hx hz hxy hzy
    obtain ⟨hxV,hyV⟩ := hclosed x y hxy
    obtain ⟨hzV,_⟩ := hclosed z y hzy
    exact (rooted_lower_neighbor ht hxV hyV hxy hx).symm.trans (rooted_lower_neighbor ht hzV hyV hzy hz)
  have hne : ∀ {x y}, G.adj x y → x≠y := by intro x y he h; subst y; exact G.loopless x he
  constructor
  · intro x y z hxy hyz hzx
    by_cases h : dep y≤dep x ∧ dep z≤dep x
    · exact hne hyz (hu h.1 h.2 (G.symm hxy) hzx)
    · by_cases h' : dep x≤dep y ∧ dep z≤dep y
      · exact hne (G.symm hzx) (hu h'.1 h'.2 hxy (G.symm hyz))
      · exact hne hxy (hu (by omega) (by omega) (G.symm hzx) hyz)
  · intro x y z w hxy hzw hxz hyz hxw hyw
    by_cases h1 : dep y≤dep x ∧ dep z≤dep x ∧ dep w≤dep x
    · exact hzw (hu h1.2.1 h1.2.2 (G.symm hxz) (G.symm hxw))
    · by_cases h2 : dep x≤dep y ∧ dep z≤dep y ∧ dep w≤dep y
      · exact hzw (hu h2.2.1 h2.2.2 (G.symm hyz) (G.symm hyw))
      · by_cases h3 : dep x≤dep z ∧ dep y≤dep z ∧ dep w≤dep z
        · exact hxy (hu h3.1 h3.2.1 hxz hyz)
        · exact hxy (hu (by omega) (by omega) hxw hyw)

theorem max_on_nonempty (V : List α) (f : α→Nat) (hn : V≠[]) :
    ∃ v∈V, ∀ x∈V, f x≤f v := by
  classical
  induction V with
  | nil => exact False.elim (hn rfl)
  | cons a V ih =>
    by_cases ht : V=[]
    · subst V
      refine ⟨a,by simp,?_⟩
      intro x hx
      have he : x=a := by simpa using hx
      simpa [he]
    · obtain ⟨b,hb,hmax⟩ := ih ht
      by_cases h : f a≤f b
      · refine ⟨b,by simp [hb],?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact h
        · exact hmax x hx
      · refine ⟨a,by simp,?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact Nat.le_refl _
        · exact Nat.le_trans (hmax x hx) (by omega)

theorem root_in_parent_closed_aux {G : Graph α} {V R : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) (hsub : R⊆V)
    (hparent : ∀ x∈R, x≠r → p x∈R) (n : Nat) :
    ∀ x∈R, dep x=n → r∈R := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro x hx hd
    by_cases h : x=r
    · exact h ▸ hx
    · have hp := ht.parent x (hsub hx) h
      exact ih (dep (p x)) (by omega) (p x) (hparent x hx h) rfl

theorem root_in_parent_closed {G : Graph α} {V R : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) (hsub : R⊆V)
    (hparent : ∀ x∈R, x≠r → p x∈R) {x : α} (hx : x∈R) : r∈R :=
  root_in_parent_closed_aux ht hsub hparent (dep x) x hx rfl

theorem rooted_restrict {G : Graph α} {V R : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) (hsub : R⊆V) (hr : r∈R)
    (hparent : ∀ x∈R, x≠r → p x∈R) : RootedTree G R r p dep :=
  ⟨hr,ht.root_depth,fun x hx hn => ht.positive x (hsub hx) hn,
    fun x hx hn => ⟨hparent x hx hn,(ht.parent x (hsub hx) hn).2⟩,
    fun x hx y hy he => ht.edge_parent x (hsub hx) y (hsub hy) he⟩

theorem rooted_two_adj {G : Graph α} {V : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) (hv : V.Nodup) (hlen : V.length=2)
    {x y : α} (hx : x∈V) (hy : y∈V) (hne : x≠y) : G.adj x y := by
  classical
  have hxy : ∀ z, z∈[x,y] ↔ z∈V := equal_length_subset (by simp [hne]) hv (by
    intro z hz; simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl
    · exact hx
    · exact hy) (by simp [hlen])
  by_cases h : x=r
  · have hyn : y≠r := fun he => hne (h.trans he.symm)
    obtain ⟨hpy,hpd,hpe⟩ := ht.parent y hy hyn
    have hh : p y=x ∨ p y=y := by simpa using (hxy (p y)).mpr hpy
    rcases hh with he | he
    · exact he ▸ hpe
    · rw [he] at hpd; omega
  · obtain ⟨hpx,hpd,hpe⟩ := ht.parent x hx h
    have hh : p x=x ∨ p x=y := by simpa using (hxy (p x)).mpr hpx
    rcases hh with he | he
    · rw [he] at hpd; omega
    · exact G.symm (he ▸ hpe)

-- A deepest grandparent gives a height-two terminal subtree.  Its
-- root and its nonleaf children totally dominate it, within 2/3 of
-- its order.  Removing it preserves the rooted tree on the remainder.
theorem deepest_cluster {G : Graph α} {V : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) (hv : V.Nodup) {v : α} (hV : v∈V)
    (hdeep : 2≤dep v) (hmax : ∀ x∈V, dep x≤dep v) :
    ∃ C R S w, V.Perm (C++R) ∧ C.Nodup ∧ R.Nodup ∧
      TotalDominating G C S ∧ 3*S.length≤2*C.length ∧ w∈S ∧ 3≤C.length ∧
      (∀ x∈R, x≠r → p x∈R) ∧
      (R≠[] → r∈R ∧ w≠r ∧ p w∈R ∧ G.adj w (p w)) := by
  classical
  have hvn : v≠r := fun h => by rw [h,ht.root_depth] at hdeep; omega
  obtain ⟨hpv,hdpv,hepv⟩ := ht.parent v hV hvn
  have hpvn : p v≠r := fun h => by rw [h,ht.root_depth] at hdpv; omega
  obtain ⟨hppv,hdppv,heppv⟩ := ht.parent (p v) hpv hpvn
  let w := p (p v)
  let X := cut V (fun x => x≠r ∧ p x=w)
  let Y := cut V (fun y => y≠r ∧ p y∈X)
  let C := w::(X++Y)
  let R := cut V (fun x => x∉C)
  let Z := cut X (fun x => ∃ y∈Y, p y=x)
  let S := w::Z
  have hwV : w∈V := hppv
  have hwd : dep w+2=dep v := by change dep w+1=dep (p v) at hdppv; omega
  have hXd : ∀ x∈X, dep x=dep w+1 := by
    intro x hx
    obtain ⟨hxV,hxn,hpx⟩ := mem_cut.mp hx
    have h := (ht.parent x hxV hxn).2.1
    rw [hpx] at h; omega
  have hYd : ∀ y∈Y, dep y=dep w+2 := by
    intro y hy
    obtain ⟨hyV,hyn,hpy⟩ := mem_cut.mp hy
    have h := (ht.parent y hyV hyn).2.1
    have h' := hXd (p y) hpy
    omega
  have hpvX : p v∈X := mem_cut.mpr ⟨hpv,hpvn,rfl⟩
  have hvY : v∈Y := mem_cut.mpr ⟨hV,hvn,hpvX⟩
  have hpvZ : p v∈Z := mem_cut.mpr ⟨hpvX,v,hvY,rfl⟩
  have hXn : X.Nodup := cut_nodup hv _
  have hYn : Y.Nodup := cut_nodup hv _
  have hZn : Z.Nodup := cut_nodup hXn _
  have hCn : C.Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_,List.nodup_append.mpr ⟨hXn,hYn,?_⟩⟩
    · intro h
      rcases List.mem_append.mp h with h | h
      · have hh := hXd w h; omega
      · have hh := hYd w h; omega
    · intro x hx y hy he
      have h1 := hXd x hx
      have h2 := hYd y hy
      rw [he] at h1; omega
  have hCsub : C⊆V := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hwV
    · rcases List.mem_append.mp hx with hx | hx
      · exact (mem_cut.mp hx).1
      · exact (mem_cut.mp hx).1
  have hRsub : R⊆V := fun _ h => (mem_cut.mp h).1
  have hperm : V.Perm (C++R) := (difference_partition hCn hv hCsub).symm
  have hSn : S.Nodup := List.nodup_cons.mpr ⟨by
    intro h; have hh := hXd w (mem_cut.mp h).1; omega,hZn⟩
  have hSsub : S⊆C := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · simp [C]
    · exact List.mem_cons_of_mem _ (List.mem_append.mpr (Or.inl (mem_cut.mp hx).1))
  have hScover : ∀ x∈C, ∃ d∈S, G.adj d x := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact ⟨p v,List.mem_cons_of_mem _ hpvZ,G.symm heppv⟩
    · rcases List.mem_append.mp hx with hx | hx
      · obtain ⟨hxV,hxn,hpx⟩ := mem_cut.mp hx
        have he := (ht.parent x hxV hxn).2.2
        rw [hpx] at he
        exact ⟨w,by simp [S],he⟩
      · obtain ⟨hxV,hxn,hpx⟩ := mem_cut.mp hx
        have hz : p x∈Z := mem_cut.mpr ⟨hpx,x,hx,rfl⟩
        exact ⟨p x,List.mem_cons_of_mem _ hz,(ht.parent x hxV hxn).2.2⟩
  have hZX : Z.length≤X.length := List.Nodup.length_le_of_subset hZn (fun _ hz => (mem_cut.mp hz).1)
  let f (x : α) := if h : x∈Z then Classical.choose (mem_cut.mp h).2 else x
  have hf : ∀ x∈Z, f x∈Y ∧ p (f x)=x := by
    intro x hx
    simpa [f,hx] using Classical.choose_spec (mem_cut.mp hx).2
  have hfi : ∀ x∈Z, ∀ y∈Z, f x=f y → x=y := by
    intro x hx y hy he
    have h1 := (hf x hx).2
    have h2 := (hf y hy).2
    rw [he,h2] at h1; exact h1.symm
  have hZY : Z.length≤Y.length := by
    have hs : Z.map f⊆Y := by
      intro y hy
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
      exact (hf x hx).1
    have h := List.Nodup.length_le_of_subset (map_nodup_of_inj hZn hfi) hs
    simpa only [List.length_map] using h
  have hZpos : 0<Z.length := List.length_pos_iff.mpr (fun h => by rw [h] at hpvZ; simp at hpvZ)
  have hCsize : 3≤C.length := by simp only [C,List.length_cons,List.length_append]; omega
  have hSbound : 3*S.length≤2*C.length := by simp only [C,S,List.length_cons,List.length_append]; omega
  have hpar : ∀ x∈R, x≠r → p x∈R := by
    intro x hx hxn
    obtain ⟨hxV,hxC⟩ := mem_cut.mp hx
    obtain ⟨hpxV,hpxd,_⟩ := ht.parent x hxV hxn
    refine mem_cut.mpr ⟨hpxV,?_⟩
    intro hpxC
    rcases List.mem_cons.mp hpxC with he | hm
    · exact hxC (List.mem_cons_of_mem _ (List.mem_append.mpr (Or.inl (mem_cut.mpr ⟨hxV,hxn,he⟩))))
    · rcases List.mem_append.mp hm with hm | hm
      · exact hxC (List.mem_cons_of_mem _ (List.mem_append.mpr (Or.inr (mem_cut.mpr ⟨hxV,hxn,hm⟩))))
      · have hh := hYd (p x) hm
        have hmax' := hmax x hxV
        omega
  refine ⟨C,R,S,w,hperm,hCn,cut_nodup hv _,⟨hSn,hSsub,hScover⟩,hSbound,by simp [S],hCsize,hpar,?_⟩
  intro hR
  have hex : ∃ x, x∈R := by
    cases h : R with
    | nil => exact False.elim (hR h)
    | cons x xs => exact ⟨x,by simp [h]⟩
  obtain ⟨x,hx⟩ := hex
  have hrR := root_in_parent_closed ht hRsub hpar hx
  have hwn : w≠r := fun h => (mem_cut.mp hrR).2 (by simp [C,h])
  obtain ⟨hpwV,hpwd,hpwe⟩ := ht.parent w hwV hwn
  have hpwR : p w∈R := by
    refine mem_cut.mpr ⟨hpwV,?_⟩
    intro hm
    rcases List.mem_cons.mp hm with he | he
    · rw [he] at hpwd; omega
    · rcases List.mem_append.mp he with he | he
      · have hh := hXd (p w) he; omega
      · have hh := hYd (p w) he; omega
  exact ⟨hrR,hwn,hpwR,G.symm hpwe⟩

theorem rooted_total_aux {G : Graph α} {r : α} {p : α→α} {dep : α→Nat} (n : Nat) :
    ∀ V, V.length=n → V.Nodup → RootedTree G V r p dep → 3≤V.length →
      ∃ S, TotalDominating G V S ∧ 3*S.length≤2*V.length := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro V hn hv ht hV
    have hne : V≠[] := by intro h; rw [h] at hV; simp at hV
    obtain ⟨v,hvV,hmax⟩ := max_on_nonempty V dep hne
    by_cases hdeep : 2≤dep v
    · obtain ⟨C,R,S,w,hperm,hCn,hRn,hSt,hSb,hwS,hCsize,hpar,hboundary⟩ := deepest_cluster ht hv hvV hdeep hmax
      have hlen := hperm.length_eq
      simp only [List.length_append] at hlen
      have hCsub : C⊆V := fun _ h => hperm.mem_iff.mpr (List.mem_append.mpr (Or.inl h))
      have hRsub : R⊆V := fun _ h => hperm.mem_iff.mpr (List.mem_append.mpr (Or.inr h))
      have hsep := (List.nodup_append.mp (hperm.nodup hv)).2.2
      have hSsub : S⊆V := fun _ h => hCsub (hSt.subset h)
      by_cases hRempty : R=[]
      · refine ⟨S,⟨hSt.nodup,hSsub,?_⟩,by simp [hRempty] at hlen; omega⟩
        intro x hx
        have hm := hperm.mem_iff.mp hx
        rw [hRempty,List.append_nil] at hm
        exact hSt.cover x hm
      · obtain ⟨hrR,hwn,hpwR,hwparent⟩ := hboundary hRempty
        have hRt := rooted_restrict ht hRsub hrR hpar
        by_cases hRsmall : R.length<3
        · have hRpos : 0<R.length := List.length_pos_iff.mpr hRempty
          by_cases hRone : R.length=1
          · have hRall : ∀ x∈R, x=p w := by
              have h := equal_length_subset (A := [p w]) (B := R) (by simp) hRn
                (by
                  intro x hx
                  have he : x=p w := by simpa using hx
                  exact he ▸ hpwR) (by simp [hRone])
              intro x hx; simpa using (h x).mpr hx
            refine ⟨S,⟨hSt.nodup,hSsub,?_⟩,by omega⟩
            intro x hx
            rcases List.mem_append.mp (hperm.mem_iff.mp hx) with hx | hx
            · exact hSt.cover x hx
            · exact ⟨w,hwS,(hRall x hx) ▸ hwparent⟩
          · have hRtwo : R.length=2 := by omega
            let T := p w::S
            have hpn : p w∉S := fun h => hsep (p w) (hSt.subset h) (p w) hpwR rfl
            refine ⟨T,⟨List.nodup_cons.mpr ⟨hpn,hSt.nodup⟩,?_,?_⟩,by simp only [T,List.length_cons]; omega⟩
            · intro x hx
              rcases List.mem_cons.mp hx with rfl | hx
              · exact hRsub hpwR
              · exact hSsub hx
            · intro x hx
              rcases List.mem_append.mp (hperm.mem_iff.mp hx) with hx | hx
              · obtain ⟨d,hd,he⟩ := hSt.cover x hx
                exact ⟨d,List.mem_cons_of_mem _ hd,he⟩
              · by_cases h : x=p w
                · exact ⟨w,List.mem_cons_of_mem _ hwS,h ▸ hwparent⟩
                · exact ⟨p w,by simp [T],rooted_two_adj hRt hRn hRtwo hpwR hx (Ne.symm h)⟩
        · obtain ⟨T,hTt,hTb⟩ := ih R.length (by omega) R rfl hRn hRt (by omega)
          refine ⟨S++T,⟨List.nodup_append.mpr ⟨hSt.nodup,hTt.nodup,?_⟩,?_,?_⟩,by simp only [List.length_append]; omega⟩
          · intro s hs t ht he
            exact hsep s (hSt.subset hs) t (hTt.subset ht) he
          · intro x hx
            rcases List.mem_append.mp hx with hx | hx
            · exact hSsub hx
            · exact hRsub (hTt.subset hx)
          · intro x hx
            rcases List.mem_append.mp (hperm.mem_iff.mp hx) with hx | hx
            · obtain ⟨d,hd,he⟩ := hSt.cover x hx
              exact ⟨d,List.mem_append.mpr (Or.inl hd),he⟩
            · obtain ⟨d,hd,he⟩ := hTt.cover x hx
              exact ⟨d,List.mem_append.mpr (Or.inr hd),he⟩
    · have hex : ∃ x∈V, x≠r := by
        by_cases h : ∃ x∈V, x≠r
        · exact h
        · exfalso
          have hsub : V⊆[r] := by
            intro x hx
            by_cases he : x=r
            · simp [he]
            · exact False.elim (h ⟨x,hx,he⟩)
          have hl := List.Nodup.length_le_of_subset hv hsub
          simp at hl; omega
      obtain ⟨x,hx,hxn⟩ := hex
      have hall : ∀ y∈V, y≠r → G.adj r y := by
        intro y hy hyn
        obtain ⟨hpy,hpd,hpe⟩ := ht.parent y hy hyn
        have hmax' := hmax y hy
        have hzero : dep (p y)=0 := by omega
        have he := root_of_depth_zero ht hpy hzero
        exact he ▸ hpe
      refine ⟨[r,x],⟨by simp [Ne.symm hxn],?_,?_⟩,by simp; omega⟩
      · intro y hy
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hy
        rcases hy with rfl | rfl
        · exact ht.root_mem
        · exact hx
      · intro y hy
        by_cases he : y=r
        · exact ⟨x,by simp,he ▸ G.symm (hall x hx hxn)⟩
        · exact ⟨r,by simp,hall y hy he⟩

-- Self-contained tree total-domination bound, not a postulated axiom.
theorem rooted_total_domination {G : Graph α} {V : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) (hv : V.Nodup) (hV : 3≤V.length) :
    ∃ S, TotalDominating G V S ∧ 3*S.length≤2*V.length :=
  rooted_total_aux V.length V rfl hv ht hV

-- At least one centre of degree >=2 follows already from total domination.
theorem exists_degree_two {G : Graph α} {V S : List α}
    (hv : V.Nodup) (ht : TotalDominating G V S) (hS : 3*S.length≤2*V.length)
    (hn : 3≤V.length) : ∃ v∈V, 2≤degree G V v := by
  classical
  apply Classical.byContradiction
  intro h
  have hsub : V⊆S.flatMap (fun d => cut V (G.adj d)) := by
    intro x hx
    obtain ⟨d,hd,he⟩ := ht.cover x hx
    exact List.mem_flatMap.mpr ⟨d,hd,mem_cut.mpr ⟨hx,he⟩⟩
  have h1 := List.Nodup.length_le_of_subset hv hsub
  have h2 := flatMap_length_bound S (fun d => cut V (G.adj d)) 1
    (fun d hd => by change degree G V d≤1; have hh : ¬2≤degree G V d := fun he => h ⟨d,ht.subset hd,he⟩; omega)
  simp only [Nat.one_mul] at h2
  omega

-- The closed neighbourhood of z in the augmentation has at least deg(z)+2
-- vertices, since its matching edge is a new edge.
theorem pivot_misses_bound {G : Graph α} {V : List α} {m : α→α}
    (hv : V.Nodup) (hm : Perfect G V m) {z : α} (hz : z∈V) :
    let R := cut V (fun x => ¬ AugCovers G m z x)
    R.length+degree G V z+2≤V.length := by
  classical
  dsimp
  let N := cut V (G.adj z)
  let W := cut V (AugCovers G m z)
  have hzN : z∉N := fun h => G.loopless z (mem_cut.mp h).2
  obtain ⟨hmz,hmne,hinv,hmno⟩ := hm z hz
  have hmN : m z∉N := fun h => hmno (mem_cut.mp h).2
  have hnd : (z::m z::N).Nodup := by
    refine List.nodup_cons.mpr ⟨?_,List.nodup_cons.mpr ⟨hmN,cut_nodup hv _⟩⟩
    simp [hmne.symm,hzN]
  have hsub : z::m z::N ⊆ W := by
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | rfl | hx
    · exact mem_cut.mpr ⟨hz,Or.inl rfl⟩
    · exact mem_cut.mpr ⟨hmz,Or.inr (Or.inr rfl)⟩
    · exact mem_cut.mpr ⟨(mem_cut.mp hx).1,Or.inr (Or.inl (mem_cut.mp hx).2)⟩
  have hl := List.Nodup.length_le_of_subset hnd hsub
  simp only [List.length_cons] at hl
  have hpart := (partition_cut V (AugCovers G m z)).length_eq
  simp only [List.length_append] at hpart
  change W.length+(cut V (fun x => ¬ AugCovers G m z x)).length=V.length at hpart
  change (cut V (fun x => ¬ AugCovers G m z x)).length+N.length+2≤V.length
  omega

-- If at most one vertex is outside a pivot's augmented closed
-- neighbourhood, it can itself be added independently.
theorem pivot_augmentation {G : Graph α} {V : List α} {m : α→α}
    (hv : V.Nodup) (hm : Perfect G V m) {z : α} (hz : z∈V) {K : Nat}
    (hK : 1≤K) (hbound : V.length+1≤degree G V z+2+K) (hK2 : K≤2) :
    CanAugment G V K := by
  classical
  let R := cut V (fun x => ¬ AugCovers G m z x)
  have hR : R.length+degree G V z+2≤V.length := pivot_misses_bound hv hm hz
  have hRk : R.length+1≤K := by omega
  by_cases hempty : R=[]
  · refine ⟨[z],m,by simp; omega,hm,by simp,?_,?_,?_,?_⟩
    · intro d hd
      have he : d=z := by simpa using hd
      exact he ▸ hz
    · intro x hx y hy he
      have hx' : x=z := by simpa using hx
      have hy' : y=z := by simpa using hy
      subst x; subst y; exact G.loopless _ he
    · intro d hd
      have he : d=z := by simpa using hd
      subst d
      simpa using (hm z hz).2.1
    · intro x hx
      have hcover : AugCovers G m z x := by
        apply Classical.byContradiction
        intro hn
        have hr : x∈R := mem_cut.mpr ⟨hx,hn⟩
        simp [hempty] at hr
      rcases hcover with rfl | he | he
      · exact Or.inl (Or.inl (by simp))
      · exact Or.inl (Or.inr ⟨z,by simp,he⟩)
      · exact Or.inr ⟨z,by simp,he⟩
  · cases hr : R with
    | nil => exact False.elim (hempty hr)
    | cons w T =>
      have ht : T=[] := List.length_eq_zero_iff.mp (by rw [hr] at hRk; simp at hRk; omega)
      subst T
      have hwR : w∈R := by simp [hr]
      obtain ⟨hw,hwno⟩ := mem_cut.mp hwR
      have hzw : z≠w := fun he => hwno (Or.inl he.symm)
      have hzne : ¬ G.adj z w := fun he => hwno (Or.inr (Or.inl he))
      have hmw : m z≠w := fun he => hwno (Or.inr (Or.inr he))
      have hmzw : m w≠z := by
        intro he
        have hi := (hm w hw).2.2.1
        rw [he] at hi
        exact hmw hi
      have hK' : 2≤K := by rw [hr] at hRk; simp at hRk; omega
      refine ⟨[z,w],m,by simpa using hK',hm,by simp [hzw],?_,?_,?_,?_⟩
      · intro d hd
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hd
        rcases hd with rfl | rfl
        · exact hz
        · exact hw
      · intro x hx y hy he
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hx hy
        rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
        · exact G.loopless _ he
        · exact hzne he
        · exact hzne (G.symm he)
        · exact G.loopless _ he
      · intro d hd
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hd ⊢
        rcases hd with rfl | rfl
        · exact fun h => h.elim (hm _ hz).2.1 hmw
        · exact fun h => h.elim hmzw (hm _ hw).2.1
      · intro x hx
        by_cases h : x=w
        · exact Or.inl (Or.inl (by simp [h]))
        · have hcover : AugCovers G m z x := by
            apply Classical.byContradiction
            intro hn
            have hxR : x∈R := mem_cut.mpr ⟨hx,hn⟩
            simp [hr,h] at hxR
          rcases hcover with rfl | he | he
          · exact Or.inl (Or.inl (by simp))
          · exact Or.inl (Or.inr ⟨z,by simp,he⟩)
          · exact Or.inr ⟨z,by simp,he⟩

-- If every vertex of a list has at least one neighbour in another list,
-- and each vertex there sees at most one of the first list, the first
-- list is no longer than the second.
theorem injection_by_unique_neighbor {G : Graph α} {A B : List α}
    (ha : A.Nodup) (hcover : ∀ a∈A, ∃ b∈B, G.adj b a)
    (huniq : ∀ b∈B, ∀ a∈A, ∀ a'∈A, G.adj b a → G.adj b a' → a=a') :
    A.length≤B.length := by
  classical
  let f (b : α) := if h : ∃ a∈A, G.adj b a then Classical.choose h else b
  have hsub : A⊆B.map f := by
    intro a ha'
    obtain ⟨b,hb,hba⟩ := hcover a ha'
    have he : ∃ x∈A, G.adj b x := ⟨a,ha',hba⟩
    have hf : f b∈A ∧ G.adj b (f b) := by simpa [f,he] using Classical.choose_spec he
    exact List.mem_map.mpr ⟨b,hb,huniq b hb _ hf.1 a ha' hf.2 hba⟩
  simpa only [List.length_map] using List.Nodup.length_le_of_subset ha hsub

-- Small order six, maximum degree two.  The three nonneighbours of a
-- degree-two vertex contain an edge, because the two neighbours have
-- capacity at most one each for covering the three vertices.
theorem six_low_degree {G : Graph α} (sp : Sparse G) {V S : List α}
    (hv : V.Nodup) (ht : TotalDominating G V S) (hn : V.length=6)
    (hmax : ∀ v∈V, degree G V v≤2) {z : α} (hz : z∈V) (hz2 : 2≤degree G V z) :
    CanAugment G V 2 := by
  classical
  let Q := cut V (G.adj z)
  let U := cut V (fun x => x≠z ∧ ¬ G.adj z x)
  have hQ : Q.length=2 := by change degree G V z=2; have hh := hmax z hz; omega
  have hQn := cut_nodup hv (G.adj z)
  have hUn := cut_nodup hv (fun x => x≠z ∧ ¬ G.adj z x)
  have hpart : V.Perm (z::(Q++U)) := by
    apply perm_from_mem hv
    · apply List.nodup_cons.mpr
      refine ⟨?_,List.nodup_append.mpr ⟨hQn,hUn,?_⟩⟩
      · intro h
        rcases List.mem_append.mp h with h | h
        · exact G.loopless z (mem_cut.mp h).2
        · exact (mem_cut.mp h).2.1 rfl
      · intro q hq u hu he
        subst u
        exact (mem_cut.mp hu).2.2 (mem_cut.mp hq).2
    · intro x
      simp only [List.mem_cons,List.mem_append,Q,U,mem_cut]
      constructor
      · intro hx
        by_cases h : x=z
        · exact Or.inl h
        · by_cases he : G.adj z x
          · exact Or.inr (Or.inl ⟨hx,he⟩)
          · exact Or.inr (Or.inr ⟨hx,h,he⟩)
      · rintro (rfl | ⟨hx,_⟩ | ⟨hx,_⟩)
        · exact hz
        · exact hx
        · exact hx
  have hlen := hpart.length_eq
  simp only [List.length_cons,List.length_append] at hlen
  have hU : U.length=3 := by omega
  have hex : ∃ a∈U, ∃ b∈U, G.adj a b := by
    apply Classical.byContradiction
    intro hno
    have hcover : ∀ a∈U, ∃ b∈Q, G.adj b a := by
      intro a ha
      obtain ⟨b,hb,hba⟩ := ht.cover a (mem_cut.mp ha).1
      have hbV := ht.subset hb
      have hh := hpart.mem_iff.mp hbV
      simp only [List.mem_cons,List.mem_append] at hh
      rcases hh with rfl | hq | hu
      · exact False.elim ((mem_cut.mp ha).2.2 hba)
      · exact ⟨b,hq,hba⟩
      · exact False.elim (hno ⟨b,hu,a,ha,hba⟩)
    have huniq : ∀ b∈Q, ∀ a∈U, ∀ a'∈U, G.adj b a → G.adj b a' → a=a' := by
      intro b hb a ha a' ha' hba hba'
      apply Classical.byContradiction
      intro hn'
      have hzn : z≠a := (mem_cut.mp ha).2.1.symm
      have hzn' : z≠a' := (mem_cut.mp ha').2.1.symm
      have hnd : ([z,a,a'] : List α).Nodup := by simp [hzn,hzn',hn']
      have hsub : ([z,a,a'] : List α)⊆V := by
        intro x hx
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hx
        rcases hx with rfl | rfl | rfl
        · exact hz
        · exact (mem_cut.mp ha).1
        · exact (mem_cut.mp ha').1
      have hall : ∀ x∈([z,a,a'] : List α), G.adj b x := by
        intro x hx
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hx
        rcases hx with rfl | rfl | rfl
        · exact G.symm (mem_cut.mp hb).2
        · exact hba
        · exact hba'
      have hh := degree_ge hnd hsub hall
      have hm := hmax b (mem_cut.mp hb).1
      simp at hh; omega
    have hh := injection_by_unique_neighbor hUn hcover huniq
    change U.length≤Q.length at hh
    omega
  obtain ⟨a,ha,b,hb,hab⟩ := hex
  have hane : a≠b := fun he => G.loopless a (he.symm ▸ hab)
  have hwex : ∃ w∈U, w≠a ∧ w≠b := by
    apply Classical.byContradiction
    intro h
    have hsub : U⊆[a,b] := by
      intro x hx
      by_cases he : x=a
      · simp [he]
      · have hb' : x=b := Classical.byContradiction (fun hne => h ⟨x,hx,he,hne⟩)
        simp [hb']
    have hh := List.Nodup.length_le_of_subset hUn hsub
    change U.length≤2 at hh
    omega
  obtain ⟨w,hw,hwa,hwb⟩ := hwex
  have hwz := (mem_cut.mp hw).2.1
  have haz := (mem_cut.mp ha).2.1
  have hbz := (mem_cut.mp hb).2.1
  have hwV := (mem_cut.mp hw).1
  have haV := (mem_cut.mp ha).1
  let R := cut V (fun x => x∉([z,w] : List α))
  have hRn := cut_nodup hv (fun x => x∉([z,w] : List α))
  have hzwV : ([z,w] : List α)⊆V := by
    intro x hx
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hx
    rcases hx with rfl | rfl
    · exact hz
    · exact hwV
  have hp := difference_partition (by simp [hwz.symm]) hv hzwV
  change ([z,w]++R).Perm V at hp
  have hRlen := hp.length_eq
  simp only [List.length_append,List.length_cons,List.length_nil,Nat.zero_add,hn] at hRlen
  have hR4 : R.length=4 := by omega
  have hRnu : ¬∃ x, Universal G R x := by
    rintro ⟨x,hx,hxu⟩
    let L := R.erase x
    have hxV := (mem_cut.mp hx).1
    have hLlen := (List.perm_cons_erase hx).length_eq
    change R.length=(x::L).length at hLlen
    simp only [List.length_cons] at hLlen
    have hLsub : L⊆V := fun l hl => (mem_cut.mp (List.mem_of_mem_erase hl)).1
    have hLall : ∀ l∈L, G.adj x l := by
      intro l hl
      obtain ⟨hne,hlR⟩ := (List.Nodup.mem_erase_iff hRn).mp hl
      exact hxu l hlR hne
    have hd := degree_ge (hRn.erase x) hLsub hLall
    change L.length≤degree G V x at hd
    have hm := hmax x hxV
    omega
  have hr := complement_pairing sp R hRn (by omega) hRnu
  let f : α→α := fun _ => w
  have hp' : V.Perm ([z]++[z].map f++R) := by simpa [f] using hp.symm
  obtain ⟨m,hm,hmf⟩ := glue_cross hv hp' (by
    intro d hd; have he : d=z := by simpa using hd
    subst d; exact (mem_cut.mp hw).2.2) (by intro d hd e he _; simpa using (show d=z from by simpa using hd).trans (show e=z from by simpa using he).symm) hr
  have hmzw : m z=w := hmf z (by simp)
  have hmaz : m a≠z := by
    intro he
    have hh := (hm a haV).2.2.1
    rw [he,hmzw] at hh
    exact hwa hh
  refine ⟨[z,a],m,by simp,hm,by simp [haz.symm],?_,?_,?_,?_⟩
  · intro x hx
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hx
    rcases hx with rfl | rfl
    · exact hz
    · exact haV
  · intro x hx y hy he
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hx hy
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
    · exact G.loopless _ he
    · exact (mem_cut.mp ha).2.2 he
    · exact (mem_cut.mp ha).2.2 (G.symm he)
    · exact G.loopless _ he
  · intro x hx
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hx ⊢
    rcases hx with rfl | rfl
    · rw [hmzw]; exact fun h => h.elim hwz hwa
    · exact fun h => h.elim hmaz (hm _ haV).2.1
  · intro x hx
    have hh := hpart.mem_iff.mp hx
    simp only [List.mem_cons,List.mem_append] at hh
    rcases hh with rfl | hq | hu
    · exact Or.inl (Or.inl (by simp))
    · exact Or.inl (Or.inr ⟨z,by simp,(mem_cut.mp hq).2⟩)
    · have hUa : ∀ x∈U, x=a ∨ x=b ∨ x=w := by
        have hh := equal_length_subset (A := [a,b,w]) (B := U) (by simp [hane,hwa.symm,hwb.symm]) hUn
          (by intro y hy; simp only [List.mem_cons,List.not_mem_nil,or_false] at hy; rcases hy with rfl | rfl | rfl <;> assumption) (by simp [hU])
        intro y hy
        simpa using (hh y).mpr hy
      rcases hUa x hu with rfl | rfl | rfl
      · exact Or.inl (Or.inl (by simp))
      · exact Or.inl (Or.inr ⟨a,by simp,hab⟩)
      · exact Or.inr ⟨z,by simp,hmzw⟩

-- All even orders four and six, without an external small-order lemma.
theorem small_upper {G : Graph α} (sp : Sparse G) {V S : List α}
    (hv : V.Nodup) (ht : TotalDominating G V S) (htbound : 3*S.length≤2*V.length)
    (hn : V.length=4 ∨ V.length=6) (hnu : ¬∃ z, Universal G V z) :
    CanAugment G V ((2*V.length+4)/7) := by
  classical
  obtain ⟨m,hm⟩ := complement_pairing sp V hv (by omega) hnu
  obtain ⟨z,hz,hz2⟩ := exists_degree_two hv ht htbound (by omega)
  rcases hn with h4 | h6
  · exact pivot_augmentation hv hm hz (by omega) (by omega) (by omega)
  · by_cases he : ∃ v∈V, 3≤degree G V v
    · obtain ⟨v,hv',hd⟩ := he
      exact pivot_augmentation hv hm hv' (by omega) (by omega) (by omega)
    · have hmax : ∀ v∈V, degree G V v≤2 := by
        intro v hv'
        apply Classical.byContradiction
        intro hn
        exact he ⟨v,hv',by omega⟩
      have hh := six_low_degree sp hv ht h6 hmax hz hz2
      simpa [h6] using hh

-- The double-hub witness really is a finite rooted tree.
def hubParent (p x : Nat) : Nat := if x=0 then 0 else if x<p+2 then 0 else if x<2*p+2 then x-p else 1

def hubDepth (p x : Nat) : Nat := if x=0 then 0 else if x<p+2 then 1 else 2

theorem hub_rooted (p l : Nat) : RootedTree (hubGraph p l) (hubV p l) 0 (hubParent p) (hubDepth p) := by
  constructor
  · simp [hubV]
  · simp [hubDepth]
  · intro x hx hn
    unfold hubDepth
    simp [hn]; split <;> omega
  · intro x hx hn
    simp only [hubV,List.mem_range] at hx ⊢
    unfold hubParent hubDepth
    simp only [if_neg hn]
    by_cases h : x<p+2
    · simp [h,HubForward]
      omega
    · by_cases h' : x<2*p+2
      · have h1 : x-p≠0 := by omega
        have h2 : x-p<p+2 := by omega
        simp [h,h',h1,h2,HubForward]
        omega
      · simp [h,h',HubForward]
        omega
  · intro x hx y hy he
    simp only [hub_adj,HubForward] at he
    unfold hubParent
    all_goals (repeat (first | omega | split))

-- Every even-order nonstar finite tree admits a complement perfect
-- matching whose independent domination number is at most the formula.
theorem tree_upper {G : Graph α} {V : List α} {r : α} {p : α→α} {dep : α→Nat}
    (ht : RootedTree G V r p dep) (hclosed : ClosedGraph G V) (hv : V.Nodup) (hn : 4≤V.length)
    (hev : V.length%2=0) (hnu : ¬∃ z, Universal G V z) :
    CanAugment G V ((2*V.length+4)/7) := by
  have sp := rooted_sparse ht hclosed
  obtain ⟨S,hS,hSb⟩ := rooted_total_domination ht hv (by omega)
  by_cases h : 8≤V.length
  · obtain ⟨A,B,hAB⟩ := rooted_bipartite ht
    exact sharp_upper sp hv hAB hS hSb h hev hnu
  · exact small_upper sp hv hS hSb (by omega) hnu

-- Sharpness is an actual nonstar tree for each admissible order, with a
-- complement perfect matching, and the lower bound holds for every
-- perfect matching and every augmented independent dominating set.
theorem tree_lower_witness (n : Nat) (hn : 4≤n) (hev : n%2=0) :
    ∃ (G : Graph Nat) (V : List Nat) (r : Nat) (p dep : Nat→Nat),
      V.Nodup ∧ V.length=n ∧ RootedTree G V r p dep ∧ ClosedGraph G V ∧
      (¬∃ z, Universal G V z) ∧ HasPerfect G V ∧
      (∀ D m, Perfect G V m → AugIndependentDominating G V D m → (2*n+4)/7≤D.length) := by
  let k := (2*n+4)/7
  let a := max 1 ((3*k-3)/2)
  let b := n-2*a-2
  obtain ⟨ha,hab,h1,h2,h3⟩ := sharp_lower_arithmetic n hn hev
  change 1≤a at ha
  change n=2*a+b+2 at hab
  change 3*k≤n at h1
  change a+2*k≤n at h2
  change 3*k≤2*a+4 at h3
  refine ⟨hubGraph a b,hubV a b,0,hubParent a,hubDepth a,List.nodup_range,?_,hub_rooted a b,?_,hub_not_universal ha,?_,?_⟩
  · simpa [hubV] using hab.symm
  · intro x y he
    obtain ⟨hx,hy⟩ := hub_edge_bounds he
    exact ⟨List.mem_range.mpr hx,List.mem_range.mpr hy⟩
  · exact complement_pairing (hub_sparse a b) (hubV a b) List.nodup_range (by simpa [hubV,←hab] using hev) (hub_not_universal ha)
  · intro D m hm hD
    exact hub_lower a b k (by omega) (by omega) h3 hm hD

#print axioms tree_upper
#print axioms tree_lower_witness
#print axioms rooted_total_domination
#print axioms completion

end IndependentMm
