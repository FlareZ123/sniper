import Std
set_option warningAsError true

namespace MarkerGap3

-- A100's literal local compressed marker update, for a deleted hole z.
def move (z a x : Nat) : Nat := if x = 0 then 0 else if x ≤ a then z else x

def transfer (z a x d : Nat) : Nat :=
  max (max (move z a x) d) (if z < a then z else 0)

def survives (z a d : Nat) : Prop := d < min z a

def color (l r d : Nat) : Nat :=
  if r = l+1 then 0 else if d = r-1 then 2 else 1

-- Raising a preference inside a common open gap cannot increase a transferred marker.
theorem move_antitone_pref {z x a b : Nat} (hx : x = 0 ∨ z < x) (hab : a ≤ b) :
    move z b x ≤ move z a x := by
  unfold move
  split <;> try omega
  split <;> split <;> omega

theorem gap_left_monotone {z p q x d : Nat}
    (hzp : z < p) (hpq : p ≤ q) (hx : x = 0 ∨ z < x) :
    transfer z q x d ≤ transfer z p x d := by
  have hzq : z < q := by omega
  have hm := move_antitone_pref (z := z) (x := x) hx hpq
  simp [transfer, hzp, hzq]
  omega

theorem gap_left_survival {z p q d : Nat} (hzp : z < p) (hpq : p ≤ q) :
    survives z p d ↔ survives z q d := by
  unfold survives
  omega

theorem gap_right_survival {p q z d : Nat} (hpq : p ≤ q) (hqz : q < z) :
    survives z p d → survives z q d := by
  unfold survives
  omega

theorem gap_right_transfer {p q z x d : Nat} (hpq : p ≤ q) (hqz : q < z)
    (hx : x = 0 ∨ z < x) : transfer z p x d = transfer z q x d := by
  have hpz : p < z := by omega
  have hpa : ¬ z < p := by omega
  have hqa : ¬ z < q := by omega
  rcases hx with h | h
  · simp [transfer, move, h, hpa, hqa]
  · have hn : x ≠ 0 := by omega
    have hp : ¬ x ≤ p := by omega
    have hq : ¬ x ≤ q := by omega
    simp [transfer, move, hn, hp, hq, hpa, hqa]

-- For the right endpoint of an occupied gap, the left deletion resets its marker.
theorem left_endpoint_reset {l r x d : Nat} (hlr : l+1 < r)
    (hx : x < r) (hd : d < l) : transfer l (r-1) x d = l := by
  have hla : l < r-1 := by omega
  have hxa : x ≤ r-1 := by omega
  unfold transfer move
  simp [hla, hxa]
  split <;> omega

theorem reset_color {p l r : Nat} (hpl : p < l) (_hlr : l < r) (hgap : l+1 < r) :
    color p r l = 1 := by
  have h1 : r ≠ p+1 := by omega
  have h2 : l ≠ r-1 := by omega
  simp [color,h1,h2]

theorem right_endpoint_survival {l r d : Nat} (hlr : l+1 < r) (hd : d < r) :
    survives r (r-1) d ↔ color l r d = 1 := by
  have h1 : r ≠ l+1 := by omega
  simp [survives,color,h1]
  omega

-- A lucky or right deletion transfers a smaller old marker without resetting the next gap.
theorem no_reset {a z x d : Nat} (haz : a ≤ z) (hx : x = 0 ∨ z < x) :
    transfer z a x d = max x d := by
  have hna : ¬ z < a := by omega
  rcases hx with h | h
  · simp [transfer, move, h, hna]
  · have hn : x ≠ 0 := by omega
    have hle : ¬ x ≤ a := by omega
    simp [transfer, move, hn, hle, hna]

theorem merged_gap_inherits_top {p z s x d : Nat}
    (hpz : p < z) (hzs : z < s) (hd : d < z) (hx : x < s)
    (hx' : x = 0 ∨ z < x) (hz : 0 < z) :
    color p s (max x d) = (if color z s x = 2 then 2 else 1) := by
  have hps : s ≠ p+1 := by omega
  have heq : max x d = s-1 ↔ x = s-1 := by omega
  by_cases h : s = z+1
  · have hznp : z ≠ p := by omega
    have hmax : max x d ≠ z := by omega
    simp [color,h,hznp,hmax]
  · simp [color,hps,h,heq]

-- For fixed-word gap compression it suffices to preserve comparisons against
-- selectable preferences and holes; monotonicity commutes with the max update.
theorem map_max {f : Nat → Nat} (hf : ∀ a b, a ≤ b → f a ≤ f b) (x y : Nat) :
    f (max x y) = max (f x) (f y) := by
  by_cases h : x ≤ y
  · rw [Nat.max_eq_right h, Nat.max_eq_right (hf x y h)]
  · have h' : y ≤ x := by omega
    rw [Nat.max_eq_left h', Nat.max_eq_left (hf y x h')]

theorem map_move {f : Nat → Nat} {z a x : Nat}
    (hzero : f 0 = 0) (hx : f x = 0 ↔ x = 0)
    (hle : x ≤ a ↔ f x ≤ f a) :
    f (move z a x) = move (f z) (f a) (f x) := by
  unfold move
  by_cases hz : x = 0
  · simp [hz, hzero]
  · have hz' : f x ≠ 0 := fun h => hz (hx.mp h)
    simp [hz, hz']
    by_cases h : x ≤ a
    · simp [h, hle.mp h]
    · have h' : ¬ f x ≤ f a := fun h' => h (hle.mpr h')
      simp [h,h']

-- Leading erased markers are harmless whenever their coordinate is below
-- all selectable sites. In move, such a marker cannot be in a successor gap.
theorem map_transfer {f : Nat → Nat} {z a x d : Nat}
    (hzero : f 0 = 0) (hf : ∀ a b, a ≤ b → f a ≤ f b)
    (hx : f x = 0 ↔ x = 0) (hle : x ≤ a ↔ f x ≤ f a)
    (hlt : z < a ↔ f z < f a) :
    f (transfer z a x d) = transfer (f z) (f a) (f x) (f d) := by
  unfold transfer
  rw [map_max hf, map_max hf, map_move hzero hx hle]
  by_cases h : z < a
  · simp [h,hlt.mp h]
  · have h' : ¬ f z < f a := fun h' => h (hlt.mpr h')
    simp [h,h',hzero]

theorem map_survival {f : Nat → Nat} {z a d : Nat}
    (hz : d < z ↔ f d < f z) (ha : d < a ↔ f d < f a) :
    survives z a d ↔ survives (f z) (f a) (f d) := by
  unfold survives
  simp [Nat.lt_min, hz, ha]

-- Exact two-hole count for any admissible markers and penultimate preference.
def twoCount (l r x y a : Nat) : Nat :=
  if a ≤ l then (if x < a then 1 else 0)
  else if a < r then 1 + (if y < a then 1 else 0)
  else 1

theorem twoCount_formula {l r x y a : Nat} (_hlr : l < r) (hx : x < l) :
    (twoCount l r x y a : Int) =
      1 - (if a ≤ x then 1 else 0) + (if max l y < a ∧ a < r then 1 else 0) := by
  unfold twoCount
  split <;> split <;> split <;> split <;> omega

#print axioms move_antitone_pref
#print axioms gap_left_monotone
#print axioms gap_left_survival
#print axioms gap_right_survival
#print axioms gap_right_transfer
#print axioms left_endpoint_reset
#print axioms reset_color
#print axioms right_endpoint_survival
#print axioms no_reset
#print axioms merged_gap_inherits_top
#print axioms map_max
#print axioms map_move
#print axioms map_transfer
#print axioms map_survival
#print axioms twoCount_formula
end MarkerGap3
