import Std

namespace FourierGap73

set_option linter.unusedSimpArgs false

-- Integer residue labels are canonical representatives, but m need not be prime.
def phaseBad {V : Type} (m : Int) (s : V → Int) (t : Int) (x y : V) : Bool :=
  decide ((s x + s y + t) % m ≠ 0)

-- Local algebra behind the two-edge witness for every nonconstant character.
theorem commonPhase (m a b c t : Int)
    (ha : (a + c + t) % m = 0) (hb : (b + c + t) % m = 0) :
    a % m = b % m := by
  apply (Int.emod_add_cancel_right (c+t)).mp
  simpa only [Int.add_assoc] using ha.trans hb.symm

theorem twoEdgeWitness {V : Type} (m : Int) (s : V → Int) (t : Int)
    (x y z : V) (hne : s x % m ≠ s y % m) :
    phaseBad m s t x z || phaseBad m s t y z = true := by
  unfold phaseBad
  by_cases hx : (s x + s z + t) % m = 0
  · have hy : (s y + s z + t) % m ≠ 0 := fun hy => hne (commonPhase m (s x) (s y) (s z) t hx hy)
    simp [hx, hy]
  · simp [hx]

-- A graph with all pairs having common neighbors has exactly the constant
-- characters in the zero-phase kernel, with the indicated relation on t.
theorem zeroKernel {V : Type} (E : V → V → Prop) (s : V → Int) (m t : Int)
    (v : V) (hpair : ∀ x y, ∃ z, E x z ∧ E y z)
    (hzero : ∀ x y, E x y → (s x + s y + t) % m = 0) :
    (∀ x, s x % m = s v % m) ∧ (s v + s v + t) % m = 0 := by
  have hconst : ∀ x, s x % m = s v % m := by
    intro x
    obtain ⟨z, hx, hv⟩ := hpair x v
    exact commonPhase m (s x) (s v) (s z) t (hzero x z hx) (hzero v z hv)
  obtain ⟨z, hz, _⟩ := hpair v v
  have hz0 := hzero v z hz
  have hshift := (Int.emod_add_cancel_right (s v+t)).mpr (hconst z)
  have heq : (s v + s z + t) % m = (s v + s v + t) % m := by
    simpa [Int.add_assoc, Int.add_left_comm, Int.add_comm] using hshift
  exact ⟨hconst, heq.symm.trans hz0⟩

-- Combinatorial counting inequality, not a finite numerical test.
theorem countUnion {V : Type} (l : List V) (p q : V → Bool) :
    l.countP (fun z => p z || q z) ≤ l.countP p + l.countP q := by
  induction l with
  | nil => simp
  | cons z zs ih =>
    simp only [List.countP_cons]
    cases hp : p z <;> cases hq : q z <;> simp [hp,hq] <;> omega

def badDeg {V : Type} (vs : List V) (E : V → V → Bool) (m : Int) (s : V → Int) (t : Int) (x : V) : Nat :=
  vs.countP (fun z => E x z && phaseBad m s t x z)

def codeg {V : Type} (vs : List V) (E : V → V → Bool) (x y : V) : Nat :=
  vs.countP (fun z => E x z && E y z)

-- Every common neighbor of two differently labelled vertices charges a
-- bad incidence at one of the two vertices.
theorem codegLeBad {V : Type} (vs : List V) (E : V → V → Bool)
    (m : Int) (s : V → Int) (t : Int) (x y : V)
    (hne : s x % m ≠ s y % m) :
    codeg vs E x y ≤ badDeg vs E m s t x + badDeg vs E m s t y := by
  unfold codeg badDeg
  apply Nat.le_trans _ (countUnion vs _ _)
  apply List.countP_mono_left
  intro z _ hz
  have hx : E x z = true := (Bool.and_eq_true_iff.mp hz).1
  have hy : E y z = true := (Bool.and_eq_true_iff.mp hz).2
  simpa [hx,hy] using twoEdgeWitness m s t x y z hne

-- Sum inequalities for arbitrary finite vertex lists.
def sumOn {V : Type} (l : List V) (f : V → Nat) : Nat := (l.map f).sum

private theorem sumOn_cons {V : Type} (x : V) (xs : List V) (f : V → Nat) :
    sumOn (x::xs) f = f x + sumOn xs f := by rfl

-- Pointwise lower bounds on a rectangular product are summed without
-- assuming a uniform bad degree or ignoring repeated charges.
theorem rectangleBound {V : Type} (U W : List V) (f : V → Nat) (C : Nat)
    (h : ∀ x ∈ U, ∀ y ∈ W, C ≤ f x + f y) :
    U.length * W.length * C ≤ W.length * sumOn U f + U.length * sumOn W f := by
  have row : ∀ x ∈ U, W.length * C ≤ W.length * f x + sumOn W f := by
    intro x hx
    have hrow : ∀ Z : List V, (∀ y ∈ Z, C ≤ f x + f y) →
        Z.length * C ≤ Z.length * f x + sumOn Z f := by
      intro Z hh
      induction Z with
      | nil => simp [sumOn]
      | cons y ys ih =>
        have hy := hh y (by simp)
        have hys := ih (fun z hz => hh z (by simp [hz]))
        simp only [List.length_cons, sumOn_cons, Nat.add_mul]
        omega
    exact hrow W (h x hx)
  induction U with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := row x (by simp)
    have hxs := ih (fun z hz y hy => h z (by simp [hz]) y hy)
      (fun z hz => row z (by simp [hz]))
    simp only [List.length_cons, sumOn_cons, Nat.add_mul, Nat.mul_add, Nat.one_mul] at *
    omega

-- Identity for splitting a list into a color class and its complement.
theorem sumPartition {V : Type} (vs : List V) (p : V → Bool) (f : V → Nat) :
    sumOn (vs.filter p) f + sumOn (vs.filter (fun x => !p x)) f = sumOn vs f := by
  induction vs with
  | nil => rfl
  | cons x xs ih =>
    cases hp : p x <;> simp [List.filter_cons,hp,sumOn_cons] <;> omega

-- Literal global directed bad-incidence bound for a residue class.
theorem colorGap {V : Type} (vs : List V) (E : V → V → Bool) (m : Int)
    (s : V → Int) (t u : Int) (C : Nat)
    (hcodeg : ∀ x ∈ vs, ∀ y ∈ vs, s x % m ≠ s y % m → C ≤ codeg vs E x y) :
    let p : V → Bool := fun x => decide (s x % m = u)
    let U := vs.filter p
    let W := vs.filter (fun x => !p x)
    U.length * W.length * C ≤ vs.length * sumOn vs (badDeg vs E m s t) := by
  dsimp
  let p : V → Bool := fun x => decide (s x % m = u)
  let U := vs.filter p
  let W := vs.filter (fun x => !p x)
  let f := badDeg vs E m s t
  change U.length * W.length * C ≤ vs.length * sumOn vs f
  have rect : U.length * W.length * C ≤ W.length * sumOn U f + U.length * sumOn W f := by
    apply rectangleBound
    intro x hx y hy
    have hxm := List.mem_filter.mp hx
    have hym := List.mem_filter.mp hy
    have hxu : s x % m = u := by simpa [p] using hxm.2
    have hyu : s y % m ≠ u := by simpa [p] using hym.2
    have hne : s x % m ≠ s y % m := by intro hh; exact hyu (hh.symm.trans hxu)
    exact Nat.le_trans (hcodeg x hxm.1 y hym.1 hne) (codegLeBad vs E m s t x y hne)
  have hu : U.length ≤ vs.length := List.length_filter_le _ _
  have hw : W.length ≤ vs.length := List.length_filter_le _ _
  have hs : sumOn U f + sumOn W f = sumOn vs f := sumPartition vs p f
  apply Nat.le_trans rect
  calc
    W.length * sumOn U f + U.length * sumOn W f ≤ vs.length * sumOn U f + vs.length * sumOn W f :=
      Nat.add_le_add (Nat.mul_le_mul_right _ hw) (Nat.mul_le_mul_right _ hu)
    _ = vs.length * sumOn vs f := by rw [← Nat.mul_add, hs]

-- Divisibility arithmetic: every graph contributes two incidences per edge.
theorem splitDivisibility (d b e f : Nat) (hle : b ≤ d) (hef : f ≤ e)
    (hb : b % 6 = if d % 2 = 0 then 0 else 3)
    (hf : f % 6 = 0) (he : e % 3 = 0) :
    b % 3 = 0 ∧ (d-b) % 2 = 0 ∧ f % 6 = 0 ∧ (e-f) % 3 = 0 := by
  split at hb <;> omega

theorem remainderClasses (e : Nat) (he : 20 ≤ e) :
    ∃ k : Nat, k < 3 ∧ e % 3 = k ∧ 10*k ≤ e ∧ (e-10*k) % 3 = 0 := by
  refine ⟨e % 3, Nat.mod_lt _ (by decide), rfl, ?_, ?_⟩ <;> omega

-- Handshaking compatibility, given the literal endpoint-incidence list.
theorem endpointSum {V : Type} (es : List (V × V)) :
    (es.flatMap (fun e => [e.1,e.2])).length = 2 * es.length := by
  induction es with
  | nil => rfl
  | cons e rest ih => simp [ih, Nat.mul_add]

-- Residue sum when all assigned degrees are 0 or 3 according to parity.
def parityResidue (d : Nat) : Nat := if d % 2 = 0 then 0 else 3

theorem parityResidueSum (ds : List Nat) :
    (ds.map parityResidue).sum % 6 = 3 * (ds.sum % 2) := by
  induction ds with
  | nil => rfl
  | cons d rest ih =>
    simp only [List.map_cons, List.sum_cons]
    change ((if d%2=0 then 0 else 3) + (rest.map parityResidue).sum)%6 = 3*((d+rest.sum)%2)
    split <;> omega

theorem handshakingResidues (ds : List Nat) (e : Nat) (h : ds.sum = 2*e) :
    (ds.map parityResidue).sum % 6 = 0 := by
  rw [parityResidueSum, h]
  omega

-- Canonical representatives: equality of residues means equality of labels.
theorem canonicalLabel (m a b : Int) (ha : 0 ≤ a ∧ a < m) (hb : 0 ≤ b ∧ b < m)
    (h : a % m = b % m) : a = b := by
  rw [Int.emod_eq_of_lt ha.1 ha.2, Int.emod_eq_of_lt hb.1 hb.2] at h
  exact h

#print axioms commonPhase
#print axioms twoEdgeWitness
#print axioms zeroKernel
#print axioms countUnion
#print axioms codegLeBad
#print axioms rectangleBound
#print axioms sumPartition
#print axioms colorGap
#print axioms splitDivisibility
#print axioms remainderClasses
#print axioms endpointSum
#print axioms parityResidueSum
#print axioms handshakingResidues
#print axioms canonicalLabel

end FourierGap73
