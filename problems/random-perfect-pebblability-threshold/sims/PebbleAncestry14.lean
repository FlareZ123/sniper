import Std

/-! Independent formal reconstruction of the deterministic far-independent-set
obstruction in Agent 4's random perfect-pebblability threshold proof.
Configurations are finite lists of pebble locations, modulo permutation.
A legal ordinary step consumes exactly two co-located pebbles and adds one
at an adjacent vertex. The proof lifts any such sequence to ancestry tags.
No random-graph estimates are claimed by this file. -/
namespace PebbleAncestry14

variable {V : Type}

abbrev Tagged (V : Type) := V × Bool

def OrdinaryStep (adj : V → V → Prop) (a b : List V) : Prop :=
  ∃ u v r, adj u v ∧ a.Perm (u :: u :: r) ∧ b.Perm (v :: r)

inductive Reach (adj : V → V → Prop) : List V → List V → Prop where
  | refl (a : List V) : Reach adj a a
  | step {a b c : List V} : Reach adj a b → OrdinaryStep adj b c → Reach adj a c

private theorem front {α : Type} {p : α} {xs : List α} (hp : p ∈ xs) :
    ∃ ys, xs.Perm (p :: ys) := by
  induction xs with
  | nil => simp at hp
  | cons x xs ih =>
    rcases List.mem_cons.mp hp with he | hm
    · subst x
      exact ⟨xs, List.Perm.refl _⟩
    · obtain ⟨ys, hy⟩ := ih hm
      exact ⟨x :: ys, (hy.cons x).trans (List.Perm.swap p x ys)⟩

private theorem peel {xs : List (Tagged V)} {u : V} {r : List V}
    (h : (xs.map Prod.fst).Perm (u :: r)) :
    ∃ (b : Bool) (ys : List (Tagged V)),
      xs.Perm ((u,b) :: ys) ∧ (ys.map Prod.fst).Perm r := by
  have hm : u ∈ xs.map Prod.fst := h.mem_iff.mpr (by simp)
  obtain ⟨p,hp,hu⟩ := List.mem_map.mp hm
  obtain ⟨ys,hy⟩ := front hp
  rcases p with ⟨v,b⟩
  dsimp at hu
  subst v
  have hh := (hy.map Prod.fst).symm.trans h
  exact ⟨b, ys, hy, List.Perm.cons_inv hh⟩

def inactive (xs : List (Tagged V)) : List V :=
  xs.filterMap (fun p => if p.2 then none else some p.1)

def Good (S : List V) (xs : List (Tagged V)) : Prop :=
  (inactive xs).Nodup ∧ (∀ v ∈ inactive xs, v ∈ S) ∧ ∃ p ∈ xs, p.2 = true

def val (w : V → Nat) (toll : Nat) (p : Tagged V) : Int :=
  if p.2 then (w p.1 : Int) else -(toll : Int)

def score (w : V → Nat) (toll : Nat) (xs : List (Tagged V)) : Int :=
  (xs.map (val w toll)).sum

private theorem score_perm (w : V → Nat) (t : Nat) {xs ys : List (Tagged V)}
    (h : xs.Perm ys) : score w t xs = score w t ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [score, List.map_cons, List.sum_cons] at *; rw [ih]
  | swap x y l => simp only [score, List.map_cons, List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

private theorem good_perm {S : List V} {xs ys : List (Tagged V)}
    (h : xs.Perm ys) (g : Good S xs) : Good S ys := by
  have hp : (inactive xs).Perm (inactive ys) := h.filterMap _
  obtain ⟨nd,sub,p,hp',ha⟩ := g
  exact ⟨hp.nodup_iff.mp nd, fun v hv => sub v (hp.mem_iff.mpr hv), p, h.mem_iff.mp hp', ha⟩

private theorem good_step (adj : V → V → Prop) (S : List V)
    (w : V → Nat) (t : Nat)
    (edge : ∀ u v, adj u v → w v ≤ 2*w u)
    (special : ∀ u v, u ∈ S → adj u v → w v + t ≤ w u)
    {a b : List V} {xs : List (Tagged V)}
    (hx : (xs.map Prod.fst).Perm a) (hg : Good S xs)
    (hs : OrdinaryStep adj a b) :
    ∃ ys : List (Tagged V), (ys.map Prod.fst).Perm b ∧ Good S ys ∧
      score w t ys ≤ score w t xs := by
  obtain ⟨u,v,r,hadj,ha,hb⟩ := hs
  obtain ⟨f,xs1,hp1,hm1⟩ := peel (hx.trans ha)
  obtain ⟨g,xs2,hp2,hm2⟩ := peel hm1
  have hp := hp1.trans (hp2.cons (u,f))
  have hgood := good_perm hp hg
  have hsco := score_perm w t hp
  refine ⟨(v,true) :: xs2, (hm2.cons v).trans hb.symm, ?_, ?_⟩
  · rcases f <;> rcases g <;> simp only [Good, inactive, List.filterMap_cons, Bool.false_eq_true, ite_false, ite_true, List.nodup_cons, List.mem_cons, not_or] at hgood ⊢
    · exact False.elim (hgood.1.1.1 True.intro)
    · refine ⟨hgood.1.2, ?_, (v,true), by simp, rfl⟩
      intro x hx'
      exact hgood.2.1 x (Or.inr hx')
    · refine ⟨hgood.1.2, ?_, (v,true), by simp, rfl⟩
      intro x hx'
      exact hgood.2.1 x (Or.inr hx')
    · exact ⟨hgood.1, hgood.2.1, (v,true), by simp, rfl⟩
  · rw [hsco]
    rcases f <;> rcases g
    · have hnd := hgood.1
      simp only [inactive, List.filterMap_cons, Bool.false_eq_true,
        ite_false, List.nodup_cons, List.mem_cons, not_or] at hnd
      exact False.elim (hnd.1.1 True.intro)
    · have hu : u ∈ S := hgood.2.1 u (by simp [inactive])
      have hh := special u v hu hadj
      simp only [score, List.map_cons, List.sum_cons, val,
        Bool.false_eq_true, ite_false, ite_true]
      omega
    · have hu : u ∈ S := hgood.2.1 u (by simp [inactive])
      have hh := special u v hu hadj
      simp only [score, List.map_cons, List.sum_cons, val,
        Bool.false_eq_true, ite_false, ite_true]
      omega
    · have hh := edge u v hadj
      simp only [score, List.map_cons, List.sum_cons, val, ite_true]
      omega

private theorem lift_reach (adj : V → V → Prop) (S : List V)
    (w : V → Nat) (t : Nat)
    (edge : ∀ u v, adj u v → w v ≤ 2*w u)
    (special : ∀ u v, u ∈ S → adj u v → w v + t ≤ w u)
    {a b : List V} (hr : Reach adj a b) {xs : List (Tagged V)}
    (hx : (xs.map Prod.fst).Perm a) (hg : Good S xs) :
    ∃ ys : List (Tagged V), (ys.map Prod.fst).Perm b ∧ Good S ys ∧
      score w t ys ≤ score w t xs := by
  induction hr with
  | refl => exact ⟨xs, hx, hg, Int.le_refl _⟩
  | step _ hs ih =>
    obtain ⟨ys,hy,hg',hle⟩ := ih
    obtain ⟨zs,hz,hg'',hle'⟩ := good_step adj S w t edge special hy hg' hs
    exact ⟨zs,hz,hg'',Int.le_trans hle' hle⟩

private theorem inactive_initial (S : List V) (h : V) (M : Nat) :
    inactive (List.replicate M (h,true) ++ S.map (fun v => (v,false))) = S := by
  have h1 : inactive (List.replicate M (h,true)) = [] := by
    induction M with
    | zero => rfl
    | succ M ih => simp [List.replicate_succ, inactive] at *
  have h2 : inactive (S.map (fun v => (v,false))) = S := by
    induction S with
    | nil => rfl
    | cons v S ih => simp [inactive] at *; exact ih
  change List.filterMap _ (_ ++ _) = _
  rw [List.filterMap_append]
  change inactive _ ++ inactive _ = _
  rw [h1,h2]; rfl

private theorem initial_score (S : List V) (h : V) (M : Nat) (w : V → Nat)
    (t : Nat) (hw : w h = 1) :
    score w t (List.replicate M (h,true) ++ S.map (fun v => (v,false))) =
      (M : Int) - (t : Int)*(S.length : Int) := by
  have h1 : score w t (List.replicate M (h,true)) = (M : Int) := by
    induction M with
    | zero => rfl
    | succ M ih =>
      simp only [List.replicate_succ, score, List.map_cons, List.sum_cons, val, ite_true, hw] at ih ⊢
      omega
  have h2 : score w t (S.map (fun v => (v,false))) = -(t : Int)*(S.length : Int) := by
    induction S with
    | nil => simp [score]
    | cons v S ih =>
      simp only [List.map_cons, score, List.sum_cons, val, Bool.false_eq_true,
        ite_false, List.length_cons] at ih ⊢
      rw [ih, Int.natCast_succ, Int.mul_add, Int.mul_one]
      omega
  simp only [score, List.map_append, List.sum_append] at h1 h2 ⊢
  rw [h1,h2, Int.neg_mul]
  omega

/-- Abstract weighted obstruction for all ordinary legal sequences. The initial
    pebbles consist of M at h and one at each distinct vertex in S. -/
theorem weighted_obstruction (adj : V → V → Prop) (S : List V) (h v : V)
    (M t : Nat) (w : V → Nat) (nd : S.Nodup) (posM : 0 < M)
    (root : w h = 1) (positive : ∀ u, 1 ≤ w u)
    (edge : ∀ u v, adj u v → w v ≤ 2*w u)
    (special : ∀ u v, u ∈ S → adj u v → w v + t ≤ w u)
    (hr : Reach adj (List.replicate M h ++ S) [v]) :
    1 + t*S.length ≤ M := by
  let xs := List.replicate M (h,true) ++ S.map (fun v => (v,false))
  have hx : (xs.map Prod.fst).Perm (List.replicate M h ++ S) := by
    simp [xs, List.map_map, Function.comp_def]
  have hg : Good S xs := by
    refine ⟨?_, ?_, (h,true), ?_, rfl⟩
    · rw [inactive_initial]; exact nd
    · rw [inactive_initial]; exact fun v hv => hv
    · simp [xs, List.mem_replicate, Nat.ne_of_gt posM]
  obtain ⟨ys,hy,hgood,hsc⟩ := lift_reach adj S w t edge special hr hx hg
  have hlen : ys.length = 1 := by simpa using hy.length_eq
  have hfinal : 1 ≤ score w t ys := by
    cases ys with
    | nil => simp at hlen
    | cons p ys =>
      have he : ys = [] := by simpa using hlen
      subst ys
      obtain ⟨q,hq,hact⟩ := hgood.2.2
      have eq : q = p := by simpa using hq
      subst q
      have hh := positive p.1
      simp [score,val,hact]
      omega
  have hinit := initial_score S h M w t root
  change score w t ys ≤ score w t (List.replicate M (h,true) ++ S.map (fun v => (v,false))) at hsc
  rw [hinit] at hsc
  omega


/-- The usual vertex-count statement of one pebbling move, on a list
    representative of the finite configuration. -/
def CountStep [DecidableEq V] (adj : V → V → Prop) (a b : List V) : Prop :=
  ∃ u v, adj u v ∧ 2 ≤ a.count u ∧ ∀ x,
    b.count x = a.count x - (if x = u then 2 else 0) + (if x = v then 1 else 0)

/-- The list-permutation semantics are exactly the usual legal count moves. -/
theorem ordinaryStep_iff_countStep [DecidableEq V] (adj : V → V → Prop)
    (a b : List V) : OrdinaryStep adj a b ↔ CountStep adj a b := by
  constructor
  · rintro ⟨u,v,r,he,ha,hb⟩
    refine ⟨u,v,he,?_,?_⟩
    · have h := ha.count_eq u
      simp at h
      omega
    · intro x
      rw [ha.count_eq x, hb.count_eq x]
      simp only [List.count_cons, beq_iff_eq]
      by_cases hxu : x = u <;> by_cases hxv : x = v
      · simp only [ite_eq_left hxu, ite_eq_left hxu.symm, ite_eq_left hxv, ite_eq_left hxv.symm]; omega
      · simp only [ite_eq_left hxu, ite_eq_left hxu.symm, ite_eq_right hxv, ite_eq_right (Ne.symm hxv)]; omega
      · simp only [ite_eq_right hxu, ite_eq_right (Ne.symm hxu), ite_eq_left hxv, ite_eq_left hxv.symm]; omega
      · simp only [ite_eq_right hxu, ite_eq_right (Ne.symm hxu), ite_eq_right hxv, ite_eq_right (Ne.symm hxv)]; omega
  · rintro ⟨u,v,he,hu,hc⟩
    have hm : u ∈ a := List.count_pos_iff.mp (by omega)
    obtain ⟨a1,ha1⟩ := front hm
    have h1 := ha1.count_eq u
    simp at h1
    have hm1 : u ∈ a1 := List.count_pos_iff.mp (by omega)
    obtain ⟨r,hr⟩ := front hm1
    have ha := ha1.trans (hr.cons u)
    refine ⟨u,v,r,he,ha, List.perm_iff_count.mpr ?_⟩
    intro x
    rw [hc x, ha.count_eq x]
    simp only [List.count_cons, beq_iff_eq]
    by_cases hxu : x = u <;> by_cases hxv : x = v
    · simp only [ite_eq_left hxu, ite_eq_left hxu.symm, ite_eq_left hxv, ite_eq_left hxv.symm]; omega
    · simp only [ite_eq_left hxu, ite_eq_left hxu.symm, ite_eq_right hxv, ite_eq_right (Ne.symm hxv)]; omega
    · simp only [ite_eq_right hxu, ite_eq_right (Ne.symm hxu), ite_eq_left hxv, ite_eq_left hxv.symm]; omega
    · simp only [ite_eq_right hxu, ite_eq_right (Ne.symm hxu), ite_eq_right hxv, ite_eq_right (Ne.symm hxv)]; omega

inductive CountReach [DecidableEq V] (adj : V → V → Prop) : List V → List V → Prop where
  | refl (a : List V) : CountReach adj a a
  | step {a b c : List V} : CountReach adj a b → CountStep adj b c → CountReach adj a c

theorem countReach_iff_reach [DecidableEq V] (adj : V → V → Prop) (a b : List V) :
    CountReach adj a b ↔ Reach adj a b := by
  constructor
  · intro h
    induction h with
    | refl => exact Reach.refl _
    | step _ hs ih => exact Reach.step ih ((ordinaryStep_iff_countStep adj _ _).mpr hs)
  · intro h
    induction h with
    | refl => exact CountReach.refl _
    | step _ hs ih => exact CountReach.step ih ((ordinaryStep_iff_countStep adj _ _).mp hs)

def farWeight [DecidableEq V] (S : List V) (dist : V → Nat) (j : Nat) (v : V) : Nat :=
  if v ∈ S then 2^(j+1) else 2^(min (dist v) j)

private theorem farWeight_edge [DecidableEq V] (adj : V → V → Prop)
    (S : List V) (dist : V → Nat) (j : Nat)
    (indep : ∀ u v, u ∈ S → adj u v → v ∉ S)
    (far : ∀ u ∈ S, j+1 ≤ dist u)
    (lip : ∀ u v, adj u v → dist v ≤ dist u+1 ∧ dist u ≤ dist v+1)
    (u v : V) (he : adj u v) : farWeight S dist j v ≤ 2 * farWeight S dist j u := by
  have hl := lip u v he
  by_cases hu : u ∈ S
  · have hv := indep u v hu he
    simp only [farWeight, hu,hv,ite_true,ite_false]
    have hp : 2^(min (dist v) j) ≤ 2^j := Nat.pow_le_pow_right (by decide) (Nat.min_le_right _ _)
    rw [Nat.pow_succ]
    omega
  · by_cases hv : v ∈ S
    · have hd := far v hv
      have hj : j ≤ dist u := by omega
      simp only [farWeight, hu,hv,ite_true,ite_false,Nat.min_eq_right hj,Nat.pow_succ]
      omega
    · simp only [farWeight, hu,hv,ite_false]
      have hm : min (dist v) j ≤ min (dist u) j + 1 := by omega
      have hp : 2^(min (dist v) j) ≤ 2^(min (dist u) j + 1) := Nat.pow_le_pow_right (by decide) hm
      rw [Nat.pow_succ] at hp
      omega

private theorem farWeight_special [DecidableEq V] (adj : V → V → Prop)
    (S : List V) (dist : V → Nat) (j : Nat)
    (indep : ∀ u v, u ∈ S → adj u v → v ∉ S)
    (far : ∀ u ∈ S, j+1 ≤ dist u)
    (lip : ∀ u v, adj u v → dist v ≤ dist u+1 ∧ dist u ≤ dist v+1)
    (u v : V) (hu : u ∈ S) (he : adj u v) :
    farWeight S dist j v + 2^j ≤ farWeight S dist j u := by
  have hv := indep u v hu he
  have hd := far u hu
  have hl := lip u v he
  have hj : j ≤ dist v := by omega
  simp only [farWeight,hu,hv,ite_true,ite_false,Nat.min_eq_right hj,Nat.pow_succ]
  omega

/-- Paper's deterministic far-independent-set obstruction, using j as the
    paper's distance radius minus one. The distance function need only have
    the two standard shortest-distance Lipschitz inequalities on edges.
    Starting with M root pebbles and a singleton on every vertex of S,
    if the total is n+1 and any legal sequence clears to one, then
    n >= (1 + 2^j) |S|. No ASH or probabilistic assertion is assumed. -/
theorem far_independent_obstruction [DecidableEq V] (adj : V → V → Prop)
    (S : List V) (dist : V → Nat) (h v : V) (M n j : Nat)
    (nd : S.Nodup) (posM : 0 < M) (outside : h ∉ S) (root : dist h = 0)
    (mass : M + S.length = n+1)
    (indep : ∀ u v, u ∈ S → adj u v → v ∉ S)
    (far : ∀ u ∈ S, j+1 ≤ dist u)
    (lip : ∀ u v, adj u v → dist v ≤ dist u+1 ∧ dist u ≤ dist v+1)
    (hr : CountReach adj (List.replicate M h ++ S) [v]) :
    (1+2^j)*S.length ≤ n := by
  have hroot : farWeight S dist j h = 1 := by simp [farWeight,outside,root]
  have hp : ∀ u, 1 ≤ farWeight S dist j u := by
    intro u
    by_cases hu : u ∈ S <;> simp only [farWeight,hu,ite_true,ite_false] <;>
      exact Nat.pow_pos (by decide)
  have hreach := (countReach_iff_reach adj _ _).mp hr
  have H := weighted_obstruction adj S h v M (2^j) (farWeight S dist j) nd posM hroot hp
    (farWeight_edge adj S dist j indep far lip) (farWeight_special adj S dist j indep far lip) hreach
  rw [Nat.add_mul, Nat.one_mul]
  omega

#print axioms weighted_obstruction
#print axioms ordinaryStep_iff_countStep
#print axioms countReach_iff_reach
#print axioms far_independent_obstruction

end PebbleAncestry14
