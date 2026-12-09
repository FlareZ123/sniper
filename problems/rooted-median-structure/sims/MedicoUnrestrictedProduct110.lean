import MedicoProduct110

namespace MedicoUnrestrictedProduct110
open MedicoProduct110

/-- The identities needed are exactly the elementary lattice identities. -/
structure Ops (α : Type) where
  inf : α → α → α
  sup : α → α → α
  inf_comm : ∀ a b, inf a b = inf b a
  sup_comm : ∀ a b, sup a b = sup b a
  inf_assoc : ∀ a b c, inf (inf a b) c = inf a (inf b c)
  sup_assoc : ∀ a b c, sup (sup a b) c = sup a (sup b c)
  inf_idem : ∀ a, inf a a = a
  sup_idem : ∀ a, sup a a = a
  inf_sup : ∀ a b, inf a (sup a b) = a
  sup_inf : ∀ a b, sup a (inf a b) = a

def ev {α : Type} (L : Ops α) (x y : α) : Bool → Bool → α
  | false, false => L.inf x y
  | true, false => x
  | false, true => y
  | true, true => L.sup x y

private theorem inf_pair_left {α : Type} (L : Ops α) (x y : α) :
    L.inf (L.inf x y) x = L.inf x y := by
  rw [L.inf_comm (L.inf x y) x, ← L.inf_assoc, L.inf_idem]

private theorem inf_pair_right {α : Type} (L : Ops α) (x y : α) :
    L.inf (L.inf x y) y = L.inf x y := by
  rw [L.inf_assoc, L.inf_idem]

private theorem sup_pair_left {α : Type} (L : Ops α) (x y : α) :
    L.sup (L.sup x y) x = L.sup x y := by
  rw [L.sup_comm (L.sup x y) x, ← L.sup_assoc, L.sup_idem]

private theorem sup_pair_right {α : Type} (L : Ops α) (x y : α) :
    L.sup (L.sup x y) y = L.sup x y := by
  rw [L.sup_assoc, L.sup_idem]

private theorem inf_pair_sup {α : Type} (L : Ops α) (x y : α) :
    L.inf (L.inf x y) (L.sup x y) = L.inf x y := by
  rw [L.inf_comm x y, L.inf_assoc, L.inf_sup, L.inf_comm]

private theorem sup_pair_inf {α : Type} (L : Ops α) (x y : α) :
    L.sup (L.sup x y) (L.inf x y) = L.sup x y := by
  rw [L.sup_comm x y, L.sup_assoc, L.sup_inf, L.sup_comm]

/-- Every pair of lattice elements is the image of the Boolean square under
    a lattice homomorphism, even if the pair is comparable or equal. -/
theorem ev_inf {α : Type} (L : Ops α) (x y : α) (a b c d : Bool) :
    ev L x y (a && c) (b && d) = L.inf (ev L x y a b) (ev L x y c d) := by
  have h1 : L.inf x (L.inf x y) = L.inf x y := by rw [← L.inf_assoc, L.inf_idem]
  have h2 : L.inf y (L.inf x y) = L.inf x y := by rw [L.inf_comm y (L.inf x y), inf_pair_right]
  have h3 : L.inf y (L.sup x y) = y := by rw [L.sup_comm x y, L.inf_sup]
  have h4 : L.inf (L.sup x y) x = x := by rw [L.inf_comm, L.inf_sup]
  have h5 : L.inf (L.sup x y) y = y := by rw [L.inf_comm, h3]
  have h6 : L.inf (L.sup x y) (L.inf x y) = L.inf x y := by rw [L.inf_comm, inf_pair_sup]
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp only [Bool.false_and, Bool.true_and, ev, L.inf_idem, L.inf_sup,
      inf_pair_left, inf_pair_right, inf_pair_sup, h1, h2, h3, h4, h5, h6] <;>
    first | rfl | exact L.inf_comm _ _

theorem ev_sup {α : Type} (L : Ops α) (x y : α) (a b c d : Bool) :
    ev L x y (a || c) (b || d) = L.sup (ev L x y a b) (ev L x y c d) := by
  have h1 : L.sup x (L.sup x y) = L.sup x y := by rw [← L.sup_assoc, L.sup_idem]
  have h2 : L.sup y (L.sup x y) = L.sup x y := by rw [L.sup_comm y (L.sup x y), sup_pair_right]
  have h3 : L.sup y (L.inf x y) = y := by rw [L.inf_comm x y, L.sup_inf]
  have h4 : L.sup (L.inf x y) x = x := by rw [L.sup_comm, L.sup_inf]
  have h5 : L.sup (L.inf x y) y = y := by rw [L.sup_comm, h3]
  have h6 : L.sup (L.inf x y) (L.sup x y) = L.sup x y := by rw [L.sup_comm, sup_pair_inf]
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp only [Bool.false_or, Bool.true_or, ev, L.sup_idem, L.sup_inf,
      sup_pair_left, sup_pair_right, sup_pair_inf, h1, h2, h3, h4, h5, h6] <;>
    first | rfl | exact L.sup_comm _ _

def decode {I : Type} {α : I → Type} (L : (i : I) → Ops (α i))
    (x y : (i : I) → α i) (b : I × Bool → Bool) : (i : I) → α i :=
  fun i => ev (L i) (x i) (y i) (b (i, false)) (b (i, true))

def liftRoot {I : Type} (r : I → Bool) : I × Bool → Bool := fun p => r p.1

def mix {I : Type} {α : I → Type} (L : (i : I) → Ops (α i))
    (r : I → Bool) (x y : (i : I) → α i) : (i : I) → α i :=
  fun i => if r i then (L i).sup (x i) (y i) else (L i).inf (x i) (y i)

private theorem mb_top (a b : Bool) : mb true a b = (a || b) := by cases a <;> cases b <;> decide
private theorem mb_bottom (a b : Bool) : mb false a b = (a && b) := by cases a <;> cases b <;> decide

theorem decode_med {I : Type} {α : I → Type} (L : (i : I) → Ops (α i))
    (x y : (i : I) → α i) (r : I → Bool) (b c : I × Bool → Bool) :
    decode L x y (med (liftRoot r) b c) = mix L r (decode L x y b) (decode L x y c) := by
  funext i
  cases h : r i with
  | false =>
    simpa [decode, med, mb_top, mb_bottom, liftRoot, mix, h] using (ev_inf (L i) (x i) (y i) (b (i,false)) (b (i,true)) (c (i,false)) (c (i,true)))
  | true =>
    simpa [decode, med, mb_top, mb_bottom, liftRoot, mix, h] using (ev_sup (L i) (x i) (y i) (b (i,false)) (b (i,true)) (c (i,false)) (c (i,true)))

/-- Arbitrary finite products of arbitrary lattices: root-selected meet/join
    closure is rectangular across any split across which the roots factor.
    No complements or distributivity of the ambient lattices are assumed. -/
theorem lattice_splice_mem {I : Type} {α : I → Type}
    (L : (i : I) → Ops (α i)) {R : (I → Bool) → Prop}
    {C : ((i : I) → α i) → Prop}
    (coords : List I) (complete : ∀ i, i ∈ coords) (keep : I → Bool)
    (vary : ∀ i b, ∃ r, R r ∧ r i = b)
    (rootSplice : ∀ r s, R r → R s → R (splice keep r s))
    (closed : ∀ r x y, R r → C x → C y → C (mix L r x y))
    (x y : (i : I) → α i) (hx : C x) (hy : C y) :
    C (fun i => if keep i then x i else y i) := by
  let R2 : (I × Bool → Bool) → Prop := fun r => ∃ s, R s ∧ r = liftRoot s
  let C2 : (I × Bool → Bool) → Prop := fun b => C (decode L x y b)
  let keep2 := liftRoot keep
  let coords2 := coords.flatMap (fun i => [(i,false),(i,true)])
  have complete2 : ∀ i, i ∈ coords2 := by
    rintro ⟨i,b⟩
    apply List.mem_flatMap.mpr
    refine ⟨i, complete i, ?_⟩
    cases b <;> simp
  have vary2 : ∀ i b, ∃ r, R2 r ∧ r i = b := by
    intro i b
    obtain ⟨r, hr, h⟩ := vary i.1 b
    exact ⟨liftRoot r, ⟨r, hr, rfl⟩, h⟩
  have splice2 : ∀ r s, R2 r → R2 s → R2 (splice keep2 r s) := by
    intro r s hr hs
    obtain ⟨r0,hr0,rfl⟩ := hr
    obtain ⟨s0,hs0,rfl⟩ := hs
    exact ⟨splice keep r0 s0, rootSplice _ _ hr0 hs0, rfl⟩
  have closed2 : ∀ r a b, R2 r → C2 a → C2 b → C2 (med r a b) := by
    intro r a b hr ha hb
    obtain ⟨s,hs,rfl⟩ := hr
    change C (decode L x y (med (liftRoot s) a b))
    rw [decode_med]
    exact closed _ _ _ hs ha hb
  let X : I × Bool → Bool := fun i => !i.2
  let Y : I × Bool → Bool := fun i => i.2
  have hX : C2 X := hx
  have hY : C2 Y := hy
  have hm := splice_mem coords2 complete2 keep2 vary2 splice2 closed2 X Y hX hY
  have he : decode L x y (splice keep2 X Y) = (fun i => if keep i then x i else y i) := by
    funext i
    cases h : keep i <;> simp [decode, splice, keep2, liftRoot, h, X, Y, ev]
  change C (decode L x y (splice keep2 X Y)) at hm
  rw [he] at hm
  exact hm

/-- For a heavy rank >=3, the one-thick tradeoff has strictly larger total
    order than one of the endpoints whenever the other factor product is
    not exactly three. -/
theorem one_thick_dominated (b p : Nat) (hp : p ≠ 3) :
    b*p+6 < (b+1)*p+3 ∨ (b+2)*p < (b+1)*p+3 := by
  simp only [Nat.add_mul, Nat.one_mul]
  omega

/-- All rank >=3 directions are thin once the complementary product is >=4. -/
theorem thin_dominates_heavy (b p : Nat) (hp : 4 ≤ p) :
    b*p+6 < (b+2)*p := by
  rw [Nat.add_mul]
  omega

/-- For rank two, exactly the threshold p=6 ties thin and thick. -/
theorem rank_two_threshold (p : Nat) :
    (4*p+6 ≤ 5*p ↔ 6 ≤ p) ∧ (5*p ≤ 4*p+6 ↔ p ≤ 6) := by omega

#print axioms ev_inf
#print axioms ev_sup
#print axioms decode_med
#print axioms lattice_splice_mem
#print axioms one_thick_dominated
#print axioms thin_dominates_heavy
#print axioms rank_two_threshold

end MedicoUnrestrictedProduct110
