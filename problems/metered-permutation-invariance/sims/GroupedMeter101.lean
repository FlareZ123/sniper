import Std

namespace GroupedMeter101

-- Sites are in increasing reversed-offset order. true means occupied.
def run : List Bool → Nat
  | true :: xs => 1 + run xs
  | _ => 0

def occ : List Bool → Nat
  | [] => 0
  | x :: xs => (if x then 1 else 0) + occ xs

theorem occ_le (xs : List Bool) : occ xs ≤ xs.length := by
  induction xs with
  | nil => simp [occ]
  | cons x xs ih => cases x <;> simp [occ] <;> omega

theorem run_le_occ (xs : List Bool) : run xs ≤ occ xs := by
  induction xs with
  | nil => simp [run, occ]
  | cons x xs ih => cases x <;> simp [run, occ] <;> omega

theorem run_full (xs : List Bool) (h : occ xs = xs.length) : run xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hb := occ_le xs
    cases x with
    | false => simp [occ] at h; omega
    | true =>
      have hh : occ xs = xs.length := by simp [occ] at h; omega
      simp [run, ih hh]; omega

-- Literal scan of a group: the current value is the last free group seen.
def scan (prev : Option Nat) (g : Nat) : List Bool → List (Option Nat)
  | [] => []
  | true :: xs => prev :: scan prev g xs
  | false :: xs => some g :: scan (some g) g xs

theorem scan_same (g : Nat) (xs : List Bool) :
    scan (some g) g xs = List.replicate xs.length (some g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [scan, ih, List.replicate_succ]

def value (f : Option Nat → Int) (xs : List (Option Nat)) : Int := (xs.map f).sum

theorem eval_same (g : Nat) (xs : List Bool) (f : Option Nat → Int) :
    value f (scan (some g) g xs) = (xs.length : Int) * f (some g) := by
  induction xs with
  | nil => simp [scan, value]
  | cons x xs ih =>
    cases x <;>
      change f (some g) + value f (scan (some g) g xs) = (↑(xs.length + 1) : Int) * f (some g) <;>
      rw [ih, Int.natCast_add, Int.natCast_one, Int.add_mul, Int.one_mul] <;> omega

theorem eval_scan (prev : Option Nat) (g : Nat) (xs : List Bool) (f : Option Nat → Int) :
    value f (scan prev g xs) = (xs.length : Int) * f (some g) +
      (run xs : Int) * (f prev - f (some g)) := by
  induction xs with
  | nil => simp [value, run, scan]
  | cons x xs ih =>
    cases x with
    | false =>
      simp only [scan, value, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add,
        Int.natCast_one, run, Int.add_mul, Int.one_mul]
      change f (some g) + value f (scan (some g) g xs) = _
      rw [eval_same]; omega
    | true =>
      simp only [scan, value, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add,
        Int.natCast_one, run, Int.add_mul, Int.one_mul]
      change f prev + value f (scan prev g xs) = _
      rw [ih]; omega

-- The exact adversarial lower envelope, including the forced full-group case.
def lower (B c : Nat) (u v : Int) : Int :=
  if c = B then (B : Int) * u else (B : Int) * v + (c : Int) * min 0 (u-v)

theorem lower_le_exact (B c r : Nat) (u v : Int)
    (hr : r ≤ c) (hf : c = B → r = B) :
    lower B c u v ≤ (B : Int) * v + (r : Int) * (u-v) := by
  unfold lower
  split
  next h =>
    rw [hf h]
    rw [Int.mul_sub]
    omega
  next h =>
    by_cases hpos : 0 ≤ u-v
    · rw [Int.min_eq_left hpos, Int.mul_zero, Int.add_zero]
      have hz := Int.mul_nonneg (show (0:Int) ≤ (r:Int) by omega) hpos
      omega
    · have hneg : u-v ≤ 0 := by omega
      rw [Int.min_eq_right hneg]
      have hrc : (r:Int) ≤ (c:Int) := by omega
      have hm := Int.mul_le_mul_of_nonpos_right hrc hneg
      omega

theorem group_bound (prev : Option Nat) (g : Nat) (xs : List Bool) (f : Option Nat → Int) :
    lower xs.length (occ xs) (f prev) (f (some g)) ≤ value f (scan prev g xs) := by
  rw [eval_scan]
  exact lower_le_exact _ _ _ _ _ (run_le_occ xs) (run_full xs)

-- All sites in a full group leave the preceding last-free group unchanged.
def next (prev : Option Nat) (g : Nat) (xs : List Bool) : Option Nat :=
  if occ xs = xs.length then prev else some g

def streetScan (prev : Option Nat) (g : Nat) : List (List Bool) → List (Option Nat)
  | [] => []
  | xs :: xss => scan prev g xs ++ streetScan (next prev g xs) (g+1) xss

def streetLower (prev : Option Nat) (g : Nat) (f : Option Nat → Int) : List (List Bool) → Int
  | [] => 0
  | xs :: xss => lower xs.length (occ xs) (f prev) (f (some g)) +
      streetLower (next prev g xs) (g+1) f xss

theorem street_bound (prev : Option Nat) (g : Nat) (f : Option Nat → Int) (xss : List (List Bool)) :
    streetLower prev g f xss ≤ value f (streetScan prev g xss) := by
  induction xss generalizing prev g with
  | nil => simp [streetLower, streetScan, value]
  | cons xs xss ih =>
    have ha := group_bound prev g xs f
    have hb := ih (next prev g xs) (g+1)
    simp only [streetLower, streetScan, value, List.map_append, List.sum_append]
    exact Int.add_le_add ha hb

-- Literal physical sites are labelled by (group, index within group).
-- At a free site the last-free pair becomes this pair, otherwise it stays unchanged.
abbrev Site := Nat × Nat

def physScan (prev : Option Site) (g i : Nat) : List Bool → List (Option Site)
  | [] => []
  | true :: xs => prev :: physScan prev g (i+1) xs
  | false :: xs => some (g,i) :: physScan (some (g,i)) g (i+1) xs

def physLast (prev : Option Site) (g i : Nat) : List Bool → Option Site
  | [] => prev
  | true :: xs => physLast prev g (i+1) xs
  | false :: xs => physLast (some (g,i)) g (i+1) xs

theorem scan_projection (prev : Option Site) (g i : Nat) (xs : List Bool) :
    (physScan prev g i xs).map (Option.map Prod.fst) = scan (prev.map Prod.fst) g xs := by
  induction xs generalizing prev i with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [physScan, scan, ih]

theorem next_true (prev : Option Nat) (g : Nat) (xs : List Bool) :
    next prev g (true::xs) = next prev g xs := by
  have he : occ (true::xs) = (true::xs).length ↔ occ xs = xs.length := by
    simp [occ]; omega
  simp only [next, he]

theorem next_false (prev : Option Nat) (g : Nat) (xs : List Bool) :
    next prev g (false::xs) = some g := by
  have h := occ_le xs
  have hh : occ (false::xs) ≠ (false::xs).length := by simp [occ]; omega
  unfold next
  exact ite_eq_right hh

theorem next_same (g : Nat) (xs : List Bool) : next (some g) g xs = some g := by
  simp [next]

theorem last_projection (prev : Option Site) (g i : Nat) (xs : List Bool) :
    (physLast prev g i xs).map Prod.fst = next (prev.map Prod.fst) g xs := by
  induction xs generalizing prev i with
  | nil => simp [physLast, next, occ]
  | cons x xs ih =>
    cases x with
    | true => simp only [physLast, next_true]; exact ih prev (i+1)
    | false => simp only [physLast, next_false]; rw [ih]; exact next_same g xs

def literalStreet (prev : Option Site) (g : Nat) : List (List Bool) → List (Option Site)
  | [] => []
  | xs :: xss => physScan prev g 0 xs ++ literalStreet (physLast prev g 0 xs) (g+1) xss

theorem literal_projection (prev : Option Site) (g : Nat) (xss : List (List Bool)) :
    (literalStreet prev g xss).map (Option.map Prod.fst) = streetScan (prev.map Prod.fst) g xss := by
  induction xss generalizing prev g with
  | nil => rfl
  | cons xs xss ih =>
    simp only [literalStreet, streetScan, List.map_append, scan_projection, ih, last_projection]

-- First-free-at-or-below-preference literal scan: index x gives the last vacant site
-- among the first x+1 sites of this group, starting with the preceding last vacancy.
def parkAt (prev : Option Site) (g i : Nat) (xs : List Bool) (x : Nat) : Option Site :=
  match xs with
  | [] => none
  | b::bs =>
    let v := if b then prev else some (g,i)
    match x with
    | 0 => v
    | k+1 => parkAt v g (i+1) bs k

theorem physical_index (prev : Option Site) (g i : Nat) (xs : List Bool) (x : Nat) :
    (physScan prev g i xs)[x]?.getD none = parkAt prev g i xs x := by
  induction xs generalizing prev i x with
  | nil => simp [physScan, parkAt]
  | cons b bs ih => cases b <;> cases x <;> simp [physScan, parkAt, ih]

-- Chronological update, arrival first and then remove oldest iff full.
def advance {α : Type} (t : Nat) (q : List α) (v : α) : List α :=
  (if q.length = t then q.tail else q) ++ [v]

theorem advance_projection (t : Nat) (q : List Site) (v : Site) :
    (advance t q v).map Prod.fst = advance t (q.map Prod.fst) v.1 := by
  simp only [advance, List.map_append, List.map_cons, List.map_nil, List.length_map]
  split <;> simp_all

-- The exact transition sum over concrete preferences, followed by projection.
def projectedScore (t : Nat) (q : List Site) (f : List Nat → Int) (v : Option Site) : Int :=
  match v with
  | none => 0
  | some s => f ((advance t q s).map Prod.fst)

def abstractScore (t : Nat) (q : List Site) (f : List Nat → Int) (v : Option Nat) : Int :=
  match v with
  | none => 0
  | some g => f (advance t (q.map Prod.fst) g)

theorem projected_score (t : Nat) (q : List Site) (f : List Nat → Int) (v : Option Site) :
    projectedScore t q f v = abstractScore t q f (v.map Prod.fst) := by
  cases v with
  | none => rfl
  | some s => simp [projectedScore, abstractScore, advance_projection]

-- The list of cells is obtained from the concrete queue, not arbitrary assumed counts.
def occupancy (q : List Site) (g : Nat) : List Nat → List (List Bool)
  | [] => []
  | B::Bs => ((List.range B).map (fun i => decide ((g,i) ∈ q))) :: occupancy q (g+1) Bs

-- Counts used by the numerical transfer are computed from the projected queue.
theorem occ_map {α : Type} (p : α → Bool) (xs : List α) :
    occ (xs.map p) = xs.countP p := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, occ, List.countP_cons, ih]; omega

theorem occupancy_count (q : List Site) (g B : Nat) (hq : q.Nodup)
    (hv : ∀ s ∈ q, s.1 = g → s.2 < B) :
    occ ((List.range B).map (fun i => decide ((g,i) ∈ q))) = (q.map Prod.fst).count g := by
  let l : List Site := (List.range B).map (fun i => (g,i))
  have hl : l.Nodup := by
    apply List.Pairwise.map (fun i : Nat => (g,i)) _ List.nodup_range
    intro x y hxy he
    exact hxy (congrArg Prod.snd he)
  have hmem (s : Site) : s ∈ l ↔ s.1 = g ∧ s.2 < B := by
    constructor
    · intro h
      obtain ⟨i,hi,he⟩ := List.mem_map.mp h
      rw [← he]
      exact ⟨rfl, List.mem_range.mp hi⟩
    · rintro ⟨hg,hi⟩
      exact List.mem_map.mpr ⟨s.2,List.mem_range.mpr hi,Prod.ext hg.symm rfl⟩
  have hp : (l.filter (fun s => decide (s ∈ q))).Perm (q.filter (fun s => s.1 == g)) := by
    apply (List.perm_ext_iff_of_nodup (hl.filter _) (hq.filter _)).mpr
    intro s
    simp only [List.mem_filter, hmem, decide_eq_true_eq, beq_iff_eq]
    constructor
    · rintro ⟨⟨hg,_⟩,hm⟩
      exact ⟨hm,hg⟩
    · rintro ⟨hm,hg⟩
      exact ⟨⟨hg,hv s hm hg⟩,hm⟩
  rw [occ_map, List.count_eq_countP, List.countP_map, List.countP_eq_length_filter,
    List.countP_eq_length_filter]
  simpa only [l, List.filter_map, List.length_map, Function.comp_def] using hp.length_eq

def countLower (prev : Option Nat) (g : Nat) (q : List Nat) (f : Option Nat → Int) : List Nat → Int
  | [] => 0
  | B::Bs => lower B (q.count g) (f prev) (f (some g)) +
      countLower (if q.count g = B then prev else some g) (g+1) q f Bs

def validRange (q : List Site) (g : Nat) : List Nat → Prop
  | [] => True
  | B::Bs => (∀ s ∈ q, s.1 = g → s.2 < B) ∧ validRange q (g+1) Bs

theorem count_lower_eq (prev : Option Nat) (g : Nat) (q : List Site) (caps : List Nat)
    (f : Option Nat → Int) (hq : q.Nodup) (hv : validRange q g caps) :
    countLower prev g (q.map Prod.fst) f caps = streetLower prev g f (occupancy q g caps) := by
  induction caps generalizing prev g with
  | nil => rfl
  | cons B Bs ih =>
    have hv' : (∀ s ∈ q, s.1 = g → s.2 < B) ∧ validRange q (g+1) Bs := hv
    have hc := occupancy_count q g B hq hv'.1
    simp only [countLower, streetLower, occupancy, List.length_map, List.length_range, next, hc]
    rw [ih _ _ hv'.2]

theorem operational_lower (t : Nat) (q : List Site) (caps : List Nat) (f : List Nat → Int) :
    streetLower none 0 (abstractScore t q f) (occupancy q 0 caps) ≤
      ((literalStreet none 0 (occupancy q 0 caps)).map (projectedScore t q f)).sum := by
  have h := street_bound none 0 (abstractScore t q f) (occupancy q 0 caps)
  have he := literal_projection none 0 (occupancy q 0 caps)
  change _ ≤ value (abstractScore t q f) (streetScan none 0 (occupancy q 0 caps)) at h
  change (literalStreet none 0 (occupancy q 0 caps)).map (Option.map Prod.fst) = streetScan none 0 (occupancy q 0 caps) at he
  rw [← he] at h
  simp only [value, List.map_map, Function.comp_def] at h
  have hm : (literalStreet none 0 (occupancy q 0 caps)).map (fun v => abstractScore t q f (v.map Prod.fst)) =
      (literalStreet none 0 (occupancy q 0 caps)).map (projectedScore t q f) := by
    apply List.map_congr_left
    intro v _
    exact (projected_score t q f v).symm
  rw [hm] at h
  exact h

theorem operational_count_lower (t : Nat) (q : List Site) (caps : List Nat) (f : List Nat → Int)
    (hq : q.Nodup) (hv : validRange q 0 caps) :
    countLower none 0 (q.map Prod.fst) (abstractScore t q f) caps ≤
      ((literalStreet none 0 (occupancy q 0 caps)).map (projectedScore t q f)).sum := by
  rw [count_lower_eq _ _ _ _ _ hq hv]
  exact operational_lower t q caps f

#print axioms occupancy_count
#print axioms count_lower_eq
#print axioms operational_count_lower
#print axioms group_bound
#print axioms street_bound
#print axioms physical_index
#print axioms literal_projection
#print axioms advance_projection
#print axioms operational_lower

end GroupedMeter101
