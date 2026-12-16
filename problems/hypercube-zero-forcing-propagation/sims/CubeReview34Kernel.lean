import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CubeReview34Kernel

-- Literal six-cube. A blue set is represented by a list (duplicates harmless).
def vertices : List Nat := List.range 64
def neighbors (u : Nat) : List Nat := [u ^^^ 1, u ^^^ 2, u ^^^ 4, u ^^^ 8, u ^^^ 16, u ^^^ 32]
def white (b : List Nat) (u : Nat) : List Nat := (neighbors u).filter (fun v => !b.contains v)
def target (b : List Nat) (u : Nat) : Option Nat :=
  if b.contains u then
    match white b u with
    | [v] => some v
    | _ => none
  else none
def targets (b : List Nat) : List Nat := vertices.filterMap (target b)
def next (b : List Nat) : List Nat := vertices.filter (fun v => b.contains v || (targets b).contains v)
def run (b : List Nat) : Nat → List Nat
  | 0 => b
  | n+1 => next (run b n)

def complete (b : List Nat) : Prop := vertices ⊆ b
def validSet (b : List Nat) : Prop := b.Nodup ∧ b ⊆ vertices
def zeroForcing (b : List Nat) : Prop := ∃ n, complete (run b n)
def exactTime (b : List Nat) (t : Nat) : Prop := complete (run b t) ∧ ∀ n < t, ¬ complete (run b n)
def minimumZFS (b : List Nat) : Prop := validSet b ∧ zeroForcing b ∧ ∀ c, validSet c → zeroForcing c → b.length ≤ c.length

-- All six neighbors are distinct valid vertices; XOR changes exactly the selected coordinate.
theorem neighbor_valid : ∀ u : Fin 64, ((neighbors u.val).all (fun v => v < 64)) = true := by decide
theorem neighbor_nodup : ∀ u : Fin 64, (neighbors u.val).Nodup := by decide

-- A codeword is freely specified on the lower facet; its upper-facet value is
-- the XOR of its five lower-facet horizontal neighbors.
def coeff (u : Nat) : Nat :=
  if u < 32 then 2^u else
    let v := u-32
    2^(v ^^^ 1) ^^^ 2^(v ^^^ 2) ^^^ 2^(v ^^^ 4) ^^^ 2^(v ^^^ 8) ^^^ 2^(v ^^^ 16)

def coeffSum (l : List Nat) : Nat := l.foldr (fun u a => coeff u ^^^ a) 0

theorem row_coeff_zero : ∀ u : Fin 64, coeffSum (neighbors u.val) = 0 := by decide

def evOn (p m : Nat) : List Nat → Bool
  | [] => false
  | i::is => (p.testBit i && m.testBit i) ^^ evOn p m is

theorem ev_zero (p : Nat) (is : List Nat) : evOn p 0 is = false := by
  induction is with
  | nil => rfl
  | cons i is ih => simp [evOn, ih]

theorem ev_xor (p m n : Nat) (is : List Nat) :
    evOn p (m ^^^ n) is = (evOn p m is ^^ evOn p n is) := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    simp only [evOn, Nat.testBit_xor, ih]
    cases p.testBit i <;> cases m.testBit i <;> cases n.testBit i <;>
      cases evOn p m is <;> cases evOn p n is <;> decide

theorem ev_symm (p m : Nat) (is : List Nat) : evOn p m is = evOn m p is := by
  induction is with
  | nil => rfl
  | cons i is ih => simp [evOn, ih, Bool.and_comm]

theorem ev_pow (p i : Nat) (is : List Nat) (h : is.Nodup) :
    evOn p (2^i) is = (if i ∈ is then p.testBit i else false) := by
  induction is with
  | nil => simp [evOn]
  | cons j js ih =>
    have hd := List.nodup_cons.mp h
    rw [evOn, ih hd.2, Nat.testBit_two_pow]
    by_cases hij : i = j
    · subst j
      simp [hd.1]
    · simp [hij]

def code (p u : Nat) : Bool := evOn p (coeff u) (List.range 32)

theorem code_linear (p q u : Nat) : code (p ^^^ q) u = (code p u ^^ code q u) := by
  unfold code
  rw [ev_symm (p ^^^ q), ev_xor, ev_symm (coeff u) p, ev_symm (coeff u) q]

theorem code_low (p u : Nat) (hu : u < 32) : code p u = p.testBit u := by
  unfold code coeff
  rw [ite_eq_left hu, ev_pow p u _ List.nodup_range]
  simp [List.mem_range, hu]

def parity (f : Nat → Bool) : List Nat → Bool
  | [] => false
  | i::is => f i ^^ parity f is

theorem code_sum (p : Nat) (l : List Nat) : parity (code p) l = evOn p (coeffSum l) (List.range 32) := by
  induction l with
  | nil => simp [parity, coeffSum, ev_zero]
  | cons i is ih => simp [parity, coeffSum, code, ev_xor, ih]

theorem code_row (p u : Nat) (hu : u < 64) : parity (code p) (neighbors u) = false := by
  rw [code_sum, row_coeff_zero ⟨u, hu⟩, ev_zero]

theorem parity_zero (f : Nat → Bool) (l : List Nat) (hz : ∀ w ∈ l, f w = false) : parity f l = false := by
  induction l with
  | nil => rfl
  | cons w ws ih =>
    rw [parity, hz w (by simp), ih (by intro x hx; exact hz x (by simp [hx]))]
    rfl

-- A local parity equation determines the one unknown bit of a row.
theorem parity_one (f : Nat → Bool) (b l : List Nat) (v : Nat)
    (hz : ∀ w ∈ b, f w = false)
    (h : l.filter (fun w => !b.contains w) = [v]) : parity f l = f v := by
  induction l with
  | nil => simp at h
  | cons w ws ih =>
    by_cases hw : w ∈ b
    · have hcont : b.contains w = true := List.contains_iff_mem.mpr hw
      simp only [List.filter_cons, hcont, Bool.not_true, Bool.false_eq_true, ite_false] at h
      rw [parity, hz w hw, ih h]
      simp
    · have hcont : b.contains w = false := by
        cases h' : b.contains w <;> simp_all
      simp only [List.filter_cons, hcont, Bool.not_false, ite_true, List.cons.injEq] at h
      have he : ∀ x ∈ ws, f x = false := by
        intro x hx
        have hx' := (List.filter_eq_nil_iff.mp h.2) x hx
        have hb : b.contains x = true := by
          cases hh : b.contains x <;> simp_all
        exact hz x (List.contains_iff_mem.mp hb)
      rw [parity, parity_zero f ws he, h.1]
      simp

theorem target_sound (b : List Nat) (u v : Nat) (h : target b u = some v) :
    u ∈ b ∧ white b u = [v] := by
  unfold target at h
  split at h
  · rename_i hb
    have hb' : u ∈ b := List.contains_iff_mem.mp hb
    refine ⟨hb', ?_⟩
    split at h <;> simp_all
  · contradiction

theorem preserve (p : Nat) (b : List Nat) (hz : ∀ w ∈ b, code p w = false) :
    ∀ w ∈ next b, code p w = false := by
  intro v hv
  rw [next, List.mem_filter] at hv
  have hcase : b.contains v = true ∨ (targets b).contains v = true := by simpa using hv.2
  rcases hcase with hb | ht
  · exact hz v (List.contains_iff_mem.mp hb)
  · have hm : v ∈ targets b := List.contains_iff_mem.mp ht
    rw [targets, List.mem_filterMap] at hm
    obtain ⟨u, hu, hf⟩ := hm
    have hrow := code_row p u (List.mem_range.mp hu)
    have hwhite := (target_sound b u v hf).2
    rw [parity_one (code p) b (neighbors u) v hz hwhite] at hrow
    exact hrow

theorem preserve_run (p : Nat) (b : List Nat) (hz : ∀ w ∈ b, code p w = false) (n : Nat) :
    ∀ w ∈ run b n, code p w = false := by
  induction n with
  | zero => exact hz
  | succ n ih => exact preserve p (run b n) ih

theorem restrict_inj (b : List Nat) (n : Nat) (hf : complete (run b n))
    (p q : Nat) (hp : p < 2^32) (hq : q < 2^32)
    (h : b.map (code p) = b.map (code q)) : p = q := by
  have hz : ∀ w ∈ b, code (p ^^^ q) w = false := by
    intro w hw
    rw [code_linear, (List.map_inj_left.mp h) w hw, Bool.xor_self]
  have hfull := preserve_run (p ^^^ q) b hz n

  apply Nat.eq_of_testBit_eq
  intro u
  by_cases hu : u < 32
  · have hmem : u ∈ vertices := List.mem_range.mpr (by omega)
    have hh := hfull u (hf hmem)
    rw [code_linear, code_low p u hu, code_low q u hu] at hh
    simpa using hh
  · have hp' : p < 2^u := Nat.lt_of_lt_of_le hp (Nat.pow_le_pow_right (by decide) (by omega))
    have hq' : q < 2^u := Nat.lt_of_lt_of_le hq (Nat.pow_le_pow_right (by decide) (by omega))
    rw [Nat.testBit_lt_two_pow hp', Nat.testBit_lt_two_pow hq']

-- Count all possible restrictions without enumerating the 2^32 words.
def pack : List Bool → Nat
  | [] => 0
  | x::xs => x.toNat + 2 * pack xs

theorem pack_bound (l : List Bool) : pack l < 2^l.length := by
  induction l with
  | nil => decide
  | cons x xs ih =>
    simp only [pack, List.length_cons, Nat.pow_succ]
    cases x <;> simp [Bool.toNat] <;> omega

theorem pack_inj (a b : List Bool) (hl : a.length = b.length) (h : pack a = pack b) : a = b := by
  induction a generalizing b with
  | nil => cases b <;> simp_all
  | cons x xs ih =>
    cases b with
    | nil => simp at hl
    | cons y ys =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
      simp only [pack] at h
      have hxy : x = y := by cases x <;> cases y <;> simp [Bool.toNat] at h ⊢ <;> omega
      subst y
      have htail : pack xs = pack ys := by omega
      rw [ih ys hl htail]

theorem lower_bound (b : List Nat) (n : Nat) (hf : complete (run b n)) : 32 ≤ b.length := by
  let f := fun p : Nat => pack (b.map (code p))
  have hi : ∀ p q : Nat, p < 2^32 → q < 2^32 → f p = f q → p = q := by
    intro p q hp hq he
    apply restrict_inj b n hf p q hp hq
    apply pack_inj
    · simp
    · exact he
  have hnd : ((List.range (2^32)).map f).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro p q hp hq hne he
    exact hne (hi p q (List.mem_range.mp hp) (List.mem_range.mp hq) he)
  have hsub : (List.range (2^32)).map f ⊆ List.range (2^b.length) := by
    intro y hy
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hy
    apply List.mem_range.mpr
    simpa [f] using pack_bound (b.map (code p))
  have hlen := List.Nodup.length_le_of_subset hnd hsub
  simp only [List.length_map, List.length_range] at hlen
  exact (Nat.pow_le_pow_iff_right (by decide)).mp hlen

def initial : List Nat := [0,3,6,8,12,13,15,16,18,19,20,21,23,24,25,26,28,38,39,41,42,44,45,46,49,50,53,55,57,58,60,62]

theorem initial_size : initial.length = 32 := by decide
theorem initial_set : initial.Nodup ∧ initial.all (fun v => v < 64) = true := by decide
theorem not_done_17 : run initial 17 ≠ vertices := by decide
theorem done_18 : run initial 18 = vertices := by decide

-- Literal set-theoretic graph relation: one of the six coordinate flips.
def adjacent (u v : Nat) : Prop := ∃ i < 6, v = u ^^^ 2^i

theorem adjacent_iff (u v : Nat) : v ∈ neighbors u ↔ adjacent u v := by
  constructor
  · intro h
    simp only [neighbors, List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with h | h | h | h | h | h
    · exact ⟨0, by decide, h⟩
    · exact ⟨1, by decide, h⟩
    · exact ⟨2, by decide, h⟩
    · exact ⟨3, by decide, h⟩
    · exact ⟨4, by decide, h⟩
    · exact ⟨5, by decide, h⟩
  · rintro ⟨i, hi, rfl⟩
    have he : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by omega
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [neighbors]

def legal (b : List Nat) (u v : Nat) : Prop :=
  u ∈ vertices ∧ u ∈ b ∧ adjacent u v ∧ v ∉ b ∧ ∀ w, adjacent u w → w ∉ b → w = v

theorem white_mem (b : List Nat) (u v : Nat) : v ∈ white b u ↔ adjacent u v ∧ v ∉ b := by
  simp [white, List.mem_filter, adjacent_iff]

theorem white_singleton (b : List Nat) (u v : Nat) (hu : u ∈ vertices) :
    white b u = [v] ↔ adjacent u v ∧ v ∉ b ∧ ∀ w, adjacent u w → w ∉ b → w = v := by
  constructor
  · intro h
    have hv : v ∈ white b u := by simp [h]
    have hv' := (white_mem b u v).mp hv
    refine ⟨hv'.1, hv'.2, ?_⟩
    intro w hw hn
    have hh := (white_mem b u w).mpr ⟨hw, hn⟩
    simpa [h] using hh
  · rintro ⟨hv, hn, hall⟩
    have hnd : (white b u).Nodup := List.Nodup.sublist List.filter_sublist (neighbor_nodup ⟨u, List.mem_range.mp hu⟩)
    apply List.perm_singleton.mp
    apply (List.perm_ext_iff_of_nodup hnd (by simp)).mpr
    intro w
    simp only [white_mem, List.mem_singleton]
    constructor
    · rintro ⟨hw, hw'⟩
      exact hall w hw hw'
    · rintro rfl
      exact ⟨hv, hn⟩

theorem target_complete (b : List Nat) (u v : Nat) (hu : u ∈ b) (h : white b u = [v]) :
    target b u = some v := by
  unfold target
  simp [hu, h]

theorem next_iff (b : List Nat) (v : Nat) :
    v ∈ next b ↔ v ∈ vertices ∧ (v ∈ b ∨ ∃ u, legal b u v) := by
  simp only [next, List.mem_filter, Bool.or_eq_true, List.contains_iff_mem]
  constructor
  · rintro ⟨hv, hb | ht⟩
    · exact ⟨hv, Or.inl hb⟩
    · obtain ⟨u, hu, hf⟩ := List.mem_filterMap.mp ht
      have hs := target_sound b u v hf
      exact ⟨hv, Or.inr ⟨u, hu, hs.1, (white_singleton b u v hu).mp hs.2⟩⟩
  · rintro ⟨hv, hb | ⟨u, hu, hb, hw⟩⟩
    · exact ⟨hv, Or.inl hb⟩
    · exact ⟨hv, Or.inr (List.mem_filterMap.mpr ⟨u, hu, target_complete b u v hb ((white_singleton b u v hu).mpr hw)⟩)⟩

theorem monotone (b c : List Nat) (h : b ⊆ c) : next b ⊆ next c := by
  intro v hv
  obtain ⟨hv, hb | ⟨u, hu, hub, hadj, hvb, hall⟩⟩ := (next_iff b v).mp hv
  · exact (next_iff c v).mpr ⟨hv, Or.inl (h hb)⟩
  · by_cases hvc : v ∈ c
    · exact (next_iff c v).mpr ⟨hv, Or.inl hvc⟩
    · exact (next_iff c v).mpr ⟨hv, Or.inr ⟨u, hu, h hub, hadj, hvc, fun w hw hn => hall w hw (fun hb => hn (h hb))⟩⟩

theorem complete_next (b : List Nat) (h : complete b) : complete (next b) := by
  intro v hv
  exact (next_iff b v).mpr ⟨hv, Or.inl (h hv)⟩

theorem complete_later (b : List Nat) (n m : Nat) (h : complete (run b n)) (hnm : n ≤ m) :
    complete (run b m) := by
  induction m with
  | zero =>
    have he : n = 0 := by omega
    simpa [he] using h
  | succ m ih =>
    by_cases hn : n ≤ m
    · exact complete_next (run b m) (ih hn)
    · have he : n = m + 1 := by omega
      simpa [he] using h

theorem next_canonical (b : List Nat) (h : complete (next b)) : next b = vertices := by
  unfold next
  apply List.filter_eq_self.mpr
  intro v hv
  have hm := h hv
  exact (List.mem_filter.mp hm).2

theorem not_complete_17 : ¬ complete (run initial 17) := by
  intro h
  exact not_done_17 (next_canonical (run initial 16) h)

theorem initial_minimum : minimumZFS initial := by
  refine ⟨⟨initial_set.1, ?_⟩, ⟨18, ?_⟩, ?_⟩
  · intro v hv
    apply List.mem_range.mpr
    have ht := (List.all_eq_true.mp initial_set.2) v hv
    simpa using ht
  · rw [done_18]
    exact fun _ h => h
  · rintro b hb ⟨n, hn⟩
    rw [initial_size]
    exact lower_bound b n hn

theorem initial_exact_time : exactTime initial 18 := by
  refine ⟨?_, ?_⟩
  · rw [done_18]
    exact fun _ h => h
  · intro n hn h
    exact not_complete_17 (complete_later initial n 17 h (by omega))

-- The exact universal upper-endpoint claim at dimension six is false.
theorem endpoint_false : ¬ ∀ b t, minimumZFS b → exactTime b t → t ≤ 2^(6-2) := by
  intro h
  have hh := h initial 18 initial_minimum initial_exact_time
  omega

#print axioms row_coeff_zero
#print axioms neighbor_valid
#print axioms neighbor_nodup
#print axioms code_row
#print axioms preserve
#print axioms restrict_inj
#print axioms lower_bound
#print axioms adjacent_iff
#print axioms next_iff
#print axioms monotone
#print axioms initial_minimum
#print axioms initial_exact_time
#print axioms endpoint_false

end CubeReview34Kernel
