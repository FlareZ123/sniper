import Std

/-! Kernel-checked active-ancestry obstruction for unrestricted graph pebbling.
A raw configuration is a finite list of vertex labels, one per pebble.
Permutation does not change the configuration. Each move consumes two
pebbles at a common vertex and creates one at an adjacent vertex. -/
namespace PebblingAncestry1

variable {V : Type}

abbrev Token (V : Type) := V × Bool

def raw (c : List (Token V)) : List V := c.map Prod.fst

def inactive (c : List (Token V)) : List V :=
  c.filterMap (fun x => if x.2 then none else some x.1)

def Valid (S : List V) (c : List (Token V)) : Prop :=
  (inactive c).Nodup ∧ ∀ x ∈ inactive c, x ∈ S

def Active (c : List (Token V)) : Prop := ∃ x, (x, true) ∈ c

def score (w : V → Nat) (t : Nat) (c : List (Token V)) : Int :=
  (c.map (fun x => if x.2 then (w x.1 : Int) else -(t : Int))).sum

inductive Move (E : V → V → Prop) : List V → List V → Prop where
  | step {c rest : List V} {u v : V} :
      c.Perm (u :: u :: rest) → E u v → Move E c (v :: rest)

inductive Run (E : V → V → Prop) : List V → List V → Prop where
  | refl (c) : Run E c c
  | next {c d e} : Move E c d → Run E d e → Run E c e

/-- Every permutation of the raw vertices lifts to a permutation of their
labels, even when indistinguishable pebbles share a vertex. -/
theorem lift_perm {xs ys : List V} (p : xs.Perm ys)
    {c : List (Token V)} (hc : raw c = xs) :
    ∃ d, c.Perm d ∧ raw d = ys := by
  induction p generalizing c with
  | nil =>
    cases c with
    | nil => exact ⟨[], .nil, rfl⟩
    | cons a l => simp [raw] at hc
  | cons x p ih =>
    cases c with
    | nil => simp [raw] at hc
    | cons a l =>
      simp only [raw, List.map_cons, List.cons.injEq] at hc
      obtain ⟨d, hd, he⟩ := ih hc.2
      exact ⟨a :: d, .cons a hd, by simp [raw, hc.1, ← he, raw]⟩
  | swap x y l =>
    cases c with
    | nil => simp [raw] at hc
    | cons a tail =>
      cases tail with
      | nil => simp [raw] at hc
      | cons b r =>
        simp only [raw, List.map_cons, List.cons.injEq] at hc
        exact ⟨b :: a :: r, .swap b a r, by simp [raw, hc.1, hc.2.1, hc.2.2]⟩
  | trans p q ihp ihq =>
    obtain ⟨d, hd, he⟩ := ihp hc
    obtain ⟨e, hf, hg⟩ := ihq he
    exact ⟨e, hd.trans hf, hg⟩

theorem score_perm (w : V → Nat) (t : Nat) {a b : List (Token V)}
    (p : a.Perm b) : score w t a = score w t b := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp only [score, List.map_cons, List.sum_cons] at *; rw [ih]
  | swap x y l => simp only [score, List.map_cons, List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem valid_perm {S : List V} {a b : List (Token V)}
    (p : a.Perm b) (h : Valid S a) : Valid S b := by
  have q : (inactive a).Perm (inactive b) := p.filterMap _
  exact ⟨q.nodup_iff.mp h.1, fun x hx => h.2 x (q.mem_iff.mpr hx)⟩

theorem valid_tail {S : List V} {a : Token V} {l : List (Token V)}
    (h : Valid S (a :: l)) : Valid S l := by
  rcases a with ⟨v,b⟩
  cases b <;> simp [Valid,inactive,List.nodup_cons] at h ⊢
  · exact ⟨h.1.2, fun x hx => h.2.2 x hx⟩
  · exact h

theorem valid_add_active {S : List V} {v : V} {l : List (Token V)}
    (h : Valid S l) : Valid S ((v,true) :: l) := by
  simpa [Valid,inactive] using h

/-- The nonincreasing score assigns positive vertex weight to each active
pebble and negative toll to each still-untouched initial singleton. -/
theorem legal_score {E : V → V → Prop} {S : List V} {w : V → Nat} {t : Nat}
    (edge : ∀ u v, E u v → w v ≤ 2 * w u)
    (toll : ∀ u ∈ S, ∀ v, E u v → w v + t ≤ w u)
    {u v : V} {a b : Bool} {r : List (Token V)}
    (h : Valid S ((u,a)::(u,b)::r)) (he : E u v) :
    score w t ((v,true)::r) ≤ score w t ((u,a)::(u,b)::r) := by
  have e := edge u v he
  cases a <;> cases b
  · have hn := h.1
    simp [inactive,List.nodup_cons] at hn
  · have hs : u ∈ S := h.2 u (by simp [inactive])
    have ht := toll u hs v he
    simp [score]
    omega
  · have hs : u ∈ S := h.2 u (by simp [inactive])
    have ht := toll u hs v he
    simp [score]
    omega
  · simp [score]
    omega

/-- Every ordinary legal move admits a legal ancestry labeling with the
score and validity invariants. No colored-move restriction is imposed. -/
theorem lift_move {E : V → V → Prop} {S : List V} {w : V → Nat} {t : Nat}
    (edge : ∀ u v, E u v → w v ≤ 2 * w u)
    (toll : ∀ u ∈ S, ∀ v, E u v → w v + t ≤ w u)
    {c d : List V} (p : Move E c d)
    {a : List (Token V)} (ha : raw a = c) (h : Valid S a) :
    ∃ b, raw b = d ∧ Valid S b ∧ Active b ∧ score w t b ≤ score w t a := by
  cases p with
  | @step r u v perm he =>
    obtain ⟨a', hp, hr⟩ := lift_perm perm ha
    cases a' with
    | nil => simp [raw] at hr
    | cons x l =>
      cases l with
      | nil => simp [raw] at hr
      | cons y l =>
        rcases x with ⟨x, i⟩
        rcases y with ⟨y, j⟩
        simp only [raw,List.map_cons,List.cons.injEq] at hr
        rcases hr with ⟨hx,hy,hl⟩
        subst x; subst y
        have hv := valid_perm hp h
        refine ⟨(v,true)::l, ?_, valid_add_active (valid_tail (valid_tail hv)), ?_, ?_⟩
        · simp [raw,hl]
        · exact ⟨v, by simp⟩
        · rw [score_perm w t hp]
          exact legal_score edge toll hv he

theorem lift_run {E : V → V → Prop} {S : List V} {w : V → Nat} {t : Nat}
    (edge : ∀ u v, E u v → w v ≤ 2 * w u)
    (toll : ∀ u ∈ S, ∀ v, E u v → w v + t ≤ w u)
    {c d : List V} (p : Run E c d)
    {a : List (Token V)} (ha : raw a = c) (hv : Valid S a) (hn : Active a) :
    ∃ b, raw b = d ∧ Valid S b ∧ Active b ∧ score w t b ≤ score w t a := by
  induction p generalizing a with
  | refl _ => exact ⟨a,ha,hv,hn,Int.le_refl _⟩
  | next step _ ih =>
    obtain ⟨b,hb,hvb,hnb,hs⟩ := lift_move edge toll step ha hv
    obtain ⟨c,hc,hvc,hnc,ht⟩ := ih hb hvb hnb
    exact ⟨c,hc,hvc,hnc,Int.le_trans ht hs⟩

-- The actual initial coloring: m active pebbles at h and one inactive at each S vertex.
def initial (h : V) (m : Nat) (S : List V) : List (Token V) :=
  List.replicate m (h,true) ++ S.map (fun x => (x,false))

@[simp] theorem initial_raw (h : V) (m : Nat) (S : List V) :
    raw (initial h m S) = List.replicate m h ++ S := by
  simp [raw,initial,List.map_map,Function.comp_def]

@[simp] theorem initial_inactive (h : V) (m : Nat) (S : List V) :
    inactive (initial h m S) = S := by
  simp only [initial,inactive,List.filterMap_append]
  have a : (List.replicate m (h,true)).filterMap
      (fun x : Token V => if x.2 then none else some x.1) = [] := by
    induction m with
    | zero => rfl
    | succ m ih => simp [List.replicate_succ,ih]
  rw [a,List.nil_append]
  induction S with
  | nil => rfl
  | cons x l ih => simp [ih]

@[simp] theorem initial_score (w : V → Nat) (t : Nat) (h : V) (m : Nat) (S : List V) :
    score w t (initial h m S) = (m : Int) * w h - (t : Int) * S.length := by
  simp only [initial,score,List.map_append,List.sum_append]
  have a : ((List.replicate m (h,true)).map
      (fun x : Token V => if x.2 then (w x.1 : Int) else -(t : Int))).sum =
      (m : Int) * w h := by
    induction m with
    | zero => simp
    | succ m ih => simp [List.replicate_succ,Int.add_mul,Int.add_comm]
  have b : ((S.map (fun x => (x,false))).map
      (fun x : Token V => if x.2 then (w x.1 : Int) else -(t : Int))).sum =
      -((t : Int) * S.length) := by
    induction S with
    | nil => simp
    | cons x l ih =>
      rw [List.map_cons, List.map_cons, List.sum_cons, ih]
      simp [Int.mul_add]
      omega
  rw [a,b]; omega

/-- For any finite list of pebbles, any graph relation, and ANY legal
clearing sequence, the far-singleton toll gives a necessary inequality.
The vertex-weight assumptions are local and do not assume a tree. -/
theorem clearing_toll {E : V → V → Prop} {S : List V} {w : V → Nat} {t m : Nat} {h v : V}
    (hn : 0 < m) (hs : S.Nodup) (wh : w h = 1)
    (positive : ∀ x, 1 ≤ w x)
    (edge : ∀ u v, E u v → w v ≤ 2 * w u)
    (toll : ∀ u ∈ S, ∀ v, E u v → w v + t ≤ w u)
    (p : Run E (List.replicate m h ++ S) [v]) :
    1 + t * S.length ≤ m := by
  have hv : Valid S (initial h m S) := by simp [Valid,hs]
  have ha : Active (initial h m S) := by
    exact ⟨h, by simp [initial, Nat.ne_of_gt hn]⟩
  obtain ⟨b,hb,_,hc,he⟩ := lift_run edge toll p (initial_raw h m S) hv ha
  cases b with
  | nil => simp [raw] at hb
  | cons x l =>
    rcases x with ⟨u,i⟩
    simp [raw] at hb
    obtain ⟨hu,hl⟩ := hb
    subst u
    have hl' : l = [] := by simpa using hl
    subst l
    obtain ⟨x,hx⟩ := hc
    simp at hx
    have hi : i = true := hx.2
    subst i
    rw [initial_score,wh] at he
    simp [score] at he
    have hp := positive v
    omega

/-- The actual capped exponential distance weight used by the obstruction.
The far set is at distance at least k+1, so its independent vertices have
weight 2^(k+1), while all adjacent vertices have weight 2^k. -/
def farWeight [DecidableEq V] (S : List V) (dist : V → Nat) (k : Nat) (v : V) : Nat :=
  if v ∈ S then 2^(k+1) else 2^(min (dist v) k)

theorem farWeight_positive [DecidableEq V] (S : List V) (dist : V → Nat)
    (k : Nat) (v : V) : 1 ≤ farWeight S dist k v := by
  unfold farWeight
  split <;> exact Nat.pow_pos (by decide : 0 < 2)

theorem farWeight_edge [DecidableEq V] {E : V → V → Prop} {S : List V}
    {dist : V → Nat} {k : Nat}
    (far : ∀ x ∈ S, k+1 ≤ dist x)
    (indep : ∀ u ∈ S, ∀ v ∈ S, ¬ E u v)
    (adj : ∀ u v, E u v → dist v ≤ dist u + 1 ∧ dist u ≤ dist v + 1)
    (u v : V) (he : E u v) : farWeight S dist k v ≤ 2 * farWeight S dist k u := by
  have hd := adj u v he
  by_cases hu : u ∈ S <;> by_cases hv : v ∈ S
  · exact False.elim (indep u hu v hv he)
  · have f := far u hu
    have h : k ≤ dist v := by omega
    simp [farWeight,hu,hv,Nat.min_eq_right h,Nat.pow_succ]
    omega
  · have f := far v hv
    have h : k ≤ dist u := by omega
    simp [farWeight,hu,hv,Nat.min_eq_right h,Nat.pow_succ,Nat.mul_comm]
  · have h : min (dist v) k ≤ min (dist u) k + 1 := by omega
    have p := Nat.pow_le_pow_right (by decide : 0 < 2) h
    simpa [farWeight,hu,hv,Nat.pow_succ,Nat.mul_comm] using p

theorem farWeight_toll [DecidableEq V] {E : V → V → Prop} {S : List V}
    {dist : V → Nat} {k : Nat}
    (far : ∀ x ∈ S, k+1 ≤ dist x)
    (indep : ∀ u ∈ S, ∀ v ∈ S, ¬ E u v)
    (adj : ∀ u v, E u v → dist v ≤ dist u + 1 ∧ dist u ≤ dist v + 1)
    (u : V) (hu : u ∈ S) (v : V) (he : E u v) :
    farWeight S dist k v + 2^k ≤ farWeight S dist k u := by
  have hd := adj u v he
  have f := far u hu
  have h : k ≤ dist v := by omega
  have hv : v ∉ S := fun hv => indep u hu v hv he
  simp [farWeight,hu,hv,Nat.min_eq_right h,Nat.pow_succ]
  omega

/-- The exact lower-bound obstruction in Section 7 of the random perfect
pebblability manuscript. Starting with n+1 pebbles, one at each far
independent vertex and all others at h, no clearing can exist if
(1+2^k)|S| > n. The distance function need only satisfy the ordinary
edge-Lipschitz and far-set hypotheses, which actual graph distance does. -/
theorem far_independent_obstruction [DecidableEq V] {E : V → V → Prop}
    {S : List V} {dist : V → Nat} {k n m : Nat} {h v : V}
    (hm : 0 < m) (mass : m + S.length = n+1) (hs : S.Nodup)
    (root : dist h = 0) (far : ∀ x ∈ S, k+1 ≤ dist x)
    (indep : ∀ u ∈ S, ∀ v ∈ S, ¬ E u v)
    (adj : ∀ u v, E u v → dist v ≤ dist u + 1 ∧ dist u ≤ dist v + 1)
    (p : Run E (List.replicate m h ++ S) [v]) :
    (1+2^k) * S.length ≤ n := by
  have hh : h ∉ S := by
    intro hmem
    have hf := far h hmem
    omega
  have wh : farWeight S dist k h = 1 := by simp [farWeight,hh,root]
  have t := clearing_toll hm hs wh (farWeight_positive S dist k)
    (farWeight_edge far indep adj) (farWeight_toll far indep adj) p
  simp [Nat.add_mul]
  omega

#print axioms lift_perm
#print axioms legal_score
#print axioms lift_run
#print axioms clearing_toll
#print axioms farWeight_edge
#print axioms farWeight_toll
#print axioms far_independent_obstruction
end PebblingAncestry1
