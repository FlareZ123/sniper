import Std

/-! Exact rational/combinatorial kernel for the P-sum hyperspace category
and descriptive complexity theorem. The compactness and real-limit bridge
is given in the analytic manuscript. -/
namespace PSumsCategory83

def UniqueDifferences (xs : List Rat) : Prop :=
  ∀ a b c d : Rat, a ∈ xs → b ∈ xs → c ∈ xs → d ∈ xs →
    a ≠ b → c ≠ d → a-b = c-d → a=c ∧ b=d

theorem singleton_unique (x : Rat) : UniqueDifferences [x] := by
  intro a b c d ha hb hc hd hab hcd he
  simp at ha hb
  exact False.elim (hab (ha.trans hb.symm))

-- A two-coordinate edit always gives distinct ordered pairs at equal
-- nonzero displacement, even if some opposite corners coincide.
theorem rectangle_repeats (xs : List Rat) (x u v : Rat)
    (hu : u ≠ 0) (hv : v ≠ 0)
    (h0 : x ∈ xs) (h1 : x+u ∈ xs) (h2 : x+v ∈ xs)
    (h3 : x+v+u ∈ xs) : ¬ UniqueDifferences xs := by
  intro hs
  have h := hs (x+u) x (x+v+u) (x+v) h1 h0 h3 h2
      (by grind) (by grind) (by grind)
  grind

-- All possible forbidden values for inserting one new rational point.
def forbidden (xs : List Rat) : List Rat :=
  xs ++ (xs.flatMap fun a => xs.flatMap fun b => xs.map fun c => a+b-c) ++
    (xs.flatMap fun a => xs.map fun b => (a+b)/2)

theorem old_forbidden {xs : List Rat} {a : Rat} (ha : a ∈ xs) : a ∈ forbidden xs := by
  simp [forbidden,ha]

theorem triple_forbidden {xs : List Rat} {a b c : Rat}
    (ha : a ∈ xs) (hb : b ∈ xs) (hc : c ∈ xs) : a+b-c ∈ forbidden xs := by
  apply List.mem_append_left
  apply List.mem_append_right
  exact List.mem_flatMap.mpr ⟨a,ha,List.mem_flatMap.mpr ⟨b,hb,List.mem_map.mpr ⟨c,hc,rfl⟩⟩⟩

theorem midpoint_forbidden {xs : List Rat} {a b : Rat} (ha : a ∈ xs) (hb : b ∈ xs) :
    (a+b)/2 ∈ forbidden xs := by
  apply List.mem_append_right
  exact List.mem_flatMap.mpr ⟨a,ha,List.mem_map.mpr ⟨b,hb,rfl⟩⟩

theorem insert_unique {xs : List Rat} {z : Rat}
    (hxs : UniqueDifferences xs) (hz : z ∉ forbidden xs) :
    UniqueDifferences (z::xs) := by
  intro a b c d ha hb hc hd hab hcd he
  simp only [List.mem_cons] at ha hb hc hd
  have ht : ∀ a b c : Rat, a ∈ xs → b ∈ xs → c ∈ xs → z ≠ a+b-c := by
    intro a b c ha hb hc heq
    apply hz
    rw [heq]
    exact triple_forbidden ha hb hc
  have hm : ∀ a b : Rat, a ∈ xs → b ∈ xs → z ≠ (a+b)/2 := by
    intro a b ha hb heq
    apply hz
    rw [heq]
    exact midpoint_forbidden ha hb
  rcases ha with rfl|ha <;> rcases hb with rfl|hb <;>
    rcases hc with rfl|hc <;> rcases hd with rfl|hd
  all_goals first | contradiction | exact hxs _ _ _ _ ha hb hc hd hab hcd he | grind

-- Exact dense finite perturbation: any open rational interval contains a
-- point outside a prescribed finite rational list.
theorem avoid_interval (xs : List Rat) (l r : Rat) (hlr : l < r) :
    ∃ z : Rat, l < z ∧ z < r ∧ z ∉ xs := by
  induction xs generalizing l r with
  | nil => exact ⟨(l+r)/2, by grind, by grind, by simp⟩
  | cons a xs ih =>
    let mid := (l+r)/2
    have hl : l < mid := by dsimp [mid]; grind
    have hr : mid < r := by dsimp [mid]; grind
    by_cases ha : a ≤ mid
    · obtain ⟨z,hz1,hz2,hz3⟩ := ih mid r hr
      exact ⟨z,by grind,hz2,by simp [hz3,show z ≠ a by grind]⟩
    · obtain ⟨z,hz1,hz2,hz3⟩ := ih l mid hl
      exact ⟨z,hz1,by grind,by simp [hz3,show z ≠ a by grind]⟩

theorem extend_interval {xs : List Rat} (hxs : UniqueDifferences xs)
    (l r : Rat) (hlr : l < r) :
    ∃ z, l < z ∧ z < r ∧ z ∉ xs ∧ UniqueDifferences (z::xs) := by
  obtain ⟨z,hl,hr,hz⟩ := avoid_interval (forbidden xs) l r hlr
  exact ⟨z,hl,hr,fun h => hz (old_forbidden h),insert_unique hxs hz⟩

-- Fit any finite family of prescribed windows, while retaining the
-- initial finite set (e.g. the mandatory point zero in K_0).
theorem fit_windows (windows : List (Rat × Rat))
    (hw : ∀ p ∈ windows, p.1 < p.2) (xs : List Rat)
    (hxs : UniqueDifferences xs) (hnd : xs.Nodup) :
    ∃ ys : List Rat, UniqueDifferences ys ∧ ys.Nodup ∧ (∀ a ∈ xs, a ∈ ys) ∧
      ys.length = xs.length + windows.length ∧
      (∀ p ∈ windows, ∃ z ∈ ys, p.1 < z ∧ z < p.2) ∧
      (∀ z ∈ ys, z ∈ xs ∨ ∃ p ∈ windows, p.1 < z ∧ z < p.2) := by
  induction windows generalizing xs with
  | nil => exact ⟨xs,hxs,hnd,fun _ h => h,by simp,by simp,fun _ h => Or.inl h⟩
  | cons p ws ih =>
    obtain ⟨z,hl,hr,hnot,hzu⟩ := extend_interval hxs p.1 p.2 (hw _ (by simp))
    have hw' : ∀ q ∈ ws, q.1 < q.2 := fun q h => hw q (by simp [h])
    obtain ⟨ys,hyu,hyn,hyx,hylen,hyw,hyv⟩ := ih hw' (z::xs) hzu (by simp [hnot,hnd])
    refine ⟨ys,hyu,hyn,fun a ha => hyx a (by simp [ha]),by simp at hylen ⊢; omega,?_,?_⟩
    · intro q hq
      simp only [List.mem_cons] at hq
      rcases hq with rfl|hq
      · exact ⟨z,hyx z (by simp),hl,hr⟩
      · exact hyw q hq
    · intro t ht
      rcases hyv t ht with ht|⟨q,hq,hql,hqr⟩
      · simp only [List.mem_cons] at ht
        rcases ht with rfl|ht
        · exact Or.inr ⟨p,by simp,hl,hr⟩
        · exact Or.inl ht
      · exact Or.inr ⟨q,by simp [hq],hql,hqr⟩

-- A finite nonnegative prefix chain has step sizes at most delta. It
-- therefore approximates every number in its full mass interval from below.
theorem tail_grid (xs : List Rat) (delta t : Rat)
    (hdelta : 0 ≤ delta) (hx : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ delta)
    (ht0 : 0 ≤ t) (ht1 : t ≤ xs.sum) :
    ∃ k : Nat, k ≤ xs.length ∧ (xs.take k).sum ≤ t ∧
      t-(xs.take k).sum ≤ delta := by
  induction xs generalizing t with
  | nil => simp at ht1; exact ⟨0,by simp,by simpa using ht0,by simp; grind⟩
  | cons a xs ih =>
    have ha := hx a (by simp)
    have hxs : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ delta := fun x h => hx x (by simp [h])
    by_cases h : t ≤ a
    · exact ⟨0,by simp,by simpa using ht0,by simp; grind⟩
    · have hsub0 : 0 ≤ t-a := by grind
      have hsub1 : t-a ≤ xs.sum := by simp at ht1; grind
      obtain ⟨k,hk,hk1,hk2⟩ := ih (t-a) hxs hsub0 hsub1
      refine ⟨k+1,by simp; omega,?_,?_⟩ <;> simp [List.take_succ_cons] <;> grind

-- An infinite explicitly non-sliding null sequence for the FIN reduction.
def geo : Nat → Rat
| 0 => 1
| n+1 => geo n / 3

theorem geo_pos (n : Nat) : 0 < geo n := by
  induction n with
  | zero => decide
  | succ n ih => simp [geo]; grind

theorem geo_step_le (n : Nat) : geo (n+1) ≤ geo n := by
  have h := geo_pos n
  simp [geo]; grind

theorem geo_decreasing (n m : Nat) (h : n ≤ m) : geo m ≤ geo n := by
  induction m with
  | zero =>
    have he : n=0 := by omega
    subst n
    grind
  | succ m ih =>
    by_cases he : n=m+1
    · subst n; grind
    · have hm : n ≤ m := by omega
      have hp := ih hm
      have hs := geo_step_le m
      grind

theorem geo_separated (n m : Nat) (h : n < m) : geo m ≤ geo n / 3 := by
  have hnm : n+1 ≤ m := by omega
  have he := geo_decreasing (n+1) m hnm
  simpa [geo] using he

def GeoPoint (x : Rat) : Prop := x = 0 ∨ ∃ n : Nat, x = geo n

theorem point_nonneg {x : Rat} (hx : GeoPoint x) : 0 ≤ x := by
  rcases hx with rfl|⟨n,rfl⟩
  · decide
  · have := geo_pos n; grind

theorem geo_gap {x y : Rat} (hx : GeoPoint x) (hy : GeoPoint y) (hlt : y < x) :
    0 < x ∧ 0 ≤ y ∧ y ≤ x/3 := by
  have hy0 := point_nonneg hy
  have hx0 : 0 < x := by grind
  refine ⟨hx0,hy0,?_⟩
  rcases hx with rfl|⟨n,rfl⟩
  · contradiction
  rcases hy with rfl|⟨m,rfl⟩
  · grind
  · by_cases h : n < m
    · exact geo_separated n m h
    · have hmn : m ≤ n := by omega
      have hd := geo_decreasing m n hmn
      grind

theorem geo_unique_positive (a b c d : Rat) (ha : GeoPoint a) (hb : GeoPoint b)
    (hc : GeoPoint c) (hd : GeoPoint d) (hab : b < a) (hcd : d < c)
    (he : a-b = c-d) : a=c ∧ b=d := by
  obtain ⟨ha0,hb0,hb1⟩ := geo_gap ha hb hab
  obtain ⟨hc0,hd0,hd1⟩ := geo_gap hc hd hcd
  by_cases hac : a=c
  · exact ⟨hac,by grind⟩
  · by_cases hlt : a<c
    · have h := (geo_gap hc ha hlt).2.2
      grind
    · have hgt : c<a := by grind
      have h := (geo_gap ha hc hgt).2.2
      grind

theorem geo_unique_difference (a b c d : Rat) (ha : GeoPoint a) (hb : GeoPoint b)
    (hc : GeoPoint c) (hd : GeoPoint d) (hab : a ≠ b) (_hcd : c ≠ d)
    (he : a-b = c-d) : a=c ∧ b=d := by
  by_cases h : b<a
  · exact geo_unique_positive a b c d ha hb hc hd h (by grind) he
  · have h' := geo_unique_positive b a d c hb ha hd hc (by grind) (by grind) (by grind)
    exact ⟨h'.2,h'.1⟩

#print axioms rectangle_repeats
#print axioms insert_unique
#print axioms avoid_interval
#print axioms extend_interval
#print axioms fit_windows
#print axioms tail_grid
#print axioms geo_separated
#print axioms geo_gap
#print axioms geo_unique_difference
end PSumsCategory83
