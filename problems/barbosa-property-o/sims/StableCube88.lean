import Std

namespace StableCube88

abbrev Bits := Nat → Bool
abbrev Fun := Bits → Int

def setBit (b : Bits) (v : Nat) (x : Bool) : Bits := fun u => if u = v then x else b u

def Dep (s : List Nat) (f : Fun) : Prop :=
  ∀ a b, (∀ v ∈ s, a v = b v) → f a = f b

def cubeSum : List Nat → Fun → Fun
  | [], f => f
  | v :: vs, f => fun b => cubeSum vs f (setBit b v false) + cubeSum vs f (setBit b v true)

def cubeDiff : List Nat → Fun → Fun
  | [], f => f
  | v :: vs, f => fun b => cubeDiff vs f (setBit b v true) - cubeDiff vs f (setBit b v false)

theorem set_agree {s : List Nat} {a b : Bits} (h : ∀ v ∈ s, a v = b v) (u : Nat) (x : Bool) :
    ∀ v ∈ s, setBit a u x v = setBit b u x v := by
  intro v hv; simp [setBit, h v hv]

theorem sum_dep {s : List Nat} {f : Fun} (h : Dep s f) (xs : List Nat) : Dep s (cubeSum xs f) := by
  induction xs with
  | nil => exact h
  | cons v vs ih =>
    intro a b hab
    simp only [cubeSum, ih _ _ (set_agree hab v false), ih _ _ (set_agree hab v true)]

theorem diff_dep {s : List Nat} {f : Fun} (h : Dep s f) (xs : List Nat) : Dep s (cubeDiff xs f) := by
  induction xs with
  | nil => exact h
  | cons v vs ih =>
    intro a b hab
    simp only [cubeDiff, ih _ _ (set_agree hab v false), ih _ _ (set_agree hab v true)]

theorem diff_missing {s xs : List Nat} {f : Fun} (h : Dep s f) {v : Nat} (hv : v ∈ xs) (hm : v ∉ s) (b : Bits) :
    cubeDiff xs f b = 0 := by
  induction xs generalizing b with
  | nil => simp at hv
  | cons w ws ih =>
    by_cases hw : v = w
    · subst w
      have ha : ∀ u ∈ s, setBit b v true u = setBit b v false u := by
        intro u hu; have hn : u ≠ v := by intro he; subst u; exact hm hu
        simp [setBit, hn]
      simp only [cubeDiff, diff_dep h ws _ _ ha, Int.sub_self]
    · have hvt : v ∈ ws := (List.mem_cons.mp hv).resolve_left hw
      simp only [cubeDiff, ih hvt, Int.sub_self]

theorem sum_add (xs : List Nat) (f g : Fun) (b : Bits) :
    cubeSum xs (fun a => f a + g a) b = cubeSum xs f b + cubeSum xs g b := by
  induction xs generalizing b with
  | nil => rfl
  | cons v vs ih => simp only [cubeSum, ih]; omega

theorem diff_add (xs : List Nat) (f g : Fun) (b : Bits) :
    cubeDiff xs (fun a => f a + g a) b = cubeDiff xs f b + cubeDiff xs g b := by
  induction xs generalizing b with
  | nil => rfl
  | cons v vs ih => simp only [cubeDiff, ih]; omega

theorem sum_const (xs : List Nat) (z : Int) (b : Bits) :
    cubeSum xs (fun _ => z) b = (2:Int)^xs.length * z := by
  induction xs generalizing b with
  | nil => simp [cubeSum]
  | cons v vs ih =>
    simp only [cubeSum, ih, List.length_cons, Int.pow_succ]
    rw [show (2:Int)^vs.length * 2 * z = 2 * ((2:Int)^vs.length * z) by ac_rfl]
    omega

theorem diff_const (xs : List Nat) (z : Int) (b : Bits) (h : xs ≠ []) :
    cubeDiff xs (fun _ => z) b = 0 := by
  cases xs with
  | nil => contradiction
  | cons v vs =>
    exact diff_missing (s := []) (fun _ _ _ => rfl) (by simp : v ∈ v :: vs) (by simp) b

theorem diff_zero (xs : List Nat) (b : Bits) : cubeDiff xs (fun _ => 0) b = 0 := by
  cases xs with
  | nil => rfl
  | cons v vs => exact diff_const _ 0 b (by simp)

theorem sum_list (xs : List Nat) (ls : List Fun) (b : Bits) :
    cubeSum xs (fun a => (ls.map fun f => f a).sum) b = (ls.map fun f => cubeSum xs f b).sum := by
  induction ls with
  | nil => simp [sum_const]
  | cons f fs ih => simp only [List.map_cons, List.sum_cons, sum_add, ih]

theorem diff_list (xs : List Nat) (ls : List Fun) (b : Bits) :
    cubeDiff xs (fun a => (ls.map fun f => f a).sum) b = (ls.map fun f => cubeDiff xs f b).sum := by
  induction ls with
  | nil => simp only [List.map_nil, List.sum_nil, diff_zero]
  | cons f fs ih => simp only [List.map_cons, List.sum_cons, diff_add, ih]

theorem sum_nonneg (xs : List Nat) (f : Fun) (h : ∀ b, 0 ≤ f b) (b : Bits) : 0 ≤ cubeSum xs f b := by
  induction xs generalizing b with
  | nil => exact h b
  | cons v vs ih => exact Int.add_nonneg (ih _) (ih _)

theorem sum_ge (xs : List Nat) (f g : Fun) (h : ∀ b, f b ≤ g b) (b : Bits) :
    cubeSum xs f b ≤ cubeSum xs g b := by
  induction xs generalizing b with
  | nil => exact h b
  | cons v vs ih => exact Int.add_le_add (ih _) (ih _)

theorem sum_pos (xs : List Nat) (f : Fun) (hn : ∀ b, 0 ≤ f b) (b c : Bits)
    (ha : ∀ v, v ∉ xs → b v = c v) (hp : 0 < f c) : 0 < cubeSum xs f b := by
  induction xs generalizing b with
  | nil =>
    have he : b = c := funext fun v => ha v (by simp)
    simpa [cubeSum, he] using hp
  | cons v vs ih =>
    have hag : ∀ u, u ∉ vs → setBit b v (c v) u = c u := by
      intro u hu; by_cases he : u = v
      · simp [setBit, he]
      · simp [setBit, he, ha u (by simp [he, hu])]
    have hpos := ih (setBit b v (c v)) hag
    have h0 := sum_nonneg vs f hn (setBit b v false)
    have h1 := sum_nonneg vs f hn (setBit b v true)
    cases hc : c v with
    | false => rw [hc] at hpos; simp only [cubeSum]; omega
    | true => rw [hc] at hpos; simp only [cubeSum]; omega

theorem set_comm (b : Bits) {u v : Nat} (h : u ≠ v) (x y : Bool) :
    setBit (setBit b u x) v y = setBit (setBit b v y) u x := by
  funext w
  by_cases hu : w = u <;> by_cases hv : w = v <;> simp_all [setBit]

theorem sum_perm {xs ys : List Nat} (h : xs.Perm ys) (f : Fun) (b : Bits) :
    cubeSum xs f b = cubeSum ys f b := by
  induction h generalizing b with
  | nil => rfl
  | cons v h ih => simp only [cubeSum, ih]
  | swap u v vs =>
    by_cases he : u = v
    · subst v; rfl
    · simp only [cubeSum, set_comm b he false false, set_comm b he false true,
        set_comm b he true false, set_comm b he true true]; omega
  | trans h1 h2 ih1 ih2 => exact (ih1 b).trans (ih2 b)

theorem sum_extra (xs s : List Nat) (f : Fun) (h : Dep s f) (hd : ∀ v ∈ xs, v ∉ s) (b : Bits) :
    cubeSum (xs ++ s) f b = (2:Int)^xs.length * cubeSum s f b := by
  induction xs generalizing b with
  | nil => simp
  | cons v vs ih =>
    have hdv := hd v (by simp)
    have hdt : ∀ w ∈ vs, w ∉ s := fun w hw => hd w (by simp [hw])
    have hEq : ∀ x : Bool, cubeSum s f (setBit b v x) = cubeSum s f b := by
      intro x; apply sum_dep h
      intro u hu; have hn : u ≠ v := by intro he; subst u; exact hdv hu
      simp [setBit, hn]
    simp only [List.cons_append, cubeSum, ih hdt, hEq, List.length_cons, Int.pow_succ]
    rw [show (2:Int)^vs.length * 2 * cubeSum s f b = 2 * ((2:Int)^vs.length * cubeSum s f b) by ac_rfl]
    omega

theorem sum_restrict {vs s : List Nat} (hv : vs.Nodup) (hs : s.Nodup) (hsub : s ⊆ vs)
    (f : Fun) (hf : Dep s f) (b : Bits) :
    cubeSum vs f b = (2:Int)^(vs.length-s.length) * cubeSum s f b := by
  let rest := vs.filter fun v => !(s.contains v)
  have hr : rest.Nodup := (List.filter_sublist (p := fun v => !(s.contains v)) (l := vs)).nodup hv
  have hd : ∀ v ∈ rest, v ∉ s := by intro v h; simpa [rest] using (List.mem_filter.mp h).2
  have hnd : (rest ++ s).Nodup := List.nodup_append.mpr ⟨hr, hs, fun v hv w hw he => hd v hv (he ▸ hw)⟩
  have hp : vs.Perm (rest ++ s) := (List.perm_ext_iff_of_nodup hv hnd).mpr (by
    intro v; simp only [List.mem_append, rest, List.mem_filter, Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not]
    constructor
    · intro h; by_cases hm : v ∈ s <;> simp [h, hm]
    · intro h; rcases h with h | h; exact h.1; exact hsub h)
  have hl := hp.length_eq; simp only [List.length_append] at hl
  rw [sum_perm hp f b, sum_extra rest s f hf hd b]
  congr 2; omega

-- A cylinder of exactly one Boolean assignment on a nodup support.
noncomputable def indicator (s : List Nat) (t : Bits) : Fun := fun b =>
  if ∀ v ∈ s, b v = t v then 1 else 0

theorem indicator_dep (s : List Nat) (t : Bits) : Dep s (indicator s t) := by
  classical
  intro a b h; unfold indicator
  have he : (∀ v ∈ s, a v = t v) ↔ (∀ v ∈ s, b v = t v) := by
    constructor
    · intro ha v hv; exact (h v hv).symm.trans (ha v hv)
    · intro hb v hv; exact (h v hv).trans (hb v hv)
  simp [he]

-- Restricting the first variable makes the remaining indicator or zero.
theorem indicator_set_head {v : Nat} {s : List Nat} (hn : v ∉ s) (t : Bits) (x : Bool) (b : Bits) :
    indicator (v :: s) t (setBit b v x) = if x = t v then indicator s t b else 0 := by
  classical
  unfold indicator
  simp only [List.mem_cons, forall_eq_or_imp, setBit, ite_true]
  have he : (∀ u ∈ s, (if u = v then x else b u) = t u) ↔ ∀ u ∈ s, b u = t u := by
    constructor <;> intro h u hu
    all_goals
      have hne : u ≠ v := by intro he; subst u; exact hn hu
      simpa [hne] using h u hu
  by_cases h : x = t v
  · simp only [h, true_and, ite_true]
    have he' : (∀ u ∈ s, (if u = v then t v else b u) = t u) ↔ ∀ u ∈ s, b u = t u := by simpa [h] using he
    simp [he']
  · simp [h]

theorem diff_congr (xs : List Nat) {f g : Fun} (h : ∀ b, f b = g b) (b : Bits) :
    cubeDiff xs f b = cubeDiff xs g b := by
  have he : f = g := funext h
  rw [he]

theorem diff_neg (xs : List Nat) (f : Fun) (b : Bits) :
    cubeDiff xs (fun a => -f a) b = -cubeDiff xs f b := by
  induction xs generalizing b with
  | nil => rfl
  | cons v vs ih => simp only [cubeDiff, ih]; omega

-- Updating a variable not in the summation list commutes through the contrast.
theorem diff_set_outside (xs : List Nat) (f : Fun) (v : Nat) (hn : v ∉ xs) (x : Bool) (b : Bits) :
    cubeDiff xs f (setBit b v x) = cubeDiff xs (fun a => f (setBit a v x)) b := by
  induction xs generalizing b with
  | nil => rfl
  | cons w ws ih =>
    have hw : w ≠ v := by intro h; subst w; exact hn (by simp)
    have ht : v ∉ ws := fun h => hn (by simp [h])
    simp only [cubeDiff, set_comm b hw.symm x false, set_comm b hw.symm x true, ih ht]

theorem indicator_diff {s : List Nat} (hn : s.Nodup) (t b : Bits) :
    cubeDiff s (indicator s t) b = 1 ∨ cubeDiff s (indicator s t) b = -1 := by
  induction s generalizing b with
  | nil => left; simp [cubeDiff, indicator]
  | cons v vs ih =>
    have hv := (List.nodup_cons.mp hn).1
    have hs := (List.nodup_cons.mp hn).2
    have he := ih hs b
    simp only [cubeDiff, diff_set_outside vs _ v hv]
    rw [diff_congr vs (indicator_set_head hv t true) b, diff_congr vs (indicator_set_head hv t false) b]
    cases t v with
    | false =>
      simp only [Bool.true_eq_false, ite_false, ite_true, diff_zero]
      change 0 - cubeDiff vs (indicator vs t) b = 1 ∨ 0 - cubeDiff vs (indicator vs t) b = -1
      omega
    | true =>
      simp only [Bool.false_eq_true, ite_false, ite_true, diff_zero]
      change cubeDiff vs (indicator vs t) b - 0 = 1 ∨ cubeDiff vs (indicator vs t) b - 0 = -1
      omega

-- Literal finite oriented hypergraph semantics. A source order is a permutation
-- of the vertex list, and a consistent edge is a sublist of that order.
def PropertyO (vs : List Nat) (es : List (List Nat)) : Prop :=
  ∀ ord, ord.Perm vs → ∃ e ∈ es, e.Sublist ord

def Before (r : Nat → Nat) (b : Bits) (u v : Nat) : Prop :=
  (b u = false ∧ b v = true) ∨ (b u = b v ∧ r u < r v)

def Base (r : Nat → Nat) (e : List Nat) : Prop := e.Pairwise (fun a b => r a < r b)

noncomputable def hit (r : Nat → Nat) (e : List Nat) : Fun := by
  classical
  exact fun b => if e.Pairwise (Before r b) then 1 else 0

noncomputable def hits (r : Nat → Nat) (es : List (List Nat)) : Fun :=
  fun b => (es.map fun e => hit r e b).sum

def Stable (ord : List Nat) (b : Bits) : List Nat :=
  ord.filter (fun v => !b v) ++ ord.filter b

theorem rank_sorted (ord : List Nat) (hn : ord.Nodup) :
    ord.Pairwise (fun a b => ord.idxOf a < ord.idxOf b) := by
  induction ord with
  | nil => simp
  | cons a tail ih =>
    have hnt := List.nodup_cons.mp hn
    apply List.pairwise_cons.mpr
    refine ⟨?_, ?_⟩
    · intro v hv
      have hne : a ≠ v := by intro he; subst v; exact hnt.1 hv
      simp [List.idxOf_cons, hne]
    · apply (ih hnt.2).imp_of_mem
      intro u v hu hv hlt
      have hneU : a ≠ u := by intro he; subst u; exact hnt.1 hu
      have hneV : a ≠ v := by intro he; subst v; exact hnt.1 hv
      simpa [List.idxOf_cons, hneU, hneV] using hlt

theorem stable_perm (ord : List Nat) (b : Bits) : (Stable ord b).Perm ord := by
  simpa [Stable] using List.filter_append_perm (fun v => !b v) ord

theorem stable_sorted (ord : List Nat) (hn : ord.Nodup) (b : Bits) :
    (Stable ord b).Pairwise (Before ord.idxOf b) := by
  unfold Stable
  apply List.pairwise_append.mpr
  refine ⟨?_, ?_, ?_⟩
  · apply ((rank_sorted ord hn).sublist (List.filter_sublist (p := fun v => !b v))).imp_of_mem
    intro u v hu hv hlt
    have hu0 : b u = false := by simpa using (List.mem_filter.mp hu).2
    have hv0 : b v = false := by simpa using (List.mem_filter.mp hv).2
    exact Or.inr ⟨hu0.trans hv0.symm, hlt⟩
  · apply ((rank_sorted ord hn).sublist (List.filter_sublist (p := b))).imp_of_mem
    intro u v hu hv hlt
    exact Or.inr ⟨(List.mem_filter.mp hu).2.trans (List.mem_filter.mp hv).2.symm, hlt⟩
  · intro u hu v hv
    exact Or.inl ⟨by simpa using (List.mem_filter.mp hu).2, (List.mem_filter.mp hv).2⟩

theorem hit_dep (r : Nat → Nat) (e : List Nat) : Dep e (hit r e) := by
  classical
  intro a b hab
  have he : e.Pairwise (Before r a) ↔ e.Pairwise (Before r b) := by
    constructor <;> intro h
    · apply h.imp_of_mem
      intro u v hu hv hr; simpa [Before, hab u hu, hab v hv] using hr
    · apply h.imp_of_mem
      intro u v hu hv hr; simpa [Before, ← hab u hu, ← hab v hv] using hr
  simp [hit, he]

theorem hit_val (r : Nat → Nat) (e : List Nat) (b : Bits) : hit r e b = 0 ∨ hit r e b = 1 := by
  classical
  unfold hit; split <;> simp

theorem hit_nonneg (r : Nat → Nat) (e : List Nat) (b : Bits) : 0 ≤ hit r e b := by
  rcases hit_val r e b with h | h <;> omega

theorem hit_one_iff (r : Nat → Nat) (e : List Nat) (b : Bits) :
    hit r e b = 1 ↔ e.Pairwise (Before r b) := by
  classical
  simp [hit]

theorem hit_zero_bits (r : Nat → Nat) (e : List Nat) :
    hit r e (fun _ => false) = 1 ↔ Base r e := by
  rw [hit_one_iff]
  constructor <;> intro h
  · exact h.imp (fun hr => by simpa [Before] using hr)
  · exact h.imp (fun hr => by simpa [Before] using hr)

theorem hits_nonneg (r : Nat → Nat) (es : List (List Nat)) (b : Bits) : 0 ≤ hits r es b := by
  induction es with
  | nil => simp [hits]
  | cons e tail ih =>
    have he := hit_nonneg r e b
    change 0 ≤ hit r e b + hits r tail b
    omega

theorem hits_append (r : Nat → Nat) (pre post : List (List Nat)) (b : Bits) :
    hits r (pre ++ post) b = hits r pre b + hits r post b := by simp [hits, List.sum_append]

theorem hit_le_hits (r : Nat → Nat) (es : List (List Nat)) (e : List Nat) (he : e ∈ es) (b : Bits) :
    hit r e b ≤ hits r es b := by
  obtain ⟨pre, post, h⟩ := List.append_of_mem he
  rw [h, hits_append]
  have h1 := hits_nonneg r pre b
  have h2 := hits_nonneg r post b
  change hit r e b ≤ hits r pre b + (hit r e b + hits r post b)
  omega

theorem hits_cover (ord : List Nat) (es : List (List Nat)) (hn : ord.Nodup) (hO : PropertyO ord es) :
    ∀ b, 1 ≤ hits ord.idxOf es b := by
  intro b
  obtain ⟨e, he, hsub⟩ := hO (Stable ord b) (stable_perm ord b)
  have hh : hit ord.idxOf e b = 1 := (hit_one_iff _ _ _).mpr ((stable_sorted ord hn b).sublist hsub)
  have h := hit_le_hits ord.idxOf es e he b
  omega

-- A nonincreasing base sequence has an adjacent inversion.
theorem adjacent_bad (r : Nat → Nat) (e : List Nat) (h : ¬ Base r e) :
    ∃ pre u v post, e = pre ++ u :: v :: post ∧ r v ≤ r u := by
  induction e with
  | nil => simp [Base] at h
  | cons u tail ih =>
    cases tail with
    | nil => simp [Base] at h
    | cons v post =>
      by_cases hlt : r u < r v
      · have ht : ¬ Base r (v :: post) := by
          intro ht
          apply h
          apply List.pairwise_cons.mpr
          refine ⟨?_, ht⟩
          intro w hw
          rcases List.mem_cons.mp hw with he | hw
          · subst w; exact hlt
          · exact Nat.lt_trans hlt ((List.pairwise_cons.mp ht).1 w hw)
        obtain ⟨pre, a, b, q, he, hab⟩ := ih ht
        exact ⟨u :: pre, a, b, q, by simp only [List.cons_append, ← he], hab⟩
      · exact ⟨[], u, v, post, rfl, by omega⟩

theorem bad_forces {r : Nat → Nat} {b : Bits} {u v : Nat} (h : Before r b u v) (hb : r v ≤ r u) :
    b u = false ∧ b v = true := by
  rcases h with h | h
  · exact h
  · omega

theorem before_false {r : Nat → Nat} {b : Bits} {u v : Nat} (h : Before r b u v) (hb : b v = false) : b u = false := by
  rcases h with h | h
  · simp_all
  · exact h.1.trans hb

theorem before_true {r : Nat → Nat} {b : Bits} {u v : Nat} (h : Before r b u v) (hb : b u = true) : b v = true := by
  rcases h with h | h
  · exact h.2
  · exact h.1.symm.trans hb

theorem hit_unique (r : Nat → Nat) (e : List Nat) (hbase : ¬ Base r e)
    (b c : Bits) (hb : hit r e b = 1) (hc : hit r e c = 1) : ∀ w ∈ e, b w = c w := by
  obtain ⟨pre,u,v,post,he,hinv⟩ := adjacent_bad r e hbase
  subst e
  have hb' := (hit_one_iff _ _ _).mp hb
  have hc' := (hit_one_iff _ _ _).mp hc
  have hpreB := List.pairwise_append.mp hb'
  have hpreC := List.pairwise_append.mp hc'
  have htailB := List.pairwise_cons.mp hpreB.2.1
  have htailC := List.pairwise_cons.mp hpreC.2.1
  have hbadB := bad_forces (htailB.1 v (by simp)) hinv
  have hbadC := bad_forces (htailC.1 v (by simp)) hinv
  intro w hw
  rcases List.mem_append.mp hw with hp | ht
  · exact (before_false (hpreB.2.2 w hp u (by simp)) hbadB.1).trans
      (before_false (hpreC.2.2 w hp u (by simp)) hbadC.1).symm
  · rcases List.mem_cons.mp ht with he | ht
    · subst w; exact hbadB.1.trans hbadC.1.symm
    · rcases List.mem_cons.mp ht with he | ht
      · subst w; exact hbadB.2.trans hbadC.2.symm
      · exact (before_true ((List.pairwise_cons.mp htailB.2).1 w ht) hbadB.2).trans
          (before_true ((List.pairwise_cons.mp htailC.2).1 w ht) hbadC.2).symm

theorem hit_indicator (r : Nat → Nat) (e : List Nat) (hbase : ¬ Base r e) (t : Bits) (ht : hit r e t = 1) :
    ∀ b, hit r e b = indicator e t b := by
  classical
  intro b
  by_cases h : ∀ v ∈ e, b v = t v
  · rw [hit_dep r e b t h, ht]; simp [indicator]; exact h
  · have hn : hit r e b ≠ 1 := fun hh => h (hit_unique r e hbase b t hh ht)
    rcases hit_val r e b with hz | ho
    · simp [indicator, h, hz]
    · exact False.elim (hn ho)

theorem support_missing {e f : List Nat} (he : e.Nodup) (hf : f.Nodup) (hlen : e.length = f.length)
    (hnot : ¬ e.Perm f) : ∃ v ∈ e, v ∉ f := by
  classical
  apply Classical.byContradiction
  intro hn
  have hs : e ⊆ f := by
    intro v hv
    apply Classical.byContradiction
    intro h; exact hn ⟨v,hv,h⟩
  have hs' : f ⊆ e := by
    intro v hv
    apply Classical.byContradiction
    intro h
    have hn' : (v :: e).Nodup := List.nodup_cons.mpr ⟨h,he⟩
    have hsub : v :: e ⊆ f := by
      intro u hu
      rcases List.mem_cons.mp hu with heq | hm
      · subst u; exact hv
      · exact hs hm
    have hle := hn'.length_le_of_subset hsub
    simp only [List.length_cons] at hle; omega
  exact hnot ((List.perm_ext_iff_of_nodup he hf).mpr (fun v => ⟨fun h => hs h,fun h => hs' h⟩))

theorem diff_hits (xs : List Nat) (r : Nat → Nat) (es : List (List Nat)) (b : Bits) :
    cubeDiff xs (hits r es) b = (es.map fun e => cubeDiff xs (hit r e) b).sum := by
  unfold hits
  simpa only [List.map_map, Function.comp_def] using diff_list xs (es.map (hit r)) b

theorem sum_hits (xs : List Nat) (r : Nat → Nat) (es : List (List Nat)) (b : Bits) :
    cubeSum xs (hits r es) b = (es.map fun e => cubeSum xs (hit r e) b).sum := by
  unfold hits
  simpa only [List.map_map, Function.comp_def] using sum_list xs (es.map (hit r)) b

theorem map_sum_zero {α : Type} (ls : List α) (f : α → Int) (h : ∀ x ∈ ls, f x = 0) :
    (ls.map f).sum = 0 := by
  induction ls with
  | nil => rfl
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons, h a (by simp), ih (fun x hx => h x (by simp [hx])), Int.zero_add]

theorem map_sum_factor {α : Type} (ls : List α) (f : α → Int) (c : Int) :
    (ls.map fun x => c * f x).sum = c * (ls.map f).sum := by
  induction ls with
  | nil => simp
  | cons a as ih => simp only [List.map_cons, List.sum_cons, ih, Int.mul_add]

-- If an edge with a base inversion hits even once, its unique full-support
-- contrast survives in the total because every other support omits a variable.
theorem surviving_contrast (r : Nat → Nat) (es : List (List Nat)) (k : Nat)
    (huni : es.Pairwise fun e f => ¬ e.Perm f)
    (hsize : ∀ e ∈ es, e.length = k ∧ e.Nodup)
    (e : List Nat) (he : e ∈ es) (hb : ¬ Base r e) (t : Bits) (ht : hit r e t = 1) (b : Bits) :
    cubeDiff e (hits r es) b = 1 ∨ cubeDiff e (hits r es) b = -1 := by
  have hen := hsize e he
  obtain ⟨pre,post,heq⟩ := List.append_of_mem he
  subst es
  have hpre : ∀ f ∈ pre, cubeDiff e (hit r f) b = 0 := by
    intro f hf
    have hn : ¬ f.Perm e := huni.rel_of_mem_append hf (by simp)
    have hfn := hsize f (by simp [hf])
    obtain ⟨v,hv,hmiss⟩ := support_missing hen.2 hfn.2 (hen.1.trans hfn.1.symm) (fun h => hn h.symm)
    exact diff_missing (hit_dep r f) hv hmiss b
  have hpost : ∀ f ∈ post, cubeDiff e (hit r f) b = 0 := by
    intro f hf
    have hn : ¬ e.Perm f := (List.pairwise_cons.mp (List.pairwise_append.mp huni).2.1).1 f hf
    have hfn := hsize f (by simp [hf])
    obtain ⟨v,hv,hmiss⟩ := support_missing hen.2 hfn.2 (hen.1.trans hfn.1.symm) hn
    exact diff_missing (hit_dep r f) hv hmiss b
  rw [diff_hits, List.map_append, List.sum_append, map_sum_zero pre _ hpre]
  simp only [List.map_cons, List.sum_cons, map_sum_zero post _ hpost, Int.add_zero, Int.zero_add]
  rw [diff_congr e (hit_indicator r e hb t ht) b]
  exact indicator_diff hen.2 t b

-- A nonnegative count cannot be the constant one on the Boolean cube.
theorem not_exact (ord : List Nat) (es : List (List Nat)) (k : Nat)
    (hk : 2 ≤ k) (hO : PropertyO ord es) (hn : ord.Nodup)
    (huni : es.Pairwise fun e f => ¬ e.Perm f)
    (hsize : ∀ e ∈ es, e.length = k ∧ e.Nodup) : ¬ (∀ b, hits ord.idxOf es b = 1) := by
  classical
  intro hex
  let r := ord.idxOf
  obtain ⟨e, he, hsub⟩ := hO ord (List.Perm.refl _)
  have hbase : Base r e := (rank_sorted ord hn).sublist hsub
  have eHit := (hit_zero_bits r e).mpr hbase
  have hen := hsize e he
  obtain ⟨pre,post,heq⟩ := List.append_of_mem he
  have h0 := hex (fun _ => false)
  change hits r es (fun _ => false) = 1 at h0
  rw [heq, hits_append] at h0
  change hits r pre (fun _ => false) + (hit r e (fun _ => false) + hits r post (fun _ => false)) = 1 at h0
  have hp := hits_nonneg r pre (fun _ => false)
  have hq := hits_nonneg r post (fun _ => false)
  have eNotOther : ∀ f ∈ es, f ≠ e → ¬ Base r f := by
    intro f hf hne hb
    have hh := (hit_zero_bits r f).mpr hb
    rw [heq] at hf
    rcases List.mem_append.mp hf with hpre | hrest
    · have hle := hit_le_hits r pre f hpre (fun _ => false)
      omega
    · rcases List.mem_cons.mp hrest with hfe | hpost
      · exact hne hfe
      · have hle := hit_le_hits r post f hpost (fun _ => false)
        omega
  -- A singleton bit at the first vertex destroys this base-consistent edge.
  obtain ⟨u,v,tail,eeq⟩ : ∃ u v tail, e = u :: v :: tail := by
    cases e with
    | nil => simp at hen; omega
    | cons u rest =>
      cases rest with
      | nil => simp at hen; omega
      | cons v tail => exact ⟨u,v,tail,rfl⟩
  let t : Bits := fun w => decide (w = u)
  have hkill : hit r e t ≠ 1 := by
    intro hh
    have hs := (hit_one_iff _ _ _).mp hh
    rw [eeq] at hs
    have huv : u ≠ v := by
      have hd := hen.2
      rw [eeq] at hd
      exact fun he => (List.nodup_cons.mp hd).1 (by simp [he])
    have hh' := (List.pairwise_cons.mp hs).1 v (by simp)
    simp [Before, t, huv.symm] at hh'
  obtain ⟨f,hf,hfs⟩ := hO (Stable ord t) (stable_perm ord t)
  have hft : hit r f t = 1 := (hit_one_iff _ _ _).mpr ((stable_sorted ord hn t).sublist hfs)
  have hne : f ≠ e := by intro he; subst f; exact hkill hft
  have hfb := eNotOther f hf hne
  have hcontrast := surviving_contrast r es k huni hsize f hf hfb t (by exact hft) t
  have hconst : hits r es = fun _ => 1 := funext hex
  have hfn : f ≠ [] := by intro h; have hlen := (hsize f hf).1; simp [h] at hlen; omega
  rw [hconst, diff_const f 1 t hfn] at hcontrast
  omega

-- The strict pointwise weighted lower bound, with support normalization.
-- The left side is the sum of the exact local Boolean satisfying assignments.
theorem stable_local_lower (ord : List Nat) (es : List (List Nat)) (k : Nat)
    (hk : 2 ≤ k) (hO : PropertyO ord es) (hn : ord.Nodup)
    (huni : es.Pairwise fun e f => ¬ e.Perm f)
    (hsize : ∀ e ∈ es, e.length = k ∧ e.Nodup ∧ e ⊆ ord)
    (b : Bits) :
    (2:Int)^k + 1 ≤ (es.map fun e => cubeSum e (hit ord.idxOf e) b).sum := by
  classical
  let r := ord.idxOf
  let f : Fun := fun a => hits r es a - 1
  have hnon : ∀ a, 1 ≤ hits r es a := hits_cover ord es hn hO
  have hfn : ∀ a, 0 ≤ f a := fun a => by have h := hnon a; change 0 ≤ hits r es a - 1; omega
  have hnex : ¬ (∀ a, hits r es a = 1) := not_exact ord es k hk hO hn huni (fun e he => ⟨(hsize e he).1, (hsize e he).2.1⟩)
  have hpos : ∃ a, 0 < f a := by
    apply Classical.byContradiction
    intro h
    apply hnex
    intro a
    have hp := hfn a
    have hnp : ¬ 0 < f a := fun hp => h ⟨a,hp⟩
    change 0 ≤ hits r es a - 1 at hp
    change ¬ 0 < hits r es a - 1 at hnp
    omega
  obtain ⟨a,ha⟩ := hpos
  let c : Bits := fun v => if v ∈ ord then a v else b v
  have hdep : Dep ord (hits r es) := by
    intro x y heq
    unfold hits
    apply congrArg List.sum
    apply List.map_congr_left
    intro e he
    exact hit_dep r e x y (fun v hv => heq v ((hsize e he).2.2 hv))
  have hca : hits r es c = hits r es a := hdep c a (by intro v hv; simp [c,hv])
  have hcp : 0 < f c := by change 0 < hits r es c - 1; rw [hca]; exact ha
  have hsum := sum_pos ord f hfn b c (by intro v hv; simp [c,hv]) hcp
  have heq : hits r es = fun x => f x + 1 := by funext x; change hits r es x = hits r es x - 1 + 1; omega
  have hs1 : (2:Int)^ord.length < cubeSum ord (hits r es) b := by
    rw [heq, sum_add, sum_const]; omega
  obtain ⟨e,he,_⟩ := hO ord (List.Perm.refl _)
  have hkn : k ≤ ord.length := by
    rw [← (hsize e he).1]
    exact (hsize e he).2.1.length_le_of_subset (hsize e he).2.2
  rw [sum_hits] at hs1
  have hnormalize : (es.map fun e => cubeSum ord (hit r e) b) =
      es.map (fun e => (2:Int)^(ord.length-k) * cubeSum e (hit r e) b) := by
    apply List.map_congr_left
    intro e he
    rw [sum_restrict hn (hsize e he).2.1 (hsize e he).2.2 _ (hit_dep r e) b, (hsize e he).1]
  rw [hnormalize, map_sum_factor] at hs1
  have hpow : (2:Int)^ord.length = (2:Int)^(ord.length-k) * (2:Int)^k := by
    rw [← Int.pow_add, Nat.sub_add_cancel hkn]
  rw [hpow] at hs1
  have ht := Int.lt_of_mul_lt_mul_left hs1 (Int.pow_nonneg (by decide : (0:Int) ≤ 2))
  change (2:Int)^k + 1 ≤ (es.map fun e => cubeSum e (hit r e) b).sum
  omega

#print axioms indicator_diff
#print axioms sum_restrict
#print axioms stable_sorted
#print axioms hit_unique
#print axioms surviving_contrast
#print axioms not_exact
#print axioms stable_local_lower


-- Explicit enumeration of all permutations; no assumed factorial counting.
def insertAll (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b :: bs => (a :: b :: bs) :: ((insertAll a bs).map fun l => b :: l)

def orders : List Nat → List (List Nat)
  | [] => [[]]
  | a :: as => (orders as).flatMap (insertAll a)

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

theorem insert_length (a : Nat) (l : List Nat) : (insertAll a l).length = l.length+1 := by
  induction l with
  | nil => rfl
  | cons b bs ih => simp [insertAll, ih]

theorem insert_perm (a : Nat) (l p : List Nat) (h : p ∈ insertAll a l) : p.Perm (a :: l) := by
  induction l generalizing p with
  | nil => simp [insertAll] at h; subst p; exact List.Perm.refl _
  | cons b bs ih =>
    simp only [insertAll, List.mem_cons, List.mem_map] at h
    rcases h with he | ⟨q,hq,he⟩
    · subst p; exact List.Perm.refl _
    · subst p; exact ((ih q hq).cons b).trans (List.Perm.swap a b bs)

theorem insert_erase (a : Nat) (l p : List Nat) (hn : a ∉ l) (h : p ∈ insertAll a l) : p.erase a = l := by
  induction l generalizing p with
  | nil => simp [insertAll] at h; subst p; simp
  | cons b bs ih =>
    have hb : b ≠ a := by intro he; subst b; exact hn (by simp)
    have hnt : a ∉ bs := fun h => hn (by simp [h])
    simp only [insertAll, List.mem_cons, List.mem_map] at h
    rcases h with he | ⟨q,hq,he⟩
    · subst p; simp
    · subst p; rw [List.erase_cons_tail (by simpa using hb), ih q hnt hq]

theorem insert_complete (a : Nat) (l p : List Nat) (hn : a ∉ l) (hm : a ∈ p) (h : p.erase a = l) : p ∈ insertAll a l := by
  induction p generalizing l with
  | nil => simp at hm
  | cons b bs ih =>
    by_cases he : b=a
    · subst b; simp at h; subst l; cases bs <;> simp [insertAll]
    · have htail : a ∈ bs := (List.mem_cons.mp hm).resolve_left (Ne.symm he)
      rw [List.erase_cons_tail (by simpa using he)] at h
      subst l
      simp only [insertAll, List.mem_cons, List.mem_map]
      right
      exact ⟨bs,ih _ (by intro h; exact hn (by simp [h])) htail rfl,rfl⟩

theorem nodup_map_inj {α β : Type} (ls : List α) (f : α → β) (hi : ∀ a b, f a = f b → a=b) (hn : ls.Nodup) :
    (ls.map f).Nodup := by
  induction ls with
  | nil => simp
  | cons a as ih =>
    have h := List.nodup_cons.mp hn
    apply List.nodup_cons.mpr
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    exact h.1 ((hi b a he) ▸ hb)

theorem insert_nodup (a : Nat) (l : List Nat) (hn : a ∉ l) : (insertAll a l).Nodup := by
  induction l with
  | nil => simp [insertAll]
  | cons b bs ih =>
    have hne : b ≠ a := by intro he; subst b; exact hn (by simp)
    have hnt : a ∉ bs := fun h => hn (by simp [h])
    unfold insertAll
    apply List.nodup_cons.mpr
    refine ⟨?_,nodup_map_inj _ _ (by intro x y he; simpa using he) (ih hnt)⟩
    intro hm
    obtain ⟨q,_,he⟩ := List.mem_map.mp hm
    exact hne (List.cons.inj he).1

theorem orders_perm (l p : List Nat) (h : p ∈ orders l) : p.Perm l := by
  induction l generalizing p with
  | nil => simp [orders] at h; subst p; exact List.Perm.refl _
  | cons a as ih =>
    obtain ⟨q,hq,hp⟩ := List.mem_flatMap.mp h
    exact (insert_perm a q p hp).trans ((ih q hq).cons a)

theorem orders_complete (l p : List Nat) (hn : l.Nodup) (h : p.Perm l) : p ∈ orders l := by
  induction l generalizing p with
  | nil => have hl := h.length_eq; simp at hl; subst p; simp [orders]
  | cons a as ih =>
    have hnt := List.nodup_cons.mp hn
    have hm : a ∈ p := h.mem_iff.mpr (by simp)
    have he : (p.erase a).Perm as := by simpa using h.erase a
    have he' : a ∉ p.erase a := fun h => hnt.1 (he.mem_iff.mp h)
    exact List.mem_flatMap.mpr ⟨p.erase a, ih _ hnt.2 he, insert_complete a _ p he' hm rfl⟩

theorem flatMap_nodup {α β : Type} (ls : List α) (f : α → List β) (hn : ls.Nodup)
    (hf : ∀ x ∈ ls, (f x).Nodup) (hd : ∀ x ∈ ls, ∀ y ∈ ls, x≠y → ∀ b ∈ f x, b ∉ f y) :
    (ls.flatMap f).Nodup := by
  induction ls with
  | nil => simp
  | cons a as ih =>
    have h := List.nodup_cons.mp hn
    apply List.nodup_append.mpr
    refine ⟨hf a (by simp),ih h.2 (fun x hx=>hf x (by simp [hx])) (fun x hx y hy => hd x (by simp [hx]) y (by simp [hy])),?_⟩
    intro b hb c hc he
    subst c
    obtain ⟨y,hy,hby⟩ := List.mem_flatMap.mp hc
    exact hd a (by simp) y (by simp [hy]) (fun he => h.1 (he.symm ▸ hy)) b hb hby

theorem orders_nodup (l : List Nat) (hn : l.Nodup) : (orders l).Nodup := by
  induction l with
  | nil => simp [orders]
  | cons a as ih =>
    have h := List.nodup_cons.mp hn
    apply flatMap_nodup _ _ (ih h.2)
    · intro p hp; exact insert_nodup a p (fun hm => h.1 ((orders_perm as p hp).mem_iff.mp hm))
    · intro p hp q hq hpq b hb hbc
      have hp' : a ∉ p := fun hm => h.1 ((orders_perm as p hp).mem_iff.mp hm)
      have hq' : a ∉ q := fun hm => h.1 ((orders_perm as q hq).mem_iff.mp hm)
      exact hpq ((insert_erase a p b hp' hb).symm.trans (insert_erase a q b hq' hbc))

theorem sum_map_const_int {α : Type} (l : List α) (c : Int) : (l.map fun _ => c).sum = (l.length : Int)*c := by
  induction l with
  | nil => simp
  | cons a as ih => simp only [List.map_cons, List.sum_cons, ih, List.length_cons, Int.natCast_succ, Int.add_mul, Int.one_mul]; omega

theorem sum_map_const_nat {α : Type} (l : List α) (c : Nat) : (l.map fun _ => c).sum = l.length*c := by
  induction l with
  | nil => simp
  | cons a as ih => simp only [List.map_cons, List.sum_cons, ih, List.length_cons, Nat.add_mul, Nat.one_mul]; omega

theorem orders_length (l : List Nat) : (orders l).length = fact l.length := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    rw [orders, List.length_flatMap]
    have h : ((orders as).map fun p => (insertAll a p).length) = (orders as).map (fun _ => as.length+1) := by
      apply List.map_congr_left
      intro p hp
      rw [insert_length, (orders_perm as p hp).length_eq]
    rw [h, sum_map_const_nat, ih]
    simp [fact, Nat.mul_comm]

theorem orders_perm_list {l p : List Nat} (hn : l.Nodup) (hp : l.Perm p) : (orders l).Perm (orders p) := by
  apply (List.perm_ext_iff_of_nodup (orders_nodup l hn) (orders_nodup p (hp.nodup_iff.mp hn))).mpr
  intro q
  constructor <;> intro h
  · exact orders_complete p q (hp.nodup_iff.mp hn) ((orders_perm l q h).trans hp)
  · exact orders_complete l q hn ((orders_perm p q h).trans hp.symm)

#print axioms orders_nodup
#print axioms orders_complete
#print axioms orders_length

theorem map_sum_perm {α : Type} {xs ys : List α} (hp : xs.Perm ys) (f : α → Int) :
    (xs.map f).sum = (ys.map f).sum := by
  induction hp with
  | nil => rfl
  | cons a h ih => simp only [List.map_cons, List.sum_cons, ih]
  | swap a b l => simp only [List.map_cons, List.sum_cons]; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem map_sum_le {α : Type} (ls : List α) (f g : α → Int) (h : ∀ a ∈ ls, f a ≤ g a) :
    (ls.map f).sum ≤ (ls.map g).sum := by
  induction ls with
  | nil => exact Int.le_refl _
  | cons a as ih =>
    exact Int.add_le_add (h a (by simp)) (ih (fun x hx=>h x (by simp [hx])))

theorem map_sum_add {α : Type} (ls : List α) (f g : α → Int) :
    (ls.map fun a => f a + g a).sum = (ls.map f).sum + (ls.map g).sum := by
  induction ls with
  | nil => simp
  | cons a as ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem double_sum {α β : Type} (ls : List α) (ms : List β) (f : α → β → Int) :
    (ls.map fun a => (ms.map fun b => f a b).sum).sum =
    (ms.map fun b => (ls.map fun a => f a b).sum).sum := by
  induction ls with
  | nil => simp [sum_map_const_int]
  | cons a as ih => simp only [List.map_cons, List.sum_cons, map_sum_add, ih]

theorem before_asymm (r : Nat → Nat) (b : Bits) (u v : Nat) :
    Before r b u v → ¬ Before r b v u := by
  unfold Before
  intro h h'
  rcases h with h | h <;> rcases h' with h' | h' <;> simp_all <;> omega

theorem sorted_orientation (ord e : List Nat) (ho : ord.Nodup) (he : e.Nodup) (hs : e ⊆ ord) (b : Bits) :
    ∃ f ∈ orders e, hit ord.idxOf f b = 1 ∧
      ∀ g ∈ orders e, hit ord.idxOf g b = 1 → g = f := by
  let f := (Stable ord b).filter (fun v => e.contains v)
  have hsp := stable_perm ord b
  have hfn : f.Nodup := (hsp.nodup_iff.mpr ho).filter _
  have hfp : f.Perm e := by
    apply (List.perm_ext_iff_of_nodup hfn he).mpr
    intro v
    simp only [f, List.mem_filter, List.contains_iff_mem]
    constructor
    · exact And.right
    · intro hv; exact ⟨hsp.mem_iff.mpr (hs hv),hv⟩
  have hf : f.Pairwise (Before ord.idxOf b) :=
    (stable_sorted ord ho b).sublist List.filter_sublist
  refine ⟨f,orders_complete e f he hfp,(hit_one_iff _ _ _).mpr hf,?_⟩
  intro g hg hg1
  have hgp := (orders_perm e g hg).trans hfp.symm
  exact hgp.eq_of_pairwise (fun a c _ _ h1 h2 => False.elim (before_asymm _ _ _ _ h1 h2)) ((hit_one_iff _ _ _).mp hg1) hf

theorem unique_orientation_sum (ord e : List Nat) (ho : ord.Nodup) (he : e.Nodup) (hs : e ⊆ ord) (b : Bits) :
    hits ord.idxOf (orders e) b = 1 := by
  obtain ⟨f,hf,hf1,hu⟩ := sorted_orientation ord e ho he hs b
  obtain ⟨pre,post,hp⟩ := List.append_of_mem hf
  have hnd := orders_nodup e he
  rw [hp, List.nodup_append, List.nodup_cons] at hnd
  have hnpre : f ∉ pre := by intro hm; exact hnd.2.2 f hm f (by simp) rfl
  have hnpost : f ∉ post := hnd.2.1.1
  have hzero : ∀ g ∈ pre ++ post, hit ord.idxOf g b = 0 := by
    intro g hg
    rcases hit_val ord.idxOf g b with h | h
    · exact h
    have hgm : g ∈ orders e := by rw [hp]; rcases List.mem_append.mp hg with h | h; exact List.mem_append.mpr (Or.inl h); exact List.mem_append.mpr (Or.inr (List.mem_cons.mpr (Or.inr h)))
    have heq := hu g hgm h
    subst g
    rcases List.mem_append.mp hg with h | h
    · exact False.elim (hnpre h)
    · exact False.elim (hnpost h)
  unfold hits
  rw [hp, List.map_append, List.sum_append, List.map_cons, List.sum_cons, hf1]
  rw [map_sum_zero pre _ (fun g hg=>hzero g (List.mem_append.mpr (Or.inl hg))), map_sum_zero post _ (fun g hg=>hzero g (List.mem_append.mpr (Or.inr hg)))]
  decide

theorem orientation_cube_mass (ord e : List Nat) (ho : ord.Nodup) (he : e.Nodup) (hs : e ⊆ ord) (b : Bits) :
    ((orders e).map fun f => cubeSum f (hit ord.idxOf f) b).sum = (2:Int)^e.length := by
  have heq : ((orders e).map fun f => cubeSum f (hit ord.idxOf f) b) =
      ((orders e).map fun f => cubeSum e (hit ord.idxOf f) b) := by
    apply List.map_congr_left
    intro f hf
    exact sum_perm (orders_perm e f hf) _ _
  rw [heq, ← sum_hits]
  have hh : hits ord.idxOf (orders e) = (fun _=>1) := funext (unique_orientation_sum ord e ho he hs)
  rw [hh, sum_const, Int.mul_one]

def swapLabel (u v x : Nat) : Nat := if x=u then v else if x=v then u else x

theorem swap_invol (u v x : Nat) : swapLabel u v (swapLabel u v x) = x := by
  by_cases hu : x=u <;> by_cases hv : x=v <;> simp_all [swapLabel]

theorem swap_inj (u v x y : Nat) (h : swapLabel u v x = swapLabel u v y) : x=y := by
  have h' := congrArg (swapLabel u v) h
  simpa only [swap_invol] using h'

theorem map_swap_perm (vs : List Nat) (hn : vs.Nodup) {u v : Nat} (hu : u∈vs) (hv : v∈vs) :
    (vs.map (swapLabel u v)).Perm vs := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ _ (swap_inj u v) hn) hn).mpr
  intro x
  have hm : ∀ a ∈ vs, swapLabel u v a ∈ vs := by
    intro a ha
    by_cases h1 : a=u <;> by_cases h2 : a=v <;> simp_all [swapLabel]
  constructor
  · intro hx; obtain ⟨a,ha,he⟩ := List.mem_map.mp hx; subst x; exact hm a ha
  · intro hx; exact List.mem_map.mpr ⟨swapLabel u v x,hm x hx,swap_invol u v x⟩

theorem map_swap_invol (xs : List Nat) (u v : Nat) :
    (xs.map (swapLabel u v)).map (swapLabel u v) = xs := by
  induction xs with
  | nil => rfl
  | cons a as ih => simp only [List.map_cons, swap_invol, ih]

theorem orders_swap_perm (vs : List Nat) (hn : vs.Nodup) {u v : Nat} (hu : u∈vs) (hv : v∈vs) :
    ((orders vs).map fun ord => ord.map (swapLabel u v)).Perm (orders vs) := by
  have hi : ∀ a b : List Nat, a.map (swapLabel u v) = b.map (swapLabel u v) → a=b := by
    intro a b h
    have he := congrArg (List.map (swapLabel u v)) h
    simpa only [map_swap_invol] using he
  have hp := map_swap_perm vs hn hu hv
  have hd := orders_nodup vs hn
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ _ hi hd) hd).mpr
  intro x
  have hperm : ∀ a ∈ orders vs, a.map (swapLabel u v) ∈ orders vs := fun a ha=>
    orders_complete vs _ hn (((orders_perm vs a ha).map _).trans hp)
  constructor
  · intro hx; obtain ⟨a,ha,he⟩ := List.mem_map.mp hx; subst x; exact hperm a ha
  · intro hx; exact List.mem_map.mpr ⟨x.map (swapLabel u v),hperm x hx,map_swap_invol x u v⟩

theorem rank_swap (ord : List Nat) (u v x : Nat) :
    (ord.map (swapLabel u v)).idxOf (swapLabel u v x) = ord.idxOf x := by
  induction ord with
  | nil => rfl
  | cons a as ih =>
    have he : swapLabel u v a = swapLabel u v x ↔ a=x := ⟨swap_inj _ _ _ _,congrArg _⟩
    simp only [List.map_cons, List.idxOf_cons, beq_iff_eq, he, ih]

theorem hit_swap (ord e : List Nat) (u v : Nat) (b : Bits) :
    hit (ord.map (swapLabel u v)).idxOf (e.map (swapLabel u v)) (fun x=>b (swapLabel u v x)) = hit ord.idxOf e b := by
  classical
  unfold hit
  have he : (e.map (swapLabel u v)).Pairwise (Before (ord.map (swapLabel u v)).idxOf (fun x=>b (swapLabel u v x))) ↔ e.Pairwise (Before ord.idxOf b) := by
    rw [List.pairwise_map]
    simp only [swap_invol, rank_swap, Before]
    rfl
  simp only [he]

theorem set_swap (b : Bits) (u v a : Nat) (c : Bool) :
    setBit (fun x=>b (swapLabel u v x)) (swapLabel u v a) c = fun x=>setBit b a c (swapLabel u v x) := by
  funext x
  have he : x = swapLabel u v a ↔ swapLabel u v x=a := by
    constructor <;> intro h
    · rw [h,swap_invol]
    · exact swap_inj u v _ _ (h.trans (swap_invol u v a).symm)
  simp only [setBit, he]

theorem cube_swap (e : List Nat) (u v : Nat) (f g : Fun) (h : ∀ b, g (fun x=>b (swapLabel u v x)) = f b) (b : Bits) :
    cubeSum (e.map (swapLabel u v)) g (fun x=>b (swapLabel u v x)) = cubeSum e f b := by
  induction e generalizing b with
  | nil => exact h b
  | cons a as ih =>
    simp only [List.map_cons, cubeSum, set_swap, ih]

noncomputable def mass (vs e : List Nat) : Int :=
    ((orders vs).map fun ord=>cubeSum e (hit ord.idxOf e) (fun _=>false)).sum

theorem mass_swap (vs e : List Nat) (hn : vs.Nodup) {u v : Nat} (hu : u ∈ vs) (hv : v ∈ vs) :
    mass vs (e.map (swapLabel u v)) = mass vs e := by
  unfold mass
  rw [← map_sum_perm (orders_swap_perm vs hn hu hv)]
  simp only [List.map_map]
  congr 1
  apply List.map_congr_left
  intro ord hord
  exact cube_swap e u v _ _ (hit_swap ord e u v) (fun _=>false)

-- Relabeling two entries of a distinct list exchanges their positions and leaves all others fixed.
theorem map_swap_fixed (xs : List Nat) (u v : Nat) (hu : u∉xs) (hv : v∉xs) :
    xs.map (swapLabel u v) = xs := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    have hu' : u≠a ∧ u∉as := by simpa only [List.mem_cons,not_or] using hu
    have hv' : v≠a ∧ v∉as := by simpa only [List.mem_cons,not_or] using hv
    simp only [List.map_cons,swapLabel, Ne.symm hu'.1, Ne.symm hv'.1, ite_false, ih hu'.2 hv'.2]

theorem mass_adj_swap (vs pre post : List Nat) (u v : Nat) (hn : vs.Nodup)
    (hd : (pre ++ u::v::post).Nodup) (hs : pre ++ u::v::post ⊆ vs) :
    mass vs (pre ++ u::v::post) = mass vs (pre ++ v::u::post) := by
  have hu : u ∈ vs := hs (by simp)
  have hv : v ∈ vs := hs (by simp)
  have hnd := List.nodup_append.mp hd
  have ht := List.nodup_cons.mp hnd.2.1
  have ht' := List.nodup_cons.mp ht.2
  have hne : u≠v := fun h=>ht.1 (by simp [h])
  have hup : u∉pre := fun h=>hnd.2.2 u h u (by simp) rfl
  have hvp : v∉pre := fun h=>hnd.2.2 v h v (by simp) rfl
  have hupo : u∉post := fun h=>ht.1 (by simp [h])
  have h := mass_swap vs (pre ++ u::v::post) hn hu hv
  simp only [List.map_append, List.map_cons, map_swap_fixed pre u v hup hvp,
    map_swap_fixed post u v hupo ht'.1, swapLabel, ite_eq_right (Ne.symm hne)] at h
  exact h.symm

theorem mass_perm_aux (vs : List Nat) (hn : vs.Nodup) {e f : List Nat} (hp : e.Perm f) (pre : List Nat)
    (hd : (pre++e).Nodup) (hs : pre++e ⊆ vs) : mass vs (pre++e) = mass vs (pre++f) := by
  induction hp generalizing pre with
  | nil => rfl
  | cons a h ih =>
    simpa only [List.append_assoc,List.singleton_append] using
      ih (pre++[a]) (by simpa only [List.append_assoc,List.singleton_append] using hd) (by simpa only [List.append_assoc,List.singleton_append] using hs)
  | swap a b l => exact mass_adj_swap vs pre l b a hn hd hs
  | trans h1 h2 ih1 ih2 =>
    have hp' := h1.append_left pre
    exact (ih1 pre hd hs).trans (ih2 pre (hp'.nodup_iff.mp hd) (fun _ hx=>hs (hp'.mem_iff.mpr hx)))

theorem mass_perm (vs : List Nat) (hn : vs.Nodup) {e f : List Nat} (hp : e.Perm f) (hd : e.Nodup) (hs : e⊆vs) :
    mass vs e = mass vs f := mass_perm_aux vs hn hp [] hd hs

theorem mass_uniform (vs e : List Nat) (hv : vs.Nodup) (he : e.Nodup) (hs : e⊆vs) :
    (fact e.length : Int) * mass vs e = (fact vs.length : Int) * (2:Int)^e.length := by
  have h1 : ((orders vs).map fun ord => ((orders e).map fun f => cubeSum f (hit ord.idxOf f) (fun _=>false)).sum).sum =
      (fact vs.length : Int) * (2:Int)^e.length := by
    have heq : ((orders vs).map fun ord => ((orders e).map fun f => cubeSum f (hit ord.idxOf f) (fun _=>false)).sum) =
        ((orders vs).map fun _ => (2:Int)^e.length) := by
      apply List.map_congr_left
      intro ord hord
      have hp := orders_perm vs ord hord
      exact orientation_cube_mass ord e (hp.nodup_iff.mpr hv) he (fun _ hx => hp.mem_iff.mpr (hs hx)) _
    rw [heq, sum_map_const_int, orders_length]
  rw [double_sum] at h1
  change ((orders e).map fun f => mass vs f).sum = _ at h1
  have heq : ((orders e).map fun f => mass vs f) = ((orders e).map fun _ => mass vs e) := by
    apply List.map_congr_left
    intro f hf
    exact (mass_perm vs hv (orders_perm e f hf).symm he hs).symm
  rwa [heq, sum_map_const_int, orders_length] at h1

/-- The universal factorial lower bound, stated without division or rounding.
The input is precisely a finite distinct vertex list, an oriented uniform
hypergraph with at most one edge on each support, and literal Property O. -/
theorem stable_global_lower (vs : List Nat) (es : List (List Nat)) (k : Nat)
    (hk : 2 ≤ k) (hO : PropertyO vs es) (hn : vs.Nodup)
    (huni : es.Pairwise fun e f => ¬ e.Perm f)
    (hsize : ∀ e ∈ es, e.length = k ∧ e.Nodup ∧ e ⊆ vs) :
    (fact k : Int) * ((2:Int)^k + 1) ≤ (es.length : Int) * (2:Int)^k := by
  have hsum : (fact vs.length : Int) * ((2:Int)^k + 1) ≤ (es.map fun e=>mass vs e).sum := by
    have h := map_sum_le (orders vs) (fun _=> (2:Int)^k+1)
      (fun ord => (es.map fun e => cubeSum e (hit ord.idxOf e) (fun _=>false)).sum) (by
        intro ord hord
        have hp := orders_perm vs ord hord
        have ho' : PropertyO ord es := fun p h => hO p (h.trans hp)
        have hs' : ∀ e ∈ es, e.length = k ∧ e.Nodup ∧ e ⊆ ord := by
          intro e he
          obtain ⟨hl,hd,hs⟩ := hsize e he
          exact ⟨hl,hd,fun _ hv => hp.mem_iff.mpr (hs hv)⟩
        exact stable_local_lower ord es k hk ho' (hp.nodup_iff.mpr hn) huni hs' _)
    rw [sum_map_const_int, orders_length, double_sum] at h
    exact h
  have hkpos : 0 < (fact k : Int) := by exact_mod_cast fact_pos k
  have hnpos : 0 < (fact vs.length : Int) := by exact_mod_cast fact_pos vs.length
  have hm := Int.mul_le_mul_of_nonneg_left hsum (Int.le_of_lt hkpos)
  rw [← map_sum_factor] at hm
  have heq : (es.map fun e => (fact k : Int) * mass vs e) =
      (es.map fun _ => (fact vs.length : Int) * (2:Int)^k) := by
    apply List.map_congr_left
    intro e he
    obtain ⟨hl,hd,hs⟩ := hsize e he
    have h := mass_uniform vs e hn hd hs
    rwa [hl] at h
  rw [heq, sum_map_const_int] at hm
  apply Int.le_of_mul_le_mul_left _ hnpos
  calc
    (fact vs.length : Int) * ((fact k : Int) * ((2:Int)^k + 1)) =
        (fact k : Int) * ((fact vs.length : Int) * ((2:Int)^k+1)) := by ac_rfl
    _ ≤ (es.length : Int) * ((fact vs.length : Int) * (2:Int)^k) := hm
    _ = (fact vs.length : Int) * ((es.length : Int) * (2:Int)^k) := by ac_rfl

#print axioms orientation_cube_mass
#print axioms orders_swap_perm
#print axioms mass_uniform
#print axioms stable_global_lower
