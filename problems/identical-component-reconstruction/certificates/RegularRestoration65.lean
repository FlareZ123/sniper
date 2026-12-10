import Std

namespace RegularRestoration65

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

variable {V : Type} [DecidableEq V]

abbrev Graph (V : Type) := V → V → Bool

def ind (b : Bool) : Nat := if b then 1 else 0

def sum (L : List V) (f : V → Nat) : Nat := (L.map f).sum

def degree (L : List V) (A : Graph V) (u : V) : Nat := sum L (fun v => ind (A u v))

def common (L : List V) (A : Graph V) (u v : V) : Nat :=
  sum L (fun w => ind (A u w && A v w))

def symmetric (A : Graph V) : Prop := ∀ u v, A u v = A v u

def loopless (A : Graph V) : Prop := ∀ u, A u u = false

def regular (L : List V) (A : Graph V) (d : Nat) : Prop := ∀ u, degree L A u = d

def pairRegular (L : List V) (A : Graph V) (a b : Nat) : Prop :=
  ∀ u v, u ≠ v → common L A u v = if A u v then a else b

-- Admissible codegrees can be separated by a gap rather than fixed.
def pairAdmissible (L : List V) (A : Graph V) (P : Bool → Nat → Prop) : Prop :=
  ∀ u v, u ≠ v → P (A u v) (common L A u v)

def codegreeGap (P : Bool → Nat → Prop) : Prop :=
  ∀ e m n, P e m → P e n → m ≤ n + 1 → n ≤ m + 1 → m = n

def star (A : Graph V) (x : V) (b : V → Bool) : Graph V := fun u v =>
  if u = x then (if v = x then false else b v)
  else if v = x then b u else A u v

def twins (A : Graph V) (u v : V) : Prop :=
  u ≠ v ∧ ∀ w, w ≠ u → w ≠ v → A u w = A v w

def twinFree (A : Graph V) : Prop := ∀ u v, ¬ twins A u v

private theorem ind_le (b : Bool) : ind b ≤ 1 := by cases b <;> decide
private theorem ind_eq {a b : Bool} (h : ind a = ind b) : a = b := by
  cases a <;> cases b <;> simp [ind] at h ⊢

private theorem sum_congr (L : List V) (f g : V → Nat)
    (h : ∀ u ∈ L, f u = g u) : sum L f = sum L g := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    simp only [sum, List.map_cons, List.sum_cons]
    rw [h a (by simp)]
    exact congrArg (g a + ·) (ih (fun u hu => h u (by simp [hu])))

private theorem sum_add (L : List V) (f g : V → Nat) :
    sum L (fun u => f u + g u) = sum L f + sum L g := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    simp only [sum, List.map_cons, List.sum_cons] at ih ⊢
    omega

private theorem sum_zero (L : List V) : sum L (fun _ => 0) = 0 := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    change 0 + sum L (fun _ => 0) = 0
    omega

private theorem sum_const (L : List V) (d : Nat) : sum L (fun _ => d) = L.length * d := by
  induction L with
  | nil => simp [sum]
  | cons a L ih =>
    simp only [sum, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    rw [ih, Nat.add_mul]
    omega

private theorem sum_one_point (L : List V) (x : V) (a : Nat)
    (hn : L.Nodup) (hx : x ∈ L) : sum L (fun v => if v = x then a else 0) = a := by
  induction L with
  | nil => simp at hx
  | cons u L ih =>
    have hp := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hx with e | hxTail
    · subst u
      simp only [sum, List.map_cons, List.sum_cons, if_pos rfl]
      have hz : sum L (fun v => if v = x then a else 0) = sum L (fun _ => 0) :=
        sum_congr L _ _ (fun v hv => if_neg (by intro h; subst v; exact hp.1 hv))
      rw [sum_zero] at hz
      change a + sum L (fun v => if v = x then a else 0) = a
      omega
    · have hne : u ≠ x := by intro h; subst u; exact hp.1 hxTail
      change (if u = x then a else 0) + sum L (fun v => if v = x then a else 0) = a
      rw [if_neg hne, ih hp.2 hxTail, Nat.zero_add]

-- Exact single-coordinate replacement identity over any complete finite vertex list.
theorem sum_change_one (L : List V) (x : V) (f g : V → Nat)
    (hn : L.Nodup) (hx : x ∈ L) (h : ∀ u ∈ L, u ≠ x → f u = g u) :
    sum L f + g x = sum L g + f x := by
  induction L with
  | nil => simp at hx
  | cons a L ih =>
    have hp := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hx with e | hxTail
    · subst a
      have hs : sum L f = sum L g := sum_congr L f g (fun u hu =>
        h u (by simp [hu]) (by intro e; subst u; exact hp.1 hu))
      change f x + sum L f + g x = g x + sum L g + f x
      omega
    · have hne : a ≠ x := by intro e; subst a; exact hp.1 hxTail
      have he := h a (by simp) hne
      have hi := ih hp.2 hxTail (fun u hu => h u (by simp [hu]))
      change f a + sum L f + g x = g a + sum L g + f x
      omega

theorem star_symmetric (A : Graph V) (x : V) (b : V → Bool) (hs : symmetric A) :
    symmetric (star A x b) := by
  intro u v
  by_cases hu : u = x <;> by_cases hv : v = x <;> simp [star, hu, hv, hs u v]

theorem star_loopless (A : Graph V) (x : V) (b : V → Bool) (hl : loopless A) :
    loopless (star A x b) := by
  intro u; by_cases hu : u = x <;> simp [star, hu, hl u]

theorem degree_change (L : List V) (A : Graph V) (x u : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hu : u ≠ x) :
    degree L A u + ind (b u) = degree L (star A x b) u + ind (A u x) := by
  have h := sum_change_one L x (fun v => ind (A u v))
    (fun v => ind (star A x b u v)) hn hx (by intro v _ hv; simp [star, hu, hv])
  simpa [degree, star, hu] using h

theorem common_change (L : List V) (A : Graph V) (x u v : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hu : u ≠ x) (hv : v ≠ x) :
    common L A u v + ind (b u && b v) =
      common L (star A x b) u v + ind (A u x && A v x) := by
  have h := sum_change_one L x (fun w => ind (A u w && A v w))
    (fun w => ind (star A x b u w && star A x b v w)) hn hx
    (by intro w _ hw; simp [star, hu, hv, hw])
  simpa [common, star, hu, hv] using h

-- A regular graph has a unique regular completion of its one-vertex card.
theorem regular_star_unique (L : List V) (A : Graph V) (x : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hs : symmetric A) (hl : loopless A)
    (d : Nat) (rA : regular L A d) (rB : regular L (star A x b) d) :
    star A x b = A := by
  have hb : ∀ u, u ≠ x → b u = A u x := by
    intro u hu
    have h := degree_change L A x u b hn hx hu
    rw [rA u, rB u] at h
    apply ind_eq; omega
  funext u v
  by_cases hu : u = x
  · subst u
    by_cases hv : v = x
    · subst v; simp [star, hl x]
    · simp [star, hv, hb v hv, hs v x]
  · by_cases hv : v = x
    · subst v; simp [star, hu, hb u hu]
    · simp [star, hu, hv]

-- The total-degree identity for replacing a star: the difference is twice
-- the difference of the center degrees. This derives equality of the center
-- degrees of any two regular restorations without assuming labelled cards.
theorem total_change (L : List V) (A : Graph V) (x : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hs : symmetric A) (hl : loopless A) :
    sum L (degree L A) + 2 * degree L (star A x b) x =
      sum L (degree L (star A x b)) + 2 * degree L A x := by
  let B := star A x b
  have hBs : symmetric B := star_symmetric A x b hs
  have hBl : loopless B := star_loopless A x b hl
  let f := fun u => (degree L A u + ind (B u x)) + (if u = x then degree L B x else 0)
  let g := fun u => (degree L B u + ind (A u x)) + (if u = x then degree L A x else 0)
  have he : sum L f = sum L g := by
    apply sum_congr
    intro u hu
    by_cases h : u = x
    · subst u
      simp [f, g, hl x, hBl x, ind]
      omega
    · have hh := degree_change L A x u b hn hx h
      have hb : B u x = b u := by simp [B, star, h]
      simp [f, g, h, hb, B, hh]
  have hf : sum L (fun u => ind (B u x)) = degree L B x := by
    apply sum_congr; intro u hu; rw [hBs u x]
  have hg : sum L (fun u => ind (A u x)) = degree L A x := by
    apply sum_congr; intro u hu; rw [hs u x]
  change sum L (fun u => (degree L A u + ind (B u x)) + (if u = x then degree L B x else 0)) =
    sum L (fun u => (degree L B u + ind (A u x)) + (if u = x then degree L A x else 0)) at he
  simp only [sum_add] at he
  rw [hf, hg, sum_one_point L x (degree L B x) hn hx, sum_one_point L x (degree L A x) hn hx] at he
  change sum L (degree L A) + 2 * degree L B x = sum L (degree L B) + 2 * degree L A x
  omega

theorem equal_center_degrees (L : List V) (A : Graph V) (x y : V) (bx by' : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L) (hs : symmetric A) (hl : loopless A)
    (d : Nat) (rx : regular L (star A x bx) d) (ry : regular L (star A y by') d) :
    degree L A x = degree L A y := by
  have ex := total_change L A x bx hn hx hs hl
  have ey := total_change L A y by' hn hy hs hl
  have sx : sum L (degree L (star A x bx)) = sum L (fun _ => d) :=
    sum_congr L _ _ (fun u _ => rx u)
  have sy : sum L (degree L (star A y by')) = sum L (fun _ => d) :=
    sum_congr L _ _ (fun u _ => ry u)
  rw [rx x, sx] at ex
  rw [ry y, sy] at ey
  omega

-- High and low anchor lemmas. Every anomalous vertex different from the
-- restored center has a forced original and restored incidence.
theorem high_anchor (L : List V) (A : Graph V) (x q : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hq : q ≠ x) (d : Nat)
    (r : regular L (star A x b) d) (h : d < degree L A q) :
    A q x = true ∧ b q = false := by
  have hh := degree_change L A x q b hn hx hq
  rw [r q] at hh
  cases h1 : A q x <;> cases h2 : b q <;> simp [h1,h2,ind] at hh ⊢ <;> omega

theorem low_anchor (L : List V) (A : Graph V) (x q : V) (b : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hq : q ≠ x) (d : Nat)
    (r : regular L (star A x b) d) (h : degree L A q < d) :
    A q x = false ∧ b q = true := by
  have hh := degree_change L A x q b hn hx hq
  rw [r q] at hh
  cases h1 : A q x <;> cases h2 : b q <;> simp [h1,h2,ind] at hh ⊢ <;> omega

-- A pair of regular restorations with a shared anomalous anchor forces
-- twins even when codegrees vary, provided admissible values are separated.
theorem forced_twins_gap (L : List V) (A : Graph V) (x y q : V) (bx by' : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L) (hs : symmetric A)
    (hxy : x ≠ y) (hqx : q ≠ x) (hqy : q ≠ y)
    (d : Nat) (P : Bool → Nat → Prop) (gap : codegreeGap P)
    (rx : regular L (star A x bx) d) (ry : regular L (star A y by') d)
    (px : pairAdmissible L (star A x bx) P) (py : pairAdmissible L (star A y by') P)
    (hq : degree L A q ≠ d) : twins A x y := by
  refine ⟨hxy, ?_⟩
  intro v hvx hvy
  rw [hs x v, hs y v]
  have hd : degree L A q < d ∨ d < degree L A q := by omega
  rcases hd with hd | hd
  · obtain ⟨Ax, Bx⟩ := low_anchor L A x q bx hn hx hqx d rx hd
    obtain ⟨Ay, By⟩ := low_anchor L A y q by' hn hy hqy d ry hd
    by_cases hvq : v = q
    · subst v; rw [Ax, Ay]
    · have hcx := common_change L A x q v bx hn hx hqx hvx
      have hcy := common_change L A y q v by' hn hy hqy hvy
      rw [Ax, Bx] at hcx; rw [Ay, By] at hcy
      simp only [Bool.true_and, Bool.false_and] at hcx hcy
      have hneq : q ≠ v := Ne.symm hvq
      have hpx : P (A q v) (common L (star A x bx) q v) := by
        simpa [star, hqx, hvx] using px q v hneq
      have hpy : P (A q v) (common L (star A y by') q v) := by
        simpa [star, hqy, hvy] using py q v hneq
      have hc := gap _ _ _ hpx hpy (by have := ind_le (bx v); omega) (by have := ind_le (by' v); omega)
      have he : ind (bx v) = ind (by' v) := by omega
      have dx := degree_change L A x v bx hn hx hvx
      have dy := degree_change L A y v by' hn hy hvy
      rw [rx v] at dx; rw [ry v] at dy
      apply ind_eq; omega
  · obtain ⟨Ax, Bx⟩ := high_anchor L A x q bx hn hx hqx d rx hd
    obtain ⟨Ay, By⟩ := high_anchor L A y q by' hn hy hqy d ry hd
    by_cases hvq : v = q
    · subst v; rw [Ax, Ay]
    · have hcx := common_change L A x q v bx hn hx hqx hvx
      have hcy := common_change L A y q v by' hn hy hqy hvy
      rw [Ax, Bx] at hcx; rw [Ay, By] at hcy
      simp only [Bool.true_and, Bool.false_and] at hcx hcy
      have hneq : q ≠ v := Ne.symm hvq
      have hpx : P (A q v) (common L (star A x bx) q v) := by
        simpa [star, hqx, hvx] using px q v hneq
      have hpy : P (A q v) (common L (star A y by') q v) := by
        simpa [star, hqy, hvy] using py q v hneq
      have hc := gap _ _ _ hpx hpy (by have := ind_le (A v y); omega) (by have := ind_le (A v x); omega)
      apply ind_eq; omega

theorem forced_twins (L : List V) (A : Graph V) (x y q : V) (bx by' : V → Bool)
    (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L) (hs : symmetric A)
    (hxy : x ≠ y) (hqx : q ≠ x) (hqy : q ≠ y)
    (d a b : Nat) (rx : regular L (star A x bx) d) (ry : regular L (star A y by') d)
    (px : pairRegular L (star A x bx) a b) (py : pairRegular L (star A y by') a b)
    (hq : degree L A q ≠ d) : twins A x y :=
  forced_twins_gap L A x y q bx by' hn hx hy hs hxy hqx hqy d
    (fun e k => k = if e then a else b)
    (by intro e m n hm hnn _ _; exact hm.trans hnn.symm) rx ry px py hq

-- Restoring any third vertex preserves twins if the two original degrees are equal.
theorem twins_survive (L : List V) (A : Graph V) (x y z : V) (bz : V → Bool)
    (hn : L.Nodup) (hz : z ∈ L) (hxz : x ≠ z) (hyz : y ≠ z)
    (d : Nat) (rz : regular L (star A z bz) d) (hdeg : degree L A x = degree L A y)
    (ht : twins A x y) : twins (star A z bz) x y := by
  refine ⟨ht.1, ?_⟩
  intro v hvx hvy
  by_cases hvz : v = z
  · subst v
    have h1 := degree_change L A z x bz hn hz hxz
    have h2 := degree_change L A z y bz hn hz hyz
    rw [rz x, ht.2 z (Ne.symm hxz) (Ne.symm hyz)] at h1
    rw [rz y] at h2
    have hb : bz x = bz y := ind_eq (by omega)
    simp [star, hxz, hyz, hb]
  · simp [star, hxz, hyz, hvz, ht.2 v hvx hvy]

-- Main theorem: three distinct regular, gap-admissible, twin-free restorations
-- force the original graph to be regular and all restorations identical.
-- No restriction on the finite number of vertices, graph density or transitivity.
theorem three_restorations_unique_gap (L : List V) (A : Graph V) (x y z : V)
    (bx by' bz : V → Bool) (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L) (hz : z ∈ L)
    (hs : symmetric A) (hl : loopless A) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (d : Nat) (P : Bool → Nat → Prop) (gap : codegreeGap P)
    (rx : regular L (star A x bx) d) (ry : regular L (star A y by') d)
    (rz : regular L (star A z bz) d)
    (px : pairAdmissible L (star A x bx) P) (py : pairAdmissible L (star A y by') P)
    (tz : twinFree (star A z bz)) : regular L A d ∧ star A x bx = A := by
  have dxy := equal_center_degrees L A x y bx by' hn hx hy hs hl d rx ry
  have dxz := equal_center_degrees L A x z bx bz hn hx hz hs hl d rx rz
  have hd : regular L A d := by
    intro v
    by_cases hv : degree L A v = d
    · exact hv
    exfalso
    have anchor : ∃ q, q ≠ x ∧ q ≠ y ∧ degree L A q ≠ d := by
      by_cases dh : degree L A x = d
      · have dhy : degree L A y = d := by omega
        exact ⟨v, by intro e; subst v; exact hv dh, by intro e; subst v; exact hv dhy, hv⟩
      · exact ⟨z, Ne.symm hxz, Ne.symm hyz, by omega⟩
    obtain ⟨q,hqx,hqy,hq⟩ := anchor
    have ht := forced_twins_gap L A x y q bx by' hn hx hy hs hxy hqx hqy d P gap rx ry px py hq
    have ht' := twins_survive L A x y z bz hn hz hxz hyz d rz dxy ht
    exact tz x y ht'
  exact ⟨hd, regular_star_unique L A x bx hn hx hs hl d hd rx⟩

theorem three_restorations_unique (L : List V) (A : Graph V) (x y z : V)
    (bx by' bz : V → Bool) (hn : L.Nodup) (hx : x ∈ L) (hy : y ∈ L) (hz : z ∈ L)
    (hs : symmetric A) (hl : loopless A) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (d a b : Nat) (rx : regular L (star A x bx) d) (ry : regular L (star A y by') d)
    (rz : regular L (star A z bz) d)
    (px : pairRegular L (star A x bx) a b) (py : pairRegular L (star A y by') a b)
    (tz : twinFree (star A z bz)) : regular L A d ∧ star A x bx = A :=
  three_restorations_unique_gap L A x y z bx by' bz hn hx hy hz hs hl hxy hxz hyz d
    (fun e k => k = if e then a else b)
    (by intro e m n hm hnn _ _; exact hm.trans hnn.symm) rx ry rz px py tz

-- A pair of twins in a regular graph has either d or d-1 common neighbors.
theorem twin_common (L : List V) (A : Graph V) (u v : V)
    (hn : L.Nodup) (hv : v ∈ L) (hs : symmetric A) (hl : loopless A)
    (ht : twins A u v) : common L A u v + ind (A u v) = degree L A u := by
  have hh := sum_change_one L v (fun w => ind (A u w && A v w)) (fun w => ind (A u w)) hn hv
    (by
      intro w _ hwv
      by_cases hwu : w = u
      · subst w; simp [hl u, ind]
      · rw [← ht.2 w hwu hwv]; cases A u w <;> rfl)
  simpa [common, degree, hl v, ind] using hh

theorem pair_regular_twinfree (L : List V) (A : Graph V) (d a b : Nat)
    (hn : L.Nodup) (full : ∀ v, v ∈ L) (hs : symmetric A) (hl : loopless A)
    (r : regular L A d) (p : pairRegular L A a b) (ha : a+1 < d) (hb : b < d) : twinFree A := by
  intro u v ht
  have h := twin_common L A u v hn (full v) hs hl ht
  rw [r u, p u v ht.1] at h
  cases h' : A u v <;> simp [h', ind] at h <;> omega

-- If an added vertex replaces an old one and the resulting graph is still
-- d-regular, its neighborhood outside the old vertex was forced exactly.
theorem regular_replacement_iff (L : List V) (A : Graph V) (y : V) (s : V → Bool)
    (hn : L.Nodup) (hy : y ∈ L) (hs : symmetric A) (hl : loopless A)
    (d : Nat) (r : regular L A d) : regular L (star A y s) d ↔
    ∀ v, v ≠ y → s v = A y v := by
  constructor
  · intro r' v hv
    have he := regular_star_unique L A y s hn hy hs hl d r r'
    have he' := congrFun (congrFun he y) v
    simpa [star, hv] using he'
  · intro h
    have he : star A y s = A := by
      funext u v
      by_cases hu : u = y
      · subst u
        by_cases hv : v = y
        · subst v; simp [star, hl y]
        · simp [star, hv, h v hv]
      · by_cases hv : v = y
        · subst v; simp [star, hu, h u hu, hs y u]
        · simp [star, hu, hv]
    rw [he]; exact r

-- Two different deletions of old vertices in a fixed one-vertex extension
-- can restore a regular graph only if those old vertices are twins.
theorem extension_replacements_twins (L : List V) (A : Graph V) (y z : V) (s : V → Bool)
    (hn : L.Nodup) (hy : y ∈ L) (hz : z ∈ L) (hs : symmetric A) (hl : loopless A)
    (d : Nat) (r : regular L A d) (hyz : y ≠ z)
    (ry : regular L (star A y s) d) (rz : regular L (star A z s) d) : twins A y z := by
  refine ⟨hyz, ?_⟩
  intro v hvy hvz
  have hy' := (regular_replacement_iff L A y s hn hy hs hl d r).mp ry v hvy
  have hz' := (regular_replacement_iff L A z s hn hz hs hl d r).mp rz v hvz
  exact hy'.symm.trans hz'

-- A list of at least three distinct good vertices has a third vertex
-- distinct from any specified pair.
theorem third_in_list (G : List V) (x y : V) (hn : G.Nodup) (hG : 3 ≤ G.length)
    (hx : x ∈ G) (hy : y ∈ G) (hxy : x ≠ y) :
    ∃ z ∈ G, z ≠ x ∧ z ≠ y := by
  have hy' : y ∈ G.erase x := List.mem_erase_of_ne (Ne.symm hxy) |>.mpr hy
  have hlen : 0 < ((G.erase x).erase y).length := by
    rw [List.length_erase_of_mem hy', List.length_erase_of_mem hx]
    omega
  obtain ⟨z,hz⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp hlen)
  obtain ⟨hzy,hz'⟩ := (hn.erase x).mem_erase_iff.mp hz
  obtain ⟨hzx,hzg⟩ := hn.mem_erase_iff.mp hz'
  exact ⟨z,hzg,hzx,hzy⟩

-- If an irregular graph has at least three good vertices, every pair of
-- good vertices are twins. No isomorphism or transitivity is assumed here.
theorem good_vertices_twins (L G : List V) (A : Graph V) (B : V → V → Bool)
    (hn : L.Nodup) (hGn : G.Nodup) (hG : 3 ≤ G.length)
    (sub : ∀ v ∈ G, v ∈ L) (hs : symmetric A) (hl : loopless A)
    (d : Nat) (P : Bool → Nat → Prop) (gap : codegreeGap P)
    (reg : ∀ v ∈ G, regular L (star A v (B v)) d)
    (pair : ∀ v ∈ G, pairAdmissible L (star A v (B v)) P)
    (irreg : ∃ v, degree L A v ≠ d) :
    ∀ x ∈ G, ∀ y ∈ G, x ≠ y → twins A x y := by
  intro x hx y hy hxy
  obtain ⟨v,hv⟩ := irreg
  have dxy := equal_center_degrees L A x y (B x) (B y) hn (sub x hx) (sub y hy) hs hl d (reg x hx) (reg y hy)
  have anchor : ∃ q, q ≠ x ∧ q ≠ y ∧ degree L A q ≠ d := by
    by_cases dh : degree L A x = d
    · have dhy : degree L A y = d := by omega
      exact ⟨v, by intro e; subst v; exact hv dh, by intro e; subst v; exact hv dhy, hv⟩
    · obtain ⟨z,hz,hzx,hzy⟩ := third_in_list G x y hGn hG hx hy hxy
      have dxz := equal_center_degrees L A x z (B x) (B z) hn (sub x hx) (sub z hz) hs hl d (reg x hx) (reg z hz)
      exact ⟨z,hzx,hzy,by omega⟩
  obtain ⟨q,hqx,hqy,hq⟩ := anchor
  exact forced_twins_gap L A x y q (B x) (B y) hn (sub x hx) (sub y hy) hs hxy hqx hqy d P gap
    (reg x hx) (reg y hy) (pair x hx) (pair y hy) hq

-- Consequently, in a good regular restoration, all other good vertices
-- constitute a single twin class. The exact numerical bound is k-1 ≤ t.
theorem good_vertices_survive (L G : List V) (A : Graph V) (B : V → V → Bool)
    (hn : L.Nodup) (hGn : G.Nodup) (hG : 3 ≤ G.length)
    (sub : ∀ v ∈ G, v ∈ L) (hs : symmetric A) (hl : loopless A)
    (d : Nat) (P : Bool → Nat → Prop) (gap : codegreeGap P)
    (reg : ∀ v ∈ G, regular L (star A v (B v)) d)
    (pair : ∀ v ∈ G, pairAdmissible L (star A v (B v)) P)
    (irreg : ∃ v, degree L A v ≠ d) (z : V) (hz : z ∈ G) :
    ∀ x ∈ G.erase z, ∀ y ∈ G.erase z, x ≠ y → twins (star A z (B z)) x y := by
  intro x hx y hy hxy
  obtain ⟨hxz,hxg⟩ := hGn.mem_erase_iff.mp hx
  obtain ⟨hyz,hyg⟩ := hGn.mem_erase_iff.mp hy
  have htw := good_vertices_twins L G A B hn hGn hG sub hs hl d P gap reg pair irreg x hxg y hyg hxy
  have hdeg := equal_center_degrees L A x y (B x) (B y) hn (sub x hxg) (sub y hyg) hs hl d (reg x hxg) (reg y hyg)
  exact twins_survive L A x y z (B z) hn (sub z hz) hxz hyz d (reg z hz) hdeg htw

-- Encode the maximum twin-class size as a universal bound on nodup cliques
-- of the twin relation. This includes singleton classes.
def twinBound (A : Graph V) (t : Nat) : Prop :=
  ∀ C : List V, C.Nodup → (∀ x ∈ C, ∀ y ∈ C, x ≠ y → twins A x y) → C.length ≤ t

theorem good_count_bound (L G : List V) (A : Graph V) (B : V → V → Bool)
    (hn : L.Nodup) (hGn : G.Nodup) (sub : ∀ v ∈ G, v ∈ L)
    (hs : symmetric A) (hl : loopless A) (d t : Nat) (ht : 1 ≤ t)
    (P : Bool → Nat → Prop) (gap : codegreeGap P)
    (reg : ∀ v ∈ G, regular L (star A v (B v)) d)
    (pair : ∀ v ∈ G, pairAdmissible L (star A v (B v)) P)
    (bound : ∀ v ∈ G, twinBound (star A v (B v)) t)
    (irreg : ∃ v, degree L A v ≠ d) : G.length ≤ t + 1 := by
  by_cases hG : 3 ≤ G.length
  · obtain ⟨z,hz⟩ := List.exists_mem_of_ne_nil G (List.length_pos_iff.mp (by omega))
    have hb := bound z hz (G.erase z) (hGn.erase z)
      (good_vertices_survive L G A B hn hGn hG sub hs hl d P gap reg pair irreg z hz)
    rw [List.length_erase_of_mem hz] at hb
    omega
  · omega

-- The same finite bound applies to old-vertex deletions in a one-vertex
-- extension of a fixed regular graph, without the codegree-gap hypothesis.
theorem extension_old_count_bound (L G : List V) (A : Graph V) (s : V → Bool)
    (hn : L.Nodup) (hGn : G.Nodup) (sub : ∀ v ∈ G, v ∈ L)
    (hs : symmetric A) (hl : loopless A) (d t : Nat) (r : regular L A d)
    (bound : twinBound A t) (good : ∀ v ∈ G, regular L (star A v s) d) : G.length ≤ t := by
  apply bound G hGn
  intro x hx y hy hxy
  exact extension_replacements_twins L A x y s hn (sub x hx) (sub y hy) hs hl d r hxy (good x hx) (good y hy)

-- Literal unlabelled-card interface. A card isomorphism extends to a
-- bijection of the full vertex set by mapping the two deleted vertices.
-- The list permutation is the finite enumeration witness of that bijection.
def relabel (A : Graph V) (pi : V → V) : Graph V := fun u v => A (pi u) (pi v)

def validRelabel (L : List V) (pi : V → V) : Prop :=
  (L.map pi).Perm L ∧ ∀ u v, pi u = pi v → u = v

def graphIso (L : List V) (A H : Graph V) : Prop :=
  ∃ pi : V → V, validRelabel L pi ∧ A = relabel H pi

def cardIso (L : List V) (A H : Graph V) (x y : V) : Prop :=
  ∃ pi : V → V, validRelabel L pi ∧ pi x = y ∧
    ∀ u v, u ≠ x → v ≠ x → A u v = H (pi u) (pi v)

theorem sum_perm (L M : List V) (f : V → Nat) (p : L.Perm M) : sum L f = sum M f := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp only [sum, List.map_cons, List.sum_cons] at ih ⊢; omega
  | swap x y l => simp only [sum, List.map_cons, List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem sum_relabel (L : List V) (pi : V → V) (f : V → Nat) (p : (L.map pi).Perm L) :
    sum L (fun v => f (pi v)) = sum L f := by
  have h := sum_perm (L.map pi) L f p
  simpa [sum, List.map_map, Function.comp_def] using h

theorem relabel_regular (L : List V) (A : Graph V) (pi : V → V) (d : Nat)
    (p : validRelabel L pi) (r : regular L A d) : regular L (relabel A pi) d := by
  intro u
  change sum L (fun v => ind (A (pi u) (pi v))) = d
  rw [sum_relabel L pi (fun v => ind (A (pi u) v)) p.1]
  exact r (pi u)

theorem relabel_admissible (L : List V) (A : Graph V) (pi : V → V) (P : Bool → Nat → Prop)
    (p : validRelabel L pi) (r : pairAdmissible L A P) : pairAdmissible L (relabel A pi) P := by
  intro u v huv
  have hpi : pi u ≠ pi v := by intro h; exact huv (p.2 u v h)
  change P (A (pi u) (pi v)) (sum L (fun w => ind (A (pi u) (pi w) && A (pi v) (pi w))))
  rw [sum_relabel L pi (fun w => ind (A (pi u) w && A (pi v) w)) p.1]
  exact r (pi u) (pi v) hpi

theorem relabel_twinfree (L : List V) (A : Graph V) (pi : V → V)
    (full : ∀ v, v ∈ L) (p : validRelabel L pi) (r : twinFree A) : twinFree (relabel A pi) := by
  intro u v ht
  apply r (pi u) (pi v)
  refine ⟨by intro h; exact ht.1 (p.2 u v h), ?_⟩
  intro w hwu hwv
  have hm : w ∈ L.map pi := p.1.mem_iff.mpr (full w)
  obtain ⟨z,hz,hzw⟩ := List.mem_map.mp hm
  have hzu : z ≠ u := by intro h; subst z; exact hwu hzw.symm
  have hzv : z ≠ v := by intro h; subst z; exact hwv hzw.symm
  have he := ht.2 z hzu hzv
  change A (pi u) (pi z) = A (pi v) (pi z) at he
  rwa [hzw] at he

theorem card_iso_restoration (L : List V) (A H : Graph V) (x y : V)
    (hs : symmetric H) (hl : loopless H) (h : cardIso L A H x y) :
    ∃ pi : V → V, validRelabel L pi ∧ star A x (fun v => H (pi x) (pi v)) = relabel H pi := by
  obtain ⟨pi,hp,_,hc⟩ := h
  refine ⟨pi,hp,?_⟩
  funext u v
  by_cases hu : u = x
  · subst u
    by_cases hv : v = x
    · subst v; simp [star, relabel, hl (pi x)]
    · simp [star, relabel, hv]
  · by_cases hv : v = x
    · subst v; simp [star, relabel, hu, hs (pi x) (pi u)]
    · simp [star, relabel, hu, hv, hc u v hu hv]

-- Fully stated same-order common-card theorem for any finite simple graph.
-- The rival and source can use the same vertex type by arbitrary labelling.
theorem no_three_common_cards_gap (L : List V) (A H : Graph V) (x y z u v w : V)
    (hn : L.Nodup) (full : ∀ t, t ∈ L)
    (hsA : symmetric A) (hlA : loopless A) (hsH : symmetric H) (hlH : loopless H)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (d : Nat) (P : Bool → Nat → Prop) (gap : codegreeGap P)
    (r : regular L H d) (pair : pairAdmissible L H P) (tf : twinFree H)
    (cx : cardIso L A H x u) (cy : cardIso L A H y v) (cz : cardIso L A H z w) :
    graphIso L A H := by
  obtain ⟨pix,hpx,hx⟩ := card_iso_restoration L A H x u hsH hlH cx
  obtain ⟨piy,hpy,hy⟩ := card_iso_restoration L A H y v hsH hlH cy
  obtain ⟨piz,hpz,hz⟩ := card_iso_restoration L A H z w hsH hlH cz
  have rx : regular L (star A x (fun t => H (pix x) (pix t))) d := by rw [hx]; exact relabel_regular L H pix d hpx r
  have ry : regular L (star A y (fun t => H (piy y) (piy t))) d := by rw [hy]; exact relabel_regular L H piy d hpy r
  have rz : regular L (star A z (fun t => H (piz z) (piz t))) d := by rw [hz]; exact relabel_regular L H piz d hpz r
  have px : pairAdmissible L (star A x (fun t => H (pix x) (pix t))) P := by rw [hx]; exact relabel_admissible L H pix P hpx pair
  have py : pairAdmissible L (star A y (fun t => H (piy y) (piy t))) P := by rw [hy]; exact relabel_admissible L H piy P hpy pair
  have tz : twinFree (star A z (fun t => H (piz z) (piz t))) := by rw [hz]; exact relabel_twinfree L H piz full hpz tf
  obtain ⟨_,he⟩ := three_restorations_unique_gap L A x y z _ _ _ hn (full x) (full y) (full z)
    hsA hlA hxy hxz hyz d P gap rx ry rz px py tz
  exact ⟨pix,hpx,he.symm.trans hx⟩

-- Strongly regular primitive parameters give the literal three-card result.
theorem no_three_common_cards_srg (L : List V) (A H : Graph V) (x y z u v w : V)
    (hn : L.Nodup) (full : ∀ t, t ∈ L)
    (hsA : symmetric A) (hlA : loopless A) (hsH : symmetric H) (hlH : loopless H)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (d a b : Nat) (r : regular L H d) (pair : pairRegular L H a b)
    (ha : a+1 < d) (hb : b < d)
    (cx : cardIso L A H x u) (cy : cardIso L A H y v) (cz : cardIso L A H z w) :
    graphIso L A H :=
  no_three_common_cards_gap L A H x y z u v w hn full hsA hlA hsH hlH hxy hxz hyz d
    (fun e k => k = if e then a else b)
    (by intro e m n hm hnn _ _; exact hm.trans hnn.symm) r pair
    (pair_regular_twinfree L H d a b hn full hsH hlH r pair ha hb) cx cy cz

#print axioms sum_change_one
#print axioms degree_change
#print axioms common_change
#print axioms regular_star_unique
#print axioms total_change
#print axioms equal_center_degrees
#print axioms high_anchor
#print axioms low_anchor
#print axioms forced_twins_gap
#print axioms forced_twins
#print axioms twins_survive
#print axioms three_restorations_unique_gap
#print axioms three_restorations_unique
#print axioms twin_common
#print axioms pair_regular_twinfree
#print axioms regular_replacement_iff
#print axioms extension_replacements_twins
#print axioms third_in_list
#print axioms good_vertices_twins
#print axioms good_vertices_survive
#print axioms good_count_bound
#print axioms extension_old_count_bound
#print axioms card_iso_restoration
#print axioms no_three_common_cards_gap
#print axioms no_three_common_cards_srg
end RegularRestoration65
