import Std

namespace SchneiderDirect74

def pos (x : Rat) : Rat := if 0 ≤ x then x else 0
def neg (x : Rat) : Rat := if 0 ≤ x then 0 else -x
def pn (x : Rat) : Nat := if 0 ≤ x then 1 else 0
def nn (x : Rat) : Nat := if 0 ≤ x then 0 else 1
def slack (x : Rat) : Rat := 1 - pos x - neg x

theorem scalar_split (x : Rat) :
    pos x - neg x = x ∧ pn x + nn x = 1 ∧
    0 ≤ pos x ∧ 0 ≤ neg x := by
  unfold pos neg pn nn
  split <;> grind

theorem scalar_bound (x : Rat) (h : -1 ≤ x ∧ x ≤ 1) :
    pos x ≤ (pn x : Rat) ∧ neg x ≤ (nn x : Rat) ∧
    0 ≤ slack x ∧ slack x ≤ 1 := by
  unfold slack pos neg pn nn
  split <;> grind

theorem sums_split (xs : List Rat) :
    (xs.map pos).sum - (xs.map neg).sum = xs.sum ∧
    (xs.map pn).sum + (xs.map nn).sum = xs.length ∧
    (xs.map slack).sum = (xs.length : Rat) -
      (xs.map pos).sum - (xs.map neg).sum := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have h := scalar_split x
    simp only [List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add] at *
    unfold slack at *
    grind

theorem sums_bound (xs : List Rat)
    (h : ∀ x ∈ xs, -1 ≤ x ∧ x ≤ 1) :
    (xs.map pos).sum ≤ ((xs.map pn).sum : Rat) ∧
    (xs.map neg).sum ≤ ((xs.map nn).sum : Rat) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := scalar_bound x (h x (by simp))
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons, Rat.natCast_add]
    grind

theorem odd_slack (xs : List Rat) (m : Nat) (hn : xs.length = 2*m+1)
    (hs : xs.sum = 0) (h : ∀ x ∈ xs, -1 ≤ x ∧ x ≤ 1) :
    1 ≤ (xs.map slack).sum := by
  have ha := sums_split xs
  have hb := sums_bound xs h
  have hp : (xs.map pn).sum ≤ m ∨ (xs.map nn).sum ≤ m := by omega
  have hnRat : (xs.length : Rat) = 2*(m : Rat)+1 := by
    rw [hn, Rat.natCast_add, Rat.natCast_mul]
    rfl
  rcases hp with hp | hp
  · have hh := Rat.natCast_le_natCast.mpr hp
    grind
  · have hh := Rat.natCast_le_natCast.mpr hp
    grind

def plus (t q x : Rat) : Rat := x + t - q*slack x
def minus (t q x : Rat) : Rat := -x + t - q*slack x

def admissible (t x : Rat) : Prop := t-1 ≤ x ∧ x ≤ t+1

theorem scalar_witness (t q x : Rat) (hq : -1 ≤ q ∧ q ≤ 1)
    (hx : -1 ≤ x ∧ x ≤ 1) :
    admissible t (plus t q x) ∧ admissible t (minus t q x) ∧
    plus t q x - minus t q x = 2*x := by
  have hb := scalar_bound x hx
  have hlow := Rat.mul_le_mul_of_nonneg_right hq.1 hb.2.2.1
  have hhigh := Rat.mul_le_mul_of_nonneg_right hq.2 hb.2.2.1
  unfold admissible plus minus slack at *
  unfold pos neg at *
  split at * <;> grind

theorem map_sums (xs : List Rat) (t q : Rat) :
    (xs.map (plus t q)).sum = xs.sum + (xs.length : Rat)*t -
      q*(xs.map slack).sum ∧
    (xs.map (minus t q)).sum = -xs.sum + (xs.length : Rat)*t -
      q*(xs.map slack).sum := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add] at *
    unfold plus minus at *
    grind

theorem q_bound (a S : Rat) (hS : 1 ≤ S) (ha : -1 ≤ a ∧ a ≤ 1) :
    -1 ≤ a/S ∧ a/S ≤ 1 ∧ (a/S)*S = a := by
  have hpos : 0 < S := by grind
  have hne : S ≠ 0 := by grind
  have he := Rat.div_mul_cancel (a:=a) hne
  have hl : (-1:Rat)*S ≤ (a/S)*S := by grind
  have hh : (a/S)*S ≤ (1:Rat)*S := by grind
  exact ⟨Rat.le_of_mul_le_mul_right hl hpos, Rat.le_of_mul_le_mul_right hh hpos, he⟩

/-- Literal rational membership in the cube slice. The returned coordinate
lists represent points in the same ambient coordinate space. -/
def slice (N : Nat) (t : Rat) (xs : List Rat) : Prop :=
  xs.length = N ∧ xs.sum = 0 ∧ ∀ x ∈ xs, admissible t x

theorem zip_difference (xs : List Rat) (t q : Rat) :
    List.zipWith (fun a b => a-b) (xs.map (plus t q)) (xs.map (minus t q)) =
      xs.map (fun x => 2*x) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.zipWith_cons_cons, ih]
    congr 1
    unfold plus minus
    grind

theorem rational_half_difference (xs : List Rat) (m : Nat) (t : Rat)
    (hx : slice (2*m+1) 0 xs)
    (ht : -1 ≤ (xs.length : Rat)*t ∧ (xs.length : Rat)*t ≤ 1) :
    ∃ ys zs : List Rat, slice (2*m+1) t ys ∧ slice (2*m+1) t zs ∧
      List.zipWith (fun a b => a-b) ys zs = xs.map (fun x => 2*x) := by
  have hb : ∀ x ∈ xs, -1 ≤ x ∧ x ≤ 1 := by
    intro x h
    have hh := hx.2.2 x h
    unfold admissible at hh
    grind
  have hS := odd_slack xs m hx.1 hx.2.1 hb
  let q := (xs.length : Rat)*t / (xs.map slack).sum
  have hq : -1 ≤ q ∧ q ≤ 1 ∧ q*(xs.map slack).sum = (xs.length : Rat)*t :=
    q_bound _ _ hS ht
  have hsum := map_sums xs t q
  refine ⟨xs.map (plus t q), xs.map (minus t q), ?_, ?_, zip_difference xs t q⟩
  · refine ⟨by simpa using hx.1, by rw [hsum.1, hx.2.1, hq.2.2]; grind, ?_⟩
    intro y hy
    obtain ⟨x,hxmem,rfl⟩ := List.mem_map.mp hy
    exact (scalar_witness t q x ⟨hq.1,hq.2.1⟩ (hb x hxmem)).1
  · refine ⟨by simpa using hx.1, by rw [hsum.2, hx.2.1, hq.2.2]; grind, ?_⟩
    intro y hy
    obtain ⟨x,hxmem,rfl⟩ := List.mem_map.mp hy
    exact (scalar_witness t q x ⟨hq.1,hq.2.1⟩ (hb x hxmem)).2.1

theorem zip_sum (ys zs : List Rat) (h : ys.length = zs.length) :
    (List.zipWith (fun a b => (a-b)/2) ys zs).sum =
      (ys.sum - zs.sum)/2 := by
  induction ys generalizing zs with
  | nil =>
    have hz : zs = [] := List.eq_nil_of_length_eq_zero (by simpa using h.symm)
    subst zs
    simp <;> grind
  | cons y ys ih =>
    cases zs with
    | nil => simp at h
    | cons z zs =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at h
      simp only [List.zipWith_cons_cons, List.sum_cons, ih zs h]
      grind

theorem zip_bounds (ys zs : List Rat) (t : Rat)
    (hy : ∀ y ∈ ys, admissible t y) (hz : ∀ z ∈ zs, admissible t z) :
    ∀ x ∈ List.zipWith (fun a b => (a-b)/2) ys zs, admissible 0 x := by
  induction ys generalizing zs with
  | nil => simp
  | cons y ys ih =>
    cases zs with
    | nil => simp
    | cons z zs =>
      intro x hx
      simp only [List.zipWith_cons_cons, List.mem_cons] at hx
      rcases hx with rfl | hx
      · have hy' := hy y (by simp)
        have hz' := hz z (by simp)
        unfold admissible at *
        grind
      · exact ih zs (fun v hv => hy v (by simp [hv])) (fun v hv => hz v (by simp [hv])) x hx

theorem rational_reverse (ys zs : List Rat) (N : Nat) (t : Rat)
    (hy : slice N t ys) (hz : slice N t zs) :
    slice N 0 (List.zipWith (fun a b => (a-b)/2) ys zs) := by
  have he : ys.length = zs.length := hy.1.trans hz.1.symm
  refine ⟨?_, ?_, zip_bounds ys zs t hy.2.2 hz.2.2⟩
  · rw [List.length_zipWith, hy.1, hz.1]; simp
  · rw [zip_sum ys zs he, hy.2.1, hz.2.1]; grind

theorem half_twice_map (xs : List Rat) :
    (xs.map (fun x => 2*x)).map (fun x => x/2) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, ih]
    congr 1
    grind

theorem exact_rational_slice (xs : List Rat) (m : Nat) (t : Rat)
    (ht : -1 ≤ ((2*m+1 : Nat) : Rat)*t ∧ ((2*m+1 : Nat) : Rat)*t ≤ 1) :
    slice (2*m+1) 0 xs ↔
      ∃ ys zs : List Rat, slice (2*m+1) t ys ∧ slice (2*m+1) t zs ∧
        List.zipWith (fun a b => (a-b)/2) ys zs = xs := by
  constructor
  · intro hx
    have hh : -1 ≤ (xs.length : Rat)*t ∧ (xs.length : Rat)*t ≤ 1 := by rw [hx.1]; exact ht
    obtain ⟨ys,zs,hy,hz,hxy⟩ := rational_half_difference xs m t hx hh
    refine ⟨ys,zs,hy,hz,?_⟩
    have he := congrArg (List.map (fun x : Rat => x/2)) hxy
    rw [List.map_zipWith, half_twice_map] at he
    exact he
  · rintro ⟨ys,zs,hy,hz,rfl⟩
    exact rational_reverse ys zs _ t hy hz

theorem general_q_bound (a S : Rat) (hS : 0 ≤ S) (ha : -S ≤ a ∧ a ≤ S) :
    -1 ≤ a/S ∧ a/S ≤ 1 ∧ (a/S)*S = a := by
  by_cases hz : S = 0
  · have hza : a = 0 := by grind
    subst S
    subst a
    simp [Rat.div_def] <;> grind
  · have hp : 0 < S := by grind
    have he := Rat.div_mul_cancel (a:=a) hz
    have hl : (-1:Rat)*S ≤ (a/S)*S := by grind
    have hh : (a/S)*S ≤ (1:Rat)*S := by grind
    exact ⟨Rat.le_of_mul_le_mul_right hl hp, Rat.le_of_mul_le_mul_right hh hp, he⟩

theorem general_half_difference (xs : List Rat) (N : Nat) (t : Rat)
    (hx : slice N 0 xs)
    (ht : -(xs.map slack).sum ≤ (xs.length : Rat)*t ∧
      (xs.length : Rat)*t ≤ (xs.map slack).sum) :
    ∃ ys zs : List Rat, slice N t ys ∧ slice N t zs ∧
      List.zipWith (fun a b => (a-b)/2) ys zs = xs := by
  have hb : ∀ x ∈ xs, -1 ≤ x ∧ x ≤ 1 := by
    intro x h
    have hh := hx.2.2 x h
    unfold admissible at hh
    grind
  have hS : 0 ≤ (xs.map slack).sum := by grind
  let q := (xs.length : Rat)*t / (xs.map slack).sum
  have hq : -1 ≤ q ∧ q ≤ 1 ∧ q*(xs.map slack).sum = (xs.length : Rat)*t :=
    general_q_bound _ _ hS ht
  have hsum := map_sums xs t q
  refine ⟨xs.map (plus t q), xs.map (minus t q), ?_, ?_, ?_⟩
  · refine ⟨by simpa using hx.1, by rw [hsum.1, hx.2.1, hq.2.2]; grind, ?_⟩
    intro y hy
    obtain ⟨x,hxmem,rfl⟩ := List.mem_map.mp hy
    exact (scalar_witness t q x ⟨hq.1,hq.2.1⟩ (hb x hxmem)).1
  · refine ⟨by simpa using hx.1, by rw [hsum.2, hx.2.1, hq.2.2]; grind, ?_⟩
    intro y hy
    obtain ⟨x,hxmem,rfl⟩ := List.mem_map.mp hy
    exact (scalar_witness t q x ⟨hq.1,hq.2.1⟩ (hb x hxmem)).2.1
  · have hxy := zip_difference xs t q
    have he := congrArg (List.map (fun x : Rat => x/2)) hxy
    rw [List.map_zipWith, half_twice_map] at he
    exact he

theorem scalar_necessity (y z t : Rat) (hy : admissible t y) (hz : admissible t z) :
    -slack ((y-z)/2) ≤ (y+z)/2-t ∧ (y+z)/2-t ≤ slack ((y-z)/2) := by
  unfold admissible at hy hz
  unfold slack pos neg
  split <;> grind

theorem sum_necessity (ys zs : List Rat) (t : Rat)
    (hl : ys.length = zs.length)
    (hy : ∀ y ∈ ys, admissible t y) (hz : ∀ z ∈ zs, admissible t z) :
    let S := ((List.zipWith (fun a b => (a-b)/2) ys zs).map slack).sum;
    -S ≤ (ys.sum+zs.sum)/2-(ys.length : Rat)*t ∧
      (ys.sum+zs.sum)/2-(ys.length : Rat)*t ≤ S := by
  induction ys generalizing zs with
  | nil =>
    have hz : zs = [] := List.eq_nil_of_length_eq_zero (by simpa using hl.symm)
    subst zs
    simp <;> grind
  | cons y ys ih =>
    cases zs with
    | nil => simp at hl
    | cons z zs =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
      have hh := ih zs hl (fun v hv => hy v (by simp [hv])) (fun v hv => hz v (by simp [hv]))
      have hs := scalar_necessity y z t (hy y (by simp)) (hz z (by simp))
      simp only [List.zipWith_cons_cons, List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add] at *
      grind

/-- Exact general shift formula, with no parity assumption or small-shift
hypothesis. This is literal membership in the rational difference set. -/
theorem arbitrary_shift (xs : List Rat) (N : Nat) (t : Rat) :
    (slice N 0 xs ∧ -(xs.map slack).sum ≤ (N : Rat)*t ∧
      (N : Rat)*t ≤ (xs.map slack).sum) ↔
      ∃ ys zs : List Rat, slice N t ys ∧ slice N t zs ∧
        List.zipWith (fun a b => (a-b)/2) ys zs = xs := by
  constructor
  · rintro ⟨hx,ht⟩
    apply general_half_difference xs N t hx
    rw [hx.1]
    exact ht
  · rintro ⟨ys,zs,hy,hz,rfl⟩
    have he : ys.length = zs.length := hy.1.trans hz.1.symm
    have h := sum_necessity ys zs t he hy.2.2 hz.2.2
    rw [hy.2.1, hz.2.1, hy.1] at h
    refine ⟨rational_reverse ys zs N t hy hz, ?_⟩
    grind

#print axioms scalar_split
#print axioms scalar_bound
#print axioms sums_split
#print axioms sums_bound
#print axioms odd_slack
#print axioms scalar_witness
#print axioms map_sums
#print axioms q_bound
#print axioms zip_difference
#print axioms rational_half_difference
#print axioms zip_sum
#print axioms zip_bounds
#print axioms rational_reverse
#print axioms half_twice_map
#print axioms exact_rational_slice
#print axioms general_q_bound
#print axioms general_half_difference
#print axioms scalar_necessity
#print axioms sum_necessity
#print axioms arbitrary_shift

end SchneiderDirect74
