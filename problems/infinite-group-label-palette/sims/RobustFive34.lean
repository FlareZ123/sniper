import Std

namespace RobustFive34

abbrev Adj (n : Nat) := Fin n → Fin n → Bool
abbrev Col (n : Nat) := Fin n → Fin n → Nat

def deg (G : Adj n) (v : Fin n) : Nat := (List.finRange n).countP (G v)
def degreeColor (G : Adj n) (f : Col n) (v : Fin n) (c : Nat) : Nat :=
  (List.finRange n).countP (fun w => G v w && decide (f v w = c))
def diff (G : Adj n) (f : Col n) (u v : Fin n) (c : Nat) : Int :=
  (degreeColor G f u c : Int) - (degreeColor G f v c : Int)
def Simple (G : Adj n) : Prop := (∀ v, G v v = false) ∧ (∀ u v, G u v = G v u)
def Cap (G : Adj n) : Prop := ∀ v, deg G v ≤ 4
def Admissible (G : Adj n) : Prop := ∀ u v, G u v = true → ¬ (deg G u = 1 ∧ deg G v = 1)
def HighMatching (G : Adj n) : Prop := ∀ a b c, G b a = true → G b c = true →
  deg G a = 4 → deg G b = 4 → deg G c = 4 → a = c

def Robust (G : Adj n) (f : Col n) (k : Nat) : Prop :=
  (∀ u v, G u v = true → f u v = f v u ∧ f u v < k) ∧
  (∀ u v, G u v = true → ∀ d : Int, 2 ≤ d → ∃ c : Nat, c < k ∧ ¬ d ∣ diff G f u v c)

def resid (G M : Adj n) : Adj n := fun u v => G u v && !M u v
def Valid (G M : Adj n) : Prop := Simple M ∧ (∀ u v, M u v = true →
  G u v = true ∧ deg G u = 4 ∧ deg G v = 4 ∧
  ((deg M u = 1 ∧ deg M v = 2) ∨ (deg M u = 2 ∧ deg M v = 1)))

def covered (M : Adj n) : Nat := (List.finRange n).countP (fun v => decide (0 < deg M v))

theorem count_or_disjoint {α : Type} (p q : α → Bool) (L : List α)
    (h : ∀ a, a ∈ L → ¬ (p a = true ∧ q a = true)) :
    L.countP (fun a => p a || q a) = L.countP p + L.countP q := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have ht : ∀ x, x ∈ t → ¬ (p x = true ∧ q x = true) := by
      intro x hx; exact h x (by simp [hx])
    have ha := h a (by simp)
    simp only [List.countP_cons, ih ht]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem count_point {α : Type} [DecidableEq α] (L : List α) (a : α)
    (hn : L.Nodup) (hm : a ∈ L) : L.countP (fun x => decide (x = a)) = 1 := by
  induction L with
  | nil => simp at hm
  | cons b t ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases h : b = a
    · subst b
      have hz : t.countP (fun x => decide (x = a)) = 0 := by
        apply List.countP_eq_zero.mpr
        intro x hx hh
        simp at hh
        subst x
        exact hnd.1 hx
      simp [hz]
    · have hmem : a ∈ t := by simpa [List.mem_cons, Ne.symm h] using hm
      simp [h, ih hnd.2 hmem]

theorem count_mono {α : Type} (p q : α → Bool) (L : List α)
    (h : ∀ a, a ∈ L → p a = true → q a = true) : L.countP p ≤ L.countP q := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have ht := ih (fun x hx => h x (by simp [hx]))
    have ha := h a (by simp)
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem count_strict {α : Type} (p q : α → Bool) (L : List α)
    (h : ∀ a, a ∈ L → p a = true → q a = true)
    (x : α) (hx : x ∈ L) (hp : p x = false) (hq : q x = true) : L.countP p < L.countP q := by
  induction L with
  | nil => simp at hx
  | cons a t ih =>
    have ht : ∀ y, y ∈ t → p y = true → q y = true := fun y hy => h y (by simp [hy])
    have ha := h a (by simp)
    rcases List.mem_cons.mp hx with e | e
    · subst a
      have hh := count_mono p q t ht
      simp [hp, hq]
      omega
    · have hh := ih ht e
      simp only [List.countP_cons]
      cases hpa : p a <;> cases hqa : q a <;> simp_all <;> omega

theorem degree_zero_iff (G : Adj n) (v : Fin n) : deg G v = 0 ↔ ∀ w, G v w = false := by
  unfold deg
  rw [List.countP_eq_zero]
  constructor
  · intro h w
    have hh := h w (List.mem_finRange w)
    cases e : G v w <;> simp_all
  · intro h w _
    simp [h w]

theorem degree_add (G M : Adj n) (h : ∀ u v, M u v = true → G u v = true) (v : Fin n) :
    deg G v = deg M v + deg (resid G M) v := by
  unfold deg
  rw [← count_or_disjoint (M v) (resid G M v) (List.finRange n)]
  · apply List.countP_congr
    intro w _
    specialize h v w
    cases e : M v w <;> cases f : G v w <;> simp_all [resid]
  · intro w _
    simp [resid]
    intro h _; exact h

theorem marker_degree_bound (G M : Adj n) (h : Valid G M) (v : Fin n) : deg M v ≤ 2 := by
  by_cases hv : deg M v = 0
  · omega
  · have hp : 0 < deg M v := by omega
    rcases List.countP_pos_iff.mp hp with ⟨w, _, hw⟩
    rcases (h.2 v w hw).2.2.2 with hh | hh <;> omega

theorem marker_pos_high (G M : Adj n) (h : Valid G M) (v : Fin n) (hv : 0 < deg M v) : deg G v = 4 := by
  rcases List.countP_pos_iff.mp hv with ⟨w, _, hw⟩
  exact (h.2 v w hw).2.1

theorem residual_simple (G M : Adj n) (hg : Simple G) (hm : Valid G M) : Simple (resid G M) := by
  constructor
  · intro v; simp [resid, hg.1 v]
  · intro u v; simp only [resid]; rw [hg.2 u v, hm.1.2 u v]

theorem residual_cap (G M : Adj n) (hg : Cap G) (hm : Valid G M) : Cap (resid G M) := by
  intro v
  have h := degree_add G M (fun u v h => (hm.2 u v h).1) v
  have h2 := hg v
  omega

theorem residual_admissible (G M : Adj n) (hg : Admissible G) (hm : Valid G M) : Admissible (resid G M) := by
  intro u v he ⟨hu,hv⟩
  have du := degree_add G M (fun a b h => (hm.2 a b h).1) u
  have dv := degree_add G M (fun a b h => (hm.2 a b h).1) v
  have mu := marker_degree_bound G M hm u
  have mv := marker_degree_bound G M hm v
  have zu : deg M u = 0 := by
    by_cases h : deg M u = 0
    · exact h
    · have h' := marker_pos_high G M hm u (by omega)
      omega
  have zv : deg M v = 0 := by
    by_cases h : deg M v = 0
    · exact h
    · have h' := marker_pos_high G M hm v (by omega)
      omega
  have he' : G u v = true := by
    simp [resid] at he; exact he.1
  exact hg u v he' (by omega)

theorem residual_high (G M : Adj n) (hg : Cap G) (hm : Valid G M) (v : Fin n)
    (hv : deg (resid G M) v = 4) : deg G v = 4 ∧ deg M v = 0 := by
  have h := degree_add G M (fun a b h => (hm.2 a b h).1) v
  have hh := hg v
  omega

-- A length-two path, and the exact incidence counts of its marker.
def pathMark (a b c : Fin n) : Adj n := fun u v => decide
  ((u = a ∧ v = b) ∨ (u = b ∧ v = a) ∨ (u = b ∧ v = c) ∨ (u = c ∧ v = b))

theorem path_simple (a b c : Fin n) (hab : a ≠ b) (hbc : b ≠ c) : Simple (pathMark a b c) := by
  constructor
  · intro v
    by_cases ha : v = a <;> by_cases hb : v = b <;> by_cases hc : v = c <;> simp_all [pathMark]
  · intro u v
    by_cases ha : u = a <;> by_cases hb : u = b <;> by_cases hc : u = c <;> by_cases ha' : v = a <;> by_cases hb' : v = b <;> by_cases hc' : v = c <;> simp_all [pathMark]

theorem path_degree_a (a b c : Fin n) (hab : a ≠ b) (hac : a ≠ c) : deg (pathMark a b c) a = 1 := by
  unfold deg
  rw [← count_point (List.finRange n) b (List.nodup_finRange n) (List.mem_finRange b)]
  apply List.countP_congr
  intro x _; simp [pathMark, hab, hac]

theorem path_degree_b (a b c : Fin n) (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) : deg (pathMark a b c) b = 2 := by
  unfold deg
  have ha := count_point (List.finRange n) a (List.nodup_finRange n) (List.mem_finRange a)
  have hc := count_point (List.finRange n) c (List.nodup_finRange n) (List.mem_finRange c)
  have hh := count_or_disjoint (fun x : Fin n => decide (x = a)) (fun x => decide (x = c)) (List.finRange n) (by
    intro x _; simp; intro h1 h2; exact hac (h1.symm.trans h2))
  rw [ha, hc] at hh
  have hh' : (List.finRange n).countP (fun x : Fin n => decide (x = a) || decide (x = c)) = 2 := hh
  rw [← hh']
  apply List.countP_congr
  intro x _; simp [pathMark, Ne.symm hab, hbc]

theorem path_degree_c (a b c : Fin n) (hbc : b ≠ c) (hac : a ≠ c) : deg (pathMark a b c) c = 1 := by
  unfold deg
  rw [← count_point (List.finRange n) b (List.nodup_finRange n) (List.mem_finRange b)]
  apply List.countP_congr
  intro x _; simp [pathMark, Ne.symm hbc, Ne.symm hac]

theorem path_degree_other (a b c x : Fin n) (ha : x ≠ a) (hb : x ≠ b) (hc : x ≠ c) : deg (pathMark a b c) x = 0 := by
  apply (degree_zero_iff _ _).mpr
  intro y; simp [pathMark, ha, hb, hc]

def extendMark (M : Adj n) (a b c : Fin n) : Adj n := fun u v => M u v || pathMark a b c u v

theorem extend_degree (M : Adj n) (a b c : Fin n) (za : deg M a = 0) (zb : deg M b = 0) (zc : deg M c = 0) (v : Fin n) :
    deg (extendMark M a b c) v = deg M v + deg (pathMark a b c) v := by
  unfold deg extendMark
  apply count_or_disjoint
  intro w _ ⟨hm,hp⟩
  simp [pathMark] at hp
  rcases hp with ⟨h,_⟩ | ⟨h,_⟩ | ⟨h,_⟩ | ⟨h,_⟩ <;> subst v
  · rw [(degree_zero_iff M a).mp za w] at hm; contradiction
  · rw [(degree_zero_iff M b).mp zb w] at hm; contradiction
  · rw [(degree_zero_iff M b).mp zb w] at hm; contradiction
  · rw [(degree_zero_iff M c).mp zc w] at hm; contradiction

theorem extend_valid (G M : Adj n) (hg : Simple G) (hm : Valid G M)
    (a b c : Fin n) (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c)
    (eab : G a b = true) (ebc : G b c = true)
    (ga : deg G a = 4) (gb : deg G b = 4) (gc : deg G c = 4)
    (za : deg M a = 0) (zb : deg M b = 0) (zc : deg M c = 0) :
    Valid G (extendMark M a b c) := by
  have pa := path_degree_a a b c hab hac
  have pb := path_degree_b a b c hab hbc hac
  have pc := path_degree_c a b c hbc hac
  have ea := extend_degree M a b c za zb zc a
  have eb := extend_degree M a b c za zb zc b
  have ec := extend_degree M a b c za zb zc c
  rw [za,pa] at ea; rw [zb,pb] at eb; rw [zc,pc] at ec
  simp at ea eb ec
  constructor
  · have hs := path_simple a b c hab hbc
    constructor
    · intro v; simp [extendMark, hm.1.1 v, hs.1 v]
    · intro u v; simp only [extendMark]; rw [hm.1.2 u v, hs.2 u v]
  · intro u v h
    change (M u v || pathMark a b c u v) = true at h
    simp only [Bool.or_eq_true] at h
    rcases h with h | h
    · have hv := hm.2 u v h
      have hu0 : deg M u ≠ 0 := by
        intro z; rw [(degree_zero_iff M u).mp z v] at h; contradiction
      have h' : M v u = true := by rw [← hm.1.2 u v]; exact h
      have hv0 : deg M v ≠ 0 := by
        intro z; rw [(degree_zero_iff M v).mp z u] at h'; contradiction
      have hua : u ≠ a := by intro e; subst u; contradiction
      have hub : u ≠ b := by intro e; subst u; contradiction
      have huc : u ≠ c := by intro e; subst u; contradiction
      have hva : v ≠ a := by intro e; subst v; contradiction
      have hvb : v ≠ b := by intro e; subst v; contradiction
      have hvc : v ≠ c := by intro e; subst v; contradiction
      have eu := extend_degree M a b c za zb zc u
      have ev := extend_degree M a b c za zb zc v
      rw [path_degree_other a b c u hua hub huc, Nat.add_zero] at eu
      rw [path_degree_other a b c v hva hvb hvc, Nat.add_zero] at ev
      rw [eu,ev]
      exact hv
    · simp [pathMark] at h
      rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ | ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> subst u <;> subst v
      · exact ⟨eab,ga,gb,Or.inl ⟨ea,eb⟩⟩
      · exact ⟨by rw [hg.2 b a]; exact eab,gb,ga,Or.inr ⟨eb,ea⟩⟩
      · exact ⟨ebc,gb,gc,Or.inr ⟨eb,ec⟩⟩
      · exact ⟨by rw [hg.2 c b]; exact ebc,gc,gb,Or.inl ⟨ec,eb⟩⟩

theorem extend_increases (M : Adj n) (a b c : Fin n) (hab : a ≠ b) (hac : a ≠ c)
    (za : deg M a = 0) (zb : deg M b = 0) (zc : deg M c = 0) :
    covered M < covered (extendMark M a b c) := by
  unfold covered
  refine count_strict _ _ _ (fun v _ h => ?_) a (List.mem_finRange a) ?_ ?_
  ·
    simp only [decide_eq_true_eq] at h ⊢
    rw [extend_degree M a b c za zb zc v]
    omega
  · simp [za]
  · simp [extend_degree M a b c za zb zc a, za, path_degree_a a b c hab hac]

-- Existence of a maximum of a nonempty bounded set of natural numbers.
theorem bounded_max (P : Nat → Prop) (N : Nat) (hne : ∃ k, P k ∧ k ≤ N) :
    ∃ k, P k ∧ k ≤ N ∧ ∀ j, P j → j ≤ N → j ≤ k := by
  classical
  induction N with
  | zero =>
    rcases hne with ⟨k,hp,hk⟩
    have h0 : k = 0 := by omega
    subst k
    exact ⟨0,hp,by omega,by omega⟩
  | succ N ih =>
    by_cases h : P (N+1)
    · exact ⟨N+1,h,by omega,by omega⟩
    · have hh : ∃ k, P k ∧ k ≤ N := by
        rcases hne with ⟨k,hk,hkn⟩
        exact ⟨k,hk,by
          by_cases h' : k ≤ N
          · exact h'
          · have e : k = N+1 := by omega
            exfalso
            exact h (e ▸ hk)⟩
      rcases ih hh with ⟨k,hk,hkn,hmax⟩
      refine ⟨k,hk,by omega,?_⟩
      intro j hj hjn
      apply hmax j hj
      by_cases h' : j ≤ N
      · exact h'
      · have e : j = N+1 := by omega
        subst j; contradiction

theorem maximal_marker (G : Adj n) : ∃ M : Adj n, Valid G M ∧ ∀ M' : Adj n, Valid G M' → covered M' ≤ covered M := by
  have hb : ∀ M : Adj n, covered M ≤ n := by
    intro M; unfold covered; have h := List.countP_le_length (p := fun v : Fin n => decide (0 < deg M v)) (l := List.finRange n); simpa using h
  have hv : Valid G (fun _ _ => false) := by
    constructor
    · exact ⟨by simp, by simp⟩
    · simp
  have hne : ∃ k, (∃ M : Adj n, Valid G M ∧ covered M = k) ∧ k ≤ n :=
    ⟨covered (fun _ _ => false), ⟨_,hv,rfl⟩,hb _⟩
  rcases bounded_max (fun k => ∃ M : Adj n, Valid G M ∧ covered M = k) n hne with ⟨k,⟨M,hm,hc⟩,_,hmax⟩
  refine ⟨M,hm,?_⟩
  intro M' hm'
  rw [hc]
  exact hmax (covered M') ⟨M',hm',rfl⟩ (hb M')

theorem high_matching_reduction (G : Adj n) (hg : Simple G) (hc : Cap G) (ha : Admissible G) :
    ∃ M : Adj n, Valid G M ∧ Simple (resid G M) ∧ Cap (resid G M) ∧
      Admissible (resid G M) ∧ HighMatching (resid G M) := by
  rcases maximal_marker G with ⟨M,hm,hmax⟩
  refine ⟨M,hm,residual_simple G M hg hm,residual_cap G M hc hm,residual_admissible G M ha hm,?_⟩
  intro a b c eba ebc da db dc
  apply Classical.byContradiction
  intro hne
  have sa := residual_high G M hc hm a da
  have sb := residual_high G M hc hm b db
  have sc := residual_high G M hc hm c dc
  have eba' : G b a = true := by simp [resid] at eba; exact eba.1
  have ebc' : G b c = true := by simp [resid] at ebc; exact ebc.1
  have eab' : G a b = true := by rw [hg.2 a b]; exact eba'
  have hab : a ≠ b := by intro h; subst a; rw [hg.1 b] at eba'; contradiction
  have hbc : b ≠ c := by intro h; subst c; rw [hg.1 b] at ebc'; contradiction
  have v := extend_valid G M hg hm a b c hab hbc hne eab' ebc' sa.1 sb.1 sc.1 sa.2 sb.2 sc.2
  have inc := extend_increases M a b c hab hne sa.2 sb.2 sc.2
  exact (Nat.not_lt_of_ge (hmax _ v)) inc

-- Adding a fresh marker class preserves primitive differences on every residual edge.
def liftColor (M : Adj n) (f : Col n) (k : Nat) : Col n := fun u v => if M u v then k else f u v

theorem old_color_count (G M : Adj n) (f : Col n) (k c : Nat) (h : c < k) (v : Fin n) :
    degreeColor G (liftColor M f k) v c = degreeColor (resid G M) f v c := by
  unfold degreeColor
  apply List.countP_congr
  intro w _
  have hne : k ≠ c := by omega
  cases e : M v w <;> simp [liftColor, resid, e, hne]

theorem marker_color_count (G M : Adj n) (f : Col n) (k : Nat) (hm : Valid G M)
    (hf : Robust (resid G M) f k) (v : Fin n) : degreeColor G (liftColor M f k) v k = deg M v := by
  unfold degreeColor deg
  apply List.countP_congr
  intro w _
  cases e : M v w
  · cases e' : G v w
    · simp [liftColor,e]
    · have he : resid G M v w = true := by simp [resid,e,e']
      have h := (hf.1 v w he).2
      have hne : f v w ≠ k := by omega
      simp [liftColor,e,hne]
  · have he := (hm.2 v w e).1
    simp [liftColor,e,he]

theorem not_dvd_unit (d x : Int) (hd : 2 ≤ d) (hx : x = 1 ∨ x = -1) : ¬ d ∣ x := by
  intro h
  rcases hx with hx | hx <;> subst x
  · have h' := Int.le_of_dvd (by decide : (0 : Int) < 1) h
    omega
  · have h' : d ∣ (1 : Int) := by simpa using (Int.dvd_neg.mp h)
    have h'' := Int.le_of_dvd (by decide : (0 : Int) < 1) h'
    omega

theorem marker_lift (G M : Adj n) (f : Col n) (k : Nat) (_hg : Simple G) (hm : Valid G M)
    (hf : Robust (resid G M) f k) : Robust G (liftColor M f k) (k+1) := by
  constructor
  · intro u v he
    have e := hm.1.2 u v
    cases h : M u v
    · have h' : M v u = false := by rw [← e]; exact h
      have hr : resid G M u v = true := by simp [resid,he,h]
      rcases hf.1 u v hr with ⟨hs,hk⟩
      simp [liftColor,h,h',hs]; omega
    · have h' : M v u = true := by rw [← e]; exact h
      simp [liftColor,h,h']
  · intro u v he d hd
    cases h : M u v
    · have hr : resid G M u v = true := by simp [resid,he,h]
      rcases hf.2 u v hr d hd with ⟨c,hc,hn⟩
      refine ⟨c,by omega,?_⟩
      unfold diff at hn ⊢
      rw [old_color_count G M f k c hc u,old_color_count G M f k c hc v]
      exact hn
    · refine ⟨k,by omega,?_⟩
      unfold diff
      rw [marker_color_count G M f k hm hf u,marker_color_count G M f k hm hf v]
      apply not_dvd_unit d _ hd
      rcases (hm.2 u v h).2.2.2 with hh | hh <;> omega

-- This is the exact universal graph implication. The boundary theorem is a premise,
-- not an axiom or a claim that its full analytic graph/matroid proof is formalized here.
theorem five_from_boundary (boundary : ∀ (n : Nat) (G : Adj n), Simple G → Cap G → Admissible G →
    HighMatching G → ∃ f : Col n, Robust G f 4) (G : Adj n) (hg : Simple G) (hc : Cap G) (ha : Admissible G) :
    ∃ f : Col n, Robust G f 5 := by
  rcases high_matching_reduction G hg hc ha with ⟨M,hm,hs,hr,hab,hmatch⟩
  rcases boundary n (resid G M) hs hr hab hmatch with ⟨f,hf⟩
  exact ⟨liftColor M f 4,marker_lift G M f 4 hg hm hf⟩

-- If the matching-high three-class frontier is settled, the same exact implication gives four.
theorem four_from_matching (boundary : ∀ (n : Nat) (G : Adj n), Simple G → Cap G → Admissible G →
    HighMatching G → ∃ f : Col n, Robust G f 3) (G : Adj n) (hg : Simple G) (hc : Cap G) (ha : Admissible G) :
    ∃ f : Col n, Robust G f 4 := by
  rcases high_matching_reduction G hg hc ha with ⟨M,hm,hs,hr,hab,hmatch⟩
  rcases boundary n (resid G M) hs hr hab hmatch with ⟨f,hf⟩
  exact ⟨liftColor M f 3,marker_lift G M f 3 hg hm hf⟩

#print axioms high_matching_reduction
#print axioms marker_lift
#print axioms five_from_boundary
#print axioms four_from_matching
end RobustFive34
