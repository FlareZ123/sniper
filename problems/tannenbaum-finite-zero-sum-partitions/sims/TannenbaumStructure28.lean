import Std

namespace TannenbaumStructure28

-- Use an explicitly indexed partition of the base labels.  The hypotheses
-- are functions and laws, not new axioms; they specialize to any finite
-- abelian group and any disjoint base partition in the manuscript.
def sheet {I P H : Type} (label : I × Fin 3 → P)
    (coord : P → H → H) (z : (I × Fin 3) × H) : P × H :=
  (label z.1, coord (label z.1) z.2)

theorem sheet_injective {I P H : Type} (label : I × Fin 3 → P)
    (coord : P → H → H)
    (hl : Function.Injective label) (hc : ∀ p, Function.Injective (coord p)) :
    Function.Injective (sheet label coord) := by
  intro x y he
  have hp : label x.1 = label y.1 := congrArg Prod.fst he
  have hi : x.1 = y.1 := hl hp
  have hh : coord (label x.1) x.2 = coord (label y.1) y.2 := congrArg Prod.snd he
  rw [← hp] at hh
  exact Prod.ext hi (hc _ hh)

theorem sheet_coverage {I P H : Type} (label : I × Fin 3 → P)
    (coord : P → H → H) (hc : ∀ p, Function.Surjective (coord p))
    (p : P) (h : H) :
    (∃ z, sheet label coord z = (p,h)) ↔ ∃ i, label i = p := by
  constructor
  · rintro ⟨z, hz⟩
    exact ⟨z.1, congrArg Prod.fst hz⟩
  · rintro ⟨i, hi⟩
    obtain ⟨u, hu⟩ := hc p h
    exact ⟨(i,u), by simp [sheet, hi, hu]⟩

-- If the sheet parameter is nonselfinverse, one sheet and its negative
-- cannot overlap, even when negation does not send base triples to triples.
theorem sheet_neg_separated {I P H : Type}
    (label : I × Fin 3 → P) (coord : P → H → H)
    (negP : P → P) (negH : H → H)
    (hc : ∀ p, Function.Injective (coord p))
    (hn : ∀ p u, coord (negP p) (negH u) = negH (coord p u))
    (i j : I × Fin 3) (u v : H) (hu : v ≠ negH u) :
    sheet label coord (j,v) ≠
      (negP (label i), negH (coord (label i) u)) := by
  intro he
  have hp : label j = negP (label i) := congrArg Prod.fst he
  have hh : coord (label j) v = negH (coord (label i) u) := congrArg Prod.snd he
  rw [hp, ← hn] at hh
  exact hu (hc _ hh)

def signedSheet {I P H : Type} (label : I × Fin 3 → P)
    (coord : P → H → H) (negP : P → P) (negH : H → H)
    (u : H) (z : (I × Fin 3) × Bool) : P × H :=
  if z.2 then (negP (label z.1), negH (coord (label z.1) u))
  else sheet label coord (z.1,u)

-- This is the literal six-label noncollision obligation: even if the
-- negative of a base triple straddles several different base triples,
-- the good sixes generated from the positive sheet are disjoint.
theorem signed_sheet_injective {I P H : Type}
    (label : I × Fin 3 → P) (coord : P → H → H)
    (negP : P → P) (negH : H → H)
    (hl : Function.Injective label) (hc : ∀ p, Function.Injective (coord p))
    (hnp : Function.Injective negP)
    (hn : ∀ p u, coord (negP p) (negH u) = negH (coord p u))
    (u : H) (hu : u ≠ negH u) :
    Function.Injective (signedSheet label coord negP negH u) := by
  rintro ⟨i,bi⟩ ⟨j,bj⟩ he
  cases bi <;> cases bj
  · have hp : label i = label j := congrArg Prod.fst he
    exact Prod.ext (hl hp) rfl
  · exfalso
    exact sheet_neg_separated label coord negP negH hc hn j i u u hu he
  · exfalso
    exact sheet_neg_separated label coord negP negH hc hn i j u u hu he.symm
  · have hp : negP (label i) = negP (label j) := congrArg Prod.fst he
    exact Prod.ext (hl (hnp hp)) rfl

-- The high three-row switch covers all labels exactly once.  phi and psi
-- are the complete-mapping permutations in the relevant group or row set.
def rowMap {A H : Type} (pa : Fin 3 → A → A) (ph : Fin 3 → H → H)
    (z : (A × H) × Fin 3) : A × Fin 3 × H :=
  (pa z.2 z.1.1, z.2, ph z.2 z.1.2)

theorem three_row_injective {A H : Type} (pa : Fin 3 → A → A)
    (ph : Fin 3 → H → H)
    (ha : ∀ i, Function.Injective (pa i))
    (hh : ∀ i, Function.Injective (ph i)) : Function.Injective (rowMap pa ph) := by
  rintro ⟨⟨a,h⟩,i⟩ ⟨⟨b,k⟩,j⟩ he
  have hij : i = j := congrArg (fun x => x.2.1) he
  subst j
  have hab : pa i a = pa i b := congrArg Prod.fst he
  have hhk : ph i h = ph i k := congrArg (fun x => x.2.2) he
  exact Prod.ext (Prod.ext (ha i hab) (hh i hhk)) rfl

theorem three_row_surjective {A H : Type} (pa : Fin 3 → A → A)
    (ph : Fin 3 → H → H)
    (ha : ∀ i, Function.Surjective (pa i))
    (hh : ∀ i, Function.Surjective (ph i)) : Function.Surjective (rowMap pa ph) := by
  rintro ⟨a,i,h⟩
  obtain ⟨b,hb⟩ := ha i a
  obtain ⟨k,hk⟩ := hh i h
  exact ⟨((b,k),i), by simp [rowMap,hb,hk]⟩

-- Independent arithmetic verification of the full gapless interval from
-- a base range and n coarse switches.  Direct quotient/remainder method.
theorem interval_switch (w d n x : Nat) (hd : d ≤ w+1)
    (hx : x ≤ w+n*d) : ∃ c j : Nat, c ≤ w ∧ j ≤ n ∧ x=c+j*d := by
  by_cases hz : d=0
  · subst d; exact ⟨x,0,by simpa using hx,by omega,by omega⟩
  have hpos : 0<d := by omega
  by_cases h : x/d ≤ n
  · refine ⟨x%d,x/d,?_,h,?_⟩
    · have hmod := Nat.mod_lt x hpos; omega
    · have hh := Nat.mod_add_div x d
      simpa [Nat.mul_comm] using hh.symm
  · have hnd : n*d ≤ x := by
      have hl : n ≤ x/d := by omega
      have hmul := Nat.mul_le_mul_right d hl
      have hdiv := Nat.div_mul_le_self x d
      omega
    exact ⟨x-n*d,n,by omega,by omega,by omega⟩

-- The two rank-extension overlap inequalities are checked uniformly for
-- every odd h>=3 rather than just at the five finite rows.
theorem elementary_overlap (h : Nat) (hh : 3 ≤ h) (ho : h%2=1) :
    3*((h-1)/2) ≤ 4*(h-1)-6+3 := by omega

theorem c4_overlap (h : Nat) (hh : 3 ≤ h) :
    12*h-6 ≤ 16*h-7 := by omega

-- Exact original reduction from f=(e*k-e)/2.  The all-size>=3 case
-- has m2=0 and therefore never lands in the exceptional t=1 branch.
theorem original_not_exception (e k : Nat) (he : 4 ≤ e) (hk : 1 ≤ k)
    (hf : e*k = e + 2) : False := by
  cases k with
  | zero => omega
  | succ k =>
    rw [Nat.mul_succ] at hf
    cases k with
    | zero => simp at hf
    | succ k =>
      rw [Nat.mul_succ] at hf
      omega

-- An explicit abelian-group interface.  The zero-sum obligations below are
-- theorems under the group laws, not an axiom asserting partition existence.
structure GroupLaws (G : Type) where
  zero : G
  add : G → G → G
  neg : G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add_cancel : ∀ a, add (neg a) a = zero
  neg_neg : ∀ a, neg (neg a) = a
  neg_add : ∀ a b, neg (add a b) = add (neg a) (neg b)

def sum3 {G : Type} (g : GroupLaws G) (a b c : G) : G :=
  g.add (g.add a b) c

def coeff {G : Type} (g : GroupLaws G) (selected : Bool) (u : G) : G :=
  if selected then g.neg (g.add u u) else u

theorem coeff_sum_zero {G : Type} (g : GroupLaws G) (u : G)
    (a b c : Bool) (h : a.toNat+b.toNat+c.toNat=1) :
    sum3 g (coeff g a u) (coeff g b u) (coeff g c u) = g.zero := by
  cases a <;> cases b <;> cases c <;> simp [Bool.toNat] at h
  · simp [sum3,coeff,g.comm (g.add u u) (g.neg (g.add u u)),g.neg_add_cancel]
  · simp [sum3,coeff]
    rw [g.comm u (g.neg (g.add u u)),g.assoc,g.neg_add_cancel]
  · simp [sum3,coeff,g.assoc,g.neg_add_cancel]

theorem coeff_commutes_neg {G : Type} (g : GroupLaws G) (b : Bool) (u : G) :
    coeff g b (g.neg u) = g.neg (coeff g b u) := by
  cases b
  · rfl
  · simp [coeff,← g.neg_add,g.neg_neg]

theorem coeff_injective {G : Type} (g : GroupLaws G)
    (hd : Function.Injective (fun u => g.add u u)) (b : Bool) :
    Function.Injective (coeff g b) := by
  intro u v he
  cases b
  · exact he
  · simp [coeff] at he
    exact hd (by simpa [g.neg_neg] using congrArg g.neg he)

theorem coeff_surjective {G : Type} (g : GroupLaws G)
    (hd : Function.Surjective (fun u => g.add u u)) (b : Bool) :
    Function.Surjective (coeff g b) := by
  intro v
  cases b
  · exact ⟨v,rfl⟩
  · obtain ⟨u,hu⟩ := hd (g.neg v)
    exact ⟨u,by simp [coeff,hu,g.neg_neg]⟩

-- The actual lifted triple has zero in BOTH coordinates.  The two
-- hypotheses are exactly the base zero-sum condition and the matching's
-- selection of one of its three labels.
theorem lifted_triple_zero {P H : Type} (p : GroupLaws P) (h : GroupLaws H)
    (a b c : P) (u : H) (sel : P → Bool)
    (hbase : sum3 p a b c = p.zero)
    (hsel : (sel a).toNat+(sel b).toNat+(sel c).toNat=1) :
    (sum3 p a b c, sum3 h (coeff h (sel a) u) (coeff h (sel b) u)
      (coeff h (sel c) u)) = (p.zero,h.zero) := by
  exact Prod.ext hbase (coeff_sum_zero h u (sel a) (sel b) (sel c) hsel)

-- Product-coordinate zero-sum check for a general three-row switch.
theorem row_triple_zero {A V H : Type} (a : GroupLaws A)
    (v : GroupLaws V) (h : GroupLaws H)
    (pa : Fin 3 → A → A) (ph : Fin 3 → H → H) (rv : Fin 3 → V)
    (ha : ∀ x, sum3 a (pa 0 x) (pa 1 x) (pa 2 x) = a.zero)
    (hv : sum3 v (rv 0) (rv 1) (rv 2) = v.zero)
    (hh : ∀ y, sum3 h (ph 0 y) (ph 1 y) (ph 2 y) = h.zero)
    (x : A) (y : H) :
    (sum3 a (pa 0 x) (pa 1 x) (pa 2 x),
      sum3 v (rv 0) (rv 1) (rv 2),
      sum3 h (ph 0 y) (ph 1 y) (ph 2 y)) = (a.zero,v.zero,h.zero) := by
  exact Prod.ext (ha x) (Prod.ext hv (hh y))

end TannenbaumStructure28

#print axioms TannenbaumStructure28.sheet_injective
#print axioms TannenbaumStructure28.sheet_coverage
#print axioms TannenbaumStructure28.sheet_neg_separated
#print axioms TannenbaumStructure28.signed_sheet_injective
#print axioms TannenbaumStructure28.three_row_injective
#print axioms TannenbaumStructure28.three_row_surjective
#print axioms TannenbaumStructure28.interval_switch
#print axioms TannenbaumStructure28.elementary_overlap
#print axioms TannenbaumStructure28.c4_overlap
#print axioms TannenbaumStructure28.original_not_exception
#print axioms TannenbaumStructure28.coeff_sum_zero
#print axioms TannenbaumStructure28.coeff_commutes_neg
#print axioms TannenbaumStructure28.coeff_injective
#print axioms TannenbaumStructure28.coeff_surjective
#print axioms TannenbaumStructure28.lifted_triple_zero
#print axioms TannenbaumStructure28.row_triple_zero
