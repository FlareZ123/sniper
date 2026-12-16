import Std
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySimpa false
set_option maxHeartbeats 1000000

/-! Agent 20: independent proof of the rooted-median partial-cube theorem.
Finite graph metric is represented by a Nat-valued geodesic metric; edge
means distance one. No mathlib or native decision procedures are used. -/
namespace RootedMedian20

abbrev Bits := Nat → Bool

def zeroBits : Bits := fun _ => false
def band (a b : Bits) : Bits := fun i => a i && b i
def bor (a b : Bits) : Bits := fun i => a i || b i
def minus (a b : Bits) : Bits := fun i => a i && !(b i)
def single (i : Nat) : Bits := fun j => decide (j = i)
def bsub (a b : Bits) : Prop := ∀ i, a i = true → b i = true
def supp (n : Nat) (a : Bits) : Prop := ∀ i, n ≤ i → a i = false

def bit (b : Bool) : Nat := if b then 1 else 0
def wt : Nat → Bits → Nat
  | 0, _ => 0
  | n+1, a => wt n a + bit (a n)
def hd : Nat → Bits → Bits → Nat
  | 0, _, _ => 0
  | n+1, a, b => hd n a b + bit (a n != b n)

@[simp] theorem wt_zeroBits (n : Nat) : wt n zeroBits = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [wt, zeroBits, bit, ih]

theorem hd_decomp (n : Nat) (a b : Bits) :
    hd n a b + 2 * wt n (band a b) = wt n a + wt n b := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [hd, wt, band]
    change hd n a b + bit (a n != b n) + 2 * (wt n (band a b) + bit (a n && b n)) = wt n a + bit (a n) + (wt n b + bit (b n))
    cases ha : a n <;> cases hb : b n <;> simp [ha,hb,bit] <;> omega

theorem wt_union (n : Nat) (a b : Bits) :
    wt n (bor a b) + wt n (band a b) = wt n a + wt n b := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [wt]
    change wt n (bor a b) + bit (a n || b n) + (wt n (band a b) + bit (a n && b n)) = wt n a + bit (a n) + (wt n b + bit (b n))
    cases ha : a n <;> cases hb : b n <;> simp [ha,hb,bit] <;> omega

theorem wt_minus (n : Nat) (a b : Bits) :
    wt n (minus a b) + wt n (band a b) = wt n a := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [wt]
    change wt n (minus a b) + bit (a n && !(b n)) + (wt n (band a b) + bit (a n && b n)) = wt n a + bit (a n)
    cases ha : a n <;> cases hb : b n <;> simp [ha,hb,bit] <;> omega

theorem wt_mono {a b : Bits} (n : Nat) (h : bsub a b) : wt n a ≤ wt n b := by
  induction n with
  | zero => simp [wt]
  | succ n ih =>
    simp only [wt]
    have hb : bit (a n) ≤ bit (b n) := by
      cases ha : a n
      · simp [ha,bit]
      · rw [h n ha]; simp [ha,bit]
    omega

theorem band_sub_l (a b : Bits) : bsub (band a b) a := by
  intro i h; change a i && b i = true at h; simp at h; exact h.1

theorem band_sub_r (a b : Bits) : bsub (band a b) b := by
  intro i h; change a i && b i = true at h; simp at h; exact h.2

theorem sub_band {a b c : Bits} (ha : bsub a b) (hb : bsub a c) : bsub a (band b c) := by
  intro i h; simp [band,ha i h,hb i h]

theorem sub_bor_l (a b : Bits) : bsub a (bor a b) := by
  intro i h; simp [bor,h]
theorem sub_bor_r (a b : Bits) : bsub b (bor a b) := by
  intro i h; simp [bor,h]

theorem band_of_sub {a b : Bits} (h : bsub a b) : band a b = a := by
  funext i; cases ha : a i <;> simp [band,ha,h i]

theorem band_comm (a b : Bits) : band a b = band b a := by
  funext i; exact Bool.and_comm _ _

theorem band_supp {n : Nat} {a b : Bits} (h : supp n a) : supp n (band a b) := by
  intro i hi; simp [band,h i hi]

theorem minus_supp {n : Nat} {a b : Bits} (h : supp n a) : supp n (minus a b) := by
  intro i hi; simp [minus,h i hi]

theorem bor_supp {n : Nat} {a b : Bits} (ha : supp n a) (hb : supp n b) : supp n (bor a b) := by
  intro i hi; simp [bor,ha i hi,hb i hi]

theorem supp_succ {n : Nat} {a : Bits} (h : supp n a) : supp (n+1) a := by
  intro i hi; exact h i (by omega)

theorem wt_succ_supp {n : Nat} {a : Bits} (h : supp n a) : wt (n+1) a = wt n a := by
  simp [wt,bit,h n (by omega)]

theorem hd_succ_supp {n : Nat} {a b : Bits} (ha : supp n a) (hb : supp n b) : hd (n+1) a b = hd n a b := by
  simp [hd,bit,ha n (by omega),hb n (by omega)]

theorem wt_positive_at {n i : Nat} {a : Bits} (hi : i < n) (ha : a i = true) : 0 < wt n a := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : i = n
    · subst i; simp [wt,bit,ha]
    · have hpos := ih (by omega)
      simp only [wt]; omega

theorem wt_zero_all {n : Nat} {a : Bits} (hs : supp n a) (h : wt n a = 0) : a = zeroBits := by
  funext i
  by_cases hi : i < n
  · cases ha : a i
    · rfl
    · exact False.elim (by have := wt_positive_at hi ha; omega)
  · exact hs i (by omega)

theorem wt_eq_of_sub_eq {n : Nat} {a b : Bits} (hb : supp n b) (h : bsub a b) (hw : wt n a = wt n b) : a = b := by
  have hw0 : wt n (minus b a) = 0 := by
    have ht := wt_minus n b a
    rw [band_comm b a, band_of_sub h] at ht
    omega
  have he := wt_zero_all (minus_supp hb) hw0
  funext i
  have hh := congrFun he i
  cases ha : a i <;> cases hb' : b i <;> simp [ha,hb']
  · simp [minus,zeroBits,ha,hb'] at hh
  · have := h i ha; simp [hb'] at this

theorem sub_of_hd_eq_diff {n : Nat} {a b : Bits} (ha : supp n a)
    (h : hd n a b + wt n a = wt n b) : bsub a b := by
  have hh := hd_decomp n a b
  have hi : wt n (band a b) = wt n a := by omega
  have he := wt_eq_of_sub_eq ha (band_sub_l a b) hi
  rw [←he] at *
  exact band_sub_r a b

theorem wt_zero_below (n : Nat) (a : Bits) (h : ∀ i, i < n → a i = false) : wt n a = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hz := ih (fun i hi => h i (by omega))
    simp [wt,bit,hz,h n (by omega)]

theorem wt_single {n i : Nat} (hi : i < n) : wt n (single i) = 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : i = n
    · subst i
      have hz := wt_zero_below n (single n) (by intro j hj; simp [single,show j ≠ n by omega])
      simp [wt,bit,single,hz]
    · have hh := ih (by omega)
      simp [wt,bit,single,show n ≠ i by omega,hh]

theorem wt_one_single {n : Nat} {a : Bits} (ha : supp n a) (hw : wt n a = 1) : ∃ i, i < n ∧ a = single i := by
  have hex : ∃ i, i < n ∧ a i = true := by
    classical
    by_cases hn : ∃ i, i < n ∧ a i = true
    · exact hn
    · have hz := wt_zero_below n a (by
        intro i hi
        cases hh : a i
        · rfl
        · exact False.elim (hn ⟨i,hi,hh⟩))
      omega
  obtain ⟨i,hi,hb⟩ := hex
  have hs : bsub (single i) a := by
    intro j hj
    have hj' : j = i := by simpa [single] using hj
    simpa [hj'] using hb
  exact ⟨i,hi,(wt_eq_of_sub_eq ha hs (by rw [hw,wt_single hi])).symm⟩

theorem omit_coordinate {n : Nat} {a s : Bits} (hs : supp n s) (h : bsub a s)
    (hw : wt n a + 1 = wt n s) : ∃ i, i < n ∧ s i = true ∧ a i = false ∧ minus s a = single i := by
  have h1 := wt_minus n s a
  rw [band_comm s a, band_of_sub h] at h1
  obtain ⟨i,hi,he⟩ := wt_one_single (minus_supp hs) (by omega : wt n (minus s a) = 1)
  have he' := congrFun he i
  have hh : s i = true ∧ a i = false := by simpa [minus,single] using he'
  exact ⟨i,hi,hh.1,hh.2,he⟩

-- If exactly one coordinate is omitted from a sublabel, it determines the
-- change in both intersection size and Hamming distance.
theorem omitted_intersection {n i : Nat} {a s t : Bits} (hi : i < n)
    (h : bsub a s) (he : minus s a = single i) :
    wt n (band a t) + bit (t i) = wt n (band s t) := by
  have hm := wt_minus n (band s t) a
  have h1 : band (band s t) a = band a t := by
    funext j
    cases ha : a j <;> cases ht : t j <;> simp [band,ha,ht,h j]
  have h2 : minus (band s t) a = band (single i) t := by
    funext j
    have hj := congrFun he j
    change (s j && !(a j)) = single i j at hj
    cases ha : a j <;> cases hs : s j <;> cases ht : t j <;> simp [minus,band,ha,hs,ht] at hj ⊢ <;> simpa [hj]
  rw [h1,h2] at hm
  by_cases ht : t i = true
  · have hb : band (single i) t = single i := by
      apply band_of_sub
      intro j hj
      have hji : j = i := by simpa [single] using hj
      simpa [hji] using ht
    rw [hb,wt_single hi] at hm
    simp [ht,bit]; omega
  · have hb : band (single i) t = zeroBits := by
      funext j
      by_cases hj : j = i
      · subst j; simp [band,single,zeroBits,ht]
      · simp [band,single,zeroBits,hj]
    rw [hb,wt_zeroBits] at hm
    simp [show t i = false by cases hti : t i <;> simp_all,bit]; omega

theorem omitted_distance {n i : Nat} {a s t : Bits} (hi : i < n)
    (h : bsub a s) (he : minus s a = single i) (hw : wt n a + 1 = wt n s) :
    hd n a t + 1 = hd n s t + 2 * bit (t i) := by
  have h1 := hd_decomp n a t
  have h2 := hd_decomp n s t
  have h3 := omitted_intersection (t := t) hi h he
  omega

theorem equal_weight_two_distance {n : Nat} {a b : Bits} {k : Nat}
    (ha : wt n a = k) (hb : wt n b = k) (hdab : hd n a b = 2) :
    wt n (band a b) + 1 = k ∧ wt n (minus a b) = 1 ∧ wt n (minus b a) = 1 := by
  have h1 := hd_decomp n a b
  have h2 := wt_minus n a b
  have h3 := wt_minus n b a
  rw [band_comm b a] at h3
  omega

theorem star_intersections {n : Nat} {a b c : Bits} {k : Nat}
    (hsa0 : supp n a) (hs : supp n c) (ha : wt n a = k) (hb : wt n b = k) (hc : wt n c = k)
    (hab : hd n a b = 2) (hca : hd n c a = 2) (hcb : hd n c b = 2)
    (hout : ¬ bsub c (bor a b)) : band c a = band a b ∧ band c b = band a b := by
  classical
  have hex : ∃ i, c i = true ∧ a i = false ∧ b i = false := by
    unfold bsub at hout
    obtain ⟨i,hi⟩ := Classical.not_forall.mp hout
    have hci : c i = true := by
      cases h : c i <;> simp_all
    have habi : bor a b i = false := by cases h : bor a b i <;> simp_all
    exact ⟨i,hci,by cases hai : a i <;> simp_all [bor],by cases hbi : b i <;> simp_all [bor]⟩
  obtain ⟨i,hci,hai,hbi⟩ := hex
  have hsa := (equal_weight_two_distance hc ha hca).2.1
  have hsb := (equal_weight_two_distance hc hb hcb).2.1
  obtain ⟨j,hj,hja⟩ := wt_one_single (minus_supp hs) hsa
  obtain ⟨l,hl,hlb⟩ := wt_one_single (minus_supp hs) hsb
  have hij : i = j := by
    have h := congrFun hja i
    simpa [minus,hci,hai,single] using h.symm
  have hil : i = l := by
    have h := congrFun hlb i
    simpa [minus,hci,hbi,single] using h.symm
  subst j; subst l
  have hsuba : bsub (band c a) (band a b) := by
    intro v hv
    change c v && a v = true at hv
    simp at hv
    have hvi : v ≠ i := by intro e; subst v; simp [hai] at hv
    have h := congrFun hlb v
    simp [minus,single,hvi,hv.1] at h
    simp [band,hv.2,h]
  have hsubb : bsub (band c b) (band a b) := by
    intro v hv
    change c v && b v = true at hv
    simp at hv
    have hvi : v ≠ i := by intro e; subst v; simp [hbi] at hv
    have h := congrFun hja v
    simp [minus,single,hvi,hv.1] at h
    simp [band,hv.2,h]
  have hw1 := (equal_weight_two_distance ha hb hab).1
  have hw2 := (equal_weight_two_distance hc ha hca).1
  have hw3 := (equal_weight_two_distance hc hb hcb).1
  exact ⟨wt_eq_of_sub_eq (band_supp hsa0) hsuba (by omega), wt_eq_of_sub_eq (band_supp hsa0) hsubb (by omega)⟩

end RootedMedian20

namespace RootedMedian20

structure RootMetric (V : Type) where
  d : V → V → Nat
  o : V
  self : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  zero : ∀ x y, d x y = 0 → x = y
  tri : ∀ x y z, d x z ≤ d x y + d y z
  geodesic : ∀ x y, x ≠ y → ∃ p, d x p = 1 ∧ d p y + 1 = d x y
  medico : ∀ x y, ∃ m, (d o m + d m x = d o x ∧ d o m + d m y = d o y ∧ d x m + d m y = d x y) ∧
    ∀ z, (d o z + d z x = d o x ∧ d o z + d z y = d o y ∧ d x z + d z y = d x y) → z = m

namespace RootMetric
variable {V : Type} (G : RootMetric V)

def h (x : V) := G.d G.o x
abbrev Median (x y m : V) := G.h m + G.d m x = G.h x ∧ G.h m + G.d m y = G.h y ∧ G.d x m + G.d m y = G.d x y

def Lower (p w : V) := G.d p w = 1 ∧ G.h p + 1 = G.h w

theorem median_unique {x y m m' : V} (hm : G.Median x y m) (hm' : G.Median x y m') : m = m' := by
  obtain ⟨z,_,hz⟩ := G.medico x y
  exact (hz m hm).trans (hz m' hm').symm

theorem edge_levels {x y : V} (he : G.d x y = 1) : G.Lower x y ∨ G.Lower y x := by
  obtain ⟨m,hm,_⟩ := G.medico x y
  have hz : G.d x m = 0 ∨ G.d m y = 0 := by omega
  rcases hz with hz | hz
  · have hxm := G.zero x m hz
    subst m
    left
    exact ⟨he,by unfold h; omega⟩
  · have hmy := G.zero m y hz
    subst m
    right
    have hs := G.symm y x
    exact ⟨by omega,by unfold h; omega⟩

theorem lower_exists {w : V} (hw : w ≠ G.o) : ∃ p, G.Lower p w := by
  obtain ⟨p,hp,hp'⟩ := G.geodesic w G.o hw
  have hs := G.symm p w
  have ht := G.symm p G.o
  have hw' := G.symm w G.o
  exact ⟨p,by unfold Lower h; omega⟩

theorem pred_pair_dist {w p r : V} (hp : G.Lower p w) (hr : G.Lower r w) (hne : p ≠ r) : G.d p r = 2 := by
  have ht := G.tri p w r
  have hs := G.symm w r
  have hn0 : G.d p r ≠ 0 := fun h => hne (G.zero p r h)
  have hn1 : G.d p r ≠ 1 := by
    intro h1
    rcases G.edge_levels h1 with he | he <;> unfold Lower at hp hr he <;> omega
  unfold Lower at hp hr
  omega

theorem pred_pair_lower {w p r : V} (hp : G.Lower p w) (hr : G.Lower r w) (hne : p ≠ r) : ∃ u, G.Lower u p ∧ G.Lower u r := by
  have hd := G.pred_pair_dist hp hr hne
  obtain ⟨u,hu,_⟩ := G.medico p r
  have hs := G.symm p u
  unfold Lower h at hp hr
  exact ⟨u,by unfold Lower h; omega,by unfold Lower h; omega⟩

theorem no_lower_above {w x : V} (hne : w ≠ x) (hx : G.h x ≤ G.h w) :
    ∃ p, G.Lower p w ∧ G.d w x = G.d p x + 1 := by
  obtain ⟨m,hm,_⟩ := G.medico w x
  have hmw : m ≠ w := by
    intro he
    subst m
    have hd : G.d w x ≠ 0 := fun h => hne (G.zero w x h)
    unfold h at hx
    omega
  obtain ⟨p,hwp,hpm⟩ := G.geodesic w m (Ne.symm hmw)
  have hs := G.symm w p
  have hsm := G.symm w m
  have hspm := G.symm p m
  have htm := G.tri G.o m p
  have htw := G.tri G.o p w
  have hpx := G.tri p m x
  have htx := G.tri w p x
  unfold h at hx
  exact ⟨p,by unfold Lower h; omega,by omega⟩

-- Exclude a K_{2,3} as a subgraph. In the actual graph bipartition from
-- edge_levels this is equivalent to excluding it as an induced subgraph.
def K23Free : Prop := ∀ w u p r s : V, p ≠ r → p ≠ s → r ≠ s → w ≠ u →
  G.d w p = 1 → G.d w r = 1 → G.d w s = 1 → G.d u p = 1 → G.d u r = 1 → G.d u s = 1 → False

-- A partial labelling with correct weights and all pairwise distances.
def Good (seen : List V) (n : Nat) (L : V → Bits) : Prop :=
  (∀ x, x ∈ seen → supp n (L x) ∧ wt n (L x) = G.h x) ∧
  (∀ x, x ∈ seen → ∀ y, y ∈ seen → hd n (L x) (L y) = G.d x y)

theorem hd_self (n : Nat) (a : Bits) : hd n a a = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [hd,bit,ih]

theorem hd_symm (n : Nat) (a b : Bits) : hd n a b = hd n b a := by
  induction n with
  | zero => rfl
  | succ n ih => cases ha : a n <;> cases hb : b n <;> simp [hd,bit,ha,hb,ih]

theorem good_inj {seen : List V} {n : Nat} {L : V → Bits} (hg : G.Good seen n L)
    {x y : V} (hx : x ∈ seen) (hy : y ∈ seen) (he : L x = L y) : x = y := by
  have h := hg.2 x hx y hy
  have hz := hd_self n (L y)
  rw [he,hz] at h
  exact G.zero x y h.symm

theorem good_median_label {seen : List V} {n : Nat} {L : V → Bits} (hg : G.Good seen n L)
    {x y m : V} (hx : x ∈ seen) (hy : y ∈ seen) (hm : m ∈ seen) (hmed : G.Median x y m) :
    L m = band (L x) (L y) := by
  have hwx := (hg.1 x hx).2
  have hwy := (hg.1 y hy).2
  have hwm := (hg.1 m hm).2
  have hmx := hg.2 m hm x hx
  have hmy := hg.2 m hm y hy
  have hxy := hg.2 x hx y hy
  have hxm := G.symm x m
  have hsubx := sub_of_hd_eq_diff (hg.1 m hm).1 (by omega : hd n (L m) (L x) + wt n (L m) = wt n (L x))
  have hsuby := sub_of_hd_eq_diff (hg.1 m hm).1 (by omega : hd n (L m) (L y) + wt n (L m) = wt n (L y))
  have hcnt := hd_decomp n (L x) (L y)
  exact wt_eq_of_sub_eq (band_supp (hg.1 x hx).1) (sub_band hsubx hsuby) (by omega)

theorem good_lower_intersection {seen : List V} {n : Nat} {L : V → Bits} (hg : G.Good seen n L)
    {p r u w : V} (hp : G.Lower p w) (hr : G.Lower r w) (hne : p ≠ r)
    (hup : G.Lower u p) (hur : G.Lower u r) (hps : p ∈ seen) (hrs : r ∈ seen) (hus : u ∈ seen) :
    L u = band (L p) (L r) := by
  have hd := G.pred_pair_dist hp hr hne
  have hs := G.symm p u
  unfold Lower at hp hr hup hur
  exact G.good_median_label hg hps hrs hus (by omega)

-- Extension lemma: all lower vertices have been processed, and no higher
-- vertex has been processed. Same-height vertices may be present in seen.
theorem extend_label {seen : List V} {n : Nat} {L : V → Bits} {w : V}
    (hg : G.Good seen n L) (hf : G.K23Free) (hw : w ∉ seen)
    (hlo : ∀ p, G.h p < G.h w → p ∈ seen) (hhi : ∀ p, p ∈ seen → G.h p ≤ G.h w) :
    ∃ S : Bits, supp (n+1) S ∧ wt (n+1) S = G.h w ∧
      ∀ x, x ∈ seen → hd (n+1) S (L x) = G.d w x := by
  classical
  by_cases hwroot : w = G.o
  · subst w
    refine ⟨zeroBits,by intro i hi; rfl,by simp [h,G.self],?_⟩
    intro x hx
    have hxx : G.d G.o x = 0 := by have := hhi x hx; unfold h at this; have := G.self G.o; omega
    have hxo := G.zero G.o x hxx
    subst x
    exact False.elim (hw hx)
  · obtain ⟨p,hp⟩ := G.lower_exists hwroot
    have hps : p ∈ seen := hlo p (by unfold Lower at hp; omega)
    have hpw := (hg.1 p hps).2
    by_cases hother : ∃ r, G.Lower r w ∧ r ≠ p
    · obtain ⟨r,hr,hpr⟩ := hother
      have hrs := hlo r (by unfold Lower at hr; omega)
      have hrw := (hg.1 r hrs).2
      have hprdist := G.pred_pair_dist hp hr (Ne.symm hpr)
      have hp_r := hg.2 p hps r hrs
      let S := bor (L p) (L r)
      have hSsupp : supp n S := bor_supp (hg.1 p hps).1 (hg.1 r hrs).1
      have hSwt : wt n S = G.h w := by
        have hu := wt_union n (L p) (L r)
        have hd := hd_decomp n (L p) (L r)
        unfold S
        unfold Lower at hp hr
        omega
      have hsub : ∀ z, G.Lower z w → bsub (L z) S := by
        intro z hz
        by_cases hzp : z = p
        · subst z; exact sub_bor_l _ _
        by_cases hzr : z = r
        · subst z; exact sub_bor_r _ _
        by_cases hsubz : bsub (L z) S
        · exact hsubz
        · have hzs := hlo z (by unfold Lower at hz; omega)
          have hzw := (hg.1 z hzs).2
          have hzp2 := G.pred_pair_dist hz hp hzp
          have hzr2 := G.pred_pair_dist hz hr hzr
          have hzpd := hg.2 z hzs p hps
          have hzrd := hg.2 z hzs r hrs
          have hstar := star_intersections (hg.1 p hps).1 (hg.1 z hzs).1
            hpw (by unfold Lower at hp hr; omega : wt n (L r) = G.h p)
            (by unfold Lower at hp hz; omega : wt n (L z) = G.h p)
            (by omega : hd n (L p) (L r) = 2) (by omega : hd n (L z) (L p) = 2)
            (by omega : hd n (L z) (L r) = 2) hsubz
          obtain ⟨u,hup,hur⟩ := G.pred_pair_lower hp hr (Ne.symm hpr)
          obtain ⟨v,hvz,hvp⟩ := G.pred_pair_lower hz hp hzp
          obtain ⟨t,htz,htr⟩ := G.pred_pair_lower hz hr hzr
          have hus := hlo u (by unfold Lower at hup hp; omega)
          have hvs := hlo v (by unfold Lower at hvz hz; omega)
          have hts := hlo t (by unfold Lower at htz hz; omega)
          have hLu := G.good_lower_intersection hg hp hr (Ne.symm hpr) hup hur hps hrs hus
          have hLv := G.good_lower_intersection hg hz hp hzp hvz hvp hzs hps hvs
          have hLt := G.good_lower_intersection hg hz hr hzr htz htr hzs hrs hts
          have hvu := G.good_inj hg hvs hus (hLv.trans (hstar.1.trans hLu.symm))
          have htu := G.good_inj hg hts hus (hLt.trans (hstar.2.trans hLu.symm))
          subst v; subst t
          have hwu : w ≠ u := by intro he; subst u; unfold Lower at hp hup; omega
          have hwp := G.symm w p
          have hwr := G.symm w r
          have hwz := G.symm w z
          exact False.elim (hf w u p r z (Ne.symm hpr) (Ne.symm hzp) (Ne.symm hzr) hwu
            (hwp.trans hp.1) (hwr.trans hr.1) (hwz.trans hz.1) hup.1 hur.1 hvz.1)
      have homit : ∀ z, G.Lower z w → ∃ i, i < n ∧ S i = true ∧ L z i = false ∧ minus S (L z) = single i := by
        intro z hz
        have hzs := hlo z (by unfold Lower at hz; omega)
        have hzw := (hg.1 z hzs).2
        exact omit_coordinate hSsupp (hsub z hz) (by unfold Lower at hz; omega)
      refine ⟨S,supp_succ hSsupp,by rw [wt_succ_supp hSsupp,hSwt],?_⟩
      intro x hx
      rw [hd_succ_supp hSsupp (hg.1 x hx).1]
      have hne : w ≠ x := fun he => hw (he ▸ hx)
      obtain ⟨z,hz,hzd⟩ := G.no_lower_above hne (hhi x hx)
      have hzs := hlo z (by unfold Lower at hz; omega)
      have hzd' := hg.2 z hzs x hx
      obtain ⟨i,hi,_,_,hei⟩ := homit z hz
      have hh := omitted_distance (t := L x) hi (hsub z hz) hei (by have := (hg.1 z hzs).2; unfold Lower at hz; omega)
      by_cases hcase : ∃ z i, G.Lower z w ∧ i < n ∧ minus S (L z) = single i ∧ L x i = false
      · obtain ⟨v,j,hv,hj,hej,hxj⟩ := hcase
        have hvs := hlo v (by unfold Lower at hv; omega)
        have hvd := hg.2 v hvs x hx
        have hvw := G.symm w v
        have hvtri := G.tri w v x
        have hvh := omitted_distance (t := L x) hj (hsub v hv) hej (by have := (hg.1 v hvs).2; unfold Lower at hv; omega)
        simp [hxj,bit] at hvh
        have hb : 0 ≤ bit (L x i) := Nat.zero_le _
        unfold Lower at hv
        omega
      · have hall : ∀ v j, G.Lower v w → j < n → minus S (L v) = single j → L x j = true := by
          intro v j hv hj hej
          cases hxj : L x j
          · exact False.elim (hcase ⟨v,j,hv,hj,hej,hxj⟩)
          · rfl
        have hxi := hall z i hz hi hei
        simp [hxi,bit] at hh
        have hbad : G.d w x = hd n S (L x) + 2 := by omega
        have hmaux : ∀ v, G.Lower v w → ∃ m, G.Median w x m ∧ m ∈ seen ∧ L m = band (L v) (L x) := by
          intro v hv
          have hvs := hlo v (by unfold Lower at hv; omega)
          obtain ⟨m,hm,_⟩ := G.medico v x
          have hms := hlo m (by unfold Lower h at hv; unfold h; omega)
          have hml := G.good_median_label hg hvs hx hms hm
          obtain ⟨j,hj,_,_,hej⟩ := homit v hv
          have hxj := hall v j hv hj hej
          have hjd := omitted_distance (t := L x) hj (hsub v hv) hej (by have := (hg.1 v hvs).2; unfold Lower at hv; omega)
          simp [hxj,bit] at hjd
          have hdist := hg.2 v hvs x hx
          have hsym := G.symm w v
          have hsym' := G.symm v m
          have htri := G.tri w v m
          have hroot := G.tri G.o m w
          have hsymm := G.symm m w
          unfold Lower h at hv
          exact ⟨m,by unfold Median h; omega,hms,hml⟩
        obtain ⟨mp,hmp,hmpseen,hmpL⟩ := hmaux p hp
        obtain ⟨mr,hmr,hmrseen,hmrL⟩ := hmaux r hr
        have hme := G.median_unique hmp hmr
        have hL := congrArg L hme
        rw [hmpL,hmrL] at hL
        obtain ⟨ip,hip,hSip,hLip,hep⟩ := homit p hp
        have hxip := hall p ip hp hip hep
        have hdiff : L r ip = true := by
          change (L p ip || L r ip) = true at hSip
          simp [hLip] at hSip
          exact hSip
        have hcontr := congrFun hL ip
        simp [band,hLip,hdiff,hxip] at hcontr
    · let S := bor (L p) (single n)
      have hS : supp (n+1) S := by
        intro i hi
        have hp0 := (hg.1 p hps).1 i (by omega)
        simp [S,bor,single,hp0,show i ≠ n by omega]
      have hW : wt (n+1) S = G.h w := by
        have hband : band (L p) (single n) = zeroBits := by
          funext i
          by_cases he : i = n
          · subst i; simp [band,single,zeroBits,(hg.1 p hps).1 n (by omega)]
          · simp [band,single,zeroBits,he]
        have hu := wt_union (n+1) (L p) (single n)
        rw [hband,wt_zeroBits,wt_single (by omega : n < n+1),wt_succ_supp (hg.1 p hps).1] at hu
        unfold S
        unfold Lower at hp
        omega
      refine ⟨S,hS,hW,?_⟩
      intro x hx
      have hne : w ≠ x := fun he => hw (he ▸ hx)
      obtain ⟨z,hz,hzd⟩ := G.no_lower_above hne (hhi x hx)
      have he : z = p := by
        by_cases hne' : z = p
        · exact hne'
        · exact False.elim (hother ⟨z,hz,hne'⟩)
      subst z
      have hpd := hg.2 p hps x hx
      have hband : band S (L x) = band (L p) (L x) := by
        funext i
        by_cases he : i = n
        · subst i; simp [band,S,bor,(hg.1 x hx).1 n (by omega)]
        · simp [band,S,bor,single,he]
      have h1 := hd_decomp (n+1) S (L x)
      have h2 := hd_decomp n (L p) (L x)
      rw [hband,wt_succ_supp (band_supp (hg.1 p hps).1),wt_succ_supp (hg.1 x hx).1,hW] at h1
      unfold Lower at hp
      omega

end RootMetric
end RootedMedian20

namespace RootedMedian20
namespace RootMetric
variable {V : Type} (G : RootMetric V)

theorem extend_good {seen : List V} {n : Nat} {L : V → Bits} {w : V}
    (hg : G.Good seen n L) (hf : G.K23Free) (hw : w ∉ seen)
    (hlo : ∀ p, G.h p < G.h w → p ∈ seen) (hhi : ∀ p, p ∈ seen → G.h p ≤ G.h w) :
    ∃ L' : V → Bits, G.Good (w::seen) (n+1) L' := by
  classical
  obtain ⟨S,hS,hW,hD⟩ := G.extend_label hg hf hw hlo hhi
  let L' := fun x => if x = w then S else L x
  have hwL : L' w = S := by simp [L']
  have hsL : ∀ x, x ∈ seen → L' x = L x := by
    intro x hx
    have hne : x ≠ w := fun he => hw (he ▸ hx)
    simp [L',hne]
  refine ⟨L',?_,?_⟩
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · rw [hwL]; exact ⟨hS,hW⟩
    · rw [hsL x hx]
      exact ⟨supp_succ (hg.1 x hx).1, (wt_succ_supp (hg.1 x hx).1).trans (hg.1 x hx).2⟩
  · intro x hx y hy
    rcases List.mem_cons.mp hx with hxw | hx
    · subst x
      rcases List.mem_cons.mp hy with hyw | hy
      · subst y; rw [hwL,hd_self,G.self]
      · rw [hwL,hsL y hy]; exact hD y hy
    · rcases List.mem_cons.mp hy with hyw | hy
      · subst y; rw [hsL x hx,hwL,hd_symm,G.symm x w]; exact hD x hx
      · rw [hsL x hx,hsL y hy,hd_succ_supp (hg.1 x hx).1 (hg.1 y hy).1]
        exact hg.2 x hx y hy

-- Process an arbitrary sorted enumeration, maintaining coverage,
-- disjointness, and the ordering invariant, not assuming labels exist.
theorem process (hf : G.K23Free) (remaining : List V) :
    ∀ (seen : List V) (n : Nat) (L : V → Bits),
    G.Good seen n L → remaining.Nodup →
    remaining.Pairwise (fun a b => G.h a ≤ G.h b) →
    (∀ x, x ∈ seen → x ∉ remaining) →
    (∀ x, x ∈ seen → ∀ y, y ∈ remaining → G.h x ≤ G.h y) →
    (∀ x, x ∈ seen ∨ x ∈ remaining) →
    ∃ (k : Nat) (M : V → Bits), ∀ x, supp k (M x) ∧ wt k (M x) = G.h x ∧
      ∀ y, hd k (M x) (M y) = G.d x y := by
  induction remaining with
  | nil =>
    intro seen n L hg _ _ _ _ hcover
    have hall : ∀ x, x ∈ seen := by intro x; simpa using hcover x
    exact ⟨n,L,fun x => ⟨(hg.1 x (hall x)).1,(hg.1 x (hall x)).2,fun y => hg.2 x (hall x) y (hall y)⟩⟩
  | cons w rem ih =>
    intro seen n L hg hnod hsorted hdis horder hcover
    have hnod' := List.nodup_cons.mp hnod
    have hsort' := List.pairwise_cons.mp hsorted
    have hw : w ∉ seen := fun hs => hdis w hs (by simp)
    have hlo : ∀ p, G.h p < G.h w → p ∈ seen := by
      intro p hp
      rcases hcover p with hps | hpr
      · exact hps
      · rcases List.mem_cons.mp hpr with rfl | hpr
        · omega
        · have hh := hsort'.1 p hpr; omega
    obtain ⟨M,hm⟩ := G.extend_good hg hf hw hlo (fun p hp => horder p hp w (by simp))
    apply ih (w::seen) (n+1) M hm hnod'.2 hsort'.2
    · intro p hp hpr
      rcases List.mem_cons.mp hp with rfl | hp
      · exact hnod'.1 hpr
      · exact hdis p hp (List.mem_cons.mpr (Or.inr hpr))
    · intro p hp y hy
      rcases List.mem_cons.mp hp with rfl | hp
      · exact hsort'.1 y hy
      · exact horder p hp y (List.mem_cons.mpr (Or.inr hy))
    · intro p
      rcases hcover p with hps | hpr
      · exact Or.inl (List.mem_cons.mpr (Or.inr hps))
      · rcases List.mem_cons.mp hpr with h | hpr
        · exact Or.inl (List.mem_cons.mpr (Or.inl h))
        · exact Or.inr hpr

-- The full source theorem at metric level. A finite undirected connected
-- graph has such a metric by ordinary shortest paths. The returned finite
-- support bit-functions are vertices of the k-dimensional hypercube.
theorem partial_cube (hf : G.K23Free) (vertices : List V) (hn : vertices.Nodup)
    (hc : ∀ x, x ∈ vertices) :
    ∃ (k : Nat) (M : V → Bits), ∀ x, supp k (M x) ∧ wt k (M x) = G.h x ∧
      ∀ y, hd k (M x) (M y) = G.d x y := by
  let r := fun a b : V => decide (G.h a ≤ G.h b)
  let rem := vertices.mergeSort r
  have hperm := List.mergeSort_perm vertices r
  have hn' := hperm.nodup_iff.mpr hn
  have hsort : rem.Pairwise (fun a b => r a b = true) := List.pairwise_mergeSort (le := r)
    (fun a b c hab hbc => by simp [r] at hab hbc ⊢; omega)
    (fun a b => by simp [r]; omega) vertices
  have hs : rem.Pairwise (fun a b => G.h a ≤ G.h b) := by
    apply List.Pairwise.imp _ hsort
    intro a b hab; simpa [r] using hab
  exact G.process hf rem [] 0 (fun _ => zeroBits)
    ⟨by simp,by simp⟩ hn' hs (by simp) (by simp)
    (fun x => Or.inr (hperm.mem_iff.mpr (hc x)))

-- Faithfulness to the finite hypercube: explicit injectivity (rather than
-- merely an equality of pseudodistances) and adjacency preservation.
theorem partial_cube_injective (hf : G.K23Free) (vertices : List V) (hn : vertices.Nodup)
    (hc : ∀ x, x ∈ vertices) :
    ∃ (k : Nat) (M : V → Bits), (∀ x, supp k (M x)) ∧
      (∀ x y, M x = M y → x = y) ∧
      ∀ x y, hd k (M x) (M y) = G.d x y := by
  obtain ⟨k,M,hM⟩ := G.partial_cube hf vertices hn hc
  refine ⟨k,M,fun x => (hM x).1,?_,fun x y => (hM x).2.2 y⟩
  intro x y he
  have h := (hM x).2.2 y
  rw [he,hd_self] at h
  exact G.zero x y h.symm

end RootMetric
#print axioms RootMetric.extend_label
#print axioms RootMetric.partial_cube
#print axioms RootMetric.partial_cube_injective
end RootedMedian20

namespace RootedMedian20
namespace RootMetric
variable {V : Type} (G : RootMetric V)

def Convex (P : V → Prop) : Prop := ∀ x y z, P x → P y →
  G.d x z + G.d z y = G.d x y → P z

def MedianAt (r x y m : V) : Prop := G.d r m + G.d m x = G.d r x ∧
  G.d r m + G.d m y = G.d r y ∧ G.d x m + G.d m y = G.d x y

def MedicoOn (P : V → Prop) (r : V) : Prop := P r ∧ ∀ x y, P x → P y →
  ∃ m, P m ∧ G.MedianAt r x y m ∧ ∀ z, P z → G.MedianAt r x y z → z = m

-- A nonempty predicate on natural numbers has a minimum: no finite vertex
-- enumeration is needed for the convex inheritance theorem.
theorem exists_min_nat_pred (P : Nat → Prop) (hn : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
  obtain ⟨k,hk⟩ := hn
  have h : ∀ k, P k → ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro hk
      classical
      by_cases he : ∃ m, m < k ∧ P m
      · obtain ⟨m,hm,hpm⟩ := he
        exact ih m hm hpm
      · refine ⟨k,hk,?_⟩
        intro m hm
        by_cases hlt : m < k
        · exact False.elim (he ⟨m,hlt,hm⟩)
        · omega
  exact h k hk

theorem nearest_exists {P : V → Prop} (hne : ∃ x, P x) :
    ∃ p, P p ∧ ∀ x, P x → G.h p ≤ G.h x := by
  obtain ⟨x,hx⟩ := hne
  obtain ⟨n,⟨p,hp,hpn⟩,hmin⟩ := exists_min_nat_pred (fun n => ∃ p, P p ∧ G.h p = n) ⟨G.h x,x,hx,rfl⟩
  refine ⟨p,hp,?_⟩
  intro x hx
  rw [hpn]
  exact hmin (G.h x) ⟨x,hx,rfl⟩

theorem nearest_gate {P : V → Prop} (hc : G.Convex P) {p : V} (hp : P p)
    (hmin : ∀ x, P x → G.h p ≤ G.h x) {x : V} (hx : P x) :
    G.h p + G.d p x = G.h x := by
  obtain ⟨m,hm,_⟩ := G.medico p x
  have hmem := hc p x m hp hx hm.2.2
  have hmh := hmin m hmem
  unfold h at hmh
  have hz : G.d m p = 0 := by omega
  have hmp := G.zero m p hz
  subst m
  exact hm.2.1

theorem nearest_unique {P : V → Prop} (hc : G.Convex P) {p r : V}
    (hp : P p) (hr : P r) (hmin : ∀ x, P x → G.h p ≤ G.h x)
    (hmin' : ∀ x, P x → G.h r ≤ G.h x) : p = r := by
  have hh := G.nearest_gate hc hp hmin hr
  have hrp := hmin' p hp
  exact G.zero p r (by omega)

theorem convex_medico_of_min {P : V → Prop} (hc : G.Convex P) {p : V} (hp : P p)
    (hmin : ∀ x, P x → G.h p ≤ G.h x) : G.MedicoOn P p := by
  refine ⟨hp,?_⟩
  intro x y hx hy
  obtain ⟨m,hm,hu⟩ := G.medico x y
  have hmem := hc x y m hx hy hm.2.2
  have hpx := G.nearest_gate hc hp hmin hx
  have hpy := G.nearest_gate hc hp hmin hy
  have hpm := G.nearest_gate hc hp hmin hmem
  unfold h at hpx hpy hpm
  refine ⟨m,hmem,by unfold MedianAt; omega,?_⟩
  intro z hz hmed
  have hpz := G.nearest_gate hc hp hmin hz
  unfold h at hpz
  unfold MedianAt at hmed
  apply hu
  omega

theorem convex_medico {P : V → Prop} (hc : G.Convex P) (hne : ∃ x, P x) :
    ∃ p, G.MedicoOn P p := by
  obtain ⟨p,hp,hmin⟩ := G.nearest_exists hne
  exact ⟨p,G.convex_medico_of_min hc hp hmin⟩

-- Convex K_{2,3} in the K_{2,4}-free case. All six cross-part distances
-- are one. Distinctness within the parts and positive cross distances
-- imply the five vertices are pairwise distinct.
def K24Free : Prop := ∀ a b x y z t : V, a ≠ b → x ≠ y → x ≠ z → x ≠ t → y ≠ z → y ≠ t → z ≠ t →
  G.d a x = 1 → G.d a y = 1 → G.d a z = 1 → G.d a t = 1 →
  G.d b x = 1 → G.d b y = 1 → G.d b z = 1 → G.d b t = 1 → False

theorem same_height_pair_lower_unique {x y u v : V} (hne : x ≠ y)
    (hxu : G.Lower u x) (hyu : G.Lower u y) (hxv : G.Lower v x) (hyv : G.Lower v y) : u = v := by
  have hxy : G.d x y = 2 := by
    have hsym := G.symm x u
    have ht := G.tri x u y
    have hn0 : G.d x y ≠ 0 := fun h => hne (G.zero x y h)
    have hn1 : G.d x y ≠ 1 := by
      intro hd
      rcases G.edge_levels hd with h | h <;> unfold Lower at h hxu hyu <;> omega
    unfold Lower at hxu hyu
    omega
  apply G.median_unique (x:=x) (y:=y)
  · have hs := G.symm x u
    unfold Lower at hxu hyu
    omega
  · have hs := G.symm x v
    unfold Lower at hxv hyv
    omega

theorem same_height_pair_upper_unique {x y u v : V} (hne : x ≠ y)
    (hxu : G.Lower x u) (hyu : G.Lower y u) (hxv : G.Lower x v) (hyv : G.Lower y v) : u = v := by
  classical
  by_cases he : u = v
  · exact he
  · exact False.elim (hne (G.same_height_pair_lower_unique he hxu hxv hyu hyv))

theorem equal_height_at_most_two {x y u v t : V} (hne : x ≠ y)
    (huv : u ≠ v) (hut : u ≠ t) (hvt : v ≠ t) (hh : G.h x = G.h y)
    (hxu : G.d x u = 1) (hyu : G.d y u = 1)
    (hxv : G.d x v = 1) (hyv : G.d y v = 1)
    (hxt : G.d x t = 1) (hyt : G.d y t = 1) : False := by
  have orient (z : V) (hxz : G.d x z = 1) (hyz : G.d y z = 1) :
      (G.Lower z x ∧ G.Lower z y) ∨ (G.Lower x z ∧ G.Lower y z) := by
    rcases G.edge_levels hxz with h1 | h1 <;> rcases G.edge_levels hyz with h2 | h2
    · exact Or.inr ⟨h1,h2⟩
    · unfold Lower at h1 h2; omega
    · unfold Lower at h1 h2; omega
    · exact Or.inl ⟨h1,h2⟩
  rcases orient u hxu hyu with ⟨hu1,hu2⟩ | ⟨hu1,hu2⟩ <;>
    rcases orient v hxv hyv with ⟨hv1,hv2⟩ | ⟨hv1,hv2⟩ <;>
    rcases orient t hxt hyt with ⟨ht1,ht2⟩ | ⟨ht1,ht2⟩
  · exact huv (G.same_height_pair_lower_unique hne hu1 hu2 hv1 hv2)
  · exact huv (G.same_height_pair_lower_unique hne hu1 hu2 hv1 hv2)
  · exact hut (G.same_height_pair_lower_unique hne hu1 hu2 ht1 ht2)
  · exact hvt (G.same_height_pair_upper_unique hne hv1 hv2 ht1 ht2)
  · exact hvt (G.same_height_pair_lower_unique hne hv1 hv2 ht1 ht2)
  · exact hut (G.same_height_pair_upper_unique hne hu1 hu2 ht1 ht2)
  · exact huv (G.same_height_pair_upper_unique hne hu1 hu2 hv1 hv2)
  · exact huv (G.same_height_pair_upper_unique hne hu1 hu2 hv1 hv2)

theorem cross_dist_two {x y z : V} (hne : x ≠ y) (hxz : G.d x z = 1) (hyz : G.d y z = 1) : G.d x y = 2 := by
  have hn0 : G.d x y ≠ 0 := fun h => hne (G.zero x y h)
  have hs := G.symm z y
  have ht := G.tri x z y
  have hn1 : G.d x y ≠ 1 := by
    intro h
    rcases G.edge_levels h with h1 | h1 <;> rcases G.edge_levels hxz with h2 | h2 <;> rcases G.edge_levels hyz with h3 | h3 <;>
      unfold Lower at h1 h2 h3 <;> omega
  omega

theorem middle_same_height {a b x y z : V} (hab : a ≠ b)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hax : G.d a x = 1) (hay : G.d a y = 1) (haz : G.d a z = 1)
    (hbx : G.d b x = 1) (hby : G.d b y = 1) (hbz : G.d b z = 1) :
    G.h x = G.h y ∧ G.h x = G.h z := by
  have hn : G.h a ≠ G.h b := fun he => G.equal_height_at_most_two hab hxy hxz hyz he hax hbx hay hby haz hbz
  rcases G.edge_levels hax with h1 | h1 <;> rcases G.edge_levels hbx with h2 | h2 <;>
    rcases G.edge_levels hay with h3 | h3 <;> rcases G.edge_levels hby with h4 | h4 <;>
    rcases G.edge_levels haz with h5 | h5 <;> rcases G.edge_levels hbz with h6 | h6 <;>
    unfold Lower at h1 h2 h3 h4 h5 h6 <;> omega

theorem convex_K23 (hf : G.K24Free) {a b x y z : V} (hab : a ≠ b)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hax : G.d a x = 1) (hay : G.d a y = 1) (haz : G.d a z = 1)
    (hbx : G.d b x = 1) (hby : G.d b y = 1) (hbz : G.d b z = 1) :
    G.Convex (fun v => v = a ∨ v = b ∨ v = x ∨ v = y ∨ v = z) := by
  classical
  let P := fun v => v = a ∨ v = b ∨ v = x ∨ v = y ∨ v = z
  have hmid := G.middle_same_height hab hxy hxz hyz hax hay haz hbx hby hbz
  have habd := G.cross_dist_two hab hax hbx
  have hsax := G.symm x a
  have hsay := G.symm y a
  have hsaz := G.symm z a
  have hsbx := G.symm x b
  have hsby := G.symm y b
  have hsbz := G.symm z b
  have hxyd := G.cross_dist_two hxy (hsax.trans hax) (hsay.trans hay)
  have hxzd := G.cross_dist_two hxz (hsax.trans hax) (hsaz.trans haz)
  have hyzd := G.cross_dist_two hyz (hsay.trans hay) (hsaz.trans haz)
  have hends : ∀ t, G.d a t = 1 → G.d b t = 1 → P t := by
    intro t hat hbt
    by_cases htx : t = x
    · exact Or.inr (Or.inr (Or.inl htx))
    by_cases hty : t = y
    · exact Or.inr (Or.inr (Or.inr (Or.inl hty)))
    by_cases htz : t = z
    · exact Or.inr (Or.inr (Or.inr (Or.inr htz)))
    exact False.elim (hf a b x y z t hab hxy hxz (Ne.symm htx) hyz (Ne.symm hty) (Ne.symm htz)
      hax hay haz hat hbx hby hbz hbt)
  have hmids : ∀ u v t, u ≠ v → G.h u = G.h v → G.d u a = 1 → G.d v a = 1 →
      G.d u b = 1 → G.d v b = 1 → G.d u t = 1 → G.d v t = 1 → P t := by
    intro u v t huv hh hua hva hub hvb hut hvt
    by_cases hta : t = a
    · exact Or.inl hta
    by_cases htb : t = b
    · exact Or.inr (Or.inl htb)
    exact False.elim (G.equal_height_at_most_two huv hab (Ne.symm hta) (Ne.symm htb) hh hua hva hub hvb hut hvt)
  have short (u v t : V) (hu : P u) (hv : P v) (hd : G.d u v ≤ 1) (ht : G.d u t + G.d t v = G.d u v) : P t := by
    have hzero : G.d u t = 0 ∨ G.d t v = 0 := by omega
    rcases hzero with hzero | hzero
    · have he := G.zero u t hzero; simpa [he] using hu
    · have he := G.zero t v hzero; simpa [he] using hv
  have mid (u v t : V) (hu : P u) (hv : P v) (hd : G.d u v = 2) (ht : G.d u t + G.d t v = G.d u v)
      (h : G.d u t = 1 → G.d v t = 1 → P t) : P t := by
    by_cases hz : G.d u t = 0
    · have he := G.zero u t hz; simpa [he] using hu
    by_cases hz' : G.d t v = 0
    · have he := G.zero t v hz'; simpa [he] using hv
    have hs := G.symm v t
    exact h (by omega) (by omega)
  change ∀ u v t, P u → P v → G.d u t + G.d t v = G.d u v → P t
  intro u v t hu hv ht
  have htu := G.symm t u
  have htv := G.symm t v
  have huv := G.symm u v
  -- Avoid enumerating 25 separate cases: establish the result for all
  -- ordered pairs by symmetric distance and the three types above.
  have solve (u v : V) (hu : P u) (hv : P v) (ht : G.d u t + G.d t v = G.d u v) :
      P t := by
    rcases hu with he | he | he | he | he <;> subst u <;>
      rcases hv with he | he | he | he | he <;> subst v
    all_goals first
    | exact short _ _ t (by simp [P]) (by simp [P]) (by first | rw [G.self]; omega | omega) ht
    | exact mid a b t (by simp [P]) (by simp [P]) habd ht (hends t)
    | exact mid b a t (by simp [P]) (by simp [P]) ((G.symm b a).trans habd) ht (fun h1 h2 => hends t h2 h1)
    | exact mid x y t (by simp [P]) (by simp [P]) hxyd ht (hmids x y t hxy hmid.1 (hsax.trans hax) (hsay.trans hay) (hsbx.trans hbx) (hsby.trans hby))
    | exact mid y x t (by simp [P]) (by simp [P]) ((G.symm y x).trans hxyd) ht (hmids y x t (Ne.symm hxy) hmid.1.symm (hsay.trans hay) (hsax.trans hax) (hsby.trans hby) (hsbx.trans hbx))
    | exact mid x z t (by simp [P]) (by simp [P]) hxzd ht (hmids x z t hxz hmid.2 (hsax.trans hax) (hsaz.trans haz) (hsbx.trans hbx) (hsbz.trans hbz))
    | exact mid z x t (by simp [P]) (by simp [P]) ((G.symm z x).trans hxzd) ht (hmids z x t (Ne.symm hxz) hmid.2.symm (hsaz.trans haz) (hsax.trans hax) (hsbz.trans hbz) (hsbx.trans hbx))
    | exact mid y z t (by simp [P]) (by simp [P]) hyzd ht (hmids y z t hyz (hmid.1.symm.trans hmid.2) (hsay.trans hay) (hsaz.trans haz) (hsby.trans hby) (hsbz.trans hbz))
    | exact mid z y t (by simp [P]) (by simp [P]) ((G.symm z y).trans hyzd) ht (hmids z y t (Ne.symm hyz) (hmid.2.symm.trans hmid.1) (hsaz.trans haz) (hsay.trans hay) (hsbz.trans hbz) (hsby.trans hby))
  exact solve u v hu hv ht

end RootMetric
#print axioms RootMetric.nearest_unique
#print axioms RootMetric.convex_medico
#print axioms RootMetric.convex_K23
end RootedMedian20
