import Std
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

/-! Sharp order bound for the first failure of rooted-median uniqueness.
The graph metric is represented by its natural distances and geodesic points.
No global rooted-median existence or uniqueness is assumed. -/
namespace RootLocality77

structure Metric (V : Type) where
  d : V → V → Nat
  o : V
  self : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  zero : ∀ x y, d x y = 0 → x = y
  tri : ∀ x y z, d x z ≤ d x y + d y z
  geod : ∀ a b i, i ≤ d a b → ∃ u, d a u = i ∧ d u b + i = d a b
  localMedian : ∀ x y, d x y ≤ 2 →
    ∃ m, (d o m + d m x = d o x ∧ d o m + d m y = d o y ∧
        d x m + d m y = d x y) ∧
      ∀ z, (d o z + d z x = d o x ∧ d o z + d z y = d o y ∧
        d x z + d z y = d x y) → z = m

namespace Metric
variable {V : Type} (G : Metric V)

def h (x : V) := G.d G.o x
def Anc (a b : V) : Prop := G.h a + G.d a b = G.h b
def Lower (a b : V) : Prop := G.d a b = 1 ∧ G.h a + 1 = G.h b
def Median (x y m : V) : Prop :=
  G.Anc m x ∧ G.Anc m y ∧ G.d x m + G.d m y = G.d x y
def ShortUnique (t : Nat) : Prop :=
  ∀ x y a b, G.d x y < t → G.Median x y a → G.Median x y b → a = b

theorem anc_refl (a : V) : G.Anc a a := by
  unfold Anc
  rw [G.self]
  omega

theorem anc_trans {a b c : V} (hab : G.Anc a b) (hbc : G.Anc b c) :
    G.Anc a c := by
  have ht := G.tri a b c
  have ht' := G.tri G.o a c
  unfold Anc h at *
  omega

theorem lower_anc {a b : V} (hl : G.Lower a b) : G.Anc a b := by
  unfold Anc Lower at *
  omega

theorem anc_height {a b : V} (hab : G.Anc a b) : G.h a ≤ G.h b := by
  unfold Anc at hab
  omega

theorem anc_eq_height {a b : V} (hab : G.Anc a b) (he : G.h a = G.h b) :
    a = b := by
  apply G.zero
  unfold Anc at hab
  omega

theorem local_unique {x y a b : V} (hd : G.d x y ≤ 2)
    (ha : G.Median x y a) (hb : G.Median x y b) : a = b := by
  obtain ⟨m, _, hm⟩ := G.localMedian x y hd
  exact (hm a ha).trans (hm b hb).symm

theorem edge_levels {a b : V} (he : G.d a b = 1) :
    G.Lower a b ∨ G.Lower b a := by
  obtain ⟨m, hm, _⟩ := G.localMedian a b (by omega)
  rcases hm with ⟨h1,h2,h3⟩
  have hz : G.d a m = 0 ∨ G.d m b = 0 := by omega
  rcases hz with hz | hz
  · have e := G.zero a m hz
    subst m
    left
    exact ⟨he,by unfold h; omega⟩
  · have e := G.zero m b hz
    subst m
    right
    have hs := G.symm b a
    exact ⟨by omega,by unfold h; omega⟩

theorem common_lower {x y w : V} (hne : x ≠ y)
    (hx : G.Lower x w) (hy : G.Lower y w) :
    ∃ z, G.Lower z x ∧ G.Lower z y := by
  have ht := G.tri x w y
  have hs := G.symm w y
  have hn0 : G.d x y ≠ 0 := fun h0 => hne (G.zero x y h0)
  have hn1 : G.d x y ≠ 1 := by
    intro he
    rcases G.edge_levels he with h | h <;> unfold Lower at hx hy h <;> omega
  have hd : G.d x y = 2 := by unfold Lower at hx hy; omega
  obtain ⟨z,⟨ha,hb,hc⟩,_⟩ := G.localMedian x y (by omega)
  have hz := G.symm x z
  unfold Lower h at hx hy
  exact ⟨z,⟨by omega,by unfold h; omega⟩,⟨by omega,by unfold h; omega⟩⟩

theorem median_height {x y a : V} (ha : G.Median x y a) :
    2 * G.h a + G.d x y = G.h x + G.h y := by
  have hs := G.symm x a
  unfold Median Anc at ha
  omega

theorem common_height_max {x y a z : V} (ha : G.Median x y a)
    (hzx : G.Anc z x) (hzy : G.Anc z y) : G.h z ≤ G.h a := by
  have ht := G.tri x z y
  have hs := G.symm x z
  have hh := G.median_height ha
  unfold Anc at hzx hzy
  omega

theorem ancestor_median {x y a u : V} (ha : G.Median x y a)
    (hau : G.Anc a u) (hux : G.Anc u x) :
    G.Median u y a := by
  have ht1 := G.tri x u y
  have ht2 := G.tri u a y
  have hs1 := G.symm x u
  have hs2 := G.symm u a
  have hs3 := G.symm x a
  unfold Median Anc at *
  omega

theorem ancestor_shorter {x y a u : V} (ha : G.Median x y a)
    (hau : G.Anc a u) (hux : G.Anc u x) (hne : u ≠ x) :
    G.d u y < G.d x y := by
  have hm := G.ancestor_median ha hau hux
  have hz : G.d u x ≠ 0 := fun he => hne (G.zero u x he)
  have hs := G.symm u a
  have hs' := G.symm x a
  unfold Median Anc at *
  omega

theorem exclusive {x y a b u : V} (ha : G.Median x y a)
    (hb : G.Median x y b) (hne : a ≠ b)
    (hshort : G.ShortUnique (G.d x y))
    (hau : G.Anc a u) (hux : G.Anc u x) (huxne : u ≠ x) :
    ¬ G.Anc b u := by
  intro hbu
  exact hne (hshort u y a b (G.ancestor_shorter ha hau hux huxne)
    (G.ancestor_median ha hau hux) (G.ancestor_median hb hbu hux))

theorem point_at {a x : V} (hax : G.Anc a x) {i : Nat}
    (hi : G.h a + i ≤ G.h x) :
    ∃ u, G.Anc a u ∧ G.Anc u x ∧ G.h u = G.h a + i := by
  have hax' := hax
  unfold Anc at hax'
  obtain ⟨u,hu1,hu2⟩ := G.geod a x i (by omega)
  have ht1 := G.tri G.o a u
  have ht2 := G.tri G.o u x
  unfold h at *
  exact ⟨u,by unfold Anc h; omega,by unfold Anc h; omega,by omega⟩

theorem pred_above {a x : V} (hax : G.Anc a x) (hh : G.h a < G.h x) :
    ∃ u, G.Anc a u ∧ G.Lower u x := by
  have hax' := hax
  unfold Anc at hax'
  obtain ⟨u,hu1,hu2⟩ := G.geod a x (G.d a x - 1) (by omega)
  have ht1 := G.tri G.o a u
  have ht2 := G.tri G.o u x
  unfold h at *
  exact ⟨u,by unfold Anc h; omega,by unfold Lower h; omega⟩

theorem median_swap {x y a : V} (ha : G.Median x y a) : G.Median y x a := by
  have hs1 := G.symm x y
  have hs2 := G.symm x a
  have hs3 := G.symm y a
  exact ⟨ha.2.1,ha.1,by have h := ha.2.2; omega⟩

theorem short_swap {x y : V} (hs : G.ShortUnique (G.d x y)) :
    G.ShortUnique (G.d y x) := by
  rw [G.symm y x]
  exact hs

theorem median_height_equal {x y a b : V} (ha : G.Median x y a)
    (hb : G.Median x y b) : G.h a = G.h b := by
  have h1 := G.median_height ha
  have h2 := G.median_height hb
  omega

theorem median_height_positive {x y a b : V} (ha : G.Median x y a)
    (hb : G.Median x y b) (hne : a ≠ b) : 0 < G.h a := by
  have hh := G.median_height_equal ha hb
  by_cases hn : G.h a = 0
  · have ho : G.o = a := G.zero _ _ (by unfold h at *; omega)
    have hb' : G.o = b := G.zero _ _ (by unfold h at *; omega)
    exact False.elim (hne (ho.symm.trans hb'))
  · omega

theorem endpoint_height_positive {x y a b : V} (ha : G.Median x y a)
    (hb : G.Median x y b) (hne : a ≠ b) : G.h a < G.h x := by
  have h1 := G.anc_height ha.1
  have hh := G.median_height_equal ha hb
  by_cases hn : G.h a = G.h x
  · have he1 := G.anc_eq_height ha.1 hn
    have he2 := G.anc_eq_height hb.1 (by omega)
    exact False.elim (hne (he1.trans he2.symm))
  · omega

theorem spine_from_top {x y a b : V} (ha : G.Median x y a)
    (hb : G.Median x y b) (hne : a ≠ b)
    (hshort : G.ShortUnique (G.d x y)) (j : Nat)
    (hj : G.h a + j + 2 ≤ G.h x) :
    ∃ z u, G.h z + j + 2 = G.h x ∧ G.Lower z u ∧
      G.Anc a u ∧ G.Anc u x ∧ ¬ G.Anc a z ∧ ¬ G.Anc b z := by
  have hab := G.median_height_equal ha hb
  induction j with
  | zero =>
    obtain ⟨u,hau,hux⟩ := G.pred_above ha.1 (by omega)
    obtain ⟨v,hbv,hvx⟩ := G.pred_above hb.1 (by omega)
    have huxne : u ≠ x := by
      intro he
      subst u
      unfold Lower at hux
      omega
    have hvxne : v ≠ x := by
      intro he
      subst v
      unfold Lower at hvx
      omega
    have hbu := G.exclusive ha hb hne hshort hau (G.lower_anc hux) huxne
    have hav := G.exclusive hb ha (Ne.symm hne) hshort hbv (G.lower_anc hvx) hvxne
    have huv : u ≠ v := by
      intro he
      exact hbu (he ▸ hbv)
    obtain ⟨z,hzu,hzv⟩ := G.common_lower huv hux hvx
    refine ⟨z,u,?_,hzu,hau,G.lower_anc hux,?_,?_⟩
    · unfold Lower at hzu hux
      omega
    · intro haz
      exact hav (G.anc_trans haz (G.lower_anc hzv))
    · intro hbz
      exact hbu (G.anc_trans hbz (G.lower_anc hzu))
  | succ j ih =>
    obtain ⟨z,u,hz,hzu,hau,hux,haz,hbz⟩ := ih (by omega)
    have hzu' := hzu
    unfold Lower at hzu'
    obtain ⟨v,hav,hvu⟩ := G.pred_above hau (by omega)
    have hzv : z ≠ v := by
      intro he
      exact haz (he ▸ hav)
    obtain ⟨w,hwz,hwv⟩ := G.common_lower hzv hzu hvu
    refine ⟨w,v,?_,hwv,hav,G.anc_trans (G.lower_anc hvu) hux,?_,?_⟩
    · unfold Lower at hwz
      omega
    · intro haw
      exact haz (G.anc_trans haw (G.lower_anc hwz))
    · intro hbw
      exact hbz (G.anc_trans hbw (G.lower_anc hwz))

theorem spine_off_other {x y a b : V} (ha : G.Median x y a)
    (hb : G.Median x y b) (hne : a ≠ b)
    (hshort : G.ShortUnique (G.d x y)) (i : Nat)
    (hi : G.h a + i + 2 ≤ G.h x) :
    ∃ z, G.h z = G.h a + i ∧ G.Anc z x ∧ ¬ G.Anc z y ∧
      ¬ G.Anc a z ∧ ¬ G.Anc b z := by
  let j := G.h x - (G.h a + i + 2)
  have hj : G.h a + j + 2 ≤ G.h x := by unfold j; omega
  obtain ⟨z,u,hz,hzu,hau,hux,haz,hbz⟩ := G.spine_from_top ha hb hne hshort j hj
  have hzx := G.anc_trans (G.lower_anc hzu) hux
  have hh : G.h z = G.h a + i := by unfold j at hz; omega
  refine ⟨z,hh,hzx,?_,haz,hbz⟩
  intro hzy
  have hmax := G.common_height_max ha hzx hzy
  have hi0 : i = 0 := by omega
  have hzu' := hzu
  unfold Lower at hzu'
  have hun : u ≠ x := by
    intro he
    rw [he] at hzu'
    omega
  have hmu := G.ancestor_median ha hau hux
  have hsh := G.ancestor_shorter ha hau hux hun
  have hmz : G.Median u y z := by
    refine ⟨G.lower_anc hzu,hzy,?_⟩
    have hs := G.symm u z
    have hma := hmu.2.2
    have hs2 := G.symm u a
    unfold Anc at hau hzy
    have hmay := ha.2.1
    unfold Anc at hmay
    omega
  have he := hshort u y a z hsh hmu hmz
  exact haz (he ▸ G.anc_refl a)

end Metric

theorem map_nodup_of_injOn {A B : Type} (f : A → B) (l : List A)
    (hn : l.Nodup) (hi : ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro h
      obtain ⟨b,hb,he⟩ := List.mem_map.mp h
      have e := hi b (List.mem_cons.mpr (Or.inr hb)) a (List.mem_cons.mpr (Or.inl rfl)) he
      exact hn.1 (e ▸ hb)
    · apply ih hn.2
      intro x hx y hy he
      exact hi x (List.mem_cons.mpr (Or.inr hx)) y (List.mem_cons.mpr (Or.inr hy)) he

theorem list_from_heights {V : Type} (h : V → Nat) (P : V → Prop)
    (o : V) (l n : Nat)
    (hs : ∀ i < n, ∃ v, h v = l + i ∧ P v) :
    ∃ L : List V, L.length = n ∧ L.Nodup ∧ ∀ v ∈ L, P v := by
  classical
  let f : Nat → V := fun i => if hi : i < n then Classical.choose (hs i hi) else o
  have hf : ∀ i < n, h (f i) = l + i ∧ P (f i) := by
    intro i hi
    simp only [f,dite_eq_left hi]
    exact Classical.choose_spec (hs i hi)
  refine ⟨(List.range n).map f,by simp,?_,?_⟩
  · apply map_nodup_of_injOn _ _ List.nodup_range
    intro x hx y hy he
    have hx' := (hf x (List.mem_range.mp hx)).1
    have hy' := (hf y (List.mem_range.mp hy)).1
    rw [he] at hx'
    omega
  · intro v hv
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hv
    exact (hf i (List.mem_range.mp hi)).2


namespace Metric
variable {V : Type} (G : Metric V)

theorem side_list {x y a b : V} (ha : G.Median x y a)
    (hb : G.Median x y b) (hne : a ≠ b)
    (hshort : G.ShortUnique (G.d x y)) :
    ∃ L : List V, L.length = 3 * (G.h x - G.h a) - 2 ∧ L.Nodup ∧
      ∀ v ∈ L, G.Anc v x ∧ ¬ G.Anc v y ∧ G.h a ≤ G.h v := by
  let p := G.h x - G.h a
  have hp0 := G.endpoint_height_positive ha hb hne
  have hp : 0 < p := by unfold p; omega
  have hab := G.median_height_equal ha hb
  have hxny : ¬ G.Anc x y := by
    intro hxy
    have hm := G.common_height_max ha (G.anc_refl x) hxy
    omega
  let PA : V → Prop := fun v => G.Anc a v ∧ ¬ G.Anc b v ∧
    G.Anc v x ∧ ¬ G.Anc v y ∧ G.h a < G.h v ∧ G.h v < G.h x
  let PB : V → Prop := fun v => G.Anc b v ∧ ¬ G.Anc a v ∧
    G.Anc v x ∧ ¬ G.Anc v y ∧ G.h a < G.h v ∧ G.h v < G.h x
  let PZ : V → Prop := fun v => ¬ G.Anc a v ∧ ¬ G.Anc b v ∧
    G.Anc v x ∧ ¬ G.Anc v y ∧ G.h a ≤ G.h v ∧ G.h v < G.h x
  have hA : ∀ i < p-1, ∃ v, G.h v = (G.h a+1)+i ∧ PA v := by
    intro i hi
    have hpa : G.h a + (i+1) < G.h x := by unfold p at hi; omega
    obtain ⟨v,hav,hvx,hv⟩ := G.point_at ha.1 (i:=i+1) (by omega)
    have hne' : v ≠ x := by intro he; rw [he] at hv; omega
    have hnvy : ¬ G.Anc v y := by
      intro hvy
      have hm := G.common_height_max ha hvx hvy
      omega
    exact ⟨v,by omega,hav,G.exclusive ha hb hne hshort hav hvx hne',hvx,hnvy,by omega,by omega⟩
  have hB : ∀ i < p-1, ∃ v, G.h v = (G.h a+1)+i ∧ PB v := by
    intro i hi
    have hpb : G.h b + (i+1) < G.h x := by unfold p at hi; omega
    obtain ⟨v,hbv,hvx,hv⟩ := G.point_at hb.1 (i:=i+1) (by omega)
    have hne' : v ≠ x := by intro he; rw [he] at hv; omega
    have hnvy : ¬ G.Anc v y := by
      intro hvy
      have hm := G.common_height_max ha hvx hvy
      omega
    exact ⟨v,by omega,hbv,G.exclusive hb ha (Ne.symm hne) hshort hbv hvx hne',hvx,hnvy,by omega,by omega⟩
  have hZ : ∀ i < p-1, ∃ v, G.h v = G.h a+i ∧ PZ v := by
    intro i hi
    have hiz : G.h a + i + 2 ≤ G.h x := by unfold p at hi; omega
    obtain ⟨z,hz,hzx,hnzy,hnaz,hnbz⟩ := G.spine_off_other ha hb hne hshort i hiz
    exact ⟨z,hz,hnaz,hnbz,hzx,hnzy,by omega,by omega⟩
  obtain ⟨A,hAl,hAn,hAP⟩ := list_from_heights G.h PA G.o (G.h a+1) (p-1) hA
  obtain ⟨B,hBl,hBn,hBP⟩ := list_from_heights G.h PB G.o (G.h a+1) (p-1) hB
  obtain ⟨Z,hZl,hZn,hZP⟩ := list_from_heights G.h PZ G.o (G.h a) (p-1) hZ
  let L := A ++ B ++ Z
  have hL : L.Nodup := by
    unfold L
    rw [List.nodup_append,List.nodup_append]
    refine ⟨⟨hAn,hBn,?_⟩,hZn,?_⟩
    · intro u hu v hv he
      subst v
      exact (hBP u hv).2.1 (hAP u hu).1
    · intro u hu v hv he
      subst v
      rcases List.mem_append.mp hu with hm | hm
      · exact (hZP u hv).1 (hAP u hm).1
      · exact (hZP u hv).2.1 (hBP u hm).1
  have hLp : ∀ v ∈ L, G.Anc v x ∧ ¬ G.Anc v y ∧
      G.h a ≤ G.h v ∧ G.h v < G.h x := by
    intro v hv
    unfold L at hv
    rcases List.mem_append.mp hv with h | h
    · rcases List.mem_append.mp h with h | h
      · obtain ⟨_,_,h1,h2,h3,h4⟩ := hAP v h
        exact ⟨h1,h2,by omega,h4⟩
      · obtain ⟨_,_,h1,h2,h3,h4⟩ := hBP v h
        exact ⟨h1,h2,by omega,h4⟩
    · obtain ⟨_,_,h1,h2,h3,h4⟩ := hZP v h
      exact ⟨h1,h2,h3,h4⟩
  refine ⟨x :: L,?_,?_,?_⟩
  · simp only [List.length_cons,L,List.length_append,hAl,hBl,hZl]
    unfold p at *
    omega
  · apply List.nodup_cons.mpr
    refine ⟨?_,hL⟩
    intro hx
    have h := (hLp x hx).2.2.2
    omega
  · intro v hv
    rcases List.mem_cons.mp hv with h | h
    · subst v
      exact ⟨G.anc_refl x,hxny,by omega⟩
    · exact ⟨(hLp v h).1,(hLp v h).2.1,(hLp v h).2.2.1⟩

/-- Exact sharp universal lower bound: any first nonunique rooted median at
distance t≥3 needs at least 3t−1 distinct vertices. The only finiteness
assumption is a complete list of vertices; no embedding theorem is used. -/
theorem first_failure_order {x y a b : V} (ha : G.Median x y a)
    (hb : G.Median x y b) (hne : a ≠ b)
    (hshort : G.ShortUnique (G.d x y))
    (vertices : List V) (hall : ∀ v, v ∈ vertices) :
    3 * G.d x y - 1 ≤ vertices.length := by
  have ha0 := G.median_height_positive ha hb hne
  have hab := G.median_height_equal ha hb
  have hpx := G.endpoint_height_positive ha hb hne
  have hpy := G.endpoint_height_positive (G.median_swap ha) (G.median_swap hb) hne
  obtain ⟨X,hXl,hXn,hXp⟩ := G.side_list ha hb hne hshort
  obtain ⟨Y,hYl,hYn,hYp⟩ :=
    G.side_list (G.median_swap ha) (G.median_swap hb) hne (G.short_swap hshort)
  have ho : G.h G.o = 0 := G.self _
  have hroota : G.o ≠ a := by
    intro h
    rw [← h] at ha0
    omega
  have hrootb : G.o ≠ b := by
    intro h
    rw [← h] at hab
    omega
  have hXY : (X ++ Y).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hXn,hYn,?_⟩
    intro u hu v hv he
    subst v
    exact (hXp u hu).2.1 (hYp u hv).1
  have hne_common : ∀ c, G.Anc c x → G.Anc c y → ∀ u ∈ X ++ Y, c ≠ u := by
    intro c hx hy u hu he
    subst u
    rcases List.mem_append.mp hu with hh | hh
    · exact (hXp c hh).2.1 hy
    · exact (hYp c hh).2.1 hx
  have hno : G.o ∉ X ++ Y := by
    intro h
    rcases List.mem_append.mp h with hx | hy
    · have hhh := (hXp G.o hx).2.2
      omega
    · have hhh := (hYp G.o hy).2.2
      omega
  have hna : a ∉ X ++ Y := by
    intro h
    exact (hne_common a ha.1 ha.2.1 a h) rfl
  have hnb : b ∉ X ++ Y := by
    intro h
    exact (hne_common b hb.1 hb.2.1 b h) rfl
  let L := G.o :: a :: b :: (X ++ Y)
  have hLn : L.Nodup := by
    unfold L
    rw [List.nodup_cons,List.nodup_cons,List.nodup_cons]
    refine ⟨?_,?_,hnb,hXY⟩
    · simp [List.mem_cons,hroota,hrootb,hno]
    · simp [List.mem_cons,hne,hna]
  have hle := hLn.length_le_of_subset (fun v _ => hall v)
  have hdist := G.median_height ha
  change L.length ≤ vertices.length at hle
  simp only [L,List.length_cons,List.length_append,hXl,hYl] at hle
  omega

end Metric

#print axioms Metric.spine_from_top
#print axioms Metric.spine_off_other
#print axioms Metric.side_list
#print axioms Metric.first_failure_order


namespace Metric
variable {V : Type} (G : Metric V)

theorem prepend_down {x y u m : V} (hu : G.Lower u x)
    (hd : G.d u y + 1 = G.d x y) (hm : G.Median u y m) :
    G.Median x y m := by
  have hs := G.symm x m
  have hs' := G.symm u m
  have ha := G.anc_trans hm.1 (G.lower_anc hu)
  refine ⟨ha,hm.2.1,?_⟩
  have hmd := hm.2.2
  have hmu := hm.1
  unfold Anc at ha hmu
  unfold Lower at hu
  omega

/-- The downward-square condition implied by the actual local median
hypothesis gives a rooted median for every pair, with no global assumption. -/
theorem global_exists (x y : V) : ∃ m, G.Median x y m := by
  let n := G.d x y
  have main : ∀ n : Nat, ∀ x y, G.d x y = n → ∃ m, G.Median x y m := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x y he
      by_cases hn : n = 0
      · have hxy : x = y := G.zero _ _ (by omega)
        subst y
        exact ⟨x,G.anc_refl x,G.anc_refl x,by rw [G.self]⟩
      · obtain ⟨u,hxu,huy⟩ := G.geod x y 1 (by omega)
        obtain ⟨m,hm⟩ := ih (G.d u y) (by omega) u y rfl
        rcases G.edge_levels hxu with hup | hdown
        · have hmu := G.anc_height hm.1
          by_cases hmh : G.h m = G.h u
          · have hme := G.anc_eq_height hm.1 hmh
            subst m
            have hxy := G.anc_trans (G.lower_anc hup) hm.2.1
            exact ⟨x,G.anc_refl x,hxy,by rw [G.self]; omega⟩
          · obtain ⟨v,hmv,hvu⟩ := G.pred_above hm.1 (by omega)
            have hmy := G.ancestor_median hm hmv (G.lower_anc hvu)
            have hdy : G.d v y + 1 = G.d u y := by
              have hs := G.symm u m
              have hs' := G.symm v m
              have hmd := hm.2.2
              have hmd' := hmy.2.2
              have hma := hm.1
              unfold Anc at hma hmv
              unfold Lower at hvu
              omega
            have hxv : x ≠ v := by
              intro h
              rw [← h] at hdy
              omega
            obtain ⟨w,hwx,hwv⟩ := G.common_lower hxv hup hvu
            have ht := G.tri w v y
            have ht' := G.tri x w y
            have hs := G.symm x w
            have hwy : G.d w y + 1 = G.d x y := by
              unfold Lower at hwv hwx
              omega
            obtain ⟨b,hb⟩ := ih (G.d w y) (by omega) w y rfl
            exact ⟨b,G.prepend_down hwx hwy hb⟩
        · exact ⟨m,G.prepend_down hdown huy hm⟩
  exact main n x y rfl

/-- Order-dependent locality sufficiency, stated without a floor operator:
n ≤ 3R+1 and R≥2. The sharp lower construction is analytic. -/
theorem locality_threshold (R : Nat) (hR : 2 ≤ R)
    (vertices : List V) (hall : ∀ v, v ∈ vertices)
    (hbound : vertices.length ≤ 3*R+1)
    (hlocal : ∀ x y a b, G.d x y ≤ R → G.Median x y a → G.Median x y b → a=b) :
    ∀ x y, ∃ m, G.Median x y m ∧ ∀ z, G.Median x y z → z=m := by
  have huniq : ∀ n : Nat, ∀ x y a b, G.d x y = n → G.Median x y a → G.Median x y b → a=b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x y a b hd ha hb
      by_cases hr : n ≤ R
      · exact hlocal x y a b (by omega) ha hb
      · by_cases he : a=b
        · exact he
        · have hshort : G.ShortUnique (G.d x y) := by
            intro u v c d hlt hc hdm
            exact ih (G.d u v) (by omega) u v c d rfl hc hdm
          have horder := G.first_failure_order ha hb he hshort vertices hall
          omega
  intro x y
  obtain ⟨m,hm⟩ := G.global_exists x y
  exact ⟨m,hm,fun z hz => huniq (G.d x y) x y z m rfl hz hm⟩

end Metric
#print axioms Metric.global_exists
#print axioms Metric.locality_threshold

end RootLocality77
