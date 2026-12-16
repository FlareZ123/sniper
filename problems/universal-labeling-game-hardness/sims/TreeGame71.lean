import Std
set_option linter.unusedSectionVars false

namespace TreeGame71

-- The parent, if present, has a fixed final sum.  Children start at zero.
def PSafe (P : Option Nat) (s : Nat) : Prop := P ≠ some s

def zeroTag (P : Option Nat) (j : Nat) : Nat :=
  match P with
  | none => j
  | some p => if 0 < p ∧ p ≤ j then j+1 else j

def smallTag (P : Option Nat) (s : Nat) : Nat :=
  if P = some 3 then 3 else 3-s

def largeTag (P : Option Nat) (s : Nat) : Nat :=
  if P = some (s+1) then 2 else 1

def tag (P : Option Nat) (j s : Nat) : Nat :=
  if s = 0 then zeroTag P j else if s ≤ 2 then smallTag P s else largeTag P s

def Safe (P : Option Nat) (s : Nat) (zs : List Nat) : Prop :=
  PSafe P s ∧ ∀ z ∈ zs, z ≠ s

def Zone (P : Option Nat) (j s : Nat) (zs : List Nat) : Prop :=
  (s = 0 ∧ ∀ z ∈ zs, z < zeroTag P j) ∨
  (0 < s ∧ s ≤ 2 ∧ ∀ z ∈ zs, z < s ∨ z = smallTag P s) ∨
  (3 ≤ s ∧ ∀ z ∈ zs, z < s)

def Inv (P : Option Nat) (j s : Nat) (zs : List Nat) : Prop := Safe P s zs ∧ Zone P j s zs

def allowance (P : Option Nat) : Nat := if P = none then 1 else 0

theorem zeroTag_pos (P : Option Nat) {j : Nat} (hj : 0 < j) : 0 < zeroTag P j := by
  cases P with
  | none => exact hj
  | some p => simp only [zeroTag]; split <;> omega

theorem zeroTag_bound (P : Option Nat) {j d : Nat} (h : j < d + allowance P) : zeroTag P j ≤ d := by
  cases P with
  | none => simp [zeroTag,allowance] at *; omega
  | some p => simp [zeroTag,allowance] at *; split <;> omega

theorem zeroTag_strict (P : Option Nat) (j : Nat) : zeroTag P j < zeroTag P (j+1) := by
  cases P with
  | none => simp [zeroTag]
  | some p => simp only [zeroTag]; split <;> split <;> omega

theorem zeroTag_parent (P : Option Nat) {j : Nat} (hj : 0 < j) : PSafe P (zeroTag P j) := by
  cases P with
  | none => simp [PSafe]
  | some p => simp [PSafe,zeroTag]; split <;> omega

theorem small_arith (P : Option Nat) {s : Nat} (hs : 0 < s) (h2 : s ≤ 2) :
    0 < smallTag P s ∧ smallTag P s ≤ 3 ∧ smallTag P s ≠ s ∧
    3 ≤ s + smallTag P s ∧ PSafe P (s + smallTag P s) := by
  unfold smallTag PSafe
  split
  next h => subst P; simp; omega
  next h =>
    have e : s + (3-s) = 3 := by omega
    rw [e]
    exact ⟨by omega,by omega,by omega,by omega,h⟩

theorem large_arith (P : Option Nat) {s : Nat} (hs : 3 ≤ s) :
    0 < largeTag P s ∧ largeTag P s ≤ 2 ∧ largeTag P s < s ∧
    PSafe P (s + largeTag P s) := by
  unfold largeTag PSafe
  split
  next h => subst P; simp; omega
  next h => exact ⟨by omega,by omega,by omega,h⟩

theorem initial_inv (P : Option Nat) (s : Nat) (hp : PSafe P s) : Inv P 1 s [] := by
  refine ⟨⟨hp,by simp⟩,?_⟩
  by_cases h : s = 0
  · exact Or.inl ⟨h,by simp⟩
  · by_cases h2 : s ≤ 2
    · exact Or.inr (Or.inl ⟨by omega,h2,by simp⟩)
    · exact Or.inr (Or.inr ⟨by omega,by simp⟩)

theorem transition (P : Option Nat) {d j s : Nat} {zs : List Nat}
    (hd : 3 ≤ d) (hj : 0 < j) (hjd : j < d + allowance P) (h : Inv P j s zs) :
    0 < tag P j s ∧ tag P j s ≤ d ∧
    Inv P (j+1) s (tag P j s :: zs) ∧
    Inv P (j+1) (s+tag P j s) (0::zs) := by
  rcases h with ⟨⟨hp,hzs⟩,hz⟩
  rcases hz with ⟨rfl,hz⟩ | ⟨hs,h2,hz⟩ | ⟨hs,hz⟩
  · rw [show tag P j 0 = zeroTag P j by simp [tag],Nat.zero_add]
    have ht := zeroTag_pos P hj
    have hb := zeroTag_bound P hjd
    have hnext := zeroTag_strict P j
    have hps := zeroTag_parent P hj
    refine ⟨ht,hb,⟨⟨hp,?_⟩,Or.inl ⟨rfl,?_⟩⟩,⟨⟨hps,?_⟩,?_⟩⟩
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · omega
      · exact hzs z hzmem
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · exact hnext
      · exact Nat.lt_trans (hz z hzmem) hnext
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · omega
      · have := hz z hzmem; omega
    · by_cases h2 : zeroTag P j ≤ 2
      · right; left; refine ⟨ht,h2,?_⟩
        intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
        · left; omega
        · left; exact hz z hzmem
      · right; right; refine ⟨by omega,?_⟩
        intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
        · omega
        · exact hz z hzmem
  · rw [show tag P j s = smallTag P s by simp [tag,Nat.ne_of_gt hs,h2]]
    obtain ⟨ht,hb,hn,h3,hps⟩ := small_arith P hs h2
    refine ⟨ht,by omega,⟨⟨hp,?_⟩,Or.inr (Or.inl ⟨hs,h2,?_⟩)⟩,⟨⟨hps,?_⟩,Or.inr (Or.inr ⟨h3,?_⟩)⟩⟩
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · exact hn
      · exact hzs z hzmem
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · exact Or.inr rfl
      · exact hz z hzmem
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · omega
      · rcases hz z hzmem with hlt | he <;> omega
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · omega
      · rcases hz z hzmem with hlt | he <;> omega
  · have hn : s ≠ 0 := by omega
    have h2 : ¬ s ≤ 2 := by omega
    rw [show tag P j s = largeTag P s by simp [tag,hn,h2]]
    obtain ⟨ht,hb,hlt,hps⟩ := large_arith P hs
    refine ⟨ht,by omega,⟨⟨hp,?_⟩,Or.inr (Or.inr ⟨hs,?_⟩)⟩,⟨⟨hps,?_⟩,Or.inr (Or.inr ⟨by omega,?_⟩)⟩⟩
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · omega
      · exact hzs z hzmem
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · exact hlt
      · exact hz z hzmem
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · omega
      · have := hz z hzmem; omega
    · intro z hzmem; rcases List.mem_cons.mp hzmem with rfl | hzmem
      · omega
      · have := hz z hzmem; omega

-- Existential label, followed by BOTH possible orientations.
def StarWin (d : Nat) (P : Option Nat) : Nat → Nat → List Nat → Prop
  | 0, s, zs => Safe P s zs
  | n+1, s, zs => Safe P s zs ∧ ∃ t, 0 < t ∧ t ≤ d ∧
      StarWin d P n s (t::zs) ∧ StarWin d P n (s+t) (0::zs)

theorem star_win_of_inv (d : Nat) (P : Option Nat) (n j s : Nat) (zs : List Nat)
    (hd : 3 ≤ d) (hj : 0 < j) (hcap : j+n ≤ d+allowance P)
    (hi : Inv P j s zs) : StarWin d P n s zs := by
  induction n generalizing j s zs with
  | zero => exact hi.1
  | succ n ih =>
    have hlt : j < d+allowance P := by omega
    obtain ⟨ht,hb,ho,hin⟩ := transition P hd hj hlt hi
    exact ⟨hi.1,tag P j s,ht,hb,ih (j+1) s _ (by omega) (by omega) ho,
      ih (j+1) (s+tag P j s) _ (by omega) (by omega) hin⟩

theorem star_win (d : Nat) (P : Option Nat) (n s : Nat) (hd : 3 ≤ d)
    (hcap : n+1 ≤ d+allowance P) (hp : PSafe P s) : StarWin d P n s [] :=
  star_win_of_inv d P n 1 s [] hd (by omega) (by omega) (initial_inv P s hp)

#print axioms transition
#print axioms star_win


section Graph

variable {V : Type} [DecidableEq V]
abbrev Edge (V : Type) := V × V

def bump (s : V → Nat) (v : V) (t : Nat) : V → Nat := fun w => if w = v then s w + t else s w

@[simp] theorem bump_self (s : V → Nat) (v : V) (t : Nat) : bump s v t v = s v+t := by simp [bump]

theorem bump_other (s : V → Nat) (v w : V) (t : Nat) (h : w ≠ v) : bump s v t w = s w := by simp [bump,h]

theorem map_bump (s : V → Nat) (v : V) (t : Nat) (D : List V) (h : v ∉ D) :
    D.map (bump s v t) = D.map s := by
  induction D with
  | nil => rfl
  | cons w D ih =>
    have hw : w ≠ v := by intro e; subst w; exact h (by simp)
    have ht : v ∉ D := fun he => h (by simp [he])
    simp [bump_other s v w t hw,ih ht]

def EdgeWin (d : Nat) (goal : (V → Nat) → Prop) : List (Edge V) → (V → Nat) → Prop
  | [], s => goal s
  | e::es, s => ∃ t, 0 < t ∧ t ≤ d ∧ EdgeWin d goal es (bump s e.1 t) ∧ EdgeWin d goal es (bump s e.2 t)

def Proper (es : List (Edge V)) (s : V → Nat) : Prop := ∀ e ∈ es, s e.1 ≠ s e.2

theorem edgewin_mono (d : Nat) {G H : (V → Nat) → Prop} (E : List (Edge V)) (s : V → Nat)
    (h : EdgeWin d G E s) (hm : ∀ s', G s' → H s') : EdgeWin d H E s := by
  induction E generalizing s with
  | nil => exact hm s h
  | cons e E ih =>
    obtain ⟨t,ht,hb,h1,h2⟩ := h
    exact ⟨t,ht,hb,ih _ h1,ih _ h2⟩

theorem edgewin_bind (d : Nat) {G H : (V → Nat) → Prop} (E F : List (Edge V)) (s : V → Nat)
    (h : EdgeWin d G E s) (hb : ∀ s', G s' → EdgeWin d H F s') : EdgeWin d H (E++F) s := by
  induction E generalizing s with
  | nil => exact hb s h
  | cons e E ih =>
    obtain ⟨t,ht,htb,h1,h2⟩ := h
    exact ⟨t,ht,htb,ih _ h1,ih _ h2⟩

-- Fixed-order strategies are valid strategies in the literal adaptive game.
inductive CanWin (d : Nat) (goal : (V → Nat) → Prop) : List (Edge V) → (V → Nat) → Prop where
  | done {s} : goal s → CanWin d goal [] s
  | step {E R : List (Edge V)} {e : Edge V} {s : V → Nat} {t : Nat} :
      E.Perm (e::R) → 0 < t → t ≤ d → CanWin d goal R (bump s e.1 t) →
      CanWin d goal R (bump s e.2 t) → CanWin d goal E s

theorem edgewin_canwin (d : Nat) (G : (V → Nat) → Prop) (E : List (Edge V)) (s : V → Nat)
    (h : EdgeWin d G E s) : CanWin d G E s := by
  induction E generalizing s with
  | nil => exact CanWin.done h
  | cons e E ih =>
    obtain ⟨t,ht,hb,h1,h2⟩ := h
    exact CanWin.step (List.Perm.refl _) ht hb (ih _ h1) (ih _ h2)

def spokes (u : V) (L : List V) : List (Edge V) := L.map (fun v => (u,v))

def StarGoal (P : Option Nat) (u : V) (L : List V) (base s : V → Nat) : Prop :=
  PSafe P (s u) ∧ (∀ v ∈ L, s v ≠ s u) ∧ ∀ v, v ≠ u → v ∉ L → s v = base v

-- Lift the scalar game exactly to vertex-indexed incoming sums. The same label
-- must work for both the center and child bumps.
theorem lift_star (d : Nat) (P : Option Nat) (u : V) (L R D : List V) (base s : V → Nat)
    (hu : u ∉ L) (hpart : ∀ v, v ∈ L ↔ v ∈ D ∨ v ∈ R)
    (hdisj : ∀ v ∈ D, v ∉ R) (hn : R.Nodup) (hz : ∀ v ∈ R, s v = 0)
    (hrest : ∀ v, v ≠ u → v ∉ L → s v = base v)
    (hw : StarWin d P R.length (s u) (D.map s)) : EdgeWin d (StarGoal P u L base) (spokes u R) s := by
  induction R generalizing D s with
  | nil =>
    refine ⟨hw.1,?_,hrest⟩
    intro v hv
    have hD : v ∈ D := by simpa using (hpart v).mp hv
    exact hw.2 _ (List.mem_map.mpr ⟨v,hD,rfl⟩)
  | cons v R ih =>
    have hvL : v ∈ L := (hpart v).mpr (Or.inr (by simp))
    have hvu : v ≠ u := fun h => hu (h ▸ hvL)
    have huD : u ∉ D := fun h => hu ((hpart u).mpr (Or.inl h))
    have hvD : v ∉ D := fun h => hdisj v h (by simp)
    have hvR := (List.nodup_cons.mp hn).1
    have hnR := (List.nodup_cons.mp hn).2
    have hzv := hz v (by simp)
    have hpart' : ∀ w, w ∈ L ↔ w ∈ v::D ∨ w ∈ R := by
      intro w; rw [hpart w]; simp only [List.mem_cons]
      constructor
      · intro h; rcases h with h | h | h
        · exact Or.inl (Or.inr h)
        · exact Or.inl (Or.inl h)
        · exact Or.inr h
      · intro h; rcases h with (h | h) | h
        · exact Or.inr (Or.inl h)
        · exact Or.inl h
        · exact Or.inr (Or.inr h)
    have hdisj' : ∀ w ∈ v::D, w ∉ R := by
      intro w hw hR
      rcases List.mem_cons.mp hw with e | hD
      · exact hvR (e ▸ hR)
      · exact hdisj w hD (by simp [hR])
    obtain ⟨_,t,ht,hb,ho,hi⟩ := hw
    refine ⟨t,ht,hb,?_,?_⟩
    · apply ih (v::D) (bump s u t) hpart' hdisj' hnR
      · intro w hw
        have hwu : w ≠ u := fun e => hu ((hpart w).mpr (Or.inr (by simp [hw])) |> (fun h => e ▸ h))
        rw [bump_other s u w t hwu]
        exact hz w (by simp [hw])
      · intro w hwu hwL; rw [bump_other s u w t hwu]; exact hrest w hwu hwL
      · simp only [List.map_cons,bump_self,bump_other s u v t hvu,hzv,map_bump s u t D huD]
        exact hi
    · apply ih (v::D) (bump s v t) hpart' hdisj' hnR
      · intro w hw
        have hwv : w ≠ v := fun e => hvR (e ▸ hw)
        rw [bump_other s v w t hwv]
        exact hz w (by simp [hw])
      · intro w hwu hwL
        have hwv : w ≠ v := fun e => hwL (e.symm ▸ hvL)
        rw [bump_other s v w t hwv]; exact hrest w hwu hwL
      · simp only [List.map_cons,bump_self,bump_other s v u t (Ne.symm hvu),hzv,Nat.zero_add,map_bump s v t D hvD]
        exact ho

theorem star_phase (d : Nat) (P : Option Nat) (u : V) (L : List V) (s : V → Nat)
    (hd : 3 ≤ d) (hu : u ∉ L) (hn : L.Nodup) (hz : ∀ v ∈ L, s v = 0)
    (hcap : L.length+1 ≤ d+allowance P) (hp : PSafe P (s u)) :
    EdgeWin d (StarGoal P u L s) (spokes u L) s := by
  apply lift_star d P u L L [] s s hu
  · intro v; simp
  · simp
  · exact hn
  · exact hz
  · simp
  · exact star_win d P L.length (s u) hd hcap hp

-- A vertex not incident with any processed edge still has sum zero.
def Unseen (D : List (Edge V)) (v : V) : Prop := ∀ e ∈ D, v ≠ e.1 ∧ v ≠ e.2

def ZeroOutside (D : List (Edge V)) (s : V → Nat) : Prop := ∀ v, Unseen D v → s v = 0

structure Star (V : Type) where
  u : V
  parent : Option V
  kids : List V

def Star.edges (T : Star V) : List (Edge V) := spokes T.u T.kids

def ValidStar (d : Nat) (D : List (Edge V)) (T : Star V) : Prop :=
  T.kids.Nodup ∧ T.u ∉ T.kids ∧ T.kids ≠ [] ∧
  (∀ v ∈ T.kids, Unseen D v) ∧
  (∀ e ∈ D, e.1 = T.u → T.parent = some e.2) ∧
  (∀ e ∈ D, e.2 = T.u → T.parent = some e.1) ∧
  (∀ p, T.parent = some p → (T.u,p) ∈ D ∨ (p,T.u) ∈ D) ∧
  T.kids.length + 1 ≤ d + (if T.parent = none then 1 else 0)

-- A parent's sum is fixed during the star phase; all old edges remain proper.
theorem valid_star_win (d : Nat) (D : List (Edge V)) (T : Star V) (s : V → Nat)
    (hd : 3 ≤ d) (hv : ValidStar d D T) (hp : Proper D s) (hz : ZeroOutside D s) :
    EdgeWin d (fun r => Proper (D ++ T.edges) r ∧ ZeroOutside (D ++ T.edges) r) T.edges s := by
  rcases hv with ⟨hn,hu,hne,hfresh,hpa,hpb,hparent,hcap⟩
  let P := T.parent.map s
  have hP : PSafe P (s T.u) := by
    unfold PSafe
    intro h
    cases e : T.parent with
    | none => simp [P,e] at h
    | some p =>
      have hs : s p = s T.u := by simpa [P,e] using h
      rcases hparent p e with ha | hb
      · exact hp (T.u,p) ha hs.symm
      · exact hp (p,T.u) hb hs
  have hc : T.kids.length+1 ≤ d+allowance P := by
    cases e : T.parent <;> simpa [P,e,allowance] using hcap
  have hw := star_phase d P T.u T.kids s hd hu hn (fun v h => hz v (hfresh v h)) hc hP
  apply edgewin_mono d T.edges s hw
  intro r h
  rcases h with ⟨hP',hchild,hrest⟩
  have hext : ∀ e ∈ D, e.1 ∉ T.kids ∧ e.2 ∉ T.kids := by
    intro e he
    exact ⟨fun hm => (hfresh e.1 hm e he).1 rfl,fun hm => (hfresh e.2 hm e he).2 rfl⟩
  refine ⟨?_,?_⟩
  · intro e he
    rcases List.mem_append.mp he with he | he
    · obtain ⟨ha,hb⟩ := hext e he
      by_cases h1 : e.1 = T.u
      · have h2 : e.2 ≠ T.u := by
          intro h2; exact hp e he (by rw [h1,h2])
        have hpp : P = some (s e.2) := by simp [P,hpa e he h1]
        intro eq
        apply hP'
        rw [hpp,←hrest e.2 h2 hb,←eq,h1]
      · by_cases h2 : e.2 = T.u
        · have hpp : P = some (s e.1) := by simp [P,hpb e he h2]
          intro eq
          apply hP'
          rw [hpp,←hrest e.1 h1 ha,eq,h2]
        · rw [hrest e.1 h1 ha,hrest e.2 h2 hb]
          exact hp e he
    · obtain ⟨v,hv,rfl⟩ := List.mem_map.mp he
      exact Ne.symm (hchild v hv)
  · intro v hv
    have hvD : Unseen D v := fun e he => hv e (List.mem_append_left _ he)
    have hvL : v ∉ T.kids := by
      intro h; exact (hv (T.u,v) (List.mem_append_right _ (List.mem_map.mpr ⟨v,h,rfl⟩))).2 rfl
    have hvu : v ≠ T.u := by
      intro h
      cases e : T.kids with
      | nil => exact hne e
      | cons w ws =>
        have hm : w ∈ T.kids := by simp [e]
        exact (hv (T.u,w) (List.mem_append_right _ (List.mem_map.mpr ⟨w,hm,rfl⟩))).1 h
    exact (hrest v hvu hvL).trans (hz v hvD)

-- Root-first scheduling conditions are exact finite graph predicates.
inductive ForestSchedule (d : Nat) : List (Edge V) → List (Star V) → Prop where
  | nil (D) : ForestSchedule d D []
  | cons {D : List (Edge V)} {T : Star V} {Ts : List (Star V)} :
      ValidStar d D T → ForestSchedule d (D ++ T.edges) Ts → ForestSchedule d D (T::Ts)

def forestEdges (Ts : List (Star V)) : List (Edge V) := Ts.flatMap Star.edges

theorem forest_schedule_win (d : Nat) (D : List (Edge V)) (Ts : List (Star V))
    (hd : 3 ≤ d) (h : ForestSchedule d D Ts) (s : V → Nat)
    (hp : Proper D s) (hz : ZeroOutside D s) :
    EdgeWin d (Proper (D ++ forestEdges Ts)) (forestEdges Ts) s := by
  induction h generalizing s with
  | nil D => simpa [forestEdges,EdgeWin] using hp
  | @cons D T Ts hv hs ih =>
    have hw := valid_star_win d D T s hd hv hp hz
    have he := edgewin_bind d T.edges (forestEdges Ts) s hw (fun r hr => ih r hr.1 hr.2)
    simpa [forestEdges,List.append_assoc] using he

theorem forest_upper (d : Nat) (Ts : List (Star V)) (hd : 3 ≤ d)
    (h : ForestSchedule d [] Ts) :
    CanWin d (Proper (forestEdges Ts)) (forestEdges Ts) (fun _ => 0) := by
  have hw := forest_schedule_win d [] Ts hd h (fun _ => 0) (by simp [Proper]) (by simp [ZeroOutside])
  exact edgewin_canwin d _ _ _ (by simpa using hw)

-- Induced-subgraph monotonicity for the actual arbitrary-order game.
theorem canwin_perm (d : Nat) (G : (V → Nat) → Prop) {E F : List (Edge V)} {s : V → Nat}
    (h : CanWin d G E s) (hp : F.Perm E) : CanWin d G F s := by
  cases h with
  | done h =>
    have he : F = [] := List.Perm.eq_nil hp
    subst F; exact CanWin.done h
  | step hperm ht hb h1 h2 => exact CanWin.step (hp.trans hperm) ht hb h1 h2

def inside (S : V → Bool) (e : Edge V) : Bool := S e.1 && S e.2

def agree (S : V → Bool) (s r : V → Nat) : Prop := ∀ v, S v = true → s v = r v

theorem agree_bump (S : V → Bool) {s r : V → Nat} (h : agree S s r) (v : V) (t : Nat) :
    agree S (bump s v t) (bump r v t) := by
  intro w hw
  by_cases e : w = v
  · subst w; simp [h v hw]
  · simp [bump_other _ _ _ _ e,h w hw]

theorem agree_outside (S : V → Bool) {s r : V → Nat} (h : agree S s r) (v : V) (t : Nat)
    (hv : S v = false) : agree S (bump s v t) r := by
  intro w hw
  have hne : w ≠ v := by intro e; subst w; simp [hv] at hw
  exact (bump_other s v w t hne).trans (h w hw)

theorem induced_projection (d : Nat) (whole rem : List (Edge V)) (S : V → Bool) (s r : V → Nat)
    (hw : CanWin d (Proper whole) rem s) (ha : agree S s r) :
    CanWin d (Proper (whole.filter (inside S))) (rem.filter (inside S)) r := by
  induction hw generalizing r with
  | done hp =>
    apply CanWin.done
    intro e he
    obtain ⟨he,hI⟩ := List.mem_filter.mp he
    obtain ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp hI
    rw [←ha e.1 h1,←ha e.2 h2]
    exact hp e he
  | @step E R e s t hp ht hb h1 h2 ih1 ih2 =>
    have hf := hp.filter (inside S)
    by_cases hI : inside S e = true
    · have hperm : (E.filter (inside S)).Perm (e :: R.filter (inside S)) := by simpa [List.filter_cons,hI] using hf
      exact CanWin.step hperm ht hb (ih1 _ (agree_bump S ha e.1 t)) (ih2 _ (agree_bump S ha e.2 t))
    · have hperm : (E.filter (inside S)).Perm (R.filter (inside S)) := by simpa [List.filter_cons,hI] using hf
      cases hL : S e.1 with
      | false => exact canwin_perm d _ (ih1 r (agree_outside S ha e.1 t hL)) hperm
      | true =>
        have hR : S e.2 = false := by cases hR : S e.2 <;> simp [inside,hL,hR] at hI ⊢
        exact canwin_perm d _ (ih2 r (agree_outside S ha e.2 t hR)) hperm

-- A processed equal-sum edge cannot be repaired against the adversary,
-- when every remaining edge can be directed away from both its endpoints.
theorem fatal_equal (d : Nat) (whole rem : List (Edge V)) (s : V → Nat) (u v : V)
    (he : (u,v) ∈ whole ∨ (v,u) ∈ whole) (heq : s u = s v)
    (haway : ∀ e ∈ rem, (e.1 ≠ u ∧ e.1 ≠ v) ∨ (e.2 ≠ u ∧ e.2 ≠ v))
    (hw : CanWin d (Proper whole) rem s) : False := by
  induction hw with
  | done hp =>
    rcases he with he | he
    · exact hp (u,v) he heq
    · exact hp (v,u) he heq.symm
  | @step E R e s t hp ht hb h1 h2 ih1 ih2 =>
    have hem : e ∈ E := hp.mem_iff.mpr (by simp)
    have hr : ∀ a ∈ R, (a.1 ≠ u ∧ a.1 ≠ v) ∨ (a.2 ≠ u ∧ a.2 ≠ v) :=
      fun a ha => haway a (hp.mem_iff.mpr (by simp [ha]))
    rcases haway e hem with ⟨hu,hv⟩ | ⟨hu,hv⟩
    · exact ih1 (by rw [bump_other s e.1 u t (Ne.symm hu),bump_other s e.1 v t (Ne.symm hv)]; exact heq) hr
    · exact ih2 (by rw [bump_other s e.2 u t (Ne.symm hu),bump_other s e.2 v t (Ne.symm hv)]; exact heq) hr

theorem spokes_snd (u : V) (L : List V) : (spokes u L).map Prod.snd = L := by simp [spokes,List.map_map,Function.comp_def]

theorem star_capacity (d : Nat) (u : V) (whole rem : List (Edge V)) (D R : List V) (s : V → Nat)
    (hrem : rem = spokes u R) (hR : R.Nodup) (hu : u ∉ R) (huD : u ∉ D)
    (hdisj : ∀ v ∈ D, v ∉ R) (hcenter : s u = 0) (hzero : ∀ v ∈ R, s v = 0)
    (hD : (D.map s).Nodup) (hpos : ∀ v ∈ D, 0 < s v ∧ s v ≤ d)
    (hedges : ∀ v ∈ D, (u,v) ∈ whole ∨ (v,u) ∈ whole)
    (hedgesR : ∀ v ∈ R, (u,v) ∈ whole ∨ (v,u) ∈ whole)
    (hw : CanWin d (Proper whole) rem s) : D.length+R.length ≤ d := by
  induction hw generalizing D R with
  | done hp =>
    have hr : R = [] := by
      have hm := congrArg (List.map Prod.snd) hrem
      simpa [spokes_snd] using hm.symm
    subst R
    have hl := hD.length_le_of_subset (l₂ := List.range d |>.map (·+1)) (by
      intro n hn
      obtain ⟨v,hv,heq⟩ := List.mem_map.mp hn
      have hnpos : 0 < n ∧ n ≤ d := by rw [←heq]; exact hpos v hv
      exact List.mem_map.mpr ⟨n-1,List.mem_range.mpr (by omega),by omega⟩)
    simpa using hl
  | @step E E' e s t hp ht hb h1 h2 ih1 ih2 =>
    have hem : e ∈ E := hp.mem_iff.mpr (by simp)
    rw [hrem] at hem
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hem
    have hvu : v ≠ u := fun h => hu (h ▸ hv)
    let R' := E'.map Prod.snd
    have hperm : R.Perm (v::R') := by
      have h := hp.map Prod.snd
      simpa [hrem,spokes_snd,R'] using h
    have hn : (v::R').Nodup := hperm.nodup_iff.mp hR
    have hvR' := (List.nodup_cons.mp hn).1
    have hsub : R' ⊆ R := fun x hx => hperm.mem_iff.mpr (by simp [hx])
    have hrem' : E' = spokes u R' := by
      symm
      change List.map (fun x => (u,x)) (List.map Prod.snd E') = E'
      rw [List.map_map]
      calc
        _ = List.map id E' := by
          apply List.map_congr_left
          intro a ha
          have he : a ∈ E := hp.mem_iff.mpr (by simp [ha])
          rw [hrem] at he
          obtain ⟨w,hw,rfl⟩ := List.mem_map.mp he
          rfl
        _ = E' := List.map_id E'
    have htnew : t ∉ D.map s := by
      intro htag
      obtain ⟨w,hw,heq⟩ := List.mem_map.mp htag
      have hwu : w ≠ u := fun he => huD (he ▸ hw)
      have hEq : bump s u t u = bump s u t w := by simp [bump_other s u w t hwu,hcenter,heq]
      have hAway : ∀ a ∈ E', (a.1 ≠ u ∧ a.1 ≠ w) ∨ (a.2 ≠ u ∧ a.2 ≠ w) := by
        intro a ha
        rw [hrem'] at ha
        obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
        exact Or.inr ⟨fun he => hu (he ▸ hsub hx),fun he => hdisj w hw (he ▸ hsub hx)⟩
      exact fatal_equal d whole E' _ u w (hedges w hw) hEq hAway h1
    have hvD : v ∉ D := fun he => hdisj v he hv
    let r := bump s v t
    have hmap : (v::D).map r = t::D.map s := by simp [r,bump_self,hzero v hv,map_bump s v t D hvD]
    have hnewD : ((v::D).map r).Nodup := by rw [hmap]; exact List.nodup_cons.mpr ⟨htnew,hD⟩
    have hdisj' : ∀ w ∈ v::D, w ∉ R' := by
      intro w hw hr
      rcases List.mem_cons.mp hw with e | hw
      · exact hvR' (e ▸ hr)
      · exact hdisj w hw (hsub hr)
    have hpos' : ∀ w ∈ v::D, 0 < r w ∧ r w ≤ d := by
      intro w hw
      rcases List.mem_cons.mp hw with e | hw
      · subst w; simp [r,hzero v hv,ht,hb]
      · rw [show r w = s w from bump_other s v w t (fun e => hvD (e ▸ hw))]
        exact hpos w hw
    have hD' : ∀ w ∈ v::D, (u,w) ∈ whole ∨ (w,u) ∈ whole := by
      intro w hw; rcases List.mem_cons.mp hw with e | hw
      · subst w; exact hedgesR v hv
      · exact hedges w hw
    have hz' : ∀ w ∈ R', r w = 0 := by
      intro w hw
      rw [show r w = s w from bump_other s v w t (fun e => hvR' (e ▸ hw))]
      exact hzero w (hsub hw)
    have hcen' : r u = 0 := (bump_other s v u t (Ne.symm hvu)).trans hcenter
    have huD' : u ∉ v::D := by
      intro h; rcases List.mem_cons.mp h with e | h
      · exact hvu e.symm
      · exact huD h
    have hlen := hperm.length_eq
    have hbnd := ih2 (v::D) R' hrem' (List.nodup_cons.mp hn).2 (fun he => hu (hsub he)) huD' hdisj' hcen' hz' hnewD hpos' hD' (fun w hw => hedgesR w (hsub hw))
    simp only [List.length_cons] at hlen hbnd
    omega

theorem star_lower (d : Nat) (u : V) (L : List V) (hL : L.Nodup) (hu : u ∉ L)
    (hw : CanWin d (Proper (spokes u L)) (spokes u L) (fun _ => 0)) : L.length ≤ d := by
  have h := star_capacity d u (spokes u L) (spokes u L) [] L (fun _ => 0) rfl hL hu (by simp)
    (by simp) rfl (by simp) (by simp) (by simp) (by simp)
    (fun v hv => Or.inl (List.mem_map.mpr ⟨v,hv,rfl⟩)) hw
  simpa using h

-- A fixed proper two-edge-coloring gives a universal label assignment.
structure Tagged (V : Type) where
  e : Edge V
  high : Bool

def Tagged.value (a : Tagged V) : Nat := if a.high then 2 else 1

def bitSum (r : V → Bool → Bool) : V → Nat := fun v => (if r v false then 1 else 0) + (if r v true then 2 else 0)

def setBit (r : V → Bool → Bool) (v : V) (b : Bool) : V → Bool → Bool :=
  fun w c => if w = v ∧ c = b then true else r w c

theorem setBit_sum (r : V → Bool → Bool) (v : V) (b : Bool) (h : r v b = false) :
    bitSum (setBit r v b) = bump (bitSum r) v (if b then 2 else 1) := by
  funext w
  by_cases e : w = v
  · subst w; cases b <;> simp [bitSum,setBit,bump,h] <;> omega
  · simp [bitSum,setBit,bump,e]

theorem bitSum_distinct (r : V → Bool → Bool) (u v : V) (b : Bool) (h : r u b ≠ r v b) : bitSum r u ≠ bitSum r v := by
  cases b <;> unfold bitSum at * <;>
    cases a : r u false <;> cases b : r u true <;> cases c : r v false <;> cases d : r v true <;>
    simp_all

def compatible (a b : Tagged V) : Prop := a.high ≠ b.high ∨
    (a.e.1 ≠ b.e.1 ∧ a.e.1 ≠ b.e.2 ∧ a.e.2 ≠ b.e.1 ∧ a.e.2 ≠ b.e.2)

theorem compatible_symm {a b : Tagged V} (h : compatible a b) : compatible b a := by
  rcases h with h | ⟨h1,h2,h3,h4⟩
  · exact Or.inl (Ne.symm h)
  · exact Or.inr ⟨Ne.symm h1,Ne.symm h3,Ne.symm h2,Ne.symm h4⟩

theorem compatible_bits (r : V → Bool → Bool) {a b : Tagged V} (h : compatible a b) {v : V}
    (hv : v = b.e.1 ∨ v = b.e.2) :
    setBit r v b.high a.e.1 a.high = r a.e.1 a.high ∧
    setBit r v b.high a.e.2 a.high = r a.e.2 a.high := by
  rcases h with h | ⟨h1,h2,h3,h4⟩
  · simp [setBit,h]
  · rcases hv with rfl | rfl <;> simp [setBit,h1,h2,h3,h4]

def BitsProper (D : List (Tagged V)) (r : V → Bool → Bool) : Prop := ∀ a ∈ D, r a.e.1 a.high ≠ r a.e.2 a.high

def BitsUnused (R : List (Tagged V)) (r : V → Bool → Bool) : Prop := ∀ a ∈ R, r a.e.1 a.high = false ∧ r a.e.2 a.high = false

theorem static_step (D R : List (Tagged V)) (a : Tagged V) (r : V → Bool → Bool)
    (hp : BitsProper D r) (hu : BitsUnused (a::R) r)
    (hD : ∀ b ∈ D, compatible b a) (hR : ∀ b ∈ R, compatible a b)
    (hne : a.e.1 ≠ a.e.2) (v : V) (hv : v = a.e.1 ∨ v = a.e.2) :
    BitsProper (a::D) (setBit r v a.high) ∧ BitsUnused R (setBit r v a.high) := by
  obtain ⟨h1,h2⟩ := hu a (by simp)
  refine ⟨?_,?_⟩
  · intro b hb
    rcases List.mem_cons.mp hb with e | hb
    · subst b; rcases hv with rfl | rfl <;> simp [setBit,h1,h2,hne,Ne.symm hne]
    · obtain ⟨h1,h2⟩ := compatible_bits r (hD b hb) hv
      rw [h1,h2]; exact hp b hb
  · intro b hb
    obtain ⟨h1,h2⟩ := compatible_bits r (compatible_symm (hR b hb)) hv
    rw [h1,h2]; exact hu b (by simp [hb])

theorem static_win (d : Nat) (D R : List (Tagged V)) (r : V → Bool → Bool)
    (hp : BitsProper D r) (hu : BitsUnused R r)
    (hD : ∀ a ∈ D, ∀ b ∈ R, compatible a b) (hR : R.Pairwise compatible)
    (hloop : ∀ a ∈ R, a.e.1 ≠ a.e.2) (hbound : ∀ a ∈ R, a.value ≤ d) :
    EdgeWin d (Proper ((D++R).map Tagged.e)) (R.map Tagged.e) (bitSum r) := by
  induction R generalizing D r with
  | nil =>
    intro e he
    obtain ⟨a,ha,heq⟩ := List.mem_map.mp (by simpa using he : e ∈ D.map Tagged.e)
    subst e; exact bitSum_distinct r _ _ _ (hp a ha)
  | cons a R ih =>
    have hRa := (List.pairwise_cons.mp hR).1
    have hRR := (List.pairwise_cons.mp hR).2
    have hD' : ∀ b ∈ a::D, ∀ c ∈ R, compatible b c := by
      intro b hb c hc
      rcases List.mem_cons.mp hb with e | hb
      · subst b; exact hRa c hc
      · exact hD b hb c (by simp [hc])
    have hG : ∀ s, Proper (((a::D)++R).map Tagged.e) s → Proper ((D++a::R).map Tagged.e) s := by
      intro s h e he
      obtain ⟨b,hb,rfl⟩ := List.mem_map.mp he
      apply h
      apply List.mem_map.mpr
      refine ⟨b,?_,rfl⟩
      simp only [List.mem_append,List.mem_cons] at hb ⊢
      rcases hb with hb | hb | hb
      · exact Or.inl (Or.inr hb)
      · exact Or.inl (Or.inl hb)
      · exact Or.inr hb
    have h1 := static_step D R a r hp hu (fun b hb => hD b hb a (by simp)) hRa (hloop a (by simp)) a.e.1 (Or.inl rfl)
    have h2 := static_step D R a r hp hu (fun b hb => hD b hb a (by simp)) hRa (hloop a (by simp)) a.e.2 (Or.inr rfl)
    have hw1 := ih (a::D) (setBit r a.e.1 a.high) h1.1 h1.2 hD' hRR (fun b hb => hloop b (by simp [hb])) (fun b hb => hbound b (by simp [hb]))
    have hw2 := ih (a::D) (setBit r a.e.2 a.high) h2.1 h2.2 hD' hRR (fun b hb => hloop b (by simp [hb])) (fun b hb => hbound b (by simp [hb]))
    refine ⟨a.value,?_,hbound a (by simp),?_,?_⟩
    · simp [Tagged.value]; cases a.high <;> simp
    · rw [←show bitSum (setBit r a.e.1 a.high) = bump (bitSum r) a.e.1 a.value from setBit_sum r a.e.1 a.high (hu a (by simp)).1]
      exact edgewin_mono d _ _ hw1 hG
    · rw [←show bitSum (setBit r a.e.2 a.high) = bump (bitSum r) a.e.2 a.value from setBit_sum r a.e.2 a.high (hu a (by simp)).2]
      exact edgewin_mono d _ _ hw2 hG

theorem two_color_upper (d : Nat) (R : List (Tagged V)) (hR : R.Pairwise compatible)
    (hloop : ∀ a ∈ R, a.e.1 ≠ a.e.2) (hbound : ∀ a ∈ R, a.value ≤ d) :
    CanWin d (Proper (R.map Tagged.e)) (R.map Tagged.e) (fun _ => 0) := by
  let r : V → Bool → Bool := fun _ _ => false
  have hw := static_win d [] R r (by simp [BitsProper]) (by simp [BitsUnused,r]) (by simp) hR hloop hbound
  have hr : bitSum r = (fun _ => 0) := by funext v; rfl
  exact edgewin_canwin d _ _ _ (by simpa [hr] using hw)

-- Endpoint order is an encoding choice, not a game restriction.
theorem canwin_goal_mono (d : Nat) {G H : (V → Nat) → Prop} {E : List (Edge V)} {s : V → Nat}
    (h : CanWin d G E s) (hm : ∀ r, G r → H r) : CanWin d H E s := by
  induction h with
  | done h => exact CanWin.done (hm _ h)
  | step hp ht hb h1 h2 ih1 ih2 => exact CanWin.step hp ht hb ih1 ih2

def swap (e : Edge V) : Edge V := (e.2,e.1)

theorem canwin_reorient (d : Nat) (G : (V → Nat) → Prop) (f : Edge V → Edge V)
    (hf : ∀ e, f e = e ∨ f e = swap e) {E : List (Edge V)} {s : V → Nat}
    (h : CanWin d G E s) : CanWin d G (E.map f) s := by
  induction h with
  | done h => exact CanWin.done h
  | @step E R e s t hp ht hb h1 h2 ih1 ih2 =>
    have hperm := hp.map f
    rcases hf e with he | he
    · exact CanWin.step hperm ht hb (by simpa [he] using ih1) (by simpa [he] using ih2)
    · exact CanWin.step hperm ht hb (by simpa [he,swap] using ih2) (by simpa [he,swap] using ih1)

theorem proper_reorient (f : Edge V → Edge V) (hf : ∀ e, f e = e ∨ f e = swap e)
    (E : List (Edge V)) (s : V → Nat) (h : Proper E s) : Proper (E.map f) s := by
  intro e he
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp he
  rcases hf a with he | he
  · rw [he]; exact h a ha
  · rw [he]; exact Ne.symm (h a ha)

theorem induced_star_lower (d : Nat) (E : List (Edge V)) (S : V → Bool) (u : V) (L : List V)
    (hL : L.Nodup) (hu : u ∉ L) (f : Edge V → Edge V) (hf : ∀ e, f e = e ∨ f e = swap e)
    (hstar : ((E.filter (inside S)).map f).Perm (spokes u L))
    (hw : CanWin d (Proper E) E (fun _ => 0)) : L.length ≤ d := by
  have h := induced_projection d E E S (fun _ => 0) (fun _ => 0) hw (by simp [agree])
  have h' := canwin_reorient d _ f hf h
  have h'' := canwin_goal_mono d h' (fun s hs => proper_reorient f hf _ s hs)
  have h''' := canwin_perm d _ h'' hstar.symm
  apply star_lower d u L hL hu
  apply canwin_goal_mono d h'''
  intro s hs e he
  exact hs e (hstar.mem_iff.mpr he)

-- Exact minimum winning palette on any finite edge list for which the
-- root schedule (or static two-color plan) and maximum induced star exist.
def ExactGame (d : Nat) (E : List (Edge V)) : Prop :=
  CanWin d (Proper E) E (fun _ => 0) ∧
  ∀ k, CanWin k (Proper E) E (fun _ => 0) → d ≤ k

theorem exact_of_upper_induced_star (E : List (Edge V)) (d : Nat)
    (S : V → Bool) (u : V) (L : List V) (hL : L.Nodup) (hu : u ∉ L) (hlen : L.length = d)
    (f : Edge V → Edge V) (hf : ∀ e, f e = e ∨ f e = swap e)
    (hstar : ((E.filter (inside S)).map f).Perm (spokes u L))
    (hw : CanWin d (Proper E) E (fun _ => 0)) : ExactGame d E := by
  refine ⟨hw,?_⟩
  intro k hk
  rw [←hlen]
  exact induced_star_lower k E S u L hL hu f hf hstar hk

theorem forest_exact_ge3 (d : Nat) (Ts : List (Star V)) (hd : 3 ≤ d)
    (hs : ForestSchedule d [] Ts) (S : V → Bool) (u : V) (L : List V)
    (hL : L.Nodup) (hu : u ∉ L) (hlen : L.length = d)
    (f : Edge V → Edge V) (hf : ∀ e, f e = e ∨ f e = swap e)
    (hstar : (((forestEdges Ts).filter (inside S)).map f).Perm (spokes u L)) :
    ExactGame d (forestEdges Ts) :=
  exact_of_upper_induced_star _ d S u L hL hu hlen f hf hstar (forest_upper d Ts hd hs)

theorem two_color_exact (d : Nat) (R : List (Tagged V)) (hR : R.Pairwise compatible)
    (hloop : ∀ a ∈ R, a.e.1 ≠ a.e.2) (hbound : ∀ a ∈ R, a.value ≤ d)
    (S : V → Bool) (u : V) (L : List V) (hL : L.Nodup) (hu : u ∉ L) (hlen : L.length = d)
    (f : Edge V → Edge V) (hf : ∀ e, f e = e ∨ f e = swap e)
    (hstar : (((R.map Tagged.e).filter (inside S)).map f).Perm (spokes u L)) :
    ExactGame d (R.map Tagged.e) :=
  exact_of_upper_induced_star _ d S u L hL hu hlen f hf hstar (two_color_upper d R hR hloop hbound)

end Graph

#print axioms lift_star
#print axioms star_phase
#print axioms edgewin_canwin
#print axioms valid_star_win
#print axioms forest_schedule_win
#print axioms forest_upper
#print axioms induced_projection
#print axioms fatal_equal
#print axioms star_lower
#print axioms two_color_upper
#print axioms induced_star_lower
#print axioms forest_exact_ge3
#print axioms two_color_exact

end TreeGame71
