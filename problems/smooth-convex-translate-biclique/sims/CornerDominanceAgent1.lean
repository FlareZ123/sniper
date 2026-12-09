import Std

namespace CornerDominanceAgent1
abbrev Point := Nat × Nat

def rect (lo h w : Nat) : List Point :=
  (List.range h).flatMap (fun i => (List.range w).map (fun j => (lo+i+1,j+1)))

theorem sum_const (xs : List α) (c : Nat) : (xs.map (fun _ => c)).sum = xs.length*c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem rect_length (lo h w : Nat) : (rect lo h w).length = h*w := by
  unfold rect
  rw [List.length_flatMap]
  simp only [List.length_map, List.length_range, sum_const]

theorem rect_card (xs : List Point) (hn : xs.Nodup) (lo h w : Nat)
    (hb : ∀ s ∈ xs, lo < s.1 ∧ s.1 ≤ lo+h ∧ 0 < s.2 ∧ s.2 ≤ w) : xs.length ≤ h*w := by
  rw [← rect_length lo h w]
  apply hn.length_le_of_subset
  intro s hs
  have hh := hb s hs
  unfold rect
  apply List.mem_flatMap.mpr
  refine ⟨s.1-lo-1,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  refine ⟨s.2-1,List.mem_range.mpr (by omega),?_⟩
  exact Prod.ext (by omega) (by omega)

def weight (D : Nat) (r s : Point) : Nat := D / (max r.1 s.1 * max r.2 s.2)
def total (D : Nat) (r : Point) (xs : List Point) : Nat := (xs.map (weight D r)).sum

theorem total_le_const (D : Nat) (r : Point) (xs : List Point) (c : Nat)
    (h : ∀ s ∈ xs, weight D r s ≤ c) : total D r xs ≤ xs.length*c := by
  induction xs with
  | nil => simp [total]
  | cons s xs ih =>
    have hs := h s (by simp)
    have ht := ih (fun z hz => h z (List.mem_cons_of_mem _ hz))
    simp only [total, List.map_cons, List.sum_cons, List.length_cons] at *
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem total_split (D : Nat) (r : Point) (xs : List Point) (f : Point → Bool) :
    total D r xs = total D r (xs.filter f) + total D r (xs.filter (fun s => !f s)) := by
  induction xs with
  | nil => simp [total]
  | cons s xs ih =>
    cases hf : f s <;> simp [total, hf] at * <;> omega

theorem core_cap (D : Nat) (r : Point) (_hr : 0 < r.1 ∧ 0 < r.2) (xs : List Point)
    (hn : xs.Nodup) (hb : ∀ s ∈ xs, 0 < s.1 ∧ s.1 ≤ r.1 ∧ 0 < s.2 ∧ s.2 ≤ r.2) :
    total D r xs ≤ D := by
  have hcard := rect_card xs hn 0 r.1 r.2 (by simpa using hb)
  have hw := total_le_const D r xs (D/(r.1*r.2)) (by
    intro s hs
    have hh := hb s hs
    simp [weight, Nat.max_eq_left hh.2.1, Nat.max_eq_left hh.2.2.2])
  exact Nat.le_trans hw (Nat.le_trans (Nat.mul_le_mul_right _ hcard) (Nat.mul_div_le D (r.1*r.2)))

/-- A dyadic mixed slab contains at most r1*r2 charged lattice pairs. -/
theorem mixed_slab_card (r : Point) (hr : 0 < r.1 ∧ 0 < r.2) (k : Nat) (hk : 0 < k)
    (xs : List Point) (hn : xs.Nodup)
    (hb : ∀ s ∈ xs, k*r.1 < s.1 ∧ s.1 ≤ 2*(k*r.1) ∧ 0 < s.2 ∧ s.1*s.2 ≤ r.1*r.2) :
    xs.length ≤ r.1*r.2 := by
  have hcard := rect_card xs hn (k*r.1) (k*r.1) (r.2/k) (by
    intro s hs
    have hh := hb s hs
    refine ⟨hh.1, by omega, hh.2.2.1, ?_⟩
    apply (Nat.le_div_iff_mul_le hk).mpr
    have hmul := Nat.mul_le_mul_right s.2 (Nat.le_of_lt hh.1)
    have hmul' : r.1*(s.2*k) ≤ r.1*r.2 := by
      calc
        r.1*(s.2*k) = (k*r.1)*s.2 := by ac_rfl
        _ ≤ s.1*s.2 := hmul
        _ ≤ r.1*r.2 := hh.2.2.2
    exact Nat.le_of_mul_le_mul_left hmul' hr.1)
  calc
    xs.length ≤ k*r.1*(r.2/k) := hcard
    _ = r.1*(k*(r.2/k)) := by ac_rfl
    _ ≤ r.1*r.2 := Nat.mul_le_mul_left _ (Nat.mul_div_le _ _)

/-- The scaled weight of a mixed dyadic slab is at most floor(D/k). -/
theorem mixed_slab_cap (D : Nat) (r : Point) (hr : 0 < r.1 ∧ 0 < r.2) (k : Nat) (hk : 0 < k)
    (xs : List Point) (hn : xs.Nodup)
    (hb : ∀ s ∈ xs, k*r.1 < s.1 ∧ s.1 ≤ 2*(k*r.1) ∧ 0 < s.2 ∧ s.1*s.2 ≤ r.1*r.2) :
    total D r xs ≤ D/k := by
  have hp := Nat.mul_pos hr.1 hr.2
  have hcard := mixed_slab_card r hr k hk xs hn hb
  have hw := total_le_const D r xs ((D/k)/(r.1*r.2)) (by
    intro s hs
    have hh := hb s hs
    unfold weight
    rw [Nat.div_div_eq_div_mul]
    apply Nat.div_le_div_left _ (Nat.mul_pos hk hp)
    rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul (Nat.le_trans (Nat.le_of_lt hh.1) (Nat.le_max_right _ _)) (Nat.le_max_left _ _))
  exact Nat.le_trans hw (Nat.le_trans (Nat.mul_le_mul_right _ hcard) (Nat.mul_div_le _ _))

/-- Finite dyadic tail: all charged partners with first coordinate > k*r1
    have total scaled weight at most 2*floor(D/k), provided they lie below
    the explicit dyadic endpoint k*2^J*r1. -/
theorem mixed_tail_cap (D : Nat) (r : Point) (hr : 0 < r.1 ∧ 0 < r.2)
    (J k : Nat) (hk : 0 < k) (xs : List Point) (hn : xs.Nodup)
    (hb : ∀ s ∈ xs, k*r.1 < s.1 ∧ s.1 ≤ (k*2^J)*r.1 ∧ 0 < s.2 ∧ s.1*s.2 ≤ r.1*r.2) :
    total D r xs ≤ 2*(D/k) := by
  induction J generalizing k xs with
  | zero =>
    cases xs with
    | nil => simp [total]
    | cons s xs =>
      have hh := hb s (by simp)
      simp at hh
      omega
  | succ J ih =>
    let f : Point → Bool := fun s => decide (s.1 ≤ 2*(k*r.1))
    have h1 := mixed_slab_cap D r hr k hk (xs.filter f) (List.filter_sublist.nodup hn) (by
      intro s hs
      have hm := List.mem_filter.mp hs
      have hh := hb s hm.1
      exact ⟨hh.1, of_decide_eq_true hm.2, hh.2.2.1, hh.2.2.2⟩)
    have h2 := ih (2*k) (by omega) (xs.filter (fun s => !f s)) (List.filter_sublist.nodup hn) (by
      intro s hs
      have hm := List.mem_filter.mp hs
      have hh := hb s hm.1
      have hf : ¬s.1 ≤ 2*(k*r.1) := by
        simpa [f] using hm.2
      refine ⟨?_, ?_, hh.2.2.1, hh.2.2.2⟩
      · rw [Nat.mul_assoc]; omega
      · have heq : (k*2^(J+1))*r.1 = ((2*k)*2^J)*r.1 := by rw [Nat.pow_succ]; ac_rfl
        exact heq ▸ hh.2.1)
    rw [total_split D r xs f]
    have hdiv : D/(2*k) = D/k/2 := by rw [Nat.div_div_eq_div_mul, Nat.mul_comm 2 k]
    rw [hdiv] at h2
    have hhalf := Nat.mul_div_le (D/k) 2
    omega

theorem nodup_map_inj (f : α → β) (hf : Function.Injective f) (xs : List α) (hn : xs.Nodup) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := List.nodup_cons.mp hn
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    exact h.1 (hf he ▸ hy)

def swap (r : Point) : Point := (r.2,r.1)

theorem swap_injective : Function.Injective swap := by
  intro a b h
  exact Prod.ext (congrArg Prod.snd h) (congrArg Prod.fst h)

theorem total_swap (D : Nat) (r : Point) (xs : List Point) :
    total D (swap r) (xs.map swap) = total D r xs := by
  induction xs with
  | nil => rfl
  | cons s xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    have he : weight D (swap r) (swap s) = weight D r s := by
      unfold weight swap
      simp only [Nat.mul_comm (max r.2 s.2) (max r.1 s.1)]
    rw [he, ih]

theorem nat_le_pow2 (n : Nat) : n ≤ 2^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.pow_succ]
    have h := Nat.pow_pos (by decide : 0 < (2:Nat)) (n := n)
    omega

theorem mixed_cap (D : Nat) (r : Point) (hr : 0 < r.1 ∧ 0 < r.2)
    (xs : List Point) (hn : xs.Nodup)
    (hb : ∀ s ∈ xs, r.1 < s.1 ∧ 0 < s.2 ∧ s.1*s.2 ≤ r.1*r.2) : total D r xs ≤ 2*D := by
  have h := mixed_tail_cap D r hr (r.1*r.2) 1 (by decide) xs hn (by
    intro s hs
    have hh := hb s hs
    refine ⟨by simpa using hh.1, ?_, hh.2.1, hh.2.2⟩
    have hmul := Nat.mul_le_mul_left s.1 (by omega : 1 ≤ s.2)
    rw [Nat.mul_one] at hmul
    have hbnd := nat_le_pow2 (r.1*r.2)
    have hprod := Nat.mul_le_mul_left (2^(r.1*r.2)) (by omega : 1 ≤ r.1)
    rw [Nat.mul_one] at hprod
    simp only [Nat.one_mul]
    exact Nat.le_trans hmul (Nat.le_trans hh.2.2 (Nat.le_trans hbnd hprod)))
  simpa using h

/-- The full per-vertex charge cap: all positive lattice partners whose
    coordinate product is at most the fixed vertex's product cost <= 5D.
    Integer weights use floor(D/denominator). -/
theorem charged_row_cap (D : Nat) (r : Point) (hr : 0 < r.1 ∧ 0 < r.2)
    (xs : List Point) (hn : xs.Nodup)
    (hb : ∀ s ∈ xs, 0 < s.1 ∧ 0 < s.2 ∧ s.1*s.2 ≤ r.1*r.2) : total D r xs ≤ 5*D := by
  let f : Point → Bool := fun s => decide (s.1 ≤ r.1)
  let g : Point → Bool := fun s => decide (s.2 ≤ r.2)
  let ys := xs.filter f
  let zs := xs.filter (fun s => !f s)
  have hright := mixed_cap D r hr zs (List.filter_sublist.nodup hn) (by
    intro s hs
    have hm := List.mem_filter.mp hs
    have hh := hb s hm.1
    have hf : ¬s.1 ≤ r.1 := by simpa [f] using hm.2
    exact ⟨by omega,hh.2.1,hh.2.2⟩)
  have hyn : ys.Nodup := List.filter_sublist.nodup hn
  have hcore := core_cap D r hr (ys.filter g) (List.filter_sublist.nodup hyn) (by
    intro s hs
    have hm := List.mem_filter.mp hs
    have hm' := List.mem_filter.mp hm.1
    have hh := hb s hm'.1
    exact ⟨hh.1,of_decide_eq_true hm'.2,hh.2.1,of_decide_eq_true hm.2⟩)
  have hleft := mixed_cap D (swap r) ⟨hr.2,hr.1⟩ ((ys.filter (fun s => !g s)).map swap)
      (nodup_map_inj swap swap_injective _ (List.filter_sublist.nodup hyn)) (by
    intro s hs
    obtain ⟨t,ht,he⟩ := List.mem_map.mp hs
    subst s
    have hm := List.mem_filter.mp ht
    have hm' := List.mem_filter.mp hm.1
    have hh := hb t hm'.1
    have hf : ¬t.2 ≤ r.2 := by simpa [g] using hm.2
    unfold swap
    exact ⟨by omega,hh.1,by simpa [Nat.mul_comm] using hh.2.2⟩)
  rw [total_swap] at hleft
  rw [total_split D r xs f]
  change total D r ys + total D r zs ≤ _
  rw [total_split D r ys g]
  omega

/-- Symmetric max-distance kernel dominates the literal reciprocal product
    denominator after the threshold-distance reindexing. -/
def harmonicWeight (D : Nat) (r s : Point) : Nat := D / ((r.1+s.1-1)*(r.2+s.2-1))

theorem harmonic_le_weight (D : Nat) (r s : Point)
    (hr : 0 < r.1 ∧ 0 < r.2) (hs : 0 < s.1 ∧ 0 < s.2) : harmonicWeight D r s ≤ weight D r s := by
  apply Nat.div_le_div_left
  · apply Nat.mul_le_mul
    · apply Nat.max_le.mpr
      omega
    · apply Nat.max_le.mpr
      omega
  · exact Nat.mul_pos (Nat.lt_of_lt_of_le hr.1 (Nat.le_max_left _ _)) (Nat.lt_of_lt_of_le hr.2 (Nat.le_max_left _ _))

theorem weight_symm (D : Nat) (r s : Point) : weight D r s = weight D s r := by
  unfold weight
  rw [Nat.max_comm r.1 s.1, Nat.max_comm r.2 s.2]

def weightedPairs (xs ys : List Point) (f : Point → Point → Nat) : Nat :=
  (xs.map (fun x => (ys.map (f x)).sum)).sum

theorem sum_map_le (xs : List α) (f g : α → Nat) (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    exact Nat.add_le_add (h x (by simp)) (ih (fun z hz => h z (List.mem_cons_of_mem _ hz)))

theorem weighted_le (xs ys : List Point) (f g : Point → Point → Nat)
    (h : ∀ x ∈ xs, ∀ y ∈ ys, f x y ≤ g x y) : weightedPairs xs ys f ≤ weightedPairs xs ys g := by
  apply sum_map_le
  intro x hx
  exact sum_map_le ys (f x) (g x) (h x hx)

theorem weighted_row_bound (xs ys : List Point) (f : Point → Point → Nat) (C : Nat)
    (h : ∀ x ∈ xs, (ys.map (f x)).sum ≤ C) : weightedPairs xs ys f ≤ xs.length*C := by
  rw [← sum_const xs C]
  exact sum_map_le xs _ _ h

theorem weighted_cons_right (xs ys : List Point) (y : Point) (f : Point → Point → Nat) :
    weightedPairs xs (y::ys) f = (xs.map (fun x => f x y)).sum + weightedPairs xs ys f := by
  induction xs with
  | nil => simp [weightedPairs]
  | cons x xs ih =>
    simp only [weightedPairs,List.map_cons,List.sum_cons] at *
    omega

theorem weighted_swap (xs ys : List Point) (f : Point → Point → Nat) :
    weightedPairs xs ys f = weightedPairs ys xs (fun y x => f x y) := by
  induction xs with
  | nil =>
    unfold weightedPairs
    simp only [List.map_nil,List.sum_nil]
    rw [sum_const]
    simp
  | cons x xs ih =>
    rw [weighted_cons_right]
    change (ys.map (f x)).sum + weightedPairs xs ys f = _
    rw [ih]

def chargeLeft (r s : Point) : Bool := decide (s.1*s.2 ≤ r.1*r.2)
def wLeft (D : Nat) (r s : Point) : Nat := if chargeLeft r s then weight D r s else 0
def wRight (D : Nat) (r s : Point) : Nat := if chargeLeft r s then 0 else weight D r s

theorem row_left_eq (D : Nat) (r : Point) (ys : List Point) :
    (ys.map (wLeft D r)).sum = total D r (ys.filter (chargeLeft r)) := by
  induction ys with
  | nil => simp [total]
  | cons y ys ih =>
    simp only [List.map_cons,List.sum_cons] at *
    cases h : chargeLeft r y <;> simp [wLeft, h, total] at * <;> omega

theorem row_right_eq (D : Nat) (s : Point) (xs : List Point) :
    (xs.map (fun r => wRight D r s)).sum = total D s (xs.filter (fun r => !chargeLeft r s)) := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons] at *
    cases h : chargeLeft x s <;> simp [wRight, h, total, weight_symm D x s] at * <;> omega

theorem row_split (D : Nat) (x : Point) (ys : List Point) :
    (ys.map (weight D x)).sum = (ys.map (wLeft D x)).sum + (ys.map (wRight D x)).sum := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    simp only [List.map_cons,List.sum_cons]
    cases h : chargeLeft x y <;> simp [wLeft,wRight,h] <;> omega

theorem weighted_split (D : Nat) (xs ys : List Point) :
    weightedPairs xs ys (weight D) = weightedPairs xs ys (wLeft D) + weightedPairs xs ys (wRight D) := by
  induction xs with
  | nil => simp [weightedPairs]
  | cons x xs ih =>
    simp only [weightedPairs,List.map_cons,List.sum_cons] at *
    have h := row_split D x ys
    omega

/-- Finite weighted dominance-rectangle cap. The sets are reindexed by
    strictly positive distances from a coordinatewise separating threshold.
    This proves the literal floor-scaled reciprocal product weight bound. -/
theorem dominance_rectangle_cap (D : Nat) (xs ys : List Point)
    (hx : xs.Nodup) (hy : ys.Nodup)
    (hpx : ∀ x ∈ xs, 0 < x.1 ∧ 0 < x.2)
    (hpy : ∀ y ∈ ys, 0 < y.1 ∧ 0 < y.2) :
    weightedPairs xs ys (harmonicWeight D) ≤ 5*D*(xs.length+ys.length) := by
  have hdom := weighted_le xs ys (harmonicWeight D) (weight D) (fun x hx' y hy' => harmonic_le_weight D x y (hpx x hx') (hpy y hy'))
  have hL : weightedPairs xs ys (wLeft D) ≤ xs.length*(5*D) := by
    apply weighted_row_bound
    intro x hx'
    rw [row_left_eq]
    exact charged_row_cap D x (hpx x hx') _ (List.filter_sublist.nodup hy) (by
      intro y hy'
      have hm := List.mem_filter.mp hy'
      exact ⟨(hpy y hm.1).1,(hpy y hm.1).2,of_decide_eq_true hm.2⟩)
  have hR : weightedPairs xs ys (wRight D) ≤ ys.length*(5*D) := by
    rw [weighted_swap]
    apply weighted_row_bound
    intro y hy'
    rw [row_right_eq]
    exact charged_row_cap D y (hpy y hy') _ (List.filter_sublist.nodup hx) (by
      intro x hx'
      have hm := List.mem_filter.mp hx'
      have hh := hpx x hm.1
      have hn : ¬ y.1*y.2 ≤ x.1*x.2 := by simpa [chargeLeft] using hm.2
      exact ⟨hh.1,hh.2,by omega⟩)
  rw [weighted_split] at hdom
  rw [Nat.mul_add, Nat.mul_comm (5*D) xs.length, Nat.mul_comm (5*D) ys.length]
  omega

/-- Exact half-unit shift of the dominance grid: closed tests become strict. -/
theorem half_shift (a b : Int) : (a ≤ b ↔ 2*a < 2*b+1) ∧ (b < a ↔ 2*b+1 < 2*a) := by omega

def below (a b : Point) : Prop := a.1 ≤ b.1 ∧ a.2 ≤ b.2

def coordMax : List Point → Point
  | [] => (0,0)
  | x::xs => (max x.1 (coordMax xs).1,max x.2 (coordMax xs).2)

theorem below_max (xs : List Point) (a : Point) (ha : a ∈ xs) : below a (coordMax xs) := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    rcases List.mem_cons.mp ha with h | h
    · subst a
      exact ⟨Nat.le_max_left _ _,Nat.le_max_left _ _⟩
    · have hh := ih h
      exact ⟨Nat.le_trans hh.1 (Nat.le_max_right _ _),Nat.le_trans hh.2 (Nat.le_max_right _ _)⟩

theorem max_below (xs : List Point) (b : Point) (h : ∀ a ∈ xs, below a b) : below (coordMax xs) b := by
  induction xs with
  | nil => exact ⟨Nat.zero_le _,Nat.zero_le _⟩
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun a ha => h a (List.mem_cons_of_mem _ ha))
    exact ⟨Nat.max_le.mpr ⟨hx.1,ht.1⟩,Nat.max_le.mpr ⟨hx.2,ht.2⟩⟩

def redDist (t a : Point) : Point := (t.1-a.1+1,t.2-a.2+1)
def blueDist (t b : Point) : Point := (b.1-t.1+1,b.2-t.2+1)

theorem redDist_inj (t a b : Point) (ha : below a t) (hb : below b t)
    (he : redDist t a = redDist t b) : a = b := by
  have h1 := congrArg Prod.fst he
  have h2 := congrArg Prod.snd he
  unfold redDist at h1 h2
  unfold below at ha hb
  exact Prod.ext (by omega) (by omega)

theorem blueDist_inj (t a b : Point) (ha : below t a) (hb : below t b)
    (he : blueDist t a = blueDist t b) : a = b := by
  have h1 := congrArg Prod.fst he
  have h2 := congrArg Prod.snd he
  unfold blueDist at h1 h2
  unfold below at ha hb
  exact Prod.ext (by omega) (by omega)

theorem nodup_map_on (f : α → β) (xs : List α) (hn : xs.Nodup)
    (hf : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := List.nodup_cons.mp hn
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2 (fun a ha b hb he => hf a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb) he)⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    exact h.1 (hf y (List.mem_cons_of_mem _ hy) x (by simp) he ▸ hy)

def gridWeight (D : Nat) (a b : Point) : Nat := D / ((b.1-a.1+1)*(b.2-a.2+1))

theorem grid_weight_dist (D : Nat) (a t b : Point) (ha : below a t) (hb : below t b) :
    gridWeight D a b = harmonicWeight D (redDist t a) (blueDist t b) := by
  unfold gridWeight harmonicWeight redDist blueDist below at *
  have h1 : b.1-a.1+1 = (t.1-a.1+1)+(b.1-t.1+1)-1 := by omega
  have h2 : b.2-a.2+1 = (t.2-a.2+1)+(b.2-t.2+1)-1 := by omega
  simp only [h1,h2]

theorem weighted_map (xs ys : List Point) (r s : Point → Point) (f : Point → Point → Nat) :
    weightedPairs (xs.map r) (ys.map s) f = weightedPairs xs ys (fun x y => f (r x) (s y)) := by
  unfold weightedPairs
  simp only [List.map_map,Function.comp_def]

/-- Literal theorem for every complete all-ones submatrix of the 2D dominance
    grid; no threshold or positivity assumption supplied by the caller. -/
theorem grid_rectangle_cap (D : Nat) (xs ys : List Point)
    (hx : xs.Nodup) (hy : ys.Nodup)
    (hb : ∀ a ∈ xs, ∀ b ∈ ys, below a b) :
    weightedPairs xs ys (gridWeight D) ≤ 5*D*(xs.length+ys.length) := by
  let t := coordMax xs
  have ha : ∀ a ∈ xs, below a t := below_max xs
  have hq : ∀ b ∈ ys, below t b := by
    intro b hb'
    exact max_below xs b (fun a ha' => hb a ha' b hb')
  have hrn := nodup_map_on (redDist t) xs hx (fun a ha' b hb' he => redDist_inj t a b (ha a ha') (ha b hb') he)
  have hbn := nodup_map_on (blueDist t) ys hy (fun a ha' b hb' he => blueDist_inj t a b (hq a ha') (hq b hb') he)
  have hcap := dominance_rectangle_cap D (xs.map (redDist t)) (ys.map (blueDist t)) hrn hbn (by
    intro x hx'
    obtain ⟨a,ha',he⟩ := List.mem_map.mp hx'
    subst x
    unfold redDist
    exact ⟨by omega,by omega⟩) (by
    intro y hy'
    obtain ⟨b,hb',he⟩ := List.mem_map.mp hy'
    subst y
    unfold blueDist
    exact ⟨by omega,by omega⟩)
  rw [weighted_map] at hcap
  simp only [List.length_map] at hcap
  have hle := weighted_le xs ys (gridWeight D) (fun a b => harmonicWeight D (redDist t a) (blueDist t b))
    (fun a ha' b hb' => Nat.le_of_eq (grid_weight_dist D a t b (ha a ha') (hq b hb')))
  exact Nat.le_trans hle hcap

#print axioms mixed_slab_card
#print axioms mixed_tail_cap
#print axioms charged_row_cap
#print axioms dominance_rectangle_cap
#print axioms grid_rectangle_cap
#print axioms half_shift

end CornerDominanceAgent1
