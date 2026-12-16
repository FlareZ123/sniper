import Std

namespace StarForest111

-- A list Cartesian product, with proofs of its cardinality and uniqueness.
def pairs (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap fun x => ys.map fun y => (x,y)

theorem mem_pairs {xs : List α} {ys : List β} {x : α} {y : β} :
    (x,y) ∈ pairs xs ys ↔ x ∈ xs ∧ y ∈ ys := by
  simp [pairs, List.mem_flatMap, List.mem_map]

theorem length_pairs (xs : List α) (ys : List β) :
    (pairs xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    change (ys.map (fun y => (x,y)) ++ pairs xs ys).length = (xs.length+1)*ys.length
    rw [List.length_append, List.length_map, ih, Nat.succ_mul, Nat.add_comm]

theorem nodup_map_inj {f : α → β} (inj : ∀ a b, f a = f b → a = b)
    {xs : List α} (h : xs.Nodup) : (xs.map f).Nodup := by
  exact List.pairwise_map.mpr (h.imp fun hne he => hne (inj _ _ he))

theorem nodup_pairs {xs : List α} {ys : List β}
    (hx : xs.Nodup) (hy : ys.Nodup) : (pairs xs ys).Nodup := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    obtain ⟨hn,hs⟩ := List.nodup_cons.mp hx
    rw [pairs, List.flatMap_cons]
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj (fun a b e => congrArg Prod.snd e) hy, ih hs, ?_⟩
    intro a ha b hb eq
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp ha
    subst b
    have hb' : (x,y) ∈ pairs xs ys := hb
    exact hn (mem_pairs.mp hb').1

abbrev Leaves := Nat × Nat × Nat × Nat
abbrev Star := Nat × Leaves

def leafMaps (t : Nat) : List Leaves :=
  pairs (List.range t) (pairs (List.range t) (pairs (List.range t) (List.range t)))

theorem leafMaps_mem {t a b c d : Nat} :
    (a,b,c,d) ∈ leafMaps t ↔ a < t ∧ b < t ∧ c < t ∧ d < t := by
  simp [leafMaps, mem_pairs, List.mem_range]

theorem leafMaps_length (t : Nat) : (leafMaps t).length = t^4 := by
  simp [leafMaps, length_pairs, List.length_range]
  grind

theorem leafMaps_nodup (t : Nat) : (leafMaps t).Nodup := by
  apply nodup_pairs List.nodup_range
  apply nodup_pairs List.nodup_range
  exact nodup_pairs List.nodup_range List.nodup_range

def shift (s : Star) : Star := (s.1+1,s.2.1+1,s.2.2.1+1,s.2.2.2.1+1,s.2.2.2.2+1)

def starMaps : Nat → List Star
  | 0 => []
  | t+1 => (leafMaps (t+1)).map (fun q => (0,q)) ++ (starMaps t).map shift

-- The actual weak-order constraints for one root below four unrelated leaves.
def weakStar (t : Nat) (s : Star) : Prop :=
  s.1 < t ∧ s.2.1 < t ∧ s.2.2.1 < t ∧ s.2.2.2.1 < t ∧ s.2.2.2.2 < t ∧
  s.1 ≤ s.2.1 ∧ s.1 ≤ s.2.2.1 ∧ s.1 ≤ s.2.2.2.1 ∧ s.1 ≤ s.2.2.2.2

theorem shift_inj (a b : Star) (h : shift a = shift b) : a = b := by
  rcases a with ⟨a1,a2,a3,a4,a5⟩
  rcases b with ⟨b1,b2,b3,b4,b5⟩
  simp [shift, Prod.mk.injEq] at h ⊢
  omega

theorem starMaps_mem (t : Nat) (s : Star) : s ∈ starMaps t ↔ weakStar t s := by
  induction t generalizing s with
  | zero => simp [starMaps, weakStar]
  | succ t ih =>
    rcases s with ⟨a,b,c,d,e⟩
    constructor
    · intro hm
      simp only [starMaps, List.mem_append, List.mem_map] at hm
      rcases hm with ⟨q,hq,h⟩ | ⟨q,hq,h⟩
      · rcases q with ⟨w,x,y,z⟩
        simp [Prod.mk.injEq] at h
        rcases h with ⟨rfl,rfl,rfl,rfl,rfl⟩
        have hq' := leafMaps_mem.mp hq
        simp [weakStar]
        omega
      · have hq' := (ih q).mp hq
        rcases q with ⟨w,x,y,z,v⟩
        simp [shift, Prod.mk.injEq] at h
        simp [weakStar] at hq' ⊢
        omega
    · intro hw
      simp [weakStar] at hw
      simp only [starMaps, List.mem_append, List.mem_map]
      by_cases ha : a = 0
      · subst a
        left
        refine ⟨(b,c,d,e), leafMaps_mem.mpr ?_, rfl⟩
        omega
      · right
        refine ⟨(a-1,b-1,c-1,d-1,e-1), (ih _).mpr ?_, ?_⟩
        · simp [weakStar]
          omega
        · simp [shift, Prod.mk.injEq]
          omega

theorem starMaps_nodup (t : Nat) : (starMaps t).Nodup := by
  induction t with
  | zero => simp [starMaps]
  | succ t ih =>
    rw [starMaps]
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj (fun a b e => congrArg Prod.snd e) (leafMaps_nodup _),
      nodup_map_inj shift_inj ih, ?_⟩
    intro a ha b hb eq
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp hb
    have he := congrArg Prod.fst eq
    simp [shift] at he

theorem starMaps_length_succ (t : Nat) :
    (starMaps (t+1)).length = (t+1)^4 + (starMaps t).length := by
  simp [starMaps, leafMaps_length]

-- Polynomial numerator 30 * sum_{j=1}^t j^4.
def num (t : Int) : Int := t*(t+1)*(2*t+1)*(3*t^2+3*t-1)

theorem num_diff (t : Int) : num (t+1) = num t + 30*(t+1)^4 := by
  unfold num
  grind

theorem star_formula (t : Nat) : 30 * ((starMaps t).length : Int) = num (t : Int) := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [starMaps_length_succ]
    push_cast
    rw [num_diff, ← ih]
    grind

-- Forest maps use an ordered tuple of component maps. Every component has
-- disjoint vertex labels, so lists of exactly k star assignments encode ALL
-- weak maps of the k-fold disjoint union, with no arbitrary symmetry quotient.
def forestMaps (t : Nat) : Nat → List (List Star)
  | 0 => [[]]
  | k+1 => (pairs (starMaps t) (forestMaps t k)).map (fun p => p.1 :: p.2)

def weakForest (t k : Nat) (xs : List Star) : Prop :=
  xs.length = k ∧ ∀ s ∈ xs, weakStar t s

theorem forestMaps_mem (t k : Nat) (xs : List Star) :
    xs ∈ forestMaps t k ↔ weakForest t k xs := by
  induction k generalizing xs with
  | zero => cases xs <;> simp [forestMaps, weakForest]
  | succ k ih =>
    cases xs with
    | nil => simp [forestMaps, weakForest, List.mem_map]
    | cons s xs =>
      simp only [forestMaps, List.mem_map]
      constructor
      · rintro ⟨⟨a,b⟩,hp,he⟩
        simp at he
        obtain ⟨rfl,rfl⟩ := he
        obtain ⟨ha,hb⟩ := mem_pairs.mp hp
        obtain ⟨hlen,hall⟩ := (ih b).mp hb
        refine ⟨by simp [hlen], ?_⟩
        intro q hq
        simp at hq
        rcases hq with rfl | hq
        · exact (starMaps_mem t _).mp ha
        · exact hall q hq
      · rintro ⟨hlen,hall⟩
        refine ⟨(s,xs),mem_pairs.mpr ⟨(starMaps_mem t s).mpr (hall s (by simp)),
          (ih xs).mpr ⟨by simpa using hlen, fun q hq => hall q (by simp [hq])⟩⟩, rfl⟩

theorem forestMaps_nodup (t k : Nat) : (forestMaps t k).Nodup := by
  induction k with
  | zero => simp [forestMaps]
  | succ k ih =>
    apply nodup_map_inj _ (nodup_pairs (starMaps_nodup t) ih)
    intro a b h
    rcases a with ⟨a,as⟩
    rcases b with ⟨b,bs⟩
    simpa [Prod.mk.injEq] using h

theorem forestMaps_length (t k : Nat) :
    (forestMaps t k).length = (starMaps t).length^k := by
  induction k with
  | zero => simp [forestMaps]
  | succ k ih => simp [forestMaps, length_pairs, ih, Nat.pow_succ, Nat.mul_comm]

end StarForest111

#print axioms StarForest111.starMaps_mem
#print axioms StarForest111.starMaps_nodup
#print axioms StarForest111.star_formula
#print axioms StarForest111.forestMaps_mem
#print axioms StarForest111.forestMaps_nodup
#print axioms StarForest111.forestMaps_length
open Lean.Grind
namespace StarRoot111
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
def quad (x : R) := 3*x^2+3*x-1
def poly (x : R) := x*(x+1)*(2*x+1)*quad x / 30
def cofactor (r x : R) := x*(x+1)*(2*x+1)*3*(x+r+1) / 30

theorem sqrt_bounds (s : R) (hs : 0 ≤ s) (h : s^2 = 21) : 3 < s ∧ s < 5 := by
  constructor
  · by_cases hn : 3 < s
    · exact hn
    exfalso
    have h1 : 0 ≤ 3-s := by grind
    have h2 : 0 ≤ 3+s := by grind
    have hh := OrderedRing.mul_nonneg h1 h2
    have he : (3-s)*(3+s) = 9-s^2 := by grind
    grind
  · by_cases hn : s < 5
    · exact hn
    exfalso
    have h1 : 0 ≤ s-5 := by grind
    have h2 : 0 ≤ s+5 := by grind
    have hh := OrderedRing.mul_nonneg h1 h2
    have he : (s-5)*(s+5) = s^2-25 := by grind
    grind

theorem root_exists (h : ∃ s : R, 0 ≤ s ∧ s^2=21) : ∃ r : R, 0<r ∧ r<1 ∧ quad r=0 := by
  obtain ⟨s,hs,hss⟩ := h
  obtain ⟨h3,h5⟩ := sqrt_bounds s hs hss
  let r : R := (s-3)/6
  have hr : 6*r=s-3 := by
    dsimp [r]
    grind
  refine ⟨r,by grind,by grind,?_⟩
  unfold quad
  have hf : 12*(3*r^2+3*r-1) = (6*r+3)^2-21 := by grind
  grind

theorem quad_factor (r x : R) (hr : quad r=0) : quad x = 3*(x-r)*(x+r+1) := by
  unfold quad at *
  grind

theorem poly_factor (r x : R) (hr : quad r=0) : poly x=(x-r)*cofactor r x := by
  unfold poly cofactor
  rw [quad_factor r x hr]
  grind

theorem cofactor_nonzero (r x : R) (hr : 0<r) (hx : 0<x) : cofactor r x ≠ 0 := by
  unfold cofactor
  have h1 : x+1 ≠ 0 := by grind
  have h2 : 2*x+1 ≠ 0 := by grind
  have h3 : x+r+1 ≠ 0 := by grind
  grind

theorem pow_nonzero (x : R) (k : Nat) (hx : x ≠ 0) : x^k ≠ 0 := by
  induction k with
  | zero => simp [Semiring.pow_zero]; grind
  | succ k ih => rw [Semiring.pow_succ]; grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem mul_pow (x y : R) (k : Nat) : (x*y)^k=x^k*y^k := by
  induction k with
  | zero => simp [Semiring.pow_zero, Semiring.one_mul]
  | succ k ih => rw [Semiring.pow_succ, ih, Semiring.pow_succ, Semiring.pow_succ]; grind

theorem forest_factor (r x : R) (hr : quad r=0) (k : Nat) :
  poly x^k=(x-r)^k*(cofactor r x)^k := by
  rw [poly_factor r x hr, mul_pow]

theorem forest_zero_iff (r x : R) (k : Nat) (hk : k>0) (hr : 0<r) (hx : 0<x) (hq : quad r=0) :
  poly x^k=0 ↔ x=r := by
  rw [forest_factor r x hq]
  have hn := pow_nonzero (cofactor r x) k (cofactor_nonzero r x hr hx)
  constructor
  · intro h
    by_cases ne : x = r
    · exact ne
    exfalso
    have hn' := pow_nonzero (x-r) k (by grind)
    grind
  · intro h
    subst x
    have hh : r-r=0 := by grind
    rw [hh]
    cases k with
    | zero => omega
    | succ k => rw [Semiring.pow_succ]; grind

theorem forest_root_certificate (h : ∃ s : R, 0 ≤ s ∧ s^2=21) (k : Nat) (hk : k>0) :
    ∃ r : R, 0<r ∧ r<1 ∧ (∀ x : R, 0<x → x<1 → (poly x^k=0 ↔ x=r)) ∧
       (∀ x : R, poly x^k=(x-r)^k*(cofactor r x)^k) ∧ (cofactor r r)^k ≠ 0 := by
  obtain ⟨r,hr,hr1,hq⟩ := root_exists h
  exact ⟨r,hr,hr1,fun x hx _ => forest_zero_iff r x k hk hr hx hq,
    fun x => forest_factor r x hq k,pow_nonzero (cofactor r r) k (cofactor_nonzero r r hr hr)⟩

-- Bridge the polynomial used for roots to the exact weak-map counts in
-- the first namespace.  The field is abstract because this toolchain
-- contains no Mathlib real numbers; the only additional premise for root
-- existence is the usual existence of the nonnegative square root of 21.
local instance : NatCast R := Semiring.natCast
local instance : Coe Nat R := ⟨NatCast.natCast⟩

theorem star_poly_count (t : Nat) :
    poly (t : R) = ((StarForest111.starMaps t).length : R) := by
  induction t with
  | zero => simp [poly, quad, StarForest111.starMaps]; grind
  | succ t ih =>
    rw [StarForest111.starMaps_length_succ]
    have hcast : ((t+1 : Nat) : R) = (t : R)+1 := by grind
    have hl : (((t+1)^4 + (StarForest111.starMaps t).length : Nat) : R) =
       ((t : R)+1)^4 + ((StarForest111.starMaps t).length : R) := by grind
    rw [hcast, hl, ← ih]
    unfold poly quad
    grind

theorem forest_poly_count (t k : Nat) :
    poly (t : R)^k = ((StarForest111.forestMaps t k).length : R) := by
  rw [StarForest111.forestMaps_length, star_poly_count]
  grind

-- A singleton is the nonempty witness for k=0. Its polynomial is x.
omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem singleton_count (t : Nat) : ((List.range t).length : R) = (t : R) := by simp

theorem singleton_zero_count (x : R) (hx : 0 < x) : x ≠ 0 := by grind

end StarRoot111
#print axioms StarRoot111.forest_root_certificate
#print axioms StarRoot111.star_poly_count
#print axioms StarRoot111.forest_poly_count
#print axioms StarRoot111.singleton_zero_count
