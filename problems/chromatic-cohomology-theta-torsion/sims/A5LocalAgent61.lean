import Lean
import Std

/-
Integral, division-free certificate for the universal four-vertex support
reduction in A5 chromatic H^(1,4v-7).  Vectors are actual integer coefficient
vectors in the 18 generators: six A and twelve B.  A lattice is an arbitrary
additively closed relation subgroup.  No field or saturation assumption.
-/
namespace A5Local
abbrev V := Fin 18 → Int

def zeroV : V := fun _ => 0
def addV (a b : V) : V := fun i => a i + b i
def negV (a : V) : V := fun i => -a i
def subV (a b : V) : V := fun i => a i - b i
infixl:65 " +v " => addV
infixl:65 " -v " => subV

def sum4 (a : Fin 4 → V) : V := a 0 +v a 1 +v a 2 +v a 3
def except4 (j : Fin 4) (a : Fin 4 → V) : V := sum4 (fun i => if i = j then zeroV else a i)
def basis (n : Nat) : V := fun i => if i.val = n then 1 else 0

def pairIx (i j : Fin 4) : Nat :=
  let a := min i.val j.val
  let b := max i.val j.val
  if a = 0 then b - 1 else if a = 1 then b + 1 else 5

def A (i j : Fin 4) : V := basis (pairIx i j)
-- B k l has outside exponent 2 at k and exponent 1 at l;
-- its edge is the pair complementary to {k,l}.
def B (k l : Fin 4) : V := basis (6 + 2 * pairIx k l + if k < l then 0 else 1)

def S (j : Fin 4) : V := except4 j (fun i => A i j)
def P (j : Fin 4) : V := except4 j (fun i => B j i)
-- Actual columns: (3,2,1,1), (2,2,2,1), (4,1,1,1).
def R (i j : Fin 4) : V := A i j +v sum4 (fun l => if l = i ∨ l = j then zeroV else B j l)
def T (l : Fin 4) : V := except4 l (fun k => B k l)
def D (k l : Fin 4) : V := B k l -v A k l

def twoP (j : Fin 4) : V := except4 j (fun i => R i j) -v S j
def Lvec (l : Fin 4) : V := T l -v S l +v except4 l (fun k => R l k)
def threeP (j : Fin 4) : V := except4 j Lvec -v Lvec j -v Lvec j

set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- All of these equalities are checked by Lean's kernel on finite vectors.
-- In particular, the first identity is a literal integer combination of
-- original relation columns producing the reduced B-A relation.
theorem D_certificate : ∀ i j : Fin 4, i ≠ j → ∀ c : Fin 18,
    D j i c = (threeP j -v twoP j -v R i j) c := by decide

theorem R_certificate : ∀ i j : Fin 4, i ≠ j → ∀ c : Fin 18,
    R i j c = (S j +v sum4 (fun l => if l = i ∨ l = j then zeroV else D j l)) c := by decide

theorem T_certificate : ∀ l : Fin 4, ∀ c : Fin 18,
    T l c = (S l +v except4 l (fun k => D k l)) c := by decide

theorem symmetric_A : ∀ i j : Fin 4, ∀ c : Fin 18, A i j c = A j i c := by decide

theorem recover_A : ∀ i j : Fin 4, ∀ c : Fin 18,
    A i j c = (B i j -v D i j) c := by decide

theorem recover_B : ∀ i j : Fin 4, ∀ c : Fin 18,
    B i j c = (A i j +v D i j) c := by decide

structure Lattice where
  mem : V → Prop
  zero_mem : mem zeroV
  add_mem : ∀ a b, mem a → mem b → mem (a +v b)
  neg_mem : ∀ a, mem a → mem (negV a)

theorem Lattice.sub_mem (L : Lattice) (a b : V) (ha : L.mem a) (hb : L.mem b) : L.mem (a -v b) := by
  have h : a -v b = a +v negV b := by funext i; simp [subV, addV, negV, Int.sub_eq_add_neg]
  rw [h]
  exact L.add_mem _ _ ha (L.neg_mem _ hb)

theorem Lattice.sum4_mem (L : Lattice) (a : Fin 4 → V) (h : ∀ i, L.mem (a i)) : L.mem (sum4 a) := by
  unfold sum4
  exact L.add_mem _ _ (L.add_mem _ _ (L.add_mem _ _ (h 0) (h 1)) (h 2)) (h 3)

theorem Lattice.except4_mem (L : Lattice) (j : Fin 4) (a : Fin 4 → V)
    (h : ∀ i, i ≠ j → L.mem (a i)) : L.mem (except4 j a) := by
  apply L.sum4_mem
  intro i
  split
  next => exact L.zero_mem
  next hi => exact h i hi

theorem eliminate_B (L : Lattice) (hR : ∀ i j, i ≠ j → L.mem (R i j))
    (hS : ∀ j, L.mem (S j)) (hT : ∀ l, L.mem (T l)) :
    ∀ i j, i ≠ j → L.mem (D i j) := by
  have h2 : ∀ j, L.mem (twoP j) := by
    intro j; unfold twoP
    exact L.sub_mem _ _ (L.except4_mem j _ (fun i hi => hR i j hi)) (hS j)
  have hL : ∀ j, L.mem (Lvec j) := by
    intro j; unfold Lvec
    exact L.add_mem _ _ (L.sub_mem _ _ (hT j) (hS j))
      (L.except4_mem j _ (fun i hi => hR j i (Ne.symm hi)))
  have h3 : ∀ j, L.mem (threeP j) := by
    intro j; unfold threeP
    exact L.sub_mem _ _ (L.sub_mem _ _ (L.except4_mem j _ (fun i _ => hL i)) (hL j)) (hL j)
  intro i j hij
  have h : D i j = threeP i -v twoP i -v R j i := funext (D_certificate j i (Ne.symm hij))
  rw [h]
  exact L.sub_mem _ _ (L.sub_mem _ _ (h3 i) (h2 i)) (hR j i (Ne.symm hij))

theorem reconstruct_R_T (L : Lattice) (hS : ∀ j, L.mem (S j))
    (hD : ∀ i j, i ≠ j → L.mem (D i j)) :
    (∀ i j, i ≠ j → L.mem (R i j)) ∧ (∀ l, L.mem (T l)) := by
  constructor
  · intro i j hij
    rw [show R i j = S j +v sum4 (fun l => if l = i ∨ l = j then zeroV else D j l) from funext (R_certificate i j hij)]
    apply L.add_mem _ _ (hS j)
    apply L.sum4_mem
    intro l
    split
    next => exact L.zero_mem
    next hn => exact hD j l (fun h => hn (Or.inr h.symm))
  · intro l
    rw [show T l = S l +v except4 l (fun k => D k l) from funext (T_certificate l)]
    exact L.add_mem _ _ (hS l) (L.except4_mem l _ (fun k hk => hD k l hk))

-- Missing A means the edge itself is absent. Missing B(k,l) means
-- the complementary edge is absent. These predicates may be arbitrary;
-- hence this statement covers all 64 simple induced four-vertex graphs.
def Original (L : Lattice) (missingA missingB : Fin 4 → Fin 4 → Prop) : Prop :=
  (∀ i j, i ≠ j → L.mem (R i j)) ∧ (∀ j, L.mem (S j)) ∧ (∀ l, L.mem (T l)) ∧
  (∀ i j, i ≠ j → missingA i j → L.mem (A i j)) ∧
  (∀ i j, i ≠ j → missingB i j → L.mem (B i j))
def Reduced (L : Lattice) (missingA missingB : Fin 4 → Fin 4 → Prop) : Prop :=
  (∀ j, L.mem (S j)) ∧ (∀ i j, i ≠ j → L.mem (D i j)) ∧
  (∀ i j, i ≠ j → (missingA i j ∨ missingB i j) → L.mem (A i j))

theorem four_support_exact (L : Lattice) (missingA missingB : Fin 4 → Fin 4 → Prop) :
    Original L missingA missingB ↔ Reduced L missingA missingB := by
  constructor
  · rintro ⟨hR,hS,hT,hA,hB⟩
    have hD := eliminate_B L hR hS hT
    refine ⟨hS,hD,?_⟩
    intro i j h hm
    rcases hm with ha | hb
    · exact hA i j h ha
    · rw [show A i j = B i j -v D i j from funext (recover_A i j)]
      exact L.sub_mem _ _ (hB i j h hb) (hD i j h)
  · rintro ⟨hS,hD,hA⟩
    have ⟨hR,hT⟩ := reconstruct_R_T L hS hD
    refine ⟨hR,hS,hT,?_,?_⟩
    · intro i j h ha; exact hA i j h (Or.inl ha)
    · intro i j h hb
      rw [show B i j = A i j +v D i j from funext (recover_B i j)]
      exact L.add_mem _ _ (hA i j h (Or.inr hb)) (hD i j h)

#print axioms D_certificate
#print axioms four_support_exact
end A5Local
