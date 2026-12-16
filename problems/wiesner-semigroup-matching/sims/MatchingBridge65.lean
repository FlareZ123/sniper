import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace MatchingBridge65

open List
universe u v
variable {A : Type u} {Z : Type v}

-- A finite universe is a duplicate-free list containing every element.
-- Matched inputs are lists of equal length with equal output lists, each
-- without repetitions. The source's weak omissions exclude b from X,
-- a from Y. Strict omissions imply these.
def Matching (f g : A → Z) (xs ys : List A) : Prop :=
  xs.Nodup ∧ ys.Nodup ∧ xs.map f = ys.map g

def overlap [BEq Z] (zs : List Z) (fs gs : List Z) : Nat :=
  (zs.map fun z => min (fs.count z) (gs.count z)).sum

private theorem histogram_dominated [BEq Z] [LawfulBEq Z]
    (f : A → Z) (xs all : List A) (hn : xs.Nodup) (hs : xs ⊆ all) (z : Z) :
    (xs.map f).count z ≤ (all.map f).count z := by
  rw [List.count_eq_countP, List.count_eq_countP, List.countP_map, List.countP_map]
  rw [List.countP_eq_length_filter, List.countP_eq_length_filter]
  apply List.Nodup.length_le_of_subset (hn.filter _)
  intro a ha
  simp only [List.mem_filter] at ha ⊢
  exact ⟨hs ha.1, ha.2⟩

private theorem count_sum_one [BEq Z] [LawfulBEq Z]
    (z : Z) (zs : List Z) (hn : zs.Nodup) (hm : z ∈ zs) :
    (zs.map fun a => if z == a then 1 else 0).sum = 1 := by
  induction zs with
  | nil => simp at hm
  | cons a t ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons, List.sum_cons]
    by_cases h : z = a
    · subst a
      simp only [beq_self_eq_true, ite_true]
      have hz : (t.map fun a => if z == a then 1 else 0).sum = 0 := by
        have he : ∀ b ∈ t, z ≠ b := fun b hb he => hn.1 (he ▸ hb)
        clear ih hm hn
        induction t with
        | nil => simp
        | cons b t ih =>
          have hbt := he b (List.mem_cons_self ..)
          simp [hbt, ih (fun c hc => he c (List.mem_cons_of_mem _ hc))]
      omega
    · have hmt : z ∈ t := by simpa [h] using hm
      simp [h, ih hn.2 hmt]

private theorem sum_map_add_nat (zs : List Z) (f g : Z → Nat) :
    (zs.map fun z => f z + g z).sum = (zs.map f).sum + (zs.map g).sum := by
  induction zs with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem sum_counts [BEq Z] [LawfulBEq Z]
    (zs fs : List Z) (hn : zs.Nodup) (hs : fs ⊆ zs) :
    (zs.map fun z => fs.count z).sum = fs.length := by
  induction fs with
  | nil =>
    have hzero : (zs.map fun _ => (0 : Nat)).sum = 0 := by
      induction zs with
      | nil => rfl
      | cons a t ih =>
        simp only [List.map_cons, List.sum_cons, Nat.zero_add]
        exact ih (List.nodup_cons.mp hn).2 (by simp)
    simpa using hzero
  | cons a t ih =>
    have ht : t ⊆ zs := fun x hx => hs (List.mem_cons_of_mem _ hx)
    have ha : a ∈ zs := hs (List.mem_cons_self ..)
    simp only [List.count_cons, List.length_cons]
    rw [sum_map_add_nat, ih ht, count_sum_one a zs hn ha]

private theorem sum_map_le_nat (zs : List Z) (f g : Z → Nat)
    (h : ∀ z ∈ zs, f z ≤ g z) : (zs.map f).sum ≤ (zs.map g).sum := by
  induction zs with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h a (List.mem_cons_self ..))
      (ih fun z hz => h z (List.mem_cons_of_mem _ hz))

theorem matching_le_overlap [BEq Z] [LawfulBEq Z]
    (f g : A → Z) (all : List A) (zs : List Z) (xs ys : List A)
    (ha : ∀ x, x ∈ all) (hz : ∀ z, z ∈ zs) (hn : zs.Nodup)
    (hm : Matching f g xs ys) : xs.length ≤ overlap zs (all.map f) (all.map g) := by
  obtain ⟨hx,hy,he⟩ := hm
  have hcount := sum_counts zs (xs.map f) hn (fun z _ => hz z)
  rw [List.length_map] at hcount
  rw [← hcount]
  apply sum_map_le_nat
  intro z _
  apply Nat.le_min.mpr
  constructor
  · exact histogram_dominated f xs all hx (fun x _ => ha x) z
  · rw [he]
    exact histogram_dominated g ys all hy (fun y _ => ha y) z

-- The literal weak omission convention from MO 480381. Matching outputs
-- are ordered equally; relabeling one distinct-input list accounts for
-- arbitrary pairings. xs.length counts the pairs.
def WeakWitness (mul : A → A → A) (a b : A) (xs ys : List A) : Prop :=
  a ≠ b ∧ b ∉ xs ∧ a ∉ ys ∧ Matching (mul a) (mul b) xs ys

-- In a commutative magma an omitted cross pair can always be appended.
-- This avoids relying on any rounding shortcut in the source reduction.
theorem extend_weak (mul : A → A → A) (hc : ∀ a b, mul a b = mul b a)
    (a b : A) (xs ys : List A) (h : WeakWitness mul a b xs ys) :
    Matching (mul a) (mul b) (b :: xs) (a :: ys) := by
  obtain ⟨_,hbx,hay,hx,hy,he⟩ := h
  exact ⟨List.nodup_cons.mpr ⟨hbx,hx⟩,List.nodup_cons.mpr ⟨hay,hy⟩,
    by simp [hc a b,he]⟩

theorem no_weak_half [BEq A] [LawfulBEq A]
    (mul : A → A → A) (hc : ∀ a b, mul a b = mul b a)
    (all : List A) (ha : ∀ x, x ∈ all) (hn : all.Nodup)
    (hR : ∀ a b, a ≠ b → 2 * overlap all (all.map (mul a)) (all.map (mul b)) < all.length)
    (a b : A) (xs ys : List A) (h : WeakWitness mul a b xs ys) :
    xs.length < (all.length - 1) / 2 := by
  have he := extend_weak mul hc a b xs ys h
  have hlen := matching_le_overlap (mul a) (mul b) all all (b::xs) (a::ys) ha ha hn he
  have hlt := hR a b h.1
  simp only [List.length_cons] at hlen
  omega

-- The no-distinct-left-zero-pair condition of the later edit follows
-- purely from commutativity.
theorem no_left_zero_pair (mul : A → A → A) (hc : ∀ a b, mul a b = mul b a)
    (a b : A) (h1 : mul a b = a) (h2 : mul b a = b) : a = b := by
  rw [← h1, hc, h2]

-- A second-moment correction to the pairwise hyperplane bound.
def pairs (n : Nat) : Nat := n*(n-1)/2

theorem triple_correction (f g : Nat) (hf : f ≤ 2 ∨ g = 0)
    (hg : g ≤ 2 ∨ f = 0) :
    2 * min f g + pairs f*g + f*pairs g ≤ 2*f*g := by
  by_cases h0 : f = 0
  · simp [h0,pairs]
  by_cases h1 : g = 0
  · simp [h1,pairs]
  have hf' : f = 1 ∨ f = 2 := by omega
  have hg' : g = 1 ∨ g = 2 := by omega
  rcases hf' with rfl | rfl <;> rcases hg' with rfl | rfl <;> decide

def rot14 (x i : Nat) : Nat := ((x <<< i) ||| (x >>> (14-i))) &&& (2^14-1)
def masks : List Nat := [221,1445,1607].flatMap (fun x => (List.range 14).map (rot14 x))
def bits (x : Nat) : Nat := ((List.range 14).filter (fun j => x.testBit j)).length

theorem masks_card : masks.length = 42 ∧ masks.Nodup := by decide
theorem masks_weights : masks.all (fun a => a < 2^14 && bits a == 6) = true := by decide
theorem masks_distances : masks.all (fun a => masks.all (fun b => a == b || bits (a ||| b) ≥ 9)) = true := by decide
theorem masks_degrees : (List.range 14).all (fun j => (masks.filter (fun a => a.testBit j)).length == 18) = true := by decide
theorem masks_size9_pairs : (masks.flatMap (fun a => masks.filter (fun b => a < b && bits (a ||| b) == 9))).length = 588 := by decide

def q751 : Nat := 751
def w751 : Nat := q751^16
def e751 : Nat := 588*q751^15 + 1001*q751^12 + 364*q751^9 + 91*q751^6 + 14*q751^3 + 1

-- The scaled bound is 2 q^2 * R with the triple correction subtracted.
-- t is the number of cancelled common hyperplanes (0, 1, or 2).
theorem improved_witness_arithmetic (t : Fin 3) :
  2 * (2*q751^2*((18+t.val)*w751+e751+2) +
      2*q751*w751*(24-t.val)*(23-t.val) -
      w751*(24-t.val)*(23-t.val)*(22-t.val)) <
      2*q751^2*(42*w751+e751+1) := by
  have h : t.val = 0 ∨ t.val = 1 ∨ t.val = 2 := by omega
  rcases h with h | h | h <;> rw [h] <;> decide

theorem q751_prime_test : (List.range 751).all (fun n => if n ≥ 2 then 751 % n != 0 else true) = true := by decide

#print axioms triple_correction
#print axioms masks_card
#print axioms masks_weights
#print axioms masks_distances
#print axioms masks_degrees
#print axioms masks_size9_pairs
#print axioms improved_witness_arithmetic
#print axioms q751_prime_test
#print axioms matching_le_overlap
#print axioms extend_weak
#print axioms no_weak_half
#print axioms no_left_zero_pair
end MatchingBridge65
