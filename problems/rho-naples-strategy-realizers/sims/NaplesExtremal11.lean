import Std

namespace NaplesExtremal11

-- The street is represented by its list of remaining free sites.
-- Eligible sites below/at the preference are tried decreasingly,
-- followed by eligible sites above it increasingly.
def Better (a x z : Nat) : Prop :=
  (x <= a ∧ (a < z ∨ z < x)) ∨ (a < x ∧ x < z)

instance (a x z : Nat) : Decidable (Better a x z) := by
  unfold Better; infer_instance

def Chosen (H : List Nat) (a r z : Nat) : Prop :=
  z ∈ H ∧ a - r <= z ∧
  ∀ x ∈ H, a - r <= x → ¬ Better a x z

-- Canonical budget preserves every actual choice, and is never larger.
theorem canonical_choice {H : List Nat} {a r z : Nat}
    (h : Chosen H a r z) : a - z <= r ∧ Chosen H a (a-z) z := by
  rcases h with ⟨hz, he, hb⟩
  have hle : a-z <= r := by omega
  refine ⟨hle, hz, ?_, ?_⟩
  · omega
  · intro x hx ex
    exact hb x hx (by omega)

theorem better_total {a x z : Nat} (h : x ≠ z) :
    Better a x z ∨ Better a z x := by
  unfold Better
  omega

theorem chosen_unique {H : List Nat} {a r x z : Nat}
    (hx : Chosen H a r x) (hz : Chosen H a r z) : x = z := by
  by_cases h : x = z
  · exact h
  · rcases better_total (a:=a) h with hb | hb
    · exact False.elim (hz.2.2 x hx.1 hx.2.1 hb)
    · exact False.elim (hx.2.2 z hz.1 hz.2.1 hb)

-- Coordinatewise order, with equal list lengths required.
def LeV : List Nat → List Nat → Bool
  | [], [] => true
  | x::xs, y::ys => decide (x <= y) && LeV xs ys
  | _, _ => false

theorem lev_refl (xs : List Nat) : LeV xs xs = true := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [LeV, ih]

theorem lev_trans {xs ys zs : List Nat}
    (h : LeV xs ys = true) (g : LeV ys zs = true) : LeV xs zs = true := by
  induction xs generalizing ys zs with
  | nil => cases ys <;> cases zs <;> simp_all [LeV]
  | cons x xs ih =>
    cases ys with
    | nil => simp [LeV] at h
    | cons y ys =>
      cases zs with
      | nil => simp [LeV] at g
      | cons z zs =>
        simp [LeV] at h g ⊢
        exact ⟨Nat.le_trans h.1 g.1, ih h.2 g.2⟩

theorem lev_antisymm {xs ys : List Nat}
    (h : LeV xs ys = true) (g : LeV ys xs = true) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [LeV]
  | cons x xs ih =>
    cases ys with
    | nil => simp [LeV] at h
    | cons y ys =>
      simp [LeV] at h g
      simp [Nat.le_antisymm h.1 g.1, ih h.2 g.2]

inductive Succeeds : List Nat → List Nat → List Nat → Prop where
  | nil (H : List Nat) : Succeeds H [] []
  | step {H a r z as rs} : Chosen H a r z →
      Succeeds (H.erase z) as rs → Succeeds H (a::as) (r::rs)

inductive Canonical : List Nat → List Nat → List Nat → Prop where
  | nil (H : List Nat) : Canonical H [] []
  | step {H a z as cs} : Chosen H a (a-z) z →
      Canonical (H.erase z) as cs → Canonical H (a::as) ((a-z)::cs)

theorem canonical_success {H as cs : List Nat} (h : Canonical H as cs) :
    Succeeds H as cs := by
  induction h with
  | nil H => exact Succeeds.nil H
  | step hp _ ih => exact Succeeds.step hp ih

theorem normalize {H as rs : List Nat} (h : Succeeds H as rs) :
    ∃ cs, Canonical H as cs ∧ LeV cs rs = true := by
  induction h with
  | nil H => exact ⟨[], Canonical.nil H, rfl⟩
  | @step H a r z as rs hp hs ih =>
    obtain ⟨cs, hc, hl⟩ := ih
    obtain ⟨hr, hz⟩ := canonical_choice hp
    exact ⟨(a-z)::cs, Canonical.step hz hc, by simp [LeV, hr, hl]⟩

-- Executable test of the literal search-priority relation.
def pick (H : List Nat) (a z : Nat) : Bool :=
  decide (a - (a-z) <= z) && H.all (fun x =>
    !(decide (a - (a-z) <= x) && decide (Better a x z)))

theorem pick_iff {H : List Nat} {a z : Nat} (hz : z ∈ H) :
    pick H a z = true ↔ Chosen H a (a-z) z := by
  constructor
  · intro h
    simp only [pick, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.not_eq_true' ] at h
    refine ⟨hz, h.1, ?_⟩
    intro x hx ex hb
    have hbad := h.2 x hx
    simp [ex, hb] at hbad
  · intro h
    simp only [pick, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true]
    refine ⟨h.2.1, ?_⟩
    intro x hx
    by_cases ex : a - (a-z) <= x
    · have hb := h.2.2 x hx ex
      simp [ex, hb]
    · simp [ex]

-- Enumerate exactly the canonical budget vectors, using actual free sites.
def vectors (H : List Nat) : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => (H.filter (pick H a)).flatMap fun z =>
      (vectors (H.erase z) as).map fun cs => (a-z)::cs

theorem vectors_iff {H as cs : List Nat} :
    cs ∈ vectors H as ↔ Canonical H as cs := by
  induction as generalizing H cs with
  | nil =>
    constructor
    · intro h; simp [vectors] at h; subst cs; exact Canonical.nil H
    · intro h; cases h; simp [vectors]
  | cons a as ih =>
    constructor
    · intro h
      simp only [vectors, List.mem_flatMap, List.mem_filter, List.mem_map] at h
      obtain ⟨z, ⟨hz, hp⟩, ds, hd, he⟩ := h
      subst cs
      exact Canonical.step ((pick_iff hz).mp hp) (ih.mp hd)
    · intro h
      cases h with
      | @step _ _ z _ ds hp hs =>
        simp only [vectors, List.mem_flatMap, List.mem_filter, List.mem_map]
        exact ⟨z, ⟨hp.1, (pick_iff hp.1).mpr hp⟩, ds, ih.mpr hs, rfl⟩


-- Generic duplicate-free enumeration: each distinct selected site has a distinct
-- canonical budget at this step, by uniqueness of the literal greedy choice.
theorem nodup_map_cons (c : Nat) {xs : List (List Nat)} (h : xs.Nodup) :
    (xs.map (List.cons c)).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons, List.mem_map, List.cons.injEq]
    exact ⟨by rintro ⟨y, hy, _, he⟩; subst y; exact h.1 hy, ih h.2⟩

theorem nodup_flatMap_disjoint {α β : Type} (f : α → List β)
    {xs : List α} (hn : xs.Nodup)
    (ha : ∀ x ∈ xs, (f x).Nodup)
    (hd : ∀ x ∈ xs, ∀ y ∈ xs, x ≠ y → ∀ u ∈ f x, ∀ v ∈ f y, u ≠ v) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨ha x (by simp), ih hn.2 (by intro y hy; exact ha y (by simp [hy]))
      (by intro y hy z hz; exact hd y (by simp [hy]) z (by simp [hz])), ?_⟩
    intro u hu v hv
    obtain ⟨y, hy, hv⟩ := List.mem_flatMap.mp hv
    exact hd x (by simp) y (by simp [hy]) (by intro e; subst y; exact hn.1 hy) u hu v hv

theorem vectors_nodup {H as : List Nat} (h : H.Nodup) :
    (vectors H as).Nodup := by
  induction as generalizing H with
  | nil => simp [vectors]
  | cons a as ih =>
    rw [vectors]
    apply nodup_flatMap_disjoint
    · exact List.Nodup.sublist List.filter_sublist h
    · intro z hz
      exact nodup_map_cons _ (ih (h.erase z))
    · intro z hz w hw hzw u hu v hv
      obtain ⟨cs, _, e⟩ := List.mem_map.mp hu
      obtain ⟨ds, _, f⟩ := List.mem_map.mp hv
      subst u; subst v
      intro eq
      have hb : a-z = a-w := (List.cons.inj eq).1
      obtain ⟨hzm, hzp⟩ := List.mem_filter.mp hz
      obtain ⟨hwm, hwp⟩ := List.mem_filter.mp hw
      have hz := (pick_iff hzm).mp hzp
      have hw := (pick_iff hwm).mp hwp
      rw [← hb] at hw
      exact hzw (chosen_unique hz hw)

-- Monotonicity and strictness of coordinate sums and positive supports.
def positives : List Nat → Nat
  | [] => 0
  | x::xs => (if x=0 then 0 else 1) + positives xs

theorem lev_sum {xs ys : List Nat} (h : LeV xs ys = true) : xs.sum <= ys.sum := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [LeV]
  | cons x xs ih =>
    cases ys with
    | nil => simp [LeV] at h
    | cons y ys =>
      simp [LeV] at h
      simp only [List.sum_cons]
      have := ih h.2
      omega

theorem lev_sum_eq {xs ys : List Nat} (h : LeV xs ys = true)
    (hs : xs.sum = ys.sum) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [LeV]
  | cons x xs ih =>
    cases ys with
    | nil => simp [LeV] at h
    | cons y ys =>
      simp [LeV] at h
      simp only [List.sum_cons] at hs
      have ht := lev_sum h.2
      have ex : x=y := by omega
      have es : xs.sum=ys.sum := by omega
      simp [ex, ih h.2 es]

theorem lev_positives {xs ys : List Nat} (h : LeV xs ys = true) :
    positives xs <= positives ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [LeV, positives]
  | cons x xs ih =>
    cases ys with
    | nil => simp [LeV] at h
    | cons y ys =>
      simp [LeV] at h
      have ht := ih h.2
      simp only [positives]
      split <;> split <;> omega

theorem lev_support_eq {xs ys : List Nat} (h : LeV xs ys = true)
    (hk : positives xs = positives ys) :
    xs.map (fun x => x == 0) = ys.map (fun x => x == 0) := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [LeV]
  | cons x xs ih =>
    cases ys with
    | nil => simp [LeV] at h
    | cons y ys =>
      simp [LeV] at h
      have ht := lev_positives h.2
      simp only [positives] at hk
      by_cases hx : x=0 <;> by_cases hy : y=0 <;> simp [hx, hy] at hk ⊢
      · exact ih h.2 hk
      · omega
      · omega
      · refine ⟨?_, ih h.2 hk⟩
        have hbx : (x == 0) = false := by simp [hx]
        have hby : (y == 0) = false := by simp [hy]
        rw [hbx, hby]

theorem lev_take {xs ys : List Nat} (h : LeV xs ys = true) (k : Nat) :
    LeV (xs.take k) (ys.take k) = true := by
  induction k generalizing xs ys with
  | zero => simp [LeV]
  | succ k ih =>
    cases xs <;> cases ys <;> simp_all [LeV, List.take_succ_cons]

theorem lev_drop {xs ys : List Nat} (h : LeV xs ys = true) (k : Nat) :
    LeV (xs.drop k) (ys.drop k) = true := by
  induction k generalizing xs ys with
  | zero => simpa using h
  | succ k ih =>
    cases xs <;> cases ys <;> simp_all [LeV, List.drop_succ_cons]

theorem sum_take_drop (xs : List Nat) (k : Nat) :
    (xs.take k).sum + (xs.drop k).sum = xs.sum := by
  induction k generalizing xs with
  | zero => simp
  | succ k ih =>
    cases xs with
    | nil => simp
    | cons x xs =>
      simp only [List.take_succ_cons, List.drop_succ_cons, List.sum_cons]
      have := ih xs
      omega

-- Source strategy bounds are r_i <= i-1 (zero-based list index).
def cap (rs : List Nat) : Bool :=
  (rs.zipIdx).all fun (r,i) => decide (r <= i)

def a12 : List Nat := [6,6,6,6,6,6,6,5,10,10,10,10]
def H12 : List Nat := List.range' 1 12

def k (c : List Nat) := positives (c.take 8)
def e (c : List Nat) := if ((c.take 8).map (fun x => x == 0)).getLast? = some true then 0 else 1

def W : Nat → Nat
  | 0 => 30
  | 1 => 30
  | 2 => 24
  | 3 => 17
  | 4 => 9
  | _ => 1

def profile (c : List Nat) : Bool :=
  decide (k c <= 5) && decide ((c.drop 8).sum = W (k c)) &&
  decide ((c.take 8).sum + e c = k c * (k c+1) / 2) &&
  (if k c <= 1 then c.drop 8 == [6,7,8,9] else true)

-- Profile plus coordinate domination rules out every strict dominator except
-- the six k=1 prefixes. The tail weight is strictly decreasing for k>=1.
theorem profile_minimal {d c : List Nat} (hp : profile d = true)
    (hq : profile c = true) (hl : LeV d c = true) (hn : k c ≠ 1) : d = c := by
  have ht := lev_take hl 8
  have hd := lev_drop hl 8
  have hk : k d <= k c := lev_positives ht
  have hs := lev_sum hd
  simp only [profile, Bool.and_eq_true, decide_eq_true_eq] at hp hq
  rcases hp with ⟨⟨⟨hpd, hwd⟩, hsd⟩, htd⟩
  rcases hq with ⟨⟨⟨hpc, hwc⟩, hsc⟩, htc⟩
  have hw : W (k d) <= W (k c) := by omega
  have heq : k d = k c := by
    have hb : ∀ u v : Nat, u <= v → v <= 5 → v ≠ 1 → W u <= W v → u=v := by
      intro u v huv hv hn hw
      have hvs : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 := by omega
      have hus : u=0 ∨ u=1 ∨ u=2 ∨ u=3 ∨ u=4 ∨ u=5 := by omega
      rcases hvs with h|h|h|h|h|h <;> subst v <;> rcases hus with h|h|h|h|h|h <;> subst u <;> simp_all [W]
    exact hb _ _ hk hpc hn hw
  have hsup := lev_support_eq ht heq
  have he : e d = e c := by unfold e; rw [hsup]
  have hm : (d.take 8).sum = (c.take 8).sum := by
    rw [heq, he] at hsd
    omega
  have hm2 : (d.drop 8).sum = (c.drop 8).sum := by rw [heq] at hwd; omega
  have hsum : d.sum = c.sum := by
    rw [← sum_take_drop d 8, ← sum_take_drop c 8, hm, hm2]
  exact lev_sum_eq hl hsum

def good12 : List (List Nat) := (vectors H12 a12).filter fun c => k c != 1

def zeroPrefix12 : List Nat := [0,0,0,0,0,0,0,0,6,7,8,9]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem raw_count_12 : (vectors H12 a12).length = 469 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem profile_12 : (vectors H12 a12).all profile = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem good_count_12 : good12.length = 463 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cap_12 : (vectors H12 a12).all cap = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem zero_mem_12 : zeroPrefix12 ∈ vectors H12 a12 := by decide

-- Every good vector is literally successful and has no strictly smaller
-- successful vector, even before imposing source caps.
theorem good_minimal_12 {c : List Nat} (hc : c ∈ good12) :
    Succeeds H12 a12 c ∧ cap c = true ∧
    ∀ d, Succeeds H12 a12 d → LeV d c = true → d = c := by
  obtain ⟨hm, hk⟩ := List.mem_filter.mp hc
  have hn : k c ≠ 1 := by simpa using hk
  refine ⟨canonical_success (vectors_iff.mp hm), (List.all_eq_true.mp cap_12) c hm, ?_⟩
  intro d hd hdc
  obtain ⟨f, hf, hfd⟩ := normalize hd
  have hfc := lev_trans hfd hdc
  have hfp := (List.all_eq_true.mp profile_12) f (vectors_iff.mpr hf)
  have hcp := (List.all_eq_true.mp profile_12) c hm
  have he := profile_minimal hfp hcp hfc hn
  subst f
  exact lev_antisymm hdc hfd

theorem good_nodup_12 : good12.Nodup :=
  List.Nodup.sublist List.filter_sublist (vectors_nodup (List.nodup_range' 1))

-- Conversely every source-capped minimal successful vector is among good12.
-- The single exceptional group is explicitly dominated by zeroPrefix12.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bad_dominated_12 : (vectors H12 a12).all (fun c =>
    if k c == 1 then LeV zeroPrefix12 c && (zeroPrefix12 != c) else true) = true := by decide

theorem exact_minima_12 {c : List Nat} : c ∈ good12 ↔
    Succeeds H12 a12 c ∧ cap c = true ∧
    ∀ d, Succeeds H12 a12 d → cap d = true → LeV d c = true → d = c := by
  constructor
  · intro h
    obtain ⟨hs,hcap,hm⟩ := good_minimal_12 h
    exact ⟨hs,hcap,fun d hd _ hdc => hm d hd hdc⟩
  · rintro ⟨hs,hcap,hm⟩
    obtain ⟨f,hf,hfc⟩ := normalize hs
    have hfm := vectors_iff.mpr hf
    have hfe := hm f (canonical_success hf) ((List.all_eq_true.mp cap_12) f hfm) hfc
    subst f
    apply List.mem_filter.mpr
    refine ⟨hfm, ?_⟩
    have hb := (List.all_eq_true.mp bad_dominated_12) c hfm
    by_cases h : k c = 1
    · simp [h] at hb
      have he := hm zeroPrefix12 (canonical_success (vectors_iff.mp zero_mem_12))
        ((List.all_eq_true.mp cap_12) zeroPrefix12 zero_mem_12) hb.1
      exact False.elim (hb.2 he)
    · simp [h]

#print axioms canonical_choice
#print axioms chosen_unique
#print axioms normalize
#print axioms vectors_iff
#print axioms vectors_nodup
#print axioms profile_minimal
#print axioms raw_count_12
#print axioms profile_12
#print axioms good_count_12
#print axioms cap_12
#print axioms zero_mem_12
#print axioms good_minimal_12
#print axioms good_nodup_12
#print axioms bad_dominated_12
#print axioms exact_minima_12

end NaplesExtremal11
