import Std
namespace Rainbow15

structure Repair (V : Type) where
  center : V
  left : V
  right : V

def ends {V : Type} : List (Repair V) → List V
  | [] => []
  | r :: rs => r.left :: r.right :: ends rs

theorem ends_intro {V : Type} {rs : List (Repair V)} {r : Repair V}
    (h : r ∈ rs) : r.left ∈ ends rs ∧ r.right ∈ ends rs := by
  induction rs with
  | nil => simp at h
  | cons s ss ih =>
    rcases List.mem_cons.mp h with e | e
    · subst s; simp [ends]
    · have h' := ih e
      simp [ends, h'.1, h'.2]

theorem ends_elim {V : Type} {rs : List (Repair V)} {x : V}
    (h : x ∈ ends rs) : ∃ r ∈ rs, x = r.left ∨ x = r.right := by
  induction rs with
  | nil => simp [ends] at h
  | cons s ss ih =>
    simp only [ends, List.mem_cons] at h
    rcases h with e | e | e
    · exact ⟨s, by simp, Or.inl e⟩
    · exact ⟨s, by simp, Or.inr e⟩
    · obtain ⟨r, hr, he⟩ := ih e
      exact ⟨r, by simp [hr], he⟩

theorem ends_disjoint {V : Type} {rs : List (Repair V)} (hn : (ends rs).Nodup)
    {r s : Repair V} {x : V} (hr : r ∈ rs) (hs : s ∈ rs)
    (hx : x = r.left ∨ x = r.right) (hy : x = s.left ∨ x = s.right) : r = s := by
  induction rs with
  | nil => simp at hr
  | cons t ts ih =>
    simp only [ends, List.nodup_cons] at hn
    rcases List.mem_cons.mp hr with e | e <;> rcases List.mem_cons.mp hs with f | f
    · exact e.trans f.symm
    · subst t
      have hh := ends_intro f
      have hx' : x ∈ ends ts := by
        rcases hy with he | he
        · simpa [he] using hh.1
        · simpa [he] using hh.2
      rcases hx with he | he
      · exact False.elim (hn.1 (by simp [← he, hx']))
      · exact False.elim (hn.2.1 (by simpa [← he] using hx'))
    · subst t
      have hh := ends_intro e
      have hx' : x ∈ ends ts := by
        rcases hx with he | he
        · simpa [he] using hh.1
        · simpa [he] using hh.2
      rcases hy with he | he
      · exact False.elim (hn.1 (by simp [← he, hx']))
      · exact False.elim (hn.2.1 (by simpa [← he] using hx'))
    · exact ih hn.2.2 e f

theorem maximal_pairs {V : Type} (P : Repair V → Prop) 
    (hp : ∀ r, P r → r.left ≠ r.right) (C : List (Repair V)) :
    ∃ rs : List (Repair V), (∀ r ∈ rs, P r) ∧ (ends rs).Nodup ∧
      (∀ r ∈ C, P r → r.left ∈ ends rs ∨ r.right ∈ ends rs) := by
  classical
  induction C with
  | nil => exact ⟨[], by simp, by simp [ends], by simp⟩
  | cons r C ih =>
    obtain ⟨rs, hv, hn, hm⟩ := ih
    by_cases h : P r ∧ r.left ∉ ends rs ∧ r.right ∉ ends rs
    · refine ⟨r::rs, ?_, ?_, ?_⟩
      · intro s hs
        rcases List.mem_cons.mp hs with e | e
        · simpa [e] using h.1
        · exact hv s e
      · simp [ends, List.nodup_cons, h.2.1, h.2.2, hp r h.1, hn]
      · intro s hs hP
        rcases List.mem_cons.mp hs with e | e
        · subst s; simp [ends]
        · have hh := hm s e hP
          simp only [ends, List.mem_cons]
          grind
    · refine ⟨rs,hv,hn,?_⟩
      intro s hs hP
      rcases List.mem_cons.mp hs with e | e
      · subst s
        apply Classical.byContradiction
        intro hh
        exact h ⟨hP, fun hx => hh (Or.inl hx), fun hx => hh (Or.inr hx)⟩
      · exact hm s e hP

-- A relational injection into a finite list, without choosing a global function.
theorem code_list {V W : Type} (R : V → W → Prop) (xs : List V) (ys : List W)
    (hn : xs.Nodup) (hex : ∀ v ∈ xs, ∃ w ∈ ys, R v w)
    (hinj : ∀ v ∈ xs, ∀ v' ∈ xs, ∀ w, R v w → R v' w → v = v') :
    ∃ zs : List W, zs.Nodup ∧ zs.length = xs.length ∧
      (∀ w ∈ zs, w ∈ ys ∧ ∃ v ∈ xs, R v w) := by
  induction xs with
  | nil => exact ⟨[], by simp, by simp, by simp⟩
  | cons v xs ih =>
    obtain ⟨w, hw, hR⟩ := hex v (by simp)
    have hnt := List.nodup_cons.mp hn
    obtain ⟨zs, hzn, hzl, hz⟩ := ih hnt.2
      (fun a ha => hex a (by simp [ha]))
      (fun a ha b hb c => hinj a (by simp [ha]) b (by simp [hb]) c)
    refine ⟨w::zs, ?_, by simp [hzl], ?_⟩
    · apply List.nodup_cons.mpr
      refine ⟨?_,hzn⟩
      intro hh
      obtain ⟨_, a, ha, hRa⟩ := hz w hh
      have e := hinj v (by simp) a (by simp [ha]) w hR hRa
      exact hnt.1 (e ▸ ha)
    · intro a ha
      rcases List.mem_cons.mp ha with e | e
      · subst a
        exact ⟨hw,v,by simp,hR⟩
      · obtain ⟨ha',b,hb,hR'⟩ := hz a e
        exact ⟨ha',b,by simp [hb],hR'⟩

theorem code_bound {V W : Type} (R : V → W → Prop) (xs : List V) (ys : List W)
    (hn : xs.Nodup) (hex : ∀ v ∈ xs, ∃ w ∈ ys, R v w)
    (hinj : ∀ v ∈ xs, ∀ v' ∈ xs, ∀ w, R v w → R v' w → v = v') :
    xs.length ≤ ys.length := by
  obtain ⟨zs,hzn,hzl,hz⟩ := code_list R xs ys hn hex hinj
  rw [← hzl]
  exact hzn.length_le_of_subset (fun w hw => (hz w hw).1)

section Graph
variable {n : Nat}
abbrev ClawFree (E : Fin n → Fin n → Prop) : Prop :=
  ∀ c a b d, E c a → E c b → E c d →
    a ≠ b → a ≠ d → b ≠ d → E a b ∨ E a d ∨ E b d

def restrained (E : Fin n → Fin n → Prop) (S : Fin n → Prop) : Prop :=
  ∀ v, ¬ S v → (∃ u, S u ∧ E v u) ∧ (∃ u, ¬ S u ∧ E v u)

def isoOutside (E : Fin n → Fin n → Prop) (T : Fin n → Prop) (v : Fin n) : Prop :=
  ¬ T v ∧ ∀ u, E v u → T u

def Z (E : Fin n → Fin n → Prop) (T D : Fin n → Prop) (v : Fin n) : Prop :=
  isoOutside E T v ∧ ¬ D v

def valid (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (r : Repair (Fin n)) : Prop :=
  w r.center = 2 ∧ Z E T D r.left ∧ Z E T D r.right ∧ r.left ≠ r.right ∧
  E r.center r.left ∧ E r.center r.right

def allRepairs (n : Nat) : List (Repair (Fin n)) :=
  (List.finRange n).flatMap (fun u =>
    (List.finRange n).flatMap (fun z =>
      (List.finRange n).map (fun v => ⟨u,z,v⟩)))

theorem allRepairs_complete (r : Repair (Fin n)) : r ∈ allRepairs n := by
  rcases r with ⟨u,z,v⟩
  simp only [allRepairs, List.mem_flatMap, List.mem_map]
  exact ⟨u, List.mem_finRange u, z, List.mem_finRange z, v, List.mem_finRange v, rfl⟩

theorem two_iso_neighbors (E : Fin n → Fin n → Prop)
    (hcf : ClawFree E) (T : Fin n → Prop)
    {u z v x : Fin n} (hz : isoOutside E T z) (hv : isoOutside E T v)
    (hneq : z ≠ v) (huz : E u z) (huv : E u v) (hux : E u x) (hx : ¬T x) :
    x = z ∨ x = v := by
  by_cases h1 : x = z
  · exact Or.inl h1
  by_cases h2 : x = v
  · exact Or.inr h2
  rcases hcf u z v x huz huv hux hneq (Ne.symm h1) (Ne.symm h2) with h | h | h
  · exact False.elim (hv.1 (hz.2 v h))
  · exact False.elim (hx (hz.2 x h))
  · exact False.elim (hx (hv.2 x h))

theorem at_most_two (E : Fin n → Fin n → Prop) (hcf : ClawFree E)
    (T : Fin n → Prop) {u a b c : Fin n}
    (ha : isoOutside E T a) (hb : isoOutside E T b) (hc : isoOutside E T c)
    (hua : E u a) (hub : E u b) (huc : E u c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : False := by
  have hh := two_iso_neighbors E hcf T ha hb hab hua hub huc hc.1
  exact hh.elim (fun h => hac h.symm) (fun h => hbc h.symm)

def Removed (rs : List (Repair (Fin n))) (u : Fin n) : Prop :=
  ∃ r ∈ rs, u = r.center

def First (rs : List (Repair (Fin n))) (u : Fin n) : Prop :=
  ∃ r ∈ rs, u = r.left

def Active (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (rs : List (Repair (Fin n))) (u : Fin n) : Prop :=
  Z E T D u ∧ u ∉ ends rs

def finalSet (E : Fin n → Fin n → Prop) (T : Fin n → Prop)
    (rs : List (Repair (Fin n))) (u : Fin n) : Prop :=
  (T u ∨ isoOutside E T u) ∧ ¬Removed rs u ∧ ¬First rs u

theorem repair_center_T (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hs : ∀ a b, E a b → E b a) {r : Repair (Fin n)}
    (hr : valid E T D w r) : T r.center := by
  exact hr.2.1.1.2 _ (hs _ _ hr.2.2.2.2.1)

theorem repair_same_center (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hcf : ClawFree E) (rs : List (Repair (Fin n)))
    (hv : ∀ r ∈ rs, valid E T D w r) (hn : (ends rs).Nodup)
    {r s : Repair (Fin n)} (hr : r ∈ rs) (hs : s ∈ rs)
    (he : r.center = s.center) : r = s := by
  have h := hv r hr
  have h' := hv s hs
  have hh : s.left = r.left ∨ s.left = r.right := 
    two_iso_neighbors E hcf T h.2.1.1 h.2.2.1.1 h.2.2.2.1
      h.2.2.2.2.1 h.2.2.2.2.2 (by rw [he]; exact h'.2.2.2.2.1) h'.2.1.1.1
  exact ends_disjoint hn hr hs hh (Or.inl rfl)

theorem endpoint_not_center (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hs : ∀ a b, E a b → E b a)
    (rs : List (Repair (Fin n))) (hv : ∀ r ∈ rs, valid E T D w r)
    {v : Fin n} (h : ¬T v) : ¬Removed rs v := by
  rintro ⟨r, hr, he⟩
  exact h (he ▸ repair_center_T E T D w hs (hv r hr))

theorem right_retained (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hs : ∀ a b, E a b → E b a)
    (rs : List (Repair (Fin n))) (hv : ∀ r ∈ rs, valid E T D w r)
    (hn : (ends rs).Nodup) {r : Repair (Fin n)} (hr : r ∈ rs) :
    finalSet E T rs r.right := by
  have h := hv r hr
  refine ⟨Or.inr h.2.2.1.1, endpoint_not_center E T D w hs rs hv h.2.2.1.1.1, ?_⟩
  rintro ⟨s, hs', he⟩
  have he' := ends_disjoint hn hr hs' (Or.inr rfl) (Or.inl he)
  subst s
  exact h.2.2.2.1 he.symm

theorem neighbor_of_removed (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hcf : ClawFree E) (rs : List (Repair (Fin n)))
    (hv : ∀ r ∈ rs, valid E T D w r)
    {u v : Fin n} (hu : Removed rs u) (hvT : ¬T v) (huv : E u v) : v ∈ ends rs := by
  obtain ⟨r,hr,he⟩ := hu
  subst u
  have h := hv r hr
  have h' := ends_intro hr
  have hh := two_iso_neighbors E hcf T h.2.1.1 h.2.2.1.1 h.2.2.2.1
    h.2.2.2.2.1 h.2.2.2.2.2 huv hvT
  rcases hh with e | e
  · simpa [e] using h'.1
  · simpa [e] using h'.2

theorem initial_outside (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hs : ∀ a b, E a b → E b a) (hcf : ClawFree E)
    (rs : List (Repair (Fin n))) (hv : ∀ r ∈ rs, valid E T D w r)
    {v : Fin n} (hvt : ¬T v) (hvi : ¬isoOutside E T v)
    {u : Fin n} (hu : T u) (hvu : E v u) : finalSet E T rs u := by
  refine ⟨Or.inl hu, ?_, ?_⟩
  · intro hrem
    have hh := neighbor_of_removed E T D w hcf rs hv hrem hvt (hs _ _ hvu)
    obtain ⟨r,hr,he⟩ := ends_elim hh
    rcases he with e | e
    · exact hvi (e ▸ (hv r hr).2.1.1)
    · exact hvi (e ▸ (hv r hr).2.2.1.1)
  · rintro ⟨r,hr,he⟩
    exact (hv r hr).2.1.1.1 (he ▸ hu)

theorem final_restraint (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hs : ∀ a b, E a b → E b a) (hcf : ClawFree E)
    (hdom : ∀ v, ¬T v → ∃ u, T u ∧ E v u)
    (hother : ∀ z u, Z E T D z → w u = 2 → E z u →
      ∃ v, T v ∧ E z v ∧ v ≠ u)
    (rs : List (Repair (Fin n))) (hv : ∀ r ∈ rs, valid E T D w r)
    (hn : (ends rs).Nodup) :
    restrained E (finalSet E T rs) := by
  classical
  intro v hvout
  by_cases hrem : Removed rs v
  · obtain ⟨r,hr,he⟩ := hrem
    subst v
    have h := hv r hr
    refine ⟨⟨r.right, right_retained E T D w hs rs hv hn hr, h.2.2.2.2.2⟩,
      ⟨r.left, ?_, h.2.2.2.2.1⟩⟩
    intro hleft
    exact hleft.2.2 ⟨r,hr,rfl⟩
  by_cases hfirst : First rs v
  · obtain ⟨r,hr,he⟩ := hfirst
    subst v
    have h := hv r hr
    obtain ⟨u,huT,heu,hne⟩ := hother r.left r.center h.2.1 h.1 (hs _ _ h.2.2.2.2.1)
    refine ⟨⟨u, ⟨Or.inl huT, ?_, ?_⟩, heu⟩, ⟨r.center, ?_, hs _ _ h.2.2.2.2.1⟩⟩
    · rintro ⟨s,hs',he'⟩
      subst u
      have hh := hv s hs'
      have hend := two_iso_neighbors E hcf T hh.2.1.1 hh.2.2.1.1 hh.2.2.2.1
        hh.2.2.2.2.1 hh.2.2.2.2.2 (hs _ _ heu) h.2.1.1.1
      have heq := ends_disjoint hn hr hs' (Or.inl rfl) hend
      subst s
      exact hne rfl
    · rintro ⟨s,hs',he'⟩
      exact (hv s hs').2.1.1.1 (he' ▸ huT)
    · intro hc
      exact hc.2.1 ⟨r,hr,rfl⟩
  have hvt : ¬T v := fun h => hvout ⟨Or.inl h,hrem,hfirst⟩
  have hvi : ¬isoOutside E T v := fun h => hvout ⟨Or.inr h,hrem,hfirst⟩
  obtain ⟨u,huT,huv⟩ := hdom v hvt
  refine ⟨⟨u, initial_outside E T D w hs hcf rs hv hvt hvi huT huv,huv⟩, ?_⟩
  have hneigh : ∃ x, E v x ∧ ¬T x := by
    apply Classical.byContradiction
    intro hh
    exact hvi ⟨hvt, fun x hex => Classical.byContradiction (fun hxt => hh ⟨x,hex,hxt⟩)⟩
  obtain ⟨x,hvx,hxt⟩ := hneigh
  refine ⟨x, ?_, hvx⟩
  intro hx
  rcases hx.1 with h | h
  · exact hxt h
  · exact hvt (h.2 _ (hs _ _ hvx))

end Graph

section Count
variable {n : Nat}

def slots (w : Fin n → Nat) : List (Fin n × Nat) :=
  (List.finRange n).flatMap (fun u => (List.range (w u)).map (fun j => (u,j)))

theorem slots_length_aux (w : Fin n → Nat) (xs : List (Fin n)) :
    (xs.flatMap (fun u => (List.range (w u)).map (fun j => (u,j)))).length =
    (xs.map w).sum := by
  induction xs with
  | nil => simp
  | cons u xs ih => simp [ih]

theorem slots_length (w : Fin n → Nat) : (slots w).length = ((List.finRange n).map w).sum :=
  slots_length_aux w _

theorem mem_slots (w : Fin n → Nat) (u : Fin n) (j : Nat) (hj : j < w u) :
    (u,j) ∈ slots w := by
  simp only [slots, List.mem_flatMap, List.mem_map]
  exact ⟨u,List.mem_finRange u,j,List.mem_range.mpr hj,rfl⟩

def code (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (rs : List (Repair (Fin n))) (v : Fin n) (q : Fin n × Nat) : Prop :=
  (D v ∧ q.1 = v ∧ q.2 = 0) ∨
  (∃ r ∈ rs, v = r.right ∧ q.1 = r.center ∧ q.2 = 0) ∨
  (Active E T D rs v ∧ E q.1 v ∧
    ((q.2 = 1 ∧ ∀ z, Active E T D rs z → E q.1 z → ¬ z.val < v.val) ∨
     (q.2 = 2 ∧ ∃ z, Active E T D rs z ∧ E q.1 z ∧ z.val < v.val)))

theorem double_one_active (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (rs : List (Repair (Fin n)))
    (hm : ∀ r, valid E T D w r → r.left ∈ ends rs ∨ r.right ∈ ends rs)
    {u a b : Fin n} (hu : w u = 2) (ha : Active E T D rs a) (hb : Active E T D rs b)
    (hua : E u a) (hub : E u b) : a = b := by
  apply Classical.byContradiction
  intro hne
  have hh := hm ⟨u,a,b⟩ ⟨hu,ha.1,hb.1,hne,hua,hub⟩
  exact hh.elim ha.2 hb.2

theorem code_exists (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hs : ∀ a b, E a b → E b a)
    (hTD : ∀ v, T v → D v) (hw : ∀ v, D v ↔ 0 < w v)
    (hmulti : ∀ z, Z E T D z → ∃ u, 2 ≤ w u ∧ E z u)
    (rs : List (Repair (Fin n))) (hv : ∀ r ∈ rs, valid E T D w r)
    (hm : ∀ r, valid E T D w r → r.left ∈ ends rs ∨ r.right ∈ ends rs)
    {v : Fin n} (hS : finalSet E T rs v) :
    ∃ q ∈ slots w, code E T D rs v q := by
  classical
  by_cases hd : D v
  · exact ⟨(v,0),mem_slots w v 0 ((hw v).mp hd),Or.inl ⟨hd,rfl,rfl⟩⟩
  have hz : Z E T D v := by
    refine ⟨?_,hd⟩
    exact hS.1.elim (fun h => False.elim (hd (hTD v h))) id
  by_cases hend : v ∈ ends rs
  · obtain ⟨r,hr,he⟩ := ends_elim hend
    rcases he with he | he
    · exact False.elim (hS.2.2 ⟨r,hr,he⟩)
    · have hpos : 0 < w r.center := by rw [(hv r hr).1]; decide
      exact ⟨(r.center,0),mem_slots w r.center 0 hpos,
        Or.inr (Or.inl ⟨r,hr,he,rfl,rfl⟩)⟩
  have ha : Active E T D rs v := ⟨hz,hend⟩
  obtain ⟨u,hu,heu⟩ := hmulti v hz
  have huv := hs _ _ heu
  by_cases hsm : ∃ z, Active E T D rs z ∧ E u z ∧ z.val < v.val
  · have h3 : 2 < w u := by
      by_cases h2 : w u = 2
      · obtain ⟨z,haz,huz,hlt⟩ := hsm
        have he := double_one_active E T D w rs hm h2 haz ha huz huv
        omega
      · omega
    exact ⟨(u,2),mem_slots w u 2 h3,Or.inr (Or.inr ⟨ha,huv,Or.inr ⟨rfl,hsm⟩⟩)⟩
  · have h1 : 1 < w u := by omega
    exact ⟨(u,1),mem_slots w u 1 h1,Or.inr (Or.inr
      ⟨ha,huv,Or.inl ⟨rfl,fun z hz' hzu hlt => hsm ⟨z,hz',hzu,hlt⟩⟩⟩)⟩

theorem code_injective (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hcf : ClawFree E)
    (rs : List (Repair (Fin n))) (hv : ∀ r ∈ rs, valid E T D w r)
    (hn : (ends rs).Nodup) {x y : Fin n} (q : Fin n × Nat)
    (hx : finalSet E T rs x) (hy : finalSet E T rs y)
    (hcx : code E T D rs x q) (hcy : code E T D rs y q) : x = y := by
  rcases hcx with a | b | c <;> rcases hcy with d | e | f
  · exact a.2.1.symm.trans d.2.1
  · obtain ⟨r,hr,_,hqr,_⟩ := e
    exact False.elim (hx.2.1 ⟨r,hr,a.2.1.symm.trans hqr⟩)
  · rcases f.2.2 with hh | hh <;> omega
  · obtain ⟨r,hr,_,hqr,_⟩ := b
    exact False.elim (hy.2.1 ⟨r,hr,d.2.1.symm.trans hqr⟩)
  · obtain ⟨r,hr,hxr,hqr,_⟩ := b
    obtain ⟨s,hs,hys,hqs,_⟩ := e
    have h := repair_same_center E T D w hcf rs hv hn hr hs (hqr.symm.trans hqs)
    subst s
    exact hxr.trans hys.symm
  · obtain ⟨r,hr,_,_,hj⟩ := b
    rcases f.2.2 with hh | hh <;> omega
  · rcases c.2.2 with hh | hh <;> omega
  · obtain ⟨r,hr,_,_,hj⟩ := e
    rcases c.2.2 with hh | hh <;> omega
  · rcases c.2.2 with hc | hc <;> rcases f.2.2 with hf | hf
    · apply Classical.byContradiction
      intro hne
      by_cases hlt : x.val < y.val
      · exact hf.2 x c.1 c.2.1 hlt
      · have hgt : y.val < x.val := by omega
        exact hc.2 y f.1 f.2.1 hgt
    · omega
    · omega
    · apply Classical.byContradiction
      intro hne
      by_cases hlt : x.val < y.val
      · obtain ⟨z,haz,huz,hzx⟩ := hc.2
        exact at_most_two E hcf T c.1.1.1 f.1.1.1 haz.1.1 c.2.1 f.2.1 huz
          hne (by omega) (by omega)
      · have hgt : y.val < x.val := by omega
        obtain ⟨z,haz,huz,hzy⟩ := hf.2
        exact at_most_two E hcf T c.1.1.1 f.1.1.1 haz.1.1 c.2.1 f.2.1 huz
          hne (by omega) (by omega)

theorem repair_theorem (E : Fin n → Fin n → Prop) (T D : Fin n → Prop)
    (w : Fin n → Nat) (hs : ∀ a b, E a b → E b a) (hcf : ClawFree E)
    (hTD : ∀ v, T v → D v) (hw : ∀ v, D v ↔ 0 < w v)
    (hdom : ∀ v, ¬T v → ∃ u, T u ∧ E v u)
    (hmulti : ∀ z, Z E T D z → ∃ u, 2 ≤ w u ∧ E z u)
    (hother : ∀ z u, Z E T D z → w u = 2 → E z u →
      ∃ v, T v ∧ E z v ∧ v ≠ u) :
    ∃ xs : List (Fin n), xs.Nodup ∧ restrained E (fun v => v ∈ xs) ∧
      xs.length ≤ ((List.finRange n).map w).sum := by
  classical
  obtain ⟨rs,hv,hn,hm⟩ := maximal_pairs (valid E T D w)
    (fun r hr => hr.2.2.2.1) (allRepairs n)
  have hmax : ∀ r, valid E T D w r → r.left ∈ ends rs ∨ r.right ∈ ends rs :=
    fun r => hm r (allRepairs_complete r)
  let xs := (List.finRange n).filter (fun v => decide (finalSet E T rs v))
  have hmem (v : Fin n) : v ∈ xs ↔ finalSet E T rs v := by simp [xs]
  have hnd : xs.Nodup := (List.nodup_finRange n).filter _
  refine ⟨xs,hnd,?_,?_⟩
  · have hr := final_restraint E T D w hs hcf hdom hother rs hv hn
    intro v hvo
    have hvout : ¬ finalSet E T rs v := fun h => hvo ((hmem v).mpr h)
    obtain ⟨⟨a,ha,hea⟩,⟨b,hb,heb⟩⟩ := hr v hvout
    exact ⟨⟨a,(hmem a).mpr ha,hea⟩,⟨b,fun h => hb ((hmem b).mp h),heb⟩⟩
  · rw [← slots_length w]
    apply code_bound (code E T D rs) xs (slots w) hnd
    · intro v hv'
      exact code_exists E T D w hs hTD hw hmulti rs hv hmax ((hmem v).mp hv')
    · intro x hx y hy q hcx hcy
      exact code_injective E T D w hcf rs hv hn q ((hmem x).mp hx) ((hmem y).mp hy) hcx hcy

end Count

section Rainbow
variable {n : Nat}

theorem maximal_independent (E : Fin n → Fin n → Prop)
    (hs : ∀ a b, E a b → E b a) (hirr : ∀ a, ¬E a a)
    (P : Fin n → Prop) (xs : List (Fin n)) :
    ∃ J : Fin n → Prop, (∀ v, J v → P v) ∧
      (∀ a b, J a → J b → ¬ E a b) ∧
      (∀ v ∈ xs, P v → J v ∨ ∃ u, J u ∧ E v u) := by
  classical
  induction xs with
  | nil => exact ⟨fun _ => False, by simp, by simp, by simp⟩
  | cons a xs ih =>
    obtain ⟨J,hJ,hind,hmax⟩ := ih
    by_cases h : P a ∧ ¬ (∃ u, J u ∧ E a u)
    · refine ⟨fun v => J v ∨ v = a, ?_, ?_, ?_⟩
      · intro v hv
        exact hv.elim (hJ v) (fun e => e ▸ h.1)
      · intro u v hu hv huv
        rcases hu with hu | hu <;> rcases hv with hv | hv
        · exact hind u v hu hv huv
        · exact h.2 ⟨u,hu,hs _ _ (hv ▸ huv)⟩
        · exact h.2 ⟨v,hv,hu ▸ huv⟩
        · subst u; subst v; exact hirr a huv
      · intro v hv hP
        rcases List.mem_cons.mp hv with e | e
        · exact Or.inl (Or.inr e)
        · rcases hmax v e hP with hj | ⟨u,hu,heu⟩
          · exact Or.inl (Or.inl hj)
          · exact Or.inr ⟨u,Or.inl hu,heu⟩
    · refine ⟨J,hJ,hind,?_⟩
      intro v hv hP
      rcases List.mem_cons.mp hv with e | e
      · subst v
        exact Or.inr (Classical.byContradiction (fun hh => h ⟨hP,hh⟩))
      · exact hmax v e hP

theorem single_label {cs : List (Fin 3)} (hlen : cs.length < 2)
    {a b : Fin 3} (ha : a ∈ cs) (hb : b ∈ cs) : a = b := by
  cases cs with
  | nil => simp at ha
  | cons c cs =>
    cases cs with
    | nil =>
      simp at ha hb
      exact ha.trans hb.symm
    | cons d cs => simp at hlen; omega

theorem missing_label {cs : List (Fin 3)} (hlen : cs.length = 2) :
    ∃ c : Fin 3, c ∉ cs := by
  apply Classical.byContradiction
  intro hh
  have hsub : List.finRange 3 ⊆ cs := fun c _ =>
    Classical.byContradiction (fun hc => hh ⟨c,hc⟩)
  have hc := (List.nodup_finRange 3).length_le_of_subset hsub
  simp [hlen] at hc

/-- Standard set-valued 3-rainbow domination, for arbitrary finite simple claw-free
    graphs. The conclusion is an ordinary restrained dominating vertex set;
    the upper bound is the total number of labels, not just the support size. -/
theorem standard_rainbow_three (E : Fin n → Fin n → Prop)
    (hs : ∀ a b, E a b → E b a) (hirr : ∀ a, ¬ E a a)
    (hcf : ClawFree E) (f : Fin n → List (Fin 3))
    (hdom : ∀ v, f v = [] → ∀ c : Fin 3, ∃ u, E v u ∧ c ∈ f u) :
    ∃ xs : List (Fin n), xs.Nodup ∧ restrained E (fun v => v ∈ xs) ∧
      xs.length ≤ ((List.finRange n).map (fun v => (f v).length)).sum := by
  classical
  let w := fun v => (f v).length
  let D := fun v => 0 < w v
  let T0 := fun v => 2 ≤ w v ∨ (0 : Fin 3) ∈ f v
  let P := fun v => D v ∧ ¬T0 v ∧ ∀ u, T0 u → ¬ E v u
  obtain ⟨J,hJ,hind,hmax⟩ := maximal_independent E hs hirr P (List.finRange n)
  let T := fun v => T0 v ∨ J v
  have hpos {v : Fin n} {c : Fin 3} (h : c ∈ f v) : D v := by
    show 0 < (f v).length
    exact List.length_pos_of_mem h
  have hemp {v : Fin n} (h : ¬D v) : f v = [] := by
    apply List.eq_nil_of_length_eq_zero
    show w v = 0
    exact Nat.eq_zero_of_not_pos h
  have h0D {v : Fin n} (h : T0 v) : D v := by
    rcases h with h | h
    · show 0 < w v; omega
    · exact hpos h
  have hTD : ∀ v, T v → D v := fun v h => h.elim h0D (fun hj => (hJ v hj).1)
  apply repair_theorem E T D w hs hcf hTD (fun _ => Iff.rfl)
  · intro v hv
    by_cases hd : D v
    · by_cases he : ∃ u, T0 u ∧ E v u
      · obtain ⟨u,hu,heu⟩ := he
        exact ⟨u,Or.inl hu,heu⟩
      · have hp : P v := ⟨hd,fun h => hv (Or.inl h),fun u hu heu => he ⟨u,hu,heu⟩⟩
        rcases hmax v (List.mem_finRange v) hp with hj | ⟨u,hu,heu⟩
        · exact False.elim (hv (Or.inr hj))
        · exact ⟨u,Or.inr hu,heu⟩
    · obtain ⟨u,heu,hc⟩ := hdom v (hemp hd) 0
      exact ⟨u,Or.inl (Or.inr hc),heu⟩
  · intro z hz
    apply Classical.byContradiction
    intro hn
    obtain ⟨a,ha,ha0⟩ := hdom z (hemp hz.2) 0
    obtain ⟨b,hb,hb1⟩ := hdom z (hemp hz.2) 1
    obtain ⟨c,hc,hc2⟩ := hdom z (hemp hz.2) 2
    have hsingle (v : Fin n) (hev : E z v) : (f v).length < 2 := by
      exact Nat.lt_of_not_ge (fun h => hn ⟨v,h,hev⟩)
    have hsa := hsingle a ha
    have hsb := hsingle b hb
    have hsc := hsingle c hc
    have hab : a ≠ b := by
      intro h; subst b
      have hh := single_label hsa ha0 hb1
      contradiction
    have hac : a ≠ c := by
      intro h; subst c
      have hh := single_label hsa ha0 hc2
      contradiction
    have hbc : b ≠ c := by
      intro h; subst c
      have hh := single_label hsb hb1 hc2
      contradiction
    have haT : T0 a := Or.inr ha0
    have hb0 : ¬ T0 b := by
      intro ht
      rcases ht with h | h
      · exact Nat.not_le_of_lt hsb h
      · have hh := single_label hsb hb1 h
        contradiction
    have hc0 : ¬ T0 c := by
      intro ht
      rcases ht with h | h
      · exact Nat.not_le_of_lt hsc h
      · have hh := single_label hsc hc2 h
        contradiction
    have hbJ : J b := (hz.1.2 b hb).resolve_left hb0
    have hcJ : J c := (hz.1.2 c hc).resolve_left hc0
    rcases hcf z a b c ha hb hc hab hac hbc with hh | hh | hh
    · exact (hJ b hbJ).2.2 a haT (hs _ _ hh)
    · exact (hJ c hcJ).2.2 a haT (hs _ _ hh)
    · exact hind b c hbJ hcJ hh
  · intro z u hz hu _
    obtain ⟨c,hc⟩ := missing_label hu
    obtain ⟨v,hvz,hcv⟩ := hdom z (hemp hz.2) c
    refine ⟨v,hz.1.2 v hvz,hvz,?_⟩
    intro h; subst v
    exact hc hcv

end Rainbow

#print axioms maximal_pairs
#print axioms code_bound
#print axioms final_restraint
#print axioms code_injective
#print axioms repair_theorem
#print axioms standard_rainbow_three

section MoreColors
variable {n k : Nat}

/-- Every standard k-rainbow labeling with k >= 3 admits the same bound.
    Mapping colors onto three colors retains all label-list lengths and never
    creates a new empty support vertex. No distinct-label assumption is needed. -/
theorem standard_rainbow_at_least_three (E : Fin n → Fin n → Prop)
    (hs : ∀ a b, E a b → E b a) (hirr : ∀ a, ¬ E a a)
    (hcf : ClawFree E) (hk : 3 ≤ k) (f : Fin n → List (Fin k))
    (hdom : ∀ v, f v = [] → ∀ c : Fin k, ∃ u, E v u ∧ c ∈ f u) :
    ∃ xs : List (Fin n), xs.Nodup ∧ restrained E (fun v => v ∈ xs) ∧
      xs.length ≤ ((List.finRange n).map (fun v => (f v).length)).sum := by
  let color : Fin k → Fin 3 := fun c => ⟨c.val % 3, Nat.mod_lt _ (by decide)⟩
  let g := fun v => (f v).map color
  have hg (v : Fin n) (hv : g v = []) (c : Fin 3) : ∃ u, E v u ∧ c ∈ g u := by
    have he : f v = [] := by simpa [g] using hv
    let d : Fin k := ⟨c.val, by have := c.isLt; omega⟩
    obtain ⟨u,heu,hdu⟩ := hdom v he d
    refine ⟨u,heu, List.mem_map.mpr ⟨d,hdu,?_⟩⟩
    apply Fin.eq_of_val_eq
    show c.val % 3 = c.val
    exact Nat.mod_eq_of_lt c.isLt
  obtain ⟨xs,hn,hr,hb⟩ := standard_rainbow_three E hs hirr hcf g hg
  exact ⟨xs,hn,hr,by simpa [g] using hb⟩

#print axioms standard_rainbow_at_least_three
end MoreColors

end Rainbow15
