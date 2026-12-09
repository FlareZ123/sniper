import Std
namespace Width30

structure Spec where
  m : Nat
  n : Nat
  r1 : Nat
  s1 : Nat
  r2 : Nat
  s2 : Nat

def Spec.good (P : Spec) : Prop := P.r1 < P.m ∧ P.r2 < P.m ∧ P.s1 <= P.n ∧ P.s2 <= P.n
abbrev Vertex (P : Spec) := Sum (Fin P.m) (Fin P.n)

def ord (P : Spec) : Vertex P -> Vertex P -> Prop
  | .inl i, .inl j => i.val <= j.val
  | .inr i, .inr j => i.val <= j.val
  | .inr j, .inl i => (P.r1 <= i.val ∧ j.val < P.s1) ∨ (P.r2 <= i.val ∧ j.val < P.s2)
  | .inl _, .inr _ => False

theorem ord_refl (P : Spec) (x : Vertex P) : ord P x x := by cases x <;> simp [ord]
theorem ord_antisymm (P : Spec) (x y : Vertex P) (h : ord P x y) (k : ord P y x) : x=y := by
  cases x <;> cases y <;> simp [ord] at h k ⊢ <;> apply Fin.ext <;> omega

theorem ord_trans (P : Spec) (x y z : Vertex P) (h : ord P x y) (k : ord P y z) : ord P x z := by
  cases x <;> cases y <;> cases z <;> simp [ord] at h k ⊢ <;> omega

theorem two_chains (P : Spec) (x y z : Vertex P) :
  ord P x y ∨ ord P y x ∨ ord P x z ∨ ord P z x ∨ ord P y z ∨ ord P z y := by
  cases x <;> cases y <;> cases z <;> simp [ord] <;> omega

abbrev State := Nat × Nat

def valid (P : Spec) (p : State) : Prop :=
  p.1 <= P.m ∧ p.2 <= P.n ∧ (P.r1 < p.1 -> P.s1 <= p.2) ∧ (P.r2 < p.1 -> P.s2 <= p.2)
instance (P : Spec) (p : State) : Decidable (valid P p) := by unfold valid; infer_instance

def inside (P : Spec) (p : State) : Vertex P -> Prop
  | .inl i => i.val < p.1
  | .inr j => j.val < p.2

def ideal (P : Spec) (S : Vertex P -> Prop) : Prop := forall x y, ord P x y -> S y -> S x

theorem valid_ideal (P : Spec) (p : State) (h : valid P p) : ideal P (inside P p) := by
  rcases h with ⟨h1,h2,h3,h4⟩
  intro x y hxy hy
  cases x <;> cases y <;> simp [ord, inside] at hxy hy ⊢
  · omega
  · rcases hxy with ⟨ha,hb⟩ | ⟨ha,hb⟩
    · have := h3 (by omega); omega
    · have := h4 (by omega); omega
  · omega

theorem ideal_valid (P : Spec) (p : State) (hP : P.good) (hm : p.1 <= P.m) (hn : p.2 <= P.n)
    (h : ideal P (inside P p)) : valid P p := by
  rcases hP with ⟨hr1,hr2,hs1,hs2⟩
  refine ⟨hm,hn,?_,?_⟩
  · intro h1
    by_cases h2 : P.s1 <= p.2
    · exact h2
    exfalso
    have h2' : p.2 < P.s1 := by omega
    have hb : p.2 < P.n := by omega
    let a : Vertex P := .inl ⟨P.r1,hr1⟩
    let b : Vertex P := .inr ⟨p.2,hb⟩
    have he := h b a (by left; exact ⟨Nat.le_refl _,h2'⟩) h1
    change p.2 < p.2 at he
    omega
  · intro h1
    by_cases h2 : P.s2 <= p.2
    · exact h2
    exfalso
    have h2' : p.2 < P.s2 := by omega
    have hb : p.2 < P.n := by omega
    let a : Vertex P := .inl ⟨P.r2,hr2⟩
    let b : Vertex P := .inr ⟨p.2,hb⟩
    have he := h b a (by right; exact ⟨Nat.le_refl _,h2'⟩) h1
    change p.2 < p.2 at he
    omega

def before (p q : State) : Prop := p.1 <= q.1 ∧ p.2 <= q.2
instance (p q : State) : Decidable (before p q) := by unfold before; infer_instance

theorem before_inside (P : Spec) (p q : State) (h : before p q) (v : Vertex P) : inside P p v -> inside P q v := by
  rcases h with ⟨h1,h2⟩; cases v <;> simp [inside] <;> omega

theorem inside_before (P : Spec) (p q : State) (hm : p.1 <= P.m) (hn : p.2 <= P.n)
    (h : forall v, inside P p v -> inside P q v) : before p q := by
  constructor
  · by_cases hh : p.1 <= q.1
    · exact hh
    exfalso
    have h1 : q.1 < p.1 := by omega
    have hb : q.1 < P.m := by omega
    have he := h (.inl ⟨q.1,hb⟩) h1
    change q.1 < q.1 at he; omega
  · by_cases hh : p.2 <= q.2
    · exact hh
    exfalso
    have h1 : q.2 < p.2 := by omega
    have hb : q.2 < P.n := by omega
    have he := h (.inr ⟨q.2,hb⟩) h1
    change q.2 < q.2 at he; omega

-- A downward-closed predicate on a bounded initial interval.
def pref (p : Nat -> Bool) : Nat -> Nat
  | 0 => 0
  | n+1 => if p n then n+1 else pref p n

theorem pref_le (p : Nat -> Bool) (n : Nat) : pref p n <= n := by
  induction n with
  | zero => simp [pref]
  | succ n ih => simp only [pref]; split <;> omega

theorem pref_spec (p : Nat -> Bool) (h : forall i j, i<=j -> p j = true -> p i = true)
    (n i : Nat) : i < pref p n ↔ i < n ∧ p i = true := by
  induction n with
  | zero => simp [pref]
  | succ n ih =>
    cases hn : p n with
    | true =>
      simp only [pref, hn, ite_true]
      constructor
      · intro hi; exact ⟨hi,h i n (by omega) hn⟩
      · exact fun z => z.1
    | false =>
      simp only [pref, hn, Bool.false_eq_true, ite_false, ih]
      constructor
      · intro z; exact ⟨by omega,z.2⟩
      · rintro ⟨hi,hpi⟩
        have hne : i ≠ n := by intro he; subst i; simp [hn] at hpi
        exact ⟨by omega,hpi⟩

def weak (P : Spec) (t : Nat) (f : Vertex P -> Nat) : Prop :=
  (forall v, 1 <= f v ∧ f v <= t) ∧ (forall x y, ord P x y -> f x <= f y)

def predA (P : Spec) (f : Vertex P -> Nat) (s i : Nat) : Bool :=
  if h : i < P.m then decide (f (.inl ⟨i,h⟩) <= s) else false

def predB (P : Spec) (f : Vertex P -> Nat) (s i : Nat) : Bool :=
  if h : i < P.n then decide (f (.inr ⟨i,h⟩) <= s) else false

theorem predA_down (P : Spec) (f : Vertex P -> Nat) (s : Nat)
    (h : forall x y, ord P x y -> f x <= f y) :
    forall i j, i<=j -> predA P f s j = true -> predA P f s i = true := by
  intro i j hij hj
  unfold predA at hj ⊢
  split at hj
  · rename_i hJ
    have hI : i < P.m := by omega
    simp only [dite_eq_left hI, decide_eq_true_eq] at hj ⊢
    exact Nat.le_trans (h (.inl ⟨i,hI⟩) (.inl ⟨j,hJ⟩) hij) hj
  · contradiction

theorem predB_down (P : Spec) (f : Vertex P -> Nat) (s : Nat)
    (h : forall x y, ord P x y -> f x <= f y) :
    forall i j, i<=j -> predB P f s j = true -> predB P f s i = true := by
  intro i j hij hj
  unfold predB at hj ⊢
  split at hj
  · rename_i hJ
    have hI : i < P.n := by omega
    simp only [dite_eq_left hI, decide_eq_true_eq] at hj ⊢
    exact Nat.le_trans (h (.inr ⟨i,hI⟩) (.inr ⟨j,hJ⟩) hij) hj
  · contradiction

def cut (P : Spec) (f : Vertex P -> Nat) (s : Nat) : State :=
  (pref (predA P f s) P.m,pref (predB P f s) P.n)

theorem cut_inside (P : Spec) (f : Vertex P -> Nat) (s : Nat)
    (h : forall x y, ord P x y -> f x <= f y) (v : Vertex P) : inside P (cut P f s) v ↔ f v <= s := by
  cases v with
  | inl i =>
    change i.val < pref (predA P f s) P.m ↔ f (.inl i) <= s
    rw [pref_spec _ (predA_down P f s h)]
    simp [predA, i.isLt]
  | inr i =>
    change i.val < pref (predB P f s) P.n ↔ f (.inr i) <= s
    rw [pref_spec _ (predB_down P f s h)]
    simp [predB, i.isLt]

theorem cut_valid (P : Spec) (hP : P.good) (f : Vertex P -> Nat) (s : Nat)
    (h : forall x y, ord P x y -> f x <= f y) : valid P (cut P f s) := by
  apply ideal_valid P _ hP (pref_le _ _) (pref_le _ _)
  intro x y hxy hy
  exact (cut_inside P f s h x).2 (Nat.le_trans (h x y hxy) ((cut_inside P f s h y).1 hy))

theorem cut_before (P : Spec) (f : Vertex P -> Nat) (s u : Nat) (hs : s<=u)
    (h : forall x y, ord P x y -> f x <= f y) : before (cut P f s) (cut P f u) := by
  apply inside_before P _ _ (pref_le _ _) (pref_le _ _)
  intro v hv
  exact (cut_inside P f u h v).2 (Nat.le_trans ((cut_inside P f s h v).1 hv) hs)

def cuts (P : Spec) (t : Nat) (C : Nat -> State) : Prop :=
  C 0 = (0,0) ∧ C t = (P.m,P.n) ∧ (forall s, s<=t -> valid P (C s)) ∧
  (forall s u, s<=u -> u<=t -> before (C s) (C u))

theorem weak_cuts (P : Spec) (hP : P.good) (t : Nat) (f : Vertex P -> Nat) (h : weak P t f) :
    cuts P t (cut P f) := by
  rcases h with ⟨hr,hm⟩
  refine ⟨?_,?_,fun s _ => cut_valid P hP f s hm,fun s u hsu _ => cut_before P f s u hsu hm⟩
  · have hb := inside_before P (cut P f 0) (0,0) (pref_le _ _) (pref_le _ _) (by
      intro v hv; have h0 := (cut_inside P f 0 hm v).1 hv; have hh := (hr v).1; omega)
    have h1 := hb.1; have h2 := hb.2
    apply Prod.ext <;> simp at h1 h2 ⊢ <;> omega
  · have hb := inside_before P (P.m,P.n) (cut P f t) (Nat.le_refl _) (Nat.le_refl _) (by
      intro v _; exact (cut_inside P f t hm v).2 (hr v).2)
    have h1 := hb.1; have h2 := hb.2
    have ha := pref_le (predA P f t) P.m; have hbb := pref_le (predB P f t) P.n
    apply Prod.ext <;> simp [cut] at h1 h2 ⊢ <;> omega

-- The inverse cut-map counts the initial times of absence.
def absent (P : Spec) (C : Nat -> State) (v : Vertex P) (t s : Nat) : Bool :=
  if s<=t then match v with
    | .inl i => decide (not (i.val < (C s).1))
    | .inr j => decide (not (j.val < (C s).2))
  else false

theorem absent_iff (P : Spec) (C : Nat -> State) (v : Vertex P) (t s : Nat) (hs : s<=t) :
    absent P C v t s = true ↔ ¬inside P (C s) v := by
  cases v <;> simp [absent, hs, inside]

theorem absent_down (P : Spec) (C : Nat -> State) (v : Vertex P) (t : Nat) (h : cuts P t C) :
    forall i j, i<=j -> absent P C v t j=true -> absent P C v t i=true := by
  intro i j hij hj
  have hjt : j<=t := by
    by_cases h1 : j<=t
    · exact h1
    simp [absent, h1] at hj
  have hit : i<=t := by omega
  apply (absent_iff P C v t i hit).2
  intro hi
  exact (absent_iff P C v t j hjt).1 hj (before_inside P _ _ (h.2.2.2 i j hij hjt) v hi)

def fromCuts (P : Spec) (t : Nat) (C : Nat -> State) (v : Vertex P) : Nat :=
  pref (absent P C v t) (t+1)

theorem fromCuts_inside (P : Spec) (C : Nat -> State) (t : Nat) (h : cuts P t C)
    (v : Vertex P) (s : Nat) (hs : s<=t) : fromCuts P t C v <= s ↔ inside P (C s) v := by
  have he := pref_spec _ (absent_down P C v t h) (t+1) s
  rw [absent_iff P C v t s hs] at he
  unfold fromCuts
  constructor
  · intro hle
    by_cases hi : inside P (C s) v
    · exact hi
    have hn := he.2 ⟨by omega,hi⟩
    omega
  · intro hi
    have hn : ¬s < pref (absent P C v t) (t+1) := fun hlt => (he.1 hlt).2 hi
    omega

theorem fromCuts_weak (P : Spec) (C : Nat -> State) (t : Nat) (h : cuts P t C) : weak P t (fromCuts P t C) := by
  constructor
  · intro v
    have h0 : ¬ inside P (C 0) v := by rw [h.1]; cases v <;> simp [inside]
    have ht : inside P (C t) v := by rw [h.2.1]; cases v <;> simp [inside]
    have ha := (fromCuts_inside P C t h v 0 (Nat.zero_le _))
    have hb := (fromCuts_inside P C t h v t (Nat.le_refl _)).2 ht
    have hn : ¬ fromCuts P t C v <= 0 := fun hle => h0 (ha.1 hle)
    exact ⟨by omega,hb⟩
  · intro x y hxy
    have ht : inside P (C t) y := by rw [h.2.1]; cases y <;> simp [inside]
    have hy := (fromCuts_inside P C t h y t (Nat.le_refl _)).2 ht
    exact (fromCuts_inside P C t h x _ hy).2 (valid_ideal P _ (h.2.2.1 _ hy) x y hxy
      ((fromCuts_inside P C t h y _ hy).1 (Nat.le_refl _)))

theorem map_inverse (P : Spec) (hP : P.good) (t : Nat) (f : Vertex P -> Nat) (h : weak P t f) :
    fromCuts P t (cut P f) = f := by
  funext v
  have hc := weak_cuts P hP t f h
  have hr := fromCuts_weak P (cut P f) t hc
  have ha := (fromCuts_inside P (cut P f) t hc v (f v) (h.1 v).2).2 ((cut_inside P f _ h.2 v).2 (Nat.le_refl _))
  have hb := (cut_inside P f _ h.2 v).1 ((fromCuts_inside P (cut P f) t hc v _ (hr.1 v).2).1 (Nat.le_refl _))
  omega

theorem cut_inverse (P : Spec) (hP : P.good) (t : Nat) (C : Nat -> State) (h : cuts P t C)
    (s : Nat) (hs : s<=t) : cut P (fromCuts P t C) s = C s := by
  have hw := fromCuts_weak P C t h
  have h1 : forall v, inside P (cut P (fromCuts P t C) s) v ↔ inside P (C s) v := by
    intro v; rw [cut_inside P _ _ hw.2, fromCuts_inside P C t h v s hs]
  have hp := cut_valid P hP _ s hw.2
  have hq := h.2.2.1 s hs
  have hb := inside_before P _ _ hp.1 hp.2.1 (fun v => (h1 v).1)
  have hc := inside_before P _ _ hq.1 hq.2.1 (fun v => (h1 v).2)
  apply Prod.ext
  · exact Nat.le_antisymm hb.1 hc.1
  · exact Nat.le_antisymm hb.2 hc.2

end Width30
