import Std

/-! Agent 11: arithmetic, odd-orbit lower bound and explicit modular matching
for the sharp metric regular-factor envelope.  No finite-order hypothesis. -/
namespace CycleFactorAgent11

abbrev Edge := Nat × Nat

def ns {A : Type} (f : A → Nat) (xs : List A) : Nat := (xs.map f).sum

def zs {A : Type} (f : A → Int) (xs : List A) : Int := (xs.map f).sum

theorem ns_cons {A : Type} (f : A → Nat) (x : A) (xs : List A) :
    ns f (x :: xs) = f x + ns f xs := rfl

theorem ns_append {A : Type} (f : A → Nat) (a b : List A) :
    ns f (a ++ b) = ns f a + ns f b := by
  simp [ns, List.sum_append]

theorem ns_add {A : Type} (f h : A → Nat) (xs : List A) :
    ns (fun x => f x + h x) xs = ns f xs + ns h xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [ns_cons, ih]; omega

theorem ns_const {A : Type} (a : Nat) (xs : List A) :
    ns (fun _ => a) xs = xs.length * a := by
  induction xs with
  | nil => simp [ns]
  | cons x xs ih => simp only [ns_cons, ih, List.length_cons, Nat.add_mul, Nat.one_mul]; omega

theorem ns_mono {A : Type} (f h : A → Nat) (xs : List A)
    (H : ∀ x, x ∈ xs → f x ≤ h x) : ns f xs ≤ ns h xs := by
  induction xs with
  | nil => simp [ns]
  | cons x xs ih =>
    have hx := H x (by simp)
    have hxs := ih (fun y hy => H y (by simp [hy]))
    simp only [ns_cons]; omega

theorem ns_swap {A B : Type} (f : A → B → Nat) (xs : List A) (ys : List B) :
    ns (fun x => ns (f x) ys) xs = ns (fun y => ns (fun x => f x y) xs) ys := by
  induction xs with
  | nil =>
    change 0 = ns (fun _ => 0) ys
    rw [ns_const, Nat.mul_zero]
  | cons x xs ih =>
    simp only [ns_cons, ih]
    rw [← ns_add]

def indicator (a b : Nat) : Nat := if a = b then 1 else 0

theorem sum_indicator_range (c g : Nat) :
    ns (indicator c) (List.range g) = if c < g then 1 else 0 := by
  induction g with
  | zero => simp [ns]
  | succ g ih =>
    rw [List.range_succ, ns_append, ih]
    simp only [ns, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
    unfold indicator
    by_cases h : c = g <;> by_cases h' : c < g <;> simp [h, h'] <;> omega

def inc (cls : Nat → Nat) (c : Nat) (e : Edge) : Nat :=
    indicator (cls e.1) c + indicator (cls e.2) c

def incid (cls : Nat → Nat) (c : Nat) (E : List Edge) : Nat := ns (inc cls c) E

theorem sum_incidence (cls : Nat → Nat) (g : Nat) (E : List Edge)
    (hb : ∀ e, e ∈ E → cls e.1 < g ∧ cls e.2 < g) :
    ns (fun c => incid cls c E) (List.range g) = 2 * E.length := by
  unfold incid
  rw [ns_swap]
  have he : ∀ e, e ∈ E → ns (fun c => inc cls c e) (List.range g) = 2 := by
    intro e he
    unfold inc
    rw [ns_add, sum_indicator_range, sum_indicator_range]
    simp [(hb e he).1, (hb e he).2]
  unfold ns at *
  rw [show List.map (fun e => (List.map (fun c => inc cls c e) (List.range g)).sum) E =
      List.map (fun _ => 2) E from List.map_inj_left.mpr he]
  simpa [ns, Nat.mul_comm] using ns_const 2 E

theorem internal_even (cls : Nat → Nat) (c : Nat) (E : List Edge)
    (h : ∀ e, e ∈ E → cls e.1 = cls e.2) : incid cls c E % 2 = 0 := by
  induction E with
  | nil => rfl
  | cons e es ih =>
    have h0 := h e (by simp)
    have h1 := ih (fun e he => h e (by simp [he]))
    unfold incid at *
    rw [ns_cons]
    change (inc cls c e + ns (inc cls c) es) % 2 = 0
    have he : inc cls c e = 2 * indicator (cls e.2) c := by simp [inc, h0, Nat.two_mul]
    rw [he]
    omega

-- A = missing near edges, B = selected long edges, Z = selected step-k
-- edges, K = retained near edges.  Their incidences are literal endpoint
-- counts in each residue orbit, not edge counts modulo an ordering.
theorem odd_orbit_defects (cls : Nat → Nat) (g : Nat) (A B Z K : List Edge)
    (ha : ∀ e, e ∈ A → cls e.1 < g ∧ cls e.2 < g)
    (hb : ∀ e, e ∈ B → cls e.1 < g ∧ cls e.2 < g)
    (hz : ∀ e, e ∈ Z → cls e.1 = cls e.2)
    (hne : ∀ c, c < g → (incid cls c K + incid cls c A) % 2 = 0)
    (hodd : ∀ c, c < g → (incid cls c K + incid cls c Z + incid cls c B) % 2 = 1) :
    g ≤ 2 * (A.length + B.length) := by
  have h : ∀ c, c ∈ List.range g → 1 ≤ incid cls c A + incid cls c B := by
    intro c hc
    have hc' := List.mem_range.mp hc
    have h1 := hne c hc'
    have h2 := hodd c hc'
    have h3 := internal_even cls c Z hz
    omega
  have H := ns_mono (fun _ => 1) (fun c => incid cls c A + incid cls c B) (List.range g) h
  rw [ns_const, List.length_range, Nat.mul_one, ns_add, sum_incidence cls g A ha,
    sum_incidence cls g B hb] at H
  omega

-- Cost decomposition for the omitted and long edges.  The identity is
-- over signed integers, so it never relies on truncated Nat subtraction.
theorem zs_append {A : Type} (f : A → Int) (a b : List A) :
    zs f (a ++ b) = zs f a + zs f b := by
  simp [zs, List.sum_append]

theorem zs_shift {A : Type} (f : A → Int) (k : Int) (l : List A) :
    zs f l = zs (fun x => f x - k) l + k * (l.length : Int) := by
  induction l with
  | nil => simp [zs]
  | cons x xs ih =>
    simp only [zs, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ] at *
    rw [ih, Int.mul_add]
    omega

theorem zs_ge_length {A : Type} (f : A → Int) (l : List A)
    (h : ∀ x, x ∈ l → 1 ≤ f x) : (l.length : Int) ≤ zs f l := by
  induction l with
  | nil => simp [zs]
  | cons x xs ih =>
    have h1 := h x (by simp)
    have h2 := ih (fun y hy => h y (by simp [hy]))
    simp only [zs, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ] at *
    omega

theorem zs_neg {A : Type} (f : A → Int) (l : List A) :
    zs (fun x => -f x) l = -zs f l := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    simp only [zs, List.map_cons, List.sum_cons] at *
    omega

theorem zs_zero {A : Type} (f : A → Int) (l : List A)
    (h : ∀ x, x ∈ l → f x = 0) : zs f l = 0 := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    have h1 := h x (by simp)
    have h2 := ih (fun y hy => h y (by simp [hy]))
    simp [zs, h1, show (List.map f xs).sum = 0 from h2]

theorem signed_cost_identity (w : Edge → Int) (k : Int) (A B Z K : List Edge)
    (hZ : ∀ e, e ∈ Z → w e = k) :
    zs w (K ++ Z ++ B) = zs (fun e => w e - k) (K ++ A) +
      k * ((K ++ Z ++ B).length : Int) +
      zs (fun e => k - w e) A + zs (fun e => w e - k) B := by
  have hz := zs_zero (fun e => w e - k) Z (fun e he => by rw [hZ e he]; omega)
  have ha := zs_neg (fun e => w e - k) A
  have ha' : zs (fun e => k - w e) A = -zs (fun e => w e - k) A := by
    rw [← ha]
    unfold zs
    congr 1
    apply List.map_inj_left.mpr
    intro e _
    omega
  rw [zs_shift w k (K ++ Z ++ B)]
  simp only [zs_append, hz, ha']
  omega

theorem odd_cost_defect (w : Edge → Int) (k : Int) (cls : Nat → Nat)
    (g : Nat) (A B Z K : List Edge)
    (hA : ∀ e, e ∈ A → w e < k)
    (hB : ∀ e, e ∈ B → k < w e)
    (hZ : ∀ e, e ∈ Z → w e = k)
    (ha : ∀ e, e ∈ A → cls e.1 < g ∧ cls e.2 < g)
    (hb : ∀ e, e ∈ B → cls e.1 < g ∧ cls e.2 < g)
    (hz : ∀ e, e ∈ Z → cls e.1 = cls e.2)
    (hne : ∀ c, c < g → (incid cls c K + incid cls c A) % 2 = 0)
    (hodd : ∀ c, c < g → (incid cls c K + incid cls c Z + incid cls c B) % 2 = 1) :
    2 * (zs w (K ++ Z ++ B) - zs (fun e => w e - k) (K ++ A) -
      k * ((K ++ Z ++ B).length : Int)) ≥ (g : Int) := by
  rw [signed_cost_identity w k A B Z K hZ]
  have h1 := zs_ge_length (fun e => k - w e) A (fun e he => by have := hA e he; omega)
  have h2 := zs_ge_length (fun e => w e - k) B (fun e he => by have := hB e he; omega)
  have h3 := odd_orbit_defects cls g A B Z K ha hb hz hne hodd
  omega

-- Exact cyclic distance and modular step; the endpoint pair can be
-- antipodal.  This uses actual labels 0,...,n-1.
def dist (n u v : Nat) : Nat := min (v - u + (u - v)) (n - (v - u + (u - v)))

theorem dist_symm (n u v : Nat) : dist n u v = dist n v u := by
  unfold dist
  rw [Nat.add_comm (v-u) (u-v)]

theorem dist_forward (n u s : Nat) (hu : u < n) (hs : 2*s ≤ n) :
    dist n u ((u+s)%n) = s := by
  unfold dist
  by_cases h : u+s < n
  · rw [Nat.mod_eq_of_lt h]
    omega
  · have hlt : u+s-n < n := by omega
    have hm : (u+s)%n = u+s-n := by
      rw [Nat.mod_eq_sub_mod (by omega : n ≤ u+s), Nat.mod_eq_of_lt hlt]
    rw [hm]
    omega

theorem step_class (g ell a u : Nat) (_hg : 0 < g) :
    ((u + g*a) % (g*ell)) % g = u % g := by
  rw [Nat.mod_mul_right_mod, Nat.add_mul_mod_self_left]

-- Coordinates for the orbit indexed by residue c; i is its step number.
-- Shift = 1 for the odd member of an odd-cycle pair, otherwise 0.
def chart (g ell a c i shift : Nat) : Nat := (c + (g*a)*(i+shift)) % (g*ell)

theorem chart_residue (g ell a c i shift : Nat) (hc : c < g) :
    chart g ell a c i shift % g = c := by
  unfold chart
  rw [Nat.mod_mul_right_mod, Nat.mul_assoc, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hc]

theorem chart_next (g ell a c i shift : Nat) :
    chart g ell a c (i+1) shift = (chart g ell a c i shift + g*a) % (g*ell) := by
  unfold chart
  rw [Nat.mod_add_mod]
  congr 1
  rw [show i+1+shift = (i+shift)+1 by omega, Nat.mul_add, Nat.mul_one]
  omega

-- Multiplication by a is injective on the ell residues when coprime.
theorem shifted_mul_mod_inj (ell a i j shift : Nat) (hi : i < ell) (hj : j < ell)
    (hp : ell.Coprime a) (he : a*(i+shift) % ell = a*(j+shift) % ell) : i = j := by
  obtain ⟨q1, q2, hq⟩ := Nat.mod_eq_mod_iff.mp he
  simp only [Nat.mul_add] at hq
  by_cases h : j ≤ i
  · have hd : ell ∣ a*(i-j) := by
      rw [Nat.mul_sub]
      have eq : a*i-a*j = q2*ell-q1*ell := by omega
      rw [eq]
      exact Nat.dvd_sub (Nat.dvd_mul_left ell _) (Nat.dvd_mul_left ell _)
    have hh := hp.dvd_of_dvd_mul_left hd
    have := Nat.eq_zero_of_dvd_of_lt hh (by omega : i-j < ell)
    omega
  · have hd : ell ∣ a*(j-i) := by
      rw [Nat.mul_sub]
      have eq : a*j-a*i = q1*ell-q2*ell := by omega
      rw [eq]
      exact Nat.dvd_sub (Nat.dvd_mul_left ell _) (Nat.dvd_mul_left ell _)
    have hh := hp.dvd_of_dvd_mul_left hd
    have := Nat.eq_zero_of_dvd_of_lt hh (by omega : j-i < ell)
    omega

theorem nodup_map_on {A B : Type} (f : A → B) (l : List A) (hn : l.Nodup)
    (hi : ∀ a b, a ∈ l → b ∈ l → f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro h
      obtain ⟨y, hy, he⟩ := List.mem_map.mp h
      have hh := hi y x (by simp [hy]) (by simp) he
      exact hn.1 (hh ▸ hy)
    · exact ih hn.2 (fun a b ha hb he => hi a b (by simp [ha]) (by simp [hb]) he)

theorem shifted_mul_mod_surj (ell a shift y : Nat) (hy : y < ell)
    (hp : ell.Coprime a) : ∃ i < ell, a*(i+shift) % ell = y := by
  classical
  let f := fun i : Nat => a*(i+shift) % ell
  let l := (List.range ell).map f
  have hn : l.Nodup := nodup_map_on f (List.range ell) (List.nodup_range) (fun i j hi hj he =>
    shifted_mul_mod_inj ell a i j shift (List.mem_range.mp hi) (List.mem_range.mp hj) hp he)
  have sub : l ⊆ List.range ell := by
    intro x hx
    obtain ⟨i, _, he⟩ := List.mem_map.mp hx
    rw [← he]
    exact List.mem_range.mpr (Nat.mod_lt _ (by omega))
  apply Classical.byContradiction
  intro h
  have hnot : y ∉ l := by
    intro hh
    obtain ⟨i, hi, he⟩ := List.mem_map.mp hh
    exact h ⟨i, List.mem_range.mp hi, he⟩
  have hnd : (y :: l).Nodup := List.nodup_cons.mpr ⟨hnot, hn⟩
  have hsub : y :: l ⊆ List.range ell := by
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · rw [hx]; exact List.mem_range.mpr hy
    · exact sub hx
  have hh := List.Nodup.length_le_of_subset hnd hsub
  simp [l] at hh
  omega

theorem chart_formula (g ell a c i shift : Nat) (_hg : 0 < g) (he : 0 < ell) (hc : c < g) :
    chart g ell a c i shift = c + g*(a*(i+shift) % ell) := by
  let p := a*(i+shift)
  let r := p % ell
  let q := p / ell
  have hp : p = r + ell*q := (Nat.mod_add_div p ell).symm
  have hr : r < ell := Nat.mod_lt p he
  have hlt : c + g*r < g*ell := by
    have hh := Nat.mul_le_mul_left g (show r+1 ≤ ell by omega)
    rw [Nat.mul_add, Nat.mul_one] at hh
    omega
  change (c + (g*a)*(i+shift)) % (g*ell) = c+g*r
  rw [Nat.mul_assoc]
  change (c + g*p) % (g*ell) = c+g*r
  rw [hp, Nat.mul_add, ← Nat.mul_assoc g ell q, ← Nat.add_assoc]
  rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt]

theorem chart_bound (g ell a c i shift : Nat) (hg : 0 < g) (he : 0 < ell) :
    chart g ell a c i shift < g*ell := Nat.mod_lt _ (Nat.mul_pos hg he)

theorem chart_inj (g ell a c d i j : Nat) (shift : Nat → Nat)
    (hg : 0 < g) (he : 0 < ell) (hc : c < g) (hd : d < g)
    (hi : i < ell) (hj : j < ell) (hp : ell.Coprime a)
    (h : chart g ell a c i (shift c) = chart g ell a d j (shift d)) : c = d ∧ i = j := by
  have hh := congrArg (fun x => x % g) h
  rw [chart_residue g ell a c i (shift c) hc, chart_residue g ell a d j (shift d) hd] at hh
  subst d
  refine ⟨rfl, ?_⟩
  rw [chart_formula g ell a c i (shift c) hg he hc,
      chart_formula g ell a c j (shift c) hg he hc] at h
  have hm : g*(a*(i+shift c)%ell) = g*(a*(j+shift c)%ell) := by omega
  exact shifted_mul_mod_inj ell a i j (shift c) hi hj hp (Nat.mul_left_cancel hg hm)

theorem chart_surj (g ell a x : Nat) (shift : Nat → Nat)
    (hg : 0 < g) (he : 0 < ell) (hx : x < g*ell) (hp : ell.Coprime a) :
    ∃ c < g, ∃ i < ell, chart g ell a c i (shift c) = x := by
  let c := x % g
  let y := x / g
  have hc : c < g := Nat.mod_lt x hg
  have hsum : c + g*y = x := Nat.mod_add_div x g
  have hy : y < ell := by
    apply Classical.byContradiction
    intro h
    have hh := Nat.mul_le_mul_left g (show ell ≤ y by omega)
    omega
  obtain ⟨i, hi, hmod⟩ := shifted_mul_mod_surj ell a (shift c) y hy hp
  refine ⟨c, hc, i, hi, ?_⟩
  rw [chart_formula g ell a c i (shift c) hg he hc, hmod, hsum]

-- If ell is even, pair successive indices.  If ell is odd, pair roots
-- across successive residue classes (the number of classes is even),
-- and pair the remaining even path inside each class.
def toggle (i : Nat) : Nat := if i % 2 = 0 then i+1 else i-1

def pshift (ell c : Nat) : Nat := if ell % 2 = 0 then 0 else c%2

def partner (ell c i : Nat) : Nat × Nat :=
    if ell % 2 = 0 then (c, toggle i)
    else if i = 0 then (toggle c, 0) else (c, if i % 2 = 1 then i+1 else i-1)

theorem toggle_valid (m i : Nat) (hm : m%2 = 0) (hi : i<m) :
    toggle i < m ∧ toggle i ≠ i ∧ toggle (toggle i) = i := by
  unfold toggle
  by_cases h : i%2 = 0
  · have h' : (i+1)%2 ≠ 0 := by omega
    simp [h,h']; omega
  · have h' : (i-1)%2 = 0 := by omega
    simp [h,h']; omega

theorem partner_valid (g ell c i : Nat) (hc : c<g) (hi : i<ell)
    (hpar : ell%2 = 1 → g%2 = 0) :
    let p := partner ell c i
    p.1 < g ∧ p.2 < ell ∧ p ≠ (c,i) ∧ partner ell p.1 p.2 = (c,i) := by
  unfold partner
  by_cases h : ell%2 = 0
  · obtain ⟨hb, hn, hv⟩ := toggle_valid ell i h hi
    simp [h, hc, hb, hn, hv]
  · have hg := hpar (by omega)
    by_cases hz : i = 0
    · subst i
      obtain ⟨hb, hn, hv⟩ := toggle_valid g c hg hc
      simp [h, hb, hn, hv, hi]
    · by_cases hp : i%2 = 1
      · have hb : i+1 < ell := by omega
        have hp' : (i+1)%2 ≠ 1 := by omega
        simp [h, hz, hp, hb, hc, hp']
      · have hb : i-1 < ell := by omega
        have hn : i-1 ≠ 0 := by omega
        have hp' : (i-1)%2 = 1 := by omega
        have hv : i-1+1 = i := by omega
        have hd : i-1 ≠ i := by omega
        simp [h, hz, hp, hb, hc, hn, hp', hv, hd]

theorem chart_partner_distance (g ell a c i : Nat)
    (hg : 0 < g) (he : 0 < ell) (_hc : c<g) (_hi : i<ell)
    (_hk : 0 < g*a) (hs : 2*(g*a) ≤ g*ell)
    (_hpar : ell%2 = 1 → g%2 = 0)
    (hs' : ell%2 = 1 → 2*(g*a+1) ≤ g*ell) :
    let p := partner ell c i
    dist (g*ell) (chart g ell a c i (pshift ell c))
      (chart g ell a p.1 p.2 (pshift ell p.1)) =
        if ell%2 = 1 ∧ i=0 then g*a+1 else g*a := by
  by_cases h : ell%2 = 0
  · simp [partner, h, pshift, toggle]
    by_cases hp : i%2 = 0
    · simp [hp]
      rw [chart_next]
      exact dist_forward _ _ _ (chart_bound g ell a c i 0 hg he) hs
    · have hv : i-1+1 = i := by omega
      simp [hp]
      have heq : chart g ell a c i 0 = (chart g ell a c (i-1) 0 + g*a) % (g*ell) := by
        rw [← chart_next, hv]
      rw [dist_symm, heq]
      exact dist_forward _ _ _ (chart_bound g ell a c (i-1) 0 hg he) hs
  · have h' : ell%2 = 1 := by omega
    have hs2 := hs' h'
    by_cases hz : i=0
    · subst i
      simp [partner, pshift, h', toggle]
      by_cases hp : c%2=0
      · have hp' : (c+1)%2=1 := by omega
        simp [hp, hp', chart]
        rw [show c+1+g*a = c+(g*a+1) by omega, ← Nat.mod_add_mod]
        exact dist_forward _ _ _ (Nat.mod_lt _ (Nat.mul_pos hg he)) hs2
      · have hp' : (c-1)%2=0 := by omega
        have hp1 : c%2=1 := by omega
        simp [hp1, hp', chart]
        rw [dist_symm, show c+g*a = (c-1)+(g*a+1) by omega, ← Nat.mod_add_mod]
        exact dist_forward _ _ _ (Nat.mod_lt _ (Nat.mul_pos hg he)) hs2
    · simp [partner, pshift, h', hz]
      by_cases hp : i%2=1
      · simp [hp]
        rw [chart_next]
        exact dist_forward _ _ _ (chart_bound g ell a c i (c%2) hg he) hs
      · simp [hp]
        have hv : chart g ell a c i (c%2) = (chart g ell a c (i-1) (c%2)+g*a)%(g*ell) := by
          rw [← chart_next, show i-1+1=i by omega]
        rw [dist_symm, hv]
        exact dist_forward _ _ _ (chart_bound g ell a c (i-1) (c%2) hg he) hs

-- Literal finite simple graphs: every edge is an increasing pair of
-- vertices in [0,n), and the list has no duplicate edges.
def graph (n : Nat) (E : List Edge) : Prop :=
    E.Nodup ∧ ∀ e, e ∈ E → e.1 < e.2 ∧ e.2 < n

def deg (v : Nat) (E : List Edge) : Nat := incid id v E

def factor (n r : Nat) (E : List Edge) : Prop :=
    graph n E ∧ ∀ v, v < n → deg v E = r

def cost (n : Nat) (E : List Edge) : Nat := ns (fun e => dist n e.1 e.2) E

theorem ns_congr {A : Type} (f h : A → Nat) (l : List A)
    (H : ∀ x, x ∈ l → f x = h x) : ns f l = ns h l := by
  unfold ns
  rw [List.map_inj_left.mpr H]

theorem ns_map {A B : Type} (f : A → B) (h : B → Nat) (l : List A) :
    ns h (l.map f) = ns (fun x => h (f x)) l := by simp [ns, List.map_map, Function.comp_def]

theorem ns_perm {A : Type} (f : A → Nat) {a b : List A} (h : a.Perm b) : ns f a = ns f b := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [ns_cons, ih]
  | swap _ _ _ => simp only [ns_cons]; omega
  | trans _ _ h1 h2 => exact h1.trans h2

theorem zs_perm {A : Type} (f : A → Int) {a b : List A} (h : a.Perm b) : zs f a = zs f b := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [zs, List.map_cons, List.sum_cons] at *; rw [ih]
  | swap _ _ _ => simp only [zs, List.map_cons, List.sum_cons]; omega
  | trans _ _ h1 h2 => exact h1.trans h2

theorem ns_zs {A : Type} (f : A → Nat) (l : List A) :
    zs (fun x => (f x : Int)) l = (ns f l : Int) := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [ns, zs, List.map_cons, List.sum_cons, Int.natCast_add] at *; rw [ih]

theorem degree_append (v : Nat) (E F : List Edge) : deg v (E++F) = deg v E + deg v F := by
  unfold deg incid
  exact ns_append _ _ _

theorem factor_count (n r : Nat) (E : List Edge) (h : factor n r E) :
    2 * E.length = n*r := by
  have hh := sum_incidence id n E (fun e he => by have hh := h.1.2 e he; exact ⟨by change e.1 < n; omega, hh.2⟩)
  change ns (fun v => deg v E) (List.range n) = 2*E.length at hh
  rw [ns_congr (fun v => deg v E) (fun _ => r) (List.range n) (fun v hv => h.2 v (List.mem_range.mp hv)),
    ns_const, List.length_range] at hh
  exact hh.symm

def canon (u v : Nat) : Edge := (min u v, max u v)

theorem canon_cases (u v : Nat) : canon u v = (u,v) ∨ canon u v = (v,u) := by
  unfold canon
  by_cases h : u≤v <;> simp [Nat.min_def, Nat.max_def, h]

theorem canon_dist (n u v : Nat) : dist n (canon u v).1 (canon u v).2 = dist n u v := by
  rcases canon_cases u v with h | h <;> rw [h]
  exact dist_symm n v u

theorem canon_good (n u v : Nat) (hu : u<n) (hv : v<n) (hne : u≠v) :
    (canon u v).1 < (canon u v).2 ∧ (canon u v).2 < n := by
  unfold canon
  by_cases h : u≤v <;> simp [Nat.min_def, Nat.max_def, h] <;> omega

theorem canon_eq (u v x y : Nat) (h : canon u v = canon x y) :
    (u=x ∧ v=y) ∨ (u=y ∧ v=x) := by
  rcases canon_cases u v with h1 | h1 <;> rcases canon_cases x y with h2 | h2 <;>
    rw [h1,h2] at h <;> simp at h <;> omega

theorem canon_inc (v x y : Nat) : inc id v (canon x y) = indicator x v + indicator y v := by
  rcases canon_cases x y with h | h <;> rw [h] <;> simp [inc, Nat.add_comm]

def rot (n s u : Nat) : Nat := (u+s)%n

theorem rot_bound (n s u : Nat) (hn : 0<n) : rot n s u < n := Nat.mod_lt _ hn

theorem rot_piecewise (n s u : Nat) (hu : u<n) (hs : s<n) :
    rot n s u = if u+s<n then u+s else u+s-n := by
  unfold rot
  by_cases h : u+s<n
  · simp [h, Nat.mod_eq_of_lt h]
  · have hh : u+s-n<n := by omega
    simp only [h, ↓reduceIte]
    rw [Nat.mod_eq_sub_mod (by omega : n≤u+s), Nat.mod_eq_of_lt hh]

theorem rot_inj (n s u v : Nat) (hu : u<n) (hv : v<n) (hs : s<n)
    (h : rot n s u = rot n s v) : u=v := by
  rw [rot_piecewise n s u hu hs, rot_piecewise n s v hv hs] at h
  split at h <;> split at h <;> omega

theorem rot_prev (n s v : Nat) (hv : v<n) (_hs : 0<s) (hsn : s<n) :
    rot n s (rot n (n-s) v) = v := by
  unfold rot
  rw [Nat.mod_add_mod, show v+(n-s)+s=v+n by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hv]

theorem indicator_symm (a b : Nat) : indicator a b = indicator b a := by
  unfold indicator
  by_cases h : a=b
  · simp [h]
  · simp [h, Ne.symm h]

theorem sum_indicator_range' (c n : Nat) (hc : c<n) :
    ns (fun x => indicator x c) (List.range n) = 1 := by
  rw [ns_congr _ (indicator c) _ (fun x _ => indicator_symm x c), sum_indicator_range]
  simp [hc]

theorem rotated_indicator (n s v : Nat) (hv : v<n) (hs : 0<s) (hsn : s<n) :
    ns (fun u => indicator (rot n s u) v) (List.range n) = 1 := by
  let p := rot n (n-s) v
  have hp : p<n := rot_bound n _ _ (by omega)
  have he : rot n s p=v := rot_prev n s v hv hs hsn
  rw [ns_congr _ (fun u => indicator u p) _ (fun u hu => by
    have hu' := List.mem_range.mp hu
    unfold indicator
    by_cases h : u=p
    · simp [h, he]
    · have h' : rot n s u ≠ v := by
        intro hh
        exact h (rot_inj n s u p hu' hp hsn (hh.trans he.symm))
      simp [h, h']), sum_indicator_range' p n hp]

def stepEdges (n s : Nat) : List Edge := (List.range n).map (fun u => canon u (rot n s u))

theorem step_length (n s : Nat) : (stepEdges n s).length=n := by simp [stepEdges]

theorem step_cost (n s : Nat) (hs : 2*s≤n) : cost n (stepEdges n s)=n*s := by
  unfold cost stepEdges
  rw [ns_map, ns_congr _ (fun _ => s) _ (fun u hu => by
      rw [canon_dist]; exact dist_forward n u s (List.mem_range.mp hu) hs), ns_const, List.length_range]

theorem step_deg (n s v : Nat) (hv : v<n) (hs : 0<s) (hsn : s<n) :
    deg v (stepEdges n s) = 2 := by
  unfold deg incid stepEdges
  rw [ns_map, ns_congr _ (fun u => indicator u v + indicator (rot n s u) v) _ (fun u _ => canon_inc v u _),
    ns_add, sum_indicator_range' v n hv, rotated_indicator n s v hv hs hsn]

theorem step_mem (n s : Nat) (e : Edge) (he : e ∈ stepEdges n s) (hs : 2*s≤n) :
    dist n e.1 e.2 = s := by
  obtain ⟨u, hu, heq⟩ := List.mem_map.mp he
  rw [← heq, canon_dist]
  exact dist_forward n u s (List.mem_range.mp hu) hs

theorem step_graph (n s : Nat) (hs : 0<s) (hsn : 2*s<n) : graph n (stepEdges n s) := by
  constructor
  · apply nodup_map_on _ _ List.nodup_range
    intro u v hu hv he
    have hu' := List.mem_range.mp hu
    have hv' := List.mem_range.mp hv
    rcases canon_eq _ _ _ _ he with h | h
    · exact h.1
    · have hh : rot n s (rot n s u) = u := by rw [h.2, ← h.1]
      unfold rot at hh
      rw [Nat.mod_add_mod, show u+s+s=u+2*s by omega] at hh
      have hrot := rot_piecewise n (2*s) u hu' hsn
      unfold rot at hrot
      rw [hrot] at hh
      split at hh <;> omega
  · intro e he
    obtain ⟨u, hu, heq⟩ := List.mem_map.mp he
    rw [← heq]
    have hu' := List.mem_range.mp hu
    have hv := rot_bound n s u (by omega)
    have hne : u≠rot n s u := by
      intro h
      have hdist := dist_forward n u s hu' (by omega)
      change dist n u (rot n s u) = s at hdist
      rw [← h] at hdist
      simp [dist] at hdist
      omega
    exact canon_good n u _ hu' hv hne

-- All increasing pairs of length s < n/2 occur in stepEdges.
theorem step_complete (n s u v : Nat) (huv : u<v) (hv : v<n) (hs : 0<s)
    (_hsn : 2*s<n) (h : dist n u v=s) : (u,v) ∈ stepEdges n s := by
  have hu : u<n := by omega
  have hcase : v-u=s ∨ n-(v-u)=s := by
    unfold dist at h
    have h0 : u-v=0 := by omega
    rw [h0, Nat.add_zero, Nat.min_def] at h
    split at h <;> omega
  unfold stepEdges
  rcases hcase with h0 | h0
  · apply List.mem_map.mpr
    refine ⟨u, List.mem_range.mpr hu, ?_⟩
    have heq : rot n s u = v := by unfold rot; rw [show u+s=v by omega, Nat.mod_eq_of_lt hv]
    rw [heq]
    simp [canon, Nat.le_of_lt huv]
  · apply List.mem_map.mpr
    refine ⟨v, List.mem_range.mpr hv, ?_⟩
    have heq : rot n s v = u := by
      unfold rot
      rw [show v+s=u+n by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hu]
    rw [heq]
    simp [canon, Nat.min_def, Nat.max_def, show ¬v≤u by omega]

def near (n : Nat) : Nat → List Edge
  | 0 => []
  | t+1 => stepEdges n (t+1) ++ near n t

theorem near_length (n t : Nat) : (near n t).length=n*t := by
  induction t with
  | zero => simp [near]
  | succ t ih => simp only [near, List.length_append, step_length, ih, Nat.mul_succ]; omega

theorem near_cost (n t : Nat) (ht : 2*t<n) : 2*cost n (near n t)=n*t*(t+1) := by
  induction t with
  | zero => simp [near, cost, ns]
  | succ t ih =>
    unfold cost at *
    rw [near, ns_append]
    have h := step_cost n (t+1) (by omega)
    unfold cost at h
    rw [h]
    have h0 := ih (by omega)
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one] at *
    omega

theorem near_deg (n t v : Nat) (hv : v<n) (ht : 2*t<n) : deg v (near n t)=2*t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [near, degree_append, step_deg n (t+1) v hv (by omega) (by omega), ih (by omega)]
    omega

theorem near_mem_length (n t : Nat) (e : Edge) (he : e∈near n t) (ht : 2*t<n) :
    0<dist n e.1 e.2 ∧ dist n e.1 e.2≤t := by
  induction t with
  | zero => simp [near] at he
  | succ t ih =>
    rw [near, List.mem_append] at he
    rcases he with he | he
    · rw [step_mem n (t+1) e he (by omega)]; omega
    · have hh := ih he (by omega); omega

theorem near_graph (n t : Nat) (ht : 2*t<n) : graph n (near n t) := by
  induction t with
  | zero => simp [graph, near]
  | succ t ih =>
    have h1 := step_graph n (t+1) (by omega) ht
    have h2 := ih (by omega)
    rw [near]
    constructor
    · rw [List.nodup_append]
      refine ⟨h1.1,h2.1,?_⟩
      intro e he f hf h
      subst f
      have hh := step_mem n (t+1) e he (by omega)
      have hh' := near_mem_length n t e hf (by omega)
      omega
    · intro e he
      rcases List.mem_append.mp he with he | he
      · exact h1.2 e he
      · exact h2.2 e he

theorem near_complete (n t u v : Nat) (huv : u<v) (hv : v<n) (ht : 2*t<n)
    (hd : dist n u v≤t) : (u,v)∈near n t := by
  have hp : 0<dist n u v := by unfold dist; omega
  induction t with
  | zero => omega
  | succ t ih =>
    rw [near, List.mem_append]
    by_cases h : dist n u v = t+1
    · exact Or.inl (step_complete n (t+1) u v huv hv (by omega) ht h)
    · exact Or.inr (ih (by omega) (by omega))

-- Partition a literal factor into retained short, exact-threshold, and
-- long edges.  Missing short edges are taken from the complete short graph.
def retained (S E : List Edge) : List Edge := S.filter (fun e => decide (e∈E))
def omitted (S E : List Edge) : List Edge := S.filter (fun e => decide (e∉E))
def middle (n k : Nat) (E : List Edge) : List Edge := E.filter (fun e => decide (dist n e.1 e.2=k))
def longer (n k : Nat) (E : List Edge) : List Edge := E.filter (fun e => decide (k<dist n e.1 e.2))

theorem retained_mem (S E : List Edge) (e : Edge) : e∈retained S E ↔ e∈S ∧ e∈E := by simp [retained]
theorem omitted_mem (S E : List Edge) (e : Edge) : e∈omitted S E ↔ e∈S ∧ e∉E := by simp [omitted]
theorem middle_mem (n k : Nat) (E : List Edge) (e : Edge) :
    e∈middle n k E ↔ e∈E ∧ dist n e.1 e.2=k := by simp [middle]
theorem longer_mem (n k : Nat) (E : List Edge) (e : Edge) :
    e∈longer n k E ↔ e∈E ∧ k<dist n e.1 e.2 := by simp [longer]

theorem short_partition (S E : List Edge) (hS : S.Nodup) :
    (retained S E ++ omitted S E).Perm S := by
  have hn : (retained S E ++ omitted S E).Nodup := by
    rw [List.nodup_append]
    refine ⟨List.Nodup.sublist List.filter_sublist hS, List.Nodup.sublist List.filter_sublist hS, ?_⟩
    intro a ha b hb he
    subst b
    exact ((omitted_mem S E a).mp hb).2 ((retained_mem S E a).mp ha).2
  apply (List.perm_ext_iff_of_nodup hn hS).mpr
  intro e
  simp only [List.mem_append, retained_mem, omitted_mem]
  by_cases h : e∈E <;> simp [h]

theorem factor_partition (n t : Nat) (E : List Edge) (hE : graph n E) (ht : 2*t<n) :
    (retained (near n t) E ++ middle n (t+1) E ++ longer n (t+1) E).Perm E := by
  let S := near n t
  let K := retained S E
  let Z := middle n (t+1) E
  let B := longer n (t+1) E
  have hk : ∀ e, e∈K → dist n e.1 e.2≤t := fun e he =>
    (near_mem_length n t e ((retained_mem S E e).mp he).1 ht).2
  have hz : ∀ e, e∈Z → dist n e.1 e.2=t+1 := fun e he => ((middle_mem n (t+1) E e).mp he).2
  have hb : ∀ e, e∈B → t+1<dist n e.1 e.2 := fun e he => ((longer_mem n (t+1) E e).mp he).2
  change (K++Z++B).Perm E
  have hn : (K++Z++B).Nodup := by
    rw [List.nodup_append, List.nodup_append]
    refine ⟨⟨List.Nodup.sublist List.filter_sublist (near_graph n t ht).1,
      List.Nodup.sublist List.filter_sublist hE.1, ?_⟩,
      List.Nodup.sublist List.filter_sublist hE.1, ?_⟩
    · intro a ha b hb he
      subst b
      have := hk a ha
      have := hz a hb
      omega
    · intro a ha b hbe he
      subst b
      have hh := hb a hbe
      rcases List.mem_append.mp ha with ha | ha
      · have := hk a ha; omega
      · have := hz a ha; omega
  apply (List.perm_ext_iff_of_nodup hn hE.1).mpr
  intro e
  change e∈K++Z++B ↔ e∈E
  simp only [List.mem_append, K, Z, B, retained_mem, middle_mem, longer_mem]
  constructor
  · intro h
    rcases h with (h|h)|h
    · exact h.2
    · exact h.1
    · exact h.1
  · intro h
    by_cases hlt : dist n e.1 e.2≤t
    · have hgood := hE.2 e h
      exact Or.inl (Or.inl ⟨near_complete n t e.1 e.2 hgood.1 hgood.2 ht hlt, h⟩)
    · by_cases heq : dist n e.1 e.2=t+1
      · exact Or.inl (Or.inr ⟨h, heq⟩)
      · exact Or.inr ⟨h, by omega⟩

-- Exact class incidence computed by summing the vertex degrees.
theorem indicator_nodup (v : Nat) (l : List Nat) (hn : l.Nodup) :
    ns (indicator v) l = if v∈l then 1 else 0 := by
  induction l with
  | nil => simp [ns]
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    rw [ns_cons, ih hn.2]
    unfold indicator
    by_cases h : v=x
    · subst v; simp [hn.1]
    · simp [h]

def classVertices (g ell c : Nat) : List Nat := (List.range ell).map (fun i => c+g*i)

theorem classVertices_nodup (g ell c : Nat) (hg : 0<g) : (classVertices g ell c).Nodup := by
  unfold classVertices
  apply nodup_map_on _ _ List.nodup_range
  intro i j _ _ h
  exact Nat.mul_left_cancel hg (by omega : g*i=g*j)

theorem classVertices_mem (g ell c x : Nat) (_hg : 0<g) (hc : c<g) :
    x∈classVertices g ell c ↔ x<g*ell ∧ x%g=c := by
  constructor
  · intro h
    obtain ⟨i, hi, he⟩ := List.mem_map.mp h
    rw [← he]
    have hi' := List.mem_range.mp hi
    constructor
    · have hh := Nat.mul_le_mul_left g (show i+1≤ell by omega)
      rw [Nat.mul_add, Nat.mul_one] at hh
      omega
    · rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hc]
  · intro h
    apply List.mem_map.mpr
    refine ⟨x/g, List.mem_range.mpr ?_, ?_⟩
    · have hh := Nat.mod_add_div x g
      apply Classical.byContradiction
      intro he
      have hx := Nat.mul_le_mul_left g (show ell≤x/g by omega)
      omega
    · rw [← h.2]
      exact Nat.mod_add_div x g

theorem class_incidence (g ell c : Nat) (E : List Edge) (hg : 0<g) (hc : c<g)
    (hE : graph (g*ell) E) :
    incid (fun v => v%g) c E = ns (fun v => deg v E) (classVertices g ell c) := by
  unfold deg incid
  rw [ns_swap]
  apply ns_congr
  intro e he
  have hgood := hE.2 e he
  unfold inc
  change indicator (e.1%g) c + indicator (e.2%g) c =
    ns (fun v => indicator e.1 v + indicator e.2 v) (classVertices g ell c)
  rw [ns_add, indicator_nodup e.1 _ (classVertices_nodup g ell c hg),
    indicator_nodup e.2 _ (classVertices_nodup g ell c hg)]
  simp [classVertices_mem g ell c e.1 hg hc, classVertices_mem g ell c e.2 hg hc, indicator, show e.1<g*ell by omega, hgood.2]

theorem factor_class_incidence (g ell c r : Nat) (E : List Edge) (hg : 0<g) (hc : c<g)
    (hE : factor (g*ell) r E) : incid (fun v => v%g) c E = ell*r := by
  rw [class_incidence g ell c E hg hc hE.1,
    ns_congr _ (fun _ => r) _ (fun v hv => hE.2 v ((classVertices_mem g ell c v hg hc).mp hv).1), ns_const]
  simp [classVertices]

theorem step_class_literal (g ell a u v : Nat) (huv : u<v) (hv : v<g*ell)
    (h : dist (g*ell) u v=g*a) : u%g=v%g := by
  have hcase : v-u=g*a ∨ g*ell-(v-u)=g*a := by
    unfold dist at h
    rw [show u-v=0 by omega, Nat.add_zero, Nat.min_def] at h
    split at h <;> omega
  rcases hcase with h0 | h0
  · rw [show v=u+g*a by omega, Nat.add_mul_mod_self_left]
  · have heq : u+g*ell=v+g*a := by omega
    exact Nat.mod_eq_mod_iff.mpr ⟨ell,a, by simpa [Nat.mul_comm g] using heq⟩

theorem incid_perm (cls : Nat → Nat) (c : Nat) {E F : List Edge} (h : E.Perm F) :
    incid cls c E=incid cls c F := ns_perm _ h

theorem incid_append (cls : Nat → Nat) (c : Nat) (E F : List Edge) :
    incid cls c (E++F)=incid cls c E+incid cls c F := ns_append _ _ _

def excess (n t : Nat) (E : List Edge) : Int :=
    zs (fun e => (t+1 : Int) - (dist n e.1 e.2 : Int)) (omitted (near n t) E) +
    zs (fun e => (dist n e.1 e.2 : Int) - (t+1 : Int)) (longer n (t+1) E)

theorem factor_cost_identity (n t r : Nat) (E : List Edge) (ht : 2*t<n) (hE : factor n r E) :
    2*(cost n E : Int) = (n*t*(t+1) : Int)+(t+1 : Int)*((n*r : Int)-2*(n*t : Int)) + 2*excess n t E := by
  let S := near n t
  let K := retained S E
  let A := omitted S E
  let Z := middle n (t+1) E
  let B := longer n (t+1) E
  let w := fun e : Edge => (dist n e.1 e.2 : Int)
  let k := (t+1 : Int)
  have hs := short_partition S E (near_graph n t ht).1
  have hf := factor_partition n t E hE.1 ht
  have hz : ∀ e, e∈Z → w e=k := by
    intro e he
    have hh := (middle_mem n (t+1) E e).mp he
    dsimp [w,k]; omega
  have hid := signed_cost_identity w k A B Z K hz
  change (K++A).Perm S at hs
  change (K++Z++B).Perm E at hf
  rw [zs_perm w hf, zs_perm (fun e => w e-k) hs, hf.length_eq] at hid
  have hshift := zs_shift w k S
  have hec := factor_count n r E hE
  have hsc := near_length n t
  have hwc := near_cost n t ht
  have hce : zs w E=(cost n E : Int) := ns_zs _ _
  have hcs : zs w S=(cost n S : Int) := ns_zs _ _
  rw [hce] at hid
  rw [hcs] at hshift
  change S.length=n*t at hsc
  change 2*cost n S=n*t*(t+1) at hwc
  have hec' : 2*(E.length : Int)=(n*r : Nat) := by omega
  have hsc' : (S.length : Int)=(n*t : Nat) := by omega
  have hwc' : 2*(cost n S : Int)=(n*t*(t+1) : Nat) := by omega
  have hp : 2*(k*(E.length : Int))=k*((n*r : Nat) : Int) := by
    calc
      _ = k*(2*(E.length : Int)) := by ac_rfl
      _ = _ := by rw [hec']
  have hd : 2*(k*(S.length : Int))=k*(2*((n*t : Nat) : Int)) := by
    calc
      _ = k*(2*(S.length : Int)) := by ac_rfl
      _ = _ := by rw [hsc']
  simp only [Int.natCast_mul, Int.natCast_add] at hec' hsc' hwc' hp hd
  have hdiff : k*((n*r : Int)-2*(n*t : Int))=k*(n*r)-k*(2*(n*t)) := Int.mul_sub _ _ _
  dsimp only [k] at hp hd hdiff hid hshift
  simp only [Int.natCast_one] at hwc'
  change 2*(cost n E : Int) = (n*t*(t+1) : Int)+(t+1 : Int)*((n*r : Int)-2*(n*t : Int)) +
    2*(zs (fun e => (t+1 : Int)-w e) A + zs (fun e => w e-(t+1 : Int)) B)
  omega

theorem excess_ge_counts (n t : Nat) (E : List Edge) (ht : 2*t<n) :
    excess n t E ≥ ((omitted (near n t) E).length : Int) + ((longer n (t+1) E).length : Int) := by
  unfold excess
  have h1 := zs_ge_length (fun e : Edge => (t+1 : Int)-(dist n e.1 e.2 : Int)) (omitted (near n t) E)
    (fun e he => by have h := (near_mem_length n t e ((omitted_mem _ _ e).mp he).1 ht).2; omega)
  have h2 := zs_ge_length (fun e : Edge => (dist n e.1 e.2 : Int)-(t+1 : Int)) (longer n (t+1) E)
    (fun e he => by have h := ((longer_mem n (t+1) E e).mp he).2; omega)
  omega

theorem even_lower (n t : Nat) (E : List Edge) (ht : 2*t<n) (hE : factor n (2*t) E) :
    2*cost n E ≥ n*t*(t+1) := by
  have hi := factor_cost_identity n t (2*t) E ht hE
  have he := excess_ge_counts n t E ht
  have hh : (n : Int)*(2*t)-2*(n*t)=0 := by
    rw [← Int.mul_assoc, Int.mul_comm (n : Int) 2, Int.mul_assoc]
    omega
  simp only [Int.natCast_mul] at hi
  change 2*(cost n E : Int) = (n*t*(t+1) : Int)+(t+1 : Int)*((n : Int)*(2*t)-2*(n*t)) + 2*excess n t E at hi
  rw [hh, Int.mul_zero, Int.add_zero] at hi
  have hbound : 2*(cost n E : Int) ≥ (n*t*(t+1) : Int) := by omega
  have h' : (n*t*(t+1) : Int) = ((n*t*(t+1) : Nat) : Int) := by simp
  rw [h'] at hbound
  omega

theorem odd_base_lower (n t : Nat) (E : List Edge) (ht : 2*t<n) (hE : factor n (2*t+1) E) :
    2*(cost n E : Int) = (n*(t+1)*(t+1) : Int) + 2*excess n t E := by
  have hi := factor_cost_identity n t (2*t+1) E ht hE
  simp only [Int.natCast_mul, Int.natCast_add, Int.natCast_one] at hi
  change 2*(cost n E : Int) = (n*t*(t+1) : Int)+(t+1 : Int)*((n : Int)*(2*t+1)-2*(n*t)) + 2*excess n t E at hi
  have hh : (n : Int)*(2*t+1)-2*(n*t)=n := by
    rw [Int.mul_add, Int.mul_one, ← Int.mul_assoc, Int.mul_comm (n : Int) 2, Int.mul_assoc]
    omega
  rw [hh] at hi
  have hform : (n*t*(t+1) : Int)+(t+1)*n = n*(t+1)*(t+1) := by
    calc
      _ = (n*t*(t+1) : Int)+n*(t+1) := by rw [Int.mul_comm (t+1 : Int) (n : Int)]
      _ = (n*t+n : Int)*(t+1) := by rw [Int.add_mul]
      _ = _ := by rw [Int.mul_add (n : Int) t 1, Int.mul_one]
  omega

theorem odd_orbit_excess (g ell a t : Nat) (E : List Edge) (hg : 0<g)
    (hstep : t+1=g*a) (ht : 2*t<g*ell) (hpar : ell%2=1)
    (hE : factor (g*ell) (2*t+1) E) : 2*excess (g*ell) t E ≥ (g : Int) := by
  let S := near (g*ell) t
  let K := retained S E
  let A := omitted S E
  let Z := middle (g*ell) (t+1) E
  let B := longer (g*ell) (t+1) E
  let cls := fun v : Nat => v%g
  have hS : factor (g*ell) (2*t) S := ⟨near_graph _ _ ht, fun v hv => near_deg _ _ _ hv ht⟩
  have hs := short_partition S E hS.1.1
  have hf := factor_partition (g*ell) t E hE.1 ht
  change (K++A).Perm S at hs
  change (K++Z++B).Perm E at hf
  have hz : ∀ e, e∈Z → cls e.1=cls e.2 := by
    intro e he
    have hh := (middle_mem (g*ell) (t+1) E e).mp he
    have hegood := hE.1.2 e hh.1
    exact step_class_literal g ell a e.1 e.2 hegood.1 hegood.2 (hh.2.trans hstep)
  have hne : ∀ c, c<g → (incid cls c K + incid cls c A)%2=0 := by
    intro c hc
    rw [← incid_append, incid_perm cls c hs]
    change incid (fun v => v%g) c S % 2 = 0
    rw [factor_class_incidence g ell c (2*t) S hg hc hS, Nat.mul_mod]
    simp
  have hodd : ∀ c, c<g → (incid cls c K + incid cls c Z + incid cls c B)%2=1 := by
    intro c hc
    rw [← incid_append, ← incid_append, incid_perm cls c hf]
    change incid (fun v => v%g) c E % 2 = 1
    rw [factor_class_incidence g ell c (2*t+1) E hg hc hE, Nat.mul_mod, hpar]
    omega
  have hcount := odd_orbit_defects cls g A B Z K
    (fun e _ => ⟨Nat.mod_lt e.1 hg,Nat.mod_lt e.2 hg⟩)
    (fun e _ => ⟨Nat.mod_lt e.1 hg,Nat.mod_lt e.2 hg⟩) hz hne hodd
  have hb := excess_ge_counts (g*ell) t E ht
  change excess (g*ell) t E ≥ (A.length : Int)+(B.length : Int) at hb
  omega

-- A genuine matching on the actual vertex labels, obtained by transporting
-- the coordinate involution through the proved bijection.
theorem label_partner_exists (g ell a : Nat) (hg : 0<g) (he : 0<ell)
    (hp : ell.Coprime a) (hpar : ell%2=1 → g%2=0) :
    ∃ p : Nat → Nat,
      (∀ x, x<g*ell → p x<g*ell ∧ p x≠x ∧ p (p x)=x) ∧
      (∀ c i, c<g → i<ell →
        p (chart g ell a c i (pshift ell c)) =
          chart g ell a (partner ell c i).1 (partner ell c i).2
            (pshift ell (partner ell c i).1)) := by
  classical
  have hex : ∀ x, x<g*ell → ∃ i<ell, chart g ell a (x%g) i (pshift ell (x%g))=x := by
    intro x hx
    obtain ⟨c,hc,i,hi,hh⟩ := chart_surj g ell a x (pshift ell) hg he hx hp
    have hc' : c=x%g := by
      rw [← hh, chart_residue g ell a c i (pshift ell c) hc]
    exact ⟨i,hi,hc' ▸ hh⟩
  let idx := fun x : Nat => if hx : x<g*ell then Classical.choose (hex x hx) else 0
  have hidx : ∀ x, x<g*ell → idx x<ell ∧ chart g ell a (x%g) (idx x) (pshift ell (x%g))=x := by
    intro x hx
    have hh := Classical.choose_spec (hex x hx)
    simpa [idx,hx] using hh
  let p := fun x : Nat =>
    let q := partner ell (x%g) (idx x)
    chart g ell a q.1 q.2 (pshift ell q.1)
  have hchart : ∀ c i, c<g → i<ell →
      p (chart g ell a c i (pshift ell c)) =
        chart g ell a (partner ell c i).1 (partner ell c i).2 (pshift ell (partner ell c i).1) := by
    intro c i hc hi
    let x := chart g ell a c i (pshift ell c)
    have hx : x<g*ell := chart_bound g ell a c i (pshift ell c) hg he
    have hxres : x%g=c := chart_residue g ell a c i (pshift ell c) hc
    have hi0 := hidx x hx
    have hij := chart_inj g ell a (x%g) c (idx x) i (pshift ell) hg he
      (Nat.mod_lt x hg) hc hi0.1 hi hp hi0.2
    change p x = _
    unfold p
    rw [hxres, hij.2]
  refine ⟨p,?_,hchart⟩
  intro x hx
  obtain ⟨c,hc,i,hi,hh⟩ := chart_surj g ell a x (pshift ell) hg he hx hp
  rw [← hh, hchart c i hc hi]
  let q := partner ell c i
  have hq := partner_valid g ell c i hc hi hpar
  change q.1<g ∧ q.2<ell ∧ q≠(c,i) ∧ partner ell q.1 q.2=(c,i) at hq
  change chart g ell a q.1 q.2 (pshift ell q.1)<g*ell ∧
    chart g ell a q.1 q.2 (pshift ell q.1)≠chart g ell a c i (pshift ell c) ∧
    p (chart g ell a q.1 q.2 (pshift ell q.1))=chart g ell a c i (pshift ell c)
  refine ⟨chart_bound _ _ _ _ _ _ hg he,?_,?_⟩
  · intro h
    have H := chart_inj g ell a q.1 c q.2 i (pshift ell) hg he hq.1 hc hq.2.1 hi hp h
    exact hq.2.2.1 (Prod.ext H.1 H.2)
  · rw [hchart q.1 q.2 hq.1 hq.2.1, hq.2.2.2]

def matchingEdges (n : Nat) (p : Nat → Nat) : List Edge :=
    ((List.range n).filter (fun u => decide (u<p u))).map (fun u => (u,p u))

theorem ns_filter {A : Type} (f : A → Nat) (p : A → Bool) (l : List A) :
    ns f (l.filter p) = ns (fun a => if p a then f a else 0) l := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : p x = true <;> simp [h,ns_cons,ih]

theorem matching_graph (n : Nat) (p : Nat → Nat) (hp : ∀ x, x<n → p x<n ∧ p x≠x ∧ p (p x)=x) :
    graph n (matchingEdges n p) := by
  unfold matchingEdges
  constructor
  · apply nodup_map_on
    · exact List.Nodup.sublist List.filter_sublist List.nodup_range
    · intro a b _ _ h
      exact congrArg Prod.fst h
  · intro e he
    obtain ⟨u,hu,hh⟩ := List.mem_map.mp he
    rw [← hh]
    have h := List.mem_filter.mp hu
    exact ⟨of_decide_eq_true h.2,(hp u (List.mem_range.mp h.1)).1⟩

theorem matching_degree (n v : Nat) (p : Nat → Nat) (hv : v<n)
    (hp : ∀ x, x<n → p x<n ∧ p x≠x ∧ p (p x)=x) :
    deg v (matchingEdges n p)=1 := by
  let q := min v (p v)
  have hpv := hp v hv
  have hq : q<n := by dsimp [q]; omega
  unfold deg incid matchingEdges
  rw [ns_map, ns_filter]
  rw [ns_congr _ (fun u => indicator u q) (List.range n) (fun u hu => by
    have hu' := List.mem_range.mp hu
    have hpu := hp u hu'
    simp only [decide_eq_true_eq]
    change (if u<p u then inc id v (u,p u) else 0)=indicator u q
    unfold inc indicator
    change (if u<p u then (if u=v then 1 else 0)+(if p u=v then 1 else 0) else 0)=
      if u=q then 1 else 0
    by_cases h1 : u=v
    · subst u
      by_cases hlt : v<p v
      · have hh : v≤p v := by omega
        simp [hlt,hpv.2.1,q,hh]
      · have hh : ¬v≤p v := by omega
        simp [hlt,Ne.symm hpv.2.1,q,Nat.min_def,hh]
    · by_cases h2 : p u=v
      · have heq : p v=u := by rw [← h2,hpu.2.2]
        simp [h1,h2,q,heq,Nat.min_def]

      · have h3 : u≠p v := by
          intro heq
          rw [heq,hpv.2.2] at h2
          exact h2 rfl
        have h4 : u≠q := by
          dsimp [q]
          rw [Nat.min_def]
          split <;> assumption
        simp [h1,h2,h4]), sum_indicator_range' q n hq]

theorem involution_perm (n : Nat) (p : Nat → Nat) (hp : ∀ x, x<n → p x<n ∧ p x≠x ∧ p (p x)=x) :
    ((List.range n).map p).Perm (List.range n) := by
  have hn := nodup_map_on p (List.range n) List.nodup_range (fun u v hu hv h => by
    have hh := congrArg p h
    rw [(hp u (List.mem_range.mp hu)).2.2,(hp v (List.mem_range.mp hv)).2.2] at hh
    exact hh)
  apply (List.perm_ext_iff_of_nodup hn List.nodup_range).mpr
  intro x
  constructor
  · intro h
    obtain ⟨u,hu,he⟩ := List.mem_map.mp h
    rw [← he]
    exact List.mem_range.mpr (hp u (List.mem_range.mp hu)).1
  · intro h
    have hh := hp x (List.mem_range.mp h)
    exact List.mem_map.mpr ⟨p x,List.mem_range.mpr hh.1,hh.2.2⟩

theorem matching_double_cost (n : Nat) (p : Nat → Nat)
    (hp : ∀ x, x<n → p x<n ∧ p x≠x ∧ p (p x)=x) :
    2*cost n (matchingEdges n p) = ns (fun v => dist n v (p v)) (List.range n) := by
  let f := fun v : Nat => if v<p v then dist n v (p v) else 0
  have hf : cost n (matchingEdges n p) = ns f (List.range n) := by
    unfold cost matchingEdges
    rw [ns_map, ns_filter]
    simp [f]
  have he : ns (fun v => f (p v)) (List.range n) = ns f (List.range n) := by
    rw [← ns_map p f, ns_perm f (involution_perm n p hp)]
  have hsum : ∀ v, v∈List.range n → f v+f (p v)=dist n v (p v) := by
    intro v hv
    have hh := hp v (List.mem_range.mp hv)
    unfold f
    rw [hh.2.2, dist_symm n (p v) v]
    by_cases h : v<p v
    · have h' : ¬p v<v := by omega
      simp [h,h']
    · have h' : p v<v := by omega
      simp [h,h']
  rw [hf, ← ns_congr _ _ _ hsum, ns_add, he]
  omega

-- A list enumerating the modular chart.  It has exactly one entry per
-- actual vertex; this is used to sum the cost of the constructed matching.
def chartList (g ell a : Nat) : List Nat :=
    (List.range g).flatMap (fun c => (List.range ell).map (fun i => chart g ell a c i (pshift ell c)))

theorem nodup_flatMap_on {A B : Type} (f : A → List B) (l : List A) (hn : l.Nodup)
    (hf : ∀ a, a∈l → (f a).Nodup)
    (hd : ∀ a b, a∈l → b∈l → a≠b → ∀ x, x∈f a → x∉f b) : (l.flatMap f).Nodup := by
  induction l with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨hf a (by simp),ih hn.2 (fun b hb => hf b (by simp [hb]))
      (fun b c hb hc hbc => hd b c (by simp [hb]) (by simp [hc]) hbc),?_⟩
    intro x hx y hy he
    subst y
    obtain ⟨b,hb,hxb⟩ := List.mem_flatMap.mp hy
    have hab : a≠b := by intro h; exact hn.1 (h ▸ hb)
    exact hd a b (by simp) (by simp [hb]) hab x hx hxb

theorem chartList_perm (g ell a : Nat) (hg : 0<g) (he : 0<ell) (hp : ell.Coprime a) :
    (chartList g ell a).Perm (List.range (g*ell)) := by
  unfold chartList
  have hn : ((List.range g).flatMap (fun c => (List.range ell).map (fun i => chart g ell a c i (pshift ell c)))).Nodup := by
    apply nodup_flatMap_on _ _ List.nodup_range
    · intro c hc
      apply nodup_map_on _ _ List.nodup_range
      intro i j hi hj h
      exact (chart_inj g ell a c c i j (pshift ell) hg he (List.mem_range.mp hc) (List.mem_range.mp hc)
        (List.mem_range.mp hi) (List.mem_range.mp hj) hp h).2
    · intro c d hc hd hcd x hx hx'
      obtain ⟨i,hi,hh⟩ := List.mem_map.mp hx
      obtain ⟨j,hj,hh'⟩ := List.mem_map.mp hx'
      exact hcd (chart_inj g ell a c d i j (pshift ell) hg he (List.mem_range.mp hc) (List.mem_range.mp hd)
        (List.mem_range.mp hi) (List.mem_range.mp hj) hp (hh.trans hh'.symm)).1
  apply (List.perm_ext_iff_of_nodup hn List.nodup_range).mpr
  intro x
  constructor
  · intro hx
    obtain ⟨c,_,hh⟩ := List.mem_flatMap.mp hx
    obtain ⟨i,_,heq⟩ := List.mem_map.mp hh
    rw [← heq]
    exact List.mem_range.mpr (chart_bound g ell a c i (pshift ell c) hg he)
  · intro hx
    obtain ⟨c,hc,i,hi,heq⟩ := chart_surj g ell a x (pshift ell) hg he (List.mem_range.mp hx) hp
    exact List.mem_flatMap.mpr ⟨c,List.mem_range.mpr hc,List.mem_map.mpr ⟨i,List.mem_range.mpr hi,heq⟩⟩

theorem ns_flatMap {A B : Type} (f : B → Nat) (h : A → List B) (l : List A) :
    ns f (l.flatMap h)=ns (fun a => ns f (h a)) l := by
  induction l with
  | nil => rfl
  | cons x xs ih => rw [List.flatMap_cons, ns_append, ns_cons, ih]

theorem matching_attains (g ell a : Nat) (hg : 0<g) (he : 0<ell) (hp : ell.Coprime a)
    (hk : 0<g*a) (hs : 2*(g*a)≤g*ell)
    (hpar : ell%2=1 → g%2=0) (hs' : ell%2=1 → 2*(g*a+1)≤g*ell) :
    ∃ M : List Edge, factor (g*ell) 1 M ∧
      (∀ e, e∈M → g*a≤dist (g*ell) e.1 e.2) ∧
      2*cost (g*ell) M = (g*ell)*(g*a)+(if ell%2=1 then g else 0) := by
  obtain ⟨p,hpvalid,hpchart⟩ := label_partner_exists g ell a hg he hp hpar
  refine ⟨matchingEdges (g*ell) p,⟨matching_graph _ _ hpvalid,fun v hv => matching_degree _ _ _ hv hpvalid⟩,?_,?_⟩
  · intro e hem
    obtain ⟨u,hu,heq⟩ := List.mem_map.mp hem
    rw [← heq]
    have hu' := List.mem_range.mp (List.mem_filter.mp hu).1
    obtain ⟨c,hc,i,hi,hh⟩ := chart_surj g ell a u (pshift ell) hg he hu' hp
    change g*a≤dist (g*ell) u (p u)
    rw [← hh,hpchart c i hc hi,chart_partner_distance g ell a c i hg he hc hi hk hs hpar hs']
    split <;> omega
  · rw [matching_double_cost _ _ hpvalid, ← ns_perm _ (chartList_perm g ell a hg he hp)]
    unfold chartList
    rw [ns_flatMap]
    have hsum : ∀ c, c∈List.range g →
        ns (fun v => dist (g*ell) v (p v)) ((List.range ell).map (fun i => chart g ell a c i (pshift ell c))) =
          ell*(g*a)+(if ell%2=1 then 1 else 0) := by
      intro c hc
      rw [ns_map, ns_congr _ (fun i => if ell%2=1 ∧ i=0 then g*a+1 else g*a) _ (fun i hi => by
        rw [hpchart c i (List.mem_range.mp hc) (List.mem_range.mp hi)]
        exact chart_partner_distance g ell a c i hg he (List.mem_range.mp hc) (List.mem_range.mp hi) hk hs hpar hs')]
      by_cases hh : ell%2=1
      · rw [ns_congr _ (fun i => g*a+indicator 0 i) _ (fun i _ => by
          unfold indicator
          by_cases h : i=0
          · simp [hh,h]
          · have h' : 0≠i := Ne.symm h
            simp [hh,h,h']),ns_add,ns_const,List.length_range,sum_indicator_range]
        simp [hh,he]
      · rw [ns_congr _ (fun _ => g*a) _ (fun i _ => by simp [hh]),ns_const,List.length_range]
        simp [hh]
    rw [ns_congr _ _ _ hsum,ns_const,List.length_range,Nat.mul_add,← Nat.mul_assoc]
    split <;> simp

theorem factor_union (n r s : Nat) (E F : List Edge) (hE : factor n r E) (hF : factor n s F)
    (hd : ∀ e, e∈E → e∉F) : factor n (r+s) (E++F) := by
  refine ⟨?_,?_⟩
  · constructor
    · apply List.nodup_append.mpr
      refine ⟨hE.1.1,hF.1.1,?_⟩
      intro e he f hf h
      subst f
      exact hd e he hf
    · intro e he
      rcases List.mem_append.mp he with he | he
      · exact hE.1.2 e he
      · exact hF.1.2 e he
  · intro v hv
    rw [degree_append,hE.2 v hv,hF.2 v hv]

theorem cost_append (n : Nat) (E F : List Edge) : cost n (E++F)=cost n E+cost n F := ns_append _ _ _

-- Full exact minimum, not a bounded enumeration.  All competitors are
-- arbitrary simple r-regular graphs on the n actual vertex labels.
theorem sharp_even (n t : Nat) (ht : 2*t<n) :
    ∃ E : List Edge, factor n (2*t) E ∧
      2*cost n E=n*t*(t+1) ∧
      ∀ F : List Edge, factor n (2*t) F → n*t*(t+1)≤2*cost n F := by
  exact ⟨near n t,⟨near_graph n t ht,fun v hv => near_deg n t v hv ht⟩,
    near_cost n t ht,fun F hF => even_lower n t F ht hF⟩

theorem sharp_odd_components (g ell a : Nat) (hg : 0<g) (he : 0<ell)
    (hp : ell.Coprime a) (hk : 0<g*a) (hs : 2*(g*a)≤g*ell)
    (hn : (g*ell)%2=0) :
    let n := g*ell
    let k := g*a
    let b := n*k*k+(if ell%2=1 then g else 0)
    ∃ E : List Edge, factor n (2*k-1) E ∧ 2*cost n E=b ∧
      ∀ F : List Edge, factor n (2*k-1) F → b≤2*cost n F := by
  let n := g*ell
  let k := g*a
  let t := k-1
  let δ := if ell%2=1 then g else 0
  have ht1 : t+1=k := by dsimp [t]; omega
  have ht : 2*t<n := by dsimp [t,n,k] at *; omega
  have hr : 2*t+1=2*k-1 := by omega
  have hpar : ell%2=1 → g%2=0 := by
    intro h
    rw [Nat.mul_mod,h,Nat.mul_one,Nat.mod_mod] at hn
    exact hn
  have hs' : ell%2=1 → 2*(g*a+1)≤g*ell := by
    intro h
    have hne : 2*k≠n := by
      intro h0
      have h1 : g*(2*a)=g*ell := by
        rw [← Nat.mul_assoc,Nat.mul_comm g 2,Nat.mul_assoc]
        exact h0
      have h2 := Nat.mul_left_cancel hg h1
      omega
    change 2*k≤n at hs
    change n%2=0 at hn
    omega
  obtain ⟨M,hM,hmge,hmw⟩ := matching_attains g ell a hg he hp hk hs hpar hs'
  have hS : factor n (2*t) (near n t) := ⟨near_graph n t ht,fun v hv => near_deg n t v hv ht⟩
  have hd : ∀ e, e∈near n t → e∉M := by
    intro e he hm
    have h1 := (near_mem_length n t e he ht).2
    have h2 := hmge e hm
    change k≤dist n e.1 e.2 at h2
    omega
  have hE := factor_union n (2*t) 1 (near n t) M hS hM hd
  rw [hr] at hE
  refine ⟨near n t++M,hE,?_,?_⟩
  · change 2*cost n (near n t++M)=n*k*k+δ
    rw [cost_append,Nat.mul_add,near_cost n t ht]
    change 2*cost n M=n*k+δ at hmw
    rw [hmw,← Nat.add_assoc,← ht1]
    have hform : n*t*(t+1)+n*(t+1)=n*(t+1)*(t+1) := by
      calc
        _ = (n*t+n)*(t+1) := by rw [Nat.add_mul]
        _ = _ := by rw [Nat.mul_add n t 1,Nat.mul_one]
    rw [hform]
  · intro F hF
    change n*k*k+δ≤2*cost n F
    change factor n (2*k-1) F at hF
    rw [← hr] at hF
    have hi := odd_base_lower n t F ht hF
    have hex := excess_ge_counts n t F ht
    have hδ : (δ : Int)≤2*excess n t F := by
      by_cases h : ell%2=1
      · have hh := odd_orbit_excess g ell a t F hg ht1 ht h hF
        simpa [δ,h] using hh
      · simp [δ,h]; omega
    have hk' : (t : Int)+1=(k : Int) := by omega
    rw [hk'] at hi
    have hb : (n*k*k : Int)+(δ : Int)≤2*(cost n F : Int) := by omega
    have hb' : (n*k*k : Int)=((n*k*k : Nat) : Int) := by simp
    rw [hb'] at hb
    omega

-- The exact correction uses gcd(n,k), not a freely chosen decomposition.
theorem sharp_odd (n k : Nat) (hk : 0<k) (hs : 2*k≤n) (hn : n%2=0) :
    let g := n.gcd k
    let b := n*k*k+(if (n/g)%2=1 then g else 0)
    ∃ E : List Edge, factor n (2*k-1) E ∧ 2*cost n E=b ∧
      ∀ F : List Edge, factor n (2*k-1) F → b≤2*cost n F := by
  let g := n.gcd k
  let ell := n/g
  let a := k/g
  have hg : 0<g := Nat.gcd_pos_of_pos_right n hk
  have he : 0<ell := Nat.div_gcd_pos_of_pos_left k (by omega : 0<n)
  have hp : ell.Coprime a := Nat.coprime_div_gcd_div_gcd hg
  have hN : g*ell=n := by
    rw [Nat.mul_comm]
    exact Nat.div_mul_cancel (Nat.gcd_dvd_left n k)
  have hK : g*a=k := by
    rw [Nat.mul_comm]
    exact Nat.div_mul_cancel (Nat.gcd_dvd_right n k)
  have H := sharp_odd_components g ell a hg he hp (by rw [hK]; exact hk)
    (by rw [hK,hN]; exact hs) (by rw [hN]; exact hn)
  dsimp only at H
  rw [hN,hK] at H
  exact H

-- Metric transfer.  Natural edge weights suffice for exact rational
-- metrics by a common denominator; the accompanying proof works over Reals.
def metric (n : Nat) (w : Nat → Nat → Nat) : Prop :=
    (∀ x, x<n → w x x=0) ∧
    (∀ x y, x<n → y<n → w x y=w y x) ∧
    (∀ x y z, x<n → y<n → z<n → w x z≤w x y+w y z)

def tourCost (n : Nat) (w : Nat → Nat → Nat) : Nat := ns (fun v => w v (rot n 1 v)) (List.range n)
def weightedCost (w : Nat → Nat → Nat) (E : List Edge) : Nat := ns (fun e => w e.1 e.2) E

def rotateEdges (n j : Nat) (E : List Edge) : List Edge :=
    E.map (fun e => canon (rot n j e.1) (rot n j e.2))

theorem rot_comm (n s u : Nat) : rot n s u=rot n u s := by unfold rot; rw [Nat.add_comm]

theorem rot_add (n s t u : Nat) : rot n s (rot n t u)=rot n (s+t) u := by
  unfold rot
  rw [Nat.mod_add_mod]
  congr 1
  omega

theorem rot_back (n j v : Nat) (hv : v<n) (hj : j<n) : rot n j (rot n (n-j) v)=v := by
  unfold rot
  rw [Nat.mod_add_mod,show v+(n-j)+j=v+n by omega,Nat.add_mod_right,Nat.mod_eq_of_lt hv]

theorem rot_perm (n s : Nat) (hs : s<n) : ((List.range n).map (rot n s)).Perm (List.range n) := by
  have hn := nodup_map_on (rot n s) (List.range n) List.nodup_range (fun u v hu hv h =>
    rot_inj n s u v (List.mem_range.mp hu) (List.mem_range.mp hv) hs h)
  apply (List.perm_ext_iff_of_nodup hn List.nodup_range).mpr
  intro x
  constructor
  · intro hx
    obtain ⟨u,_,hh⟩ := List.mem_map.mp hx
    rw [← hh]
    exact List.mem_range.mpr (rot_bound n s u (by omega))
  · intro hx
    exact List.mem_map.mpr ⟨rot n (n-s) x,List.mem_range.mpr (rot_bound n _ _ (by omega)),rot_back n s x (List.mem_range.mp hx) hs⟩

theorem rotated_factor (n r j : Nat) (E : List Edge) (hE : factor n r E) (hj : j<n) :
    factor n r (rotateEdges n j E) := by
  have hn : 0<n := by omega
  refine ⟨?_,?_⟩
  · unfold rotateEdges
    constructor
    · apply nodup_map_on _ _ hE.1.1
      intro e f he hf hh
      have heg := hE.1.2 e he
      have hfg := hE.1.2 f hf
      rcases canon_eq _ _ _ _ hh with h | h
      · exact Prod.ext (rot_inj n j _ _ (by omega) (by omega) hj h.1)
          (rot_inj n j _ _ heg.2 hfg.2 hj h.2)
      · have h1 := rot_inj n j _ _ (by omega : e.1<n) hfg.2 hj h.1
        have h2 := rot_inj n j _ _ heg.2 (by omega : f.1<n) hj h.2
        omega
    · intro e he
      obtain ⟨f,hf,hh⟩ := List.mem_map.mp he
      rw [← hh]
      have hfg := hE.1.2 f hf
      apply canon_good n _ _ (rot_bound n _ _ hn) (rot_bound n _ _ hn)
      intro h
      have h1 := rot_inj n j _ _ (by omega : f.1<n) hfg.2 hj h
      omega
  · intro v hv
    let b := rot n (n-j) v
    have hb : b<n := rot_bound n _ _ hn
    have he : rot n j b=v := rot_back n j v hv hj
    unfold deg incid rotateEdges
    rw [ns_map,ns_congr _ (inc id b) E (fun e h => by
      have hg := hE.1.2 e h
      rw [canon_inc]
      unfold inc
      have ind : ∀ x, x<n → indicator (rot n j x) v=indicator x b := by
        intro x hx
        unfold indicator
        by_cases h : x=b
        · simp [h,he]
        · have h' : rot n j x≠v := fun hh => h (rot_inj n j x b hx hb hj (hh.trans he.symm))
          simp [h,h']
      rw [ind e.1 (by omega),ind e.2 hg.2]
      rfl)]
    exact hE.2 b hb

def arc (n : Nat) (w : Nat → Nat → Nat) (u s : Nat) : Nat :=
    ns (fun i => w (rot n i u) (rot n (i+1) u)) (List.range s)

theorem arc_bound (n : Nat) (w : Nat → Nat → Nat) (hw : metric n w) (u s : Nat) (hu : u<n) :
    w u (rot n s u)≤arc n w u s := by
  induction s with
  | zero =>
    have he : rot n 0 u=u := by simp [rot,Nat.mod_eq_of_lt hu]
    rw [he,hw.1 u hu]
    omega
  | succ s ih =>
    unfold arc at *
    rw [List.range_succ,ns_append]
    have hh := hw.2.2 u (rot n s u) (rot n (s+1) u) hu (rot_bound n _ _ (by omega)) (rot_bound n _ _ (by omega))
    rw [ns_cons]
    change w u (rot n (s+1) u) ≤ ns (fun i => w (rot n i u) (rot n (i+1) u)) (List.range s) + (w (rot n s u) (rot n (s+1) u)+0)
    omega

theorem ns_mul {A : Type} (f : A → Nat) (k : Nat) (l : List A) :
    ns (fun a => k*f a) l=k*ns f l := by
  induction l with
  | nil => simp [ns]
  | cons x xs ih => simp only [ns_cons,ih,Nat.mul_add]

theorem arc_average (n : Nat) (w : Nat → Nat → Nat) (u s : Nat) (hu : u<n) :
    ns (fun j => arc n w (rot n j u) s) (List.range n)=s*tourCost n w := by
  unfold arc
  rw [ns_swap]
  have he : ∀ i, i∈List.range s →
      ns (fun j => w (rot n i (rot n j u)) (rot n (i+1) (rot n j u))) (List.range n)=tourCost n w := by
    intro i _
    let x := rot n i u
    have hx : x<n := rot_bound n _ _ (by omega)
    have hh : ∀ j, j∈List.range n →
        w (rot n i (rot n j u)) (rot n (i+1) (rot n j u)) =
          w (rot n x j) (rot n 1 (rot n x j)) := by
      intro j _
      have h1 : rot n i (rot n j u)=rot n x j := by
        rw [rot_comm n x j,rot_add,rot_add]
        congr 1
        omega
      have h2 : rot n (i+1) (rot n j u)=rot n 1 (rot n x j) := by
        rw [← h1,rot_add n 1 i,show 1+i=i+1 by omega]
      rw [h1,h2]
    rw [ns_congr _ _ _ hh,← ns_map (rot n x) (fun v => w v (rot n 1 v)) (List.range n),ns_perm _ (rot_perm n x hx)]
    rfl
  rw [ns_congr _ (fun _ => tourCost n w) _ he,ns_const,List.length_range]

-- Choose a shortest-step arc for each unordered edge.  Ties may use either
-- direction and are transported equivariantly under rotation.
def arcStart (n : Nat) (e : Edge) : Nat := if e.2-e.1≤n-(e.2-e.1) then e.1 else e.2
def arcEnd (n : Nat) (e : Edge) : Nat := if e.2-e.1≤n-(e.2-e.1) then e.2 else e.1

theorem arc_end (n : Nat) (e : Edge) (h : e.1<e.2 ∧ e.2<n) :
    rot n (dist n e.1 e.2) (arcStart n e)=arcEnd n e := by
  unfold dist arcStart arcEnd rot
  rw [show e.1-e.2=0 by omega,Nat.add_zero,Nat.min_def]
  split
  · have hh : e.1+(e.2-e.1)=e.2 := by omega
    rw [hh,Nat.mod_eq_of_lt h.2]
  · have hh : e.2+(n-(e.2-e.1))=e.1+n := by omega
    rw [hh,Nat.add_mod_right,Nat.mod_eq_of_lt (by omega : e.1<n)]

theorem weighted_canon (n : Nat) (w : Nat → Nat → Nat) (hw : metric n w) (u v : Nat) (hu : u<n) (hv : v<n) :
    w (canon u v).1 (canon u v).2=w u v := by
  rcases canon_cases u v with h | h <;> rw [h]
  exact hw.2.1 v u hv hu

theorem rotated_arc_bound (n : Nat) (w : Nat → Nat → Nat) (hw : metric n w) (j : Nat) (e : Edge)
    (h : e.1<e.2 ∧ e.2<n) :
    w (canon (rot n j e.1) (rot n j e.2)).1 (canon (rot n j e.1) (rot n j e.2)).2 ≤
      arc n w (rot n j (arcStart n e)) (dist n e.1 e.2) := by
  have hn : 0<n := by omega
  have he := arc_bound n w hw (rot n j (arcStart n e)) (dist n e.1 e.2) (rot_bound n _ _ hn)
  have heq : rot n (dist n e.1 e.2) (rot n j (arcStart n e)) = rot n j (arcEnd n e) := by
    rw [← arc_end n e h,rot_add,rot_add]
    congr 1
    omega
  rw [heq] at he
  rw [weighted_canon n w hw _ _ (rot_bound n _ _ hn) (rot_bound n _ _ hn)]
  by_cases hcase : e.2-e.1≤n-(e.2-e.1)
  · simpa [arcStart,arcEnd,hcase] using he
  · simp [arcStart,arcEnd,hcase] at he
    rw [hw.2.1 (rot n j e.2) (rot n j e.1) (rot_bound n _ _ hn) (rot_bound n _ _ hn)] at he
    simpa [arcStart,hcase] using he

theorem rotation_average (n : Nat) (w : Nat → Nat → Nat) (hw : metric n w) (E : List Edge) (hE : graph n E) :
    ns (fun j => weightedCost w (rotateEdges n j E)) (List.range n)≤tourCost n w*cost n E := by
  have hh : ∀ j, j∈List.range n → weightedCost w (rotateEdges n j E)≤
      ns (fun e => arc n w (rot n j (arcStart n e)) (dist n e.1 e.2)) E := by
    intro j _
    unfold weightedCost rotateEdges
    rw [ns_map]
    exact ns_mono _ _ E (fun e he => rotated_arc_bound n w hw j e (hE.2 e he))
  have H := ns_mono _ _ (List.range n) hh
  rw [ns_swap] at H
  have he : ∀ e, e∈E → ns (fun j => arc n w (rot n j (arcStart n e)) (dist n e.1 e.2)) (List.range n)=
      tourCost n w*dist n e.1 e.2 := by
    intro e hem
    have hg := hE.2 e hem
    rw [arc_average n w _ _ (by unfold arcStart; split <;> omega),Nat.mul_comm]
  rw [ns_congr _ _ E he,ns_mul] at H
  exact H

theorem rotation_attains (n r : Nat) (w : Nat → Nat → Nat) (hw : metric n w) (E : List Edge)
    (hE : factor n r E) (hn : 0<n) :
    ∃ F : List Edge, factor n r F ∧ n*weightedCost w F≤tourCost n w*cost n E := by
  let B := tourCost n w*cost n E
  have hsum := rotation_average n w hw E hE.1
  change ns (fun j => weightedCost w (rotateEdges n j E)) (List.range n)≤B at hsum
  have hex : ∃ j<n, n*weightedCost w (rotateEdges n j E)≤B := by
    apply Classical.byContradiction
    intro h
    have hh : ∀ j, j∈List.range n → B+1≤n*weightedCost w (rotateEdges n j E) := by
      intro j hj
      have h' : ¬n*weightedCost w (rotateEdges n j E)≤B := fun he => h ⟨j,List.mem_range.mp hj,he⟩
      omega
    have H := ns_mono _ _ (List.range n) hh
    rw [ns_const,List.length_range,ns_mul] at H
    have hc := Nat.le_of_mul_le_mul_left H hn
    omega
  obtain ⟨j,hj,hb⟩ := hex
  exact ⟨rotateEdges n j E,rotated_factor n r j E hE hj,hb⟩

theorem metric_even_upper (n t : Nat) (w : Nat → Nat → Nat) (hw : metric n w) (ht : 2*t<n) :
    ∃ E : List Edge, factor n (2*t) E ∧ 2*weightedCost w E≤t*(t+1)*tourCost n w := by
  obtain ⟨F,hF,hc,_⟩ := sharp_even n t ht
  obtain ⟨E,hE,hh⟩ := rotation_attains n (2*t) w hw F hF (by omega)
  have H := Nat.mul_le_mul_left 2 hh
  have h1 : 2*(n*weightedCost w E)=n*(2*weightedCost w E) := by ac_rfl
  have h2 : 2*(tourCost n w*cost n F)=tourCost n w*(2*cost n F) := by ac_rfl
  rw [h1,h2,hc] at H
  have h3 : tourCost n w*(n*t*(t+1))=n*(t*(t+1)*tourCost n w) := by ac_rfl
  rw [h3] at H
  exact ⟨E,hE,Nat.le_of_mul_le_mul_left H (by omega)⟩

theorem metric_odd_upper (n k : Nat) (w : Nat → Nat → Nat) (hw : metric n w)
    (hk : 0<k) (hs : 2*k≤n) (hn : n%2=0) :
    ∃ E : List Edge, factor n (2*k-1) E ∧ 2*n*weightedCost w E≤
      (n*k*k+(if (n/(n.gcd k))%2=1 then n.gcd k else 0))*tourCost n w := by
  obtain ⟨F,hF,hc,_⟩ := sharp_odd n k hk hs hn
  obtain ⟨E,hE,hh⟩ := rotation_attains n (2*k-1) w hw F hF (by omega)
  have H := Nat.mul_le_mul_left 2 hh
  rw [← Nat.mul_assoc] at H
  have h2 : 2*(tourCost n w*cost n F)=(2*cost n F)*tourCost n w := by ac_rfl
  rw [h2,hc] at H
  exact ⟨E,hE,H⟩

theorem cycle_metric (n : Nat) : metric n (dist n) := by
  refine ⟨?_,?_,?_⟩
  · intro x _; simp [dist]
  · intro x y _ _; exact dist_symm n x y
  · intro x y z hx hy hz
    unfold dist
    omega

theorem cycle_tour_cost (n : Nat) (hn : 2≤n) : tourCost n (dist n)=n := by
  unfold tourCost
  rw [ns_congr _ (fun _ => 1) _ (fun v hv => by
    change dist n v ((v+1)%n)=1
    exact dist_forward n v 1 (List.mem_range.mp hv) (by omega)),ns_const,List.length_range,Nat.mul_one]

#print axioms sharp_even
#print axioms sharp_odd
#print axioms factor_cost_identity
#print axioms odd_orbit_excess
#print axioms matching_attains
#print axioms chart_inj
#print axioms chart_surj
#print axioms partner_valid
#print axioms chart_partner_distance
#print axioms step_graph
#print axioms step_complete
#print axioms factor_partition
#print axioms factor_class_incidence
#print axioms matching_graph
#print axioms matching_degree
#print axioms matching_double_cost

#print axioms rotated_factor
#print axioms arc_average
#print axioms rotation_average
#print axioms rotation_attains
#print axioms metric_even_upper
#print axioms metric_odd_upper
#print axioms cycle_metric
#print axioms cycle_tour_cost

end CycleFactorAgent11
