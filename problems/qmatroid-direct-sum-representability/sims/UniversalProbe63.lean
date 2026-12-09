import Std
namespace UniversalProbe63
open Lean.Grind

/-- Rank-one diagonal and slope-line determinant constraints force all
 coordinate maps to be one and the same field embedding. The additive,
 injective and base-field conditions come from the loopless rational column
 map, not from an arbitrary choice of scalar coordinates. -/
theorem common_embedding {F K L : Type} [Field F] [Field K] [Field L]
    (baseK : F → K) (baseL : F → L) (h : Nat) (hh : 2 ≤ h)
    (f : Fin h → K → L)
    (one : ∀ i, f i 1=1)
    (additive : ∀ i a b, f i (a+b)=f i a+f i b)
    (injective : ∀ i a b, f i a=f i b → a=b)
    (base : ∀ i a, f i (baseK a)=baseL a)
    (diag : ∀ i j, i ≠ j → ∀ t, f i t*f j 1=f i 1*f j t)
    (slope : ∀ i j, i ≠ j → ∀ a t, f i t*f j a=f i 1*f j (a*t)) :
    ∃ g : K → L,
      (∀ i t, f i t=g t) ∧ g 1=1 ∧
      (∀ a b, g (a+b)=g a+g b) ∧
      (∀ a b, g (a*b)=g a*g b) ∧
      (∀ a b, g a=g b → a=b) ∧
      (∀ a, g (baseK a)=baseL a) := by
  let i0 : Fin h := ⟨0, by omega⟩
  let i1 : Fin h := ⟨1, by omega⟩
  have hd : i0 ≠ i1 := by
    intro he
    have hv := congrArg Fin.val he
    simp [i0,i1] at hv
  have same : ∀ i t, f i t=f i0 t := by
    intro i t
    by_cases hi : i=i0
    · simp [hi]
    · have hq := diag i i0 hi t
      rw [one i0,one i] at hq
      grind
  refine ⟨f i0,same,one i0,additive i0,?_,injective i0,base i0⟩
  intro a b
  have hs := slope i0 i1 hd a b
  rw [one i0,same i1 a,same i1 (a*b)] at hs
  grind

/-- A coordinatewise inverse field twist cancels the representing embedding.
 This is the matrix-entry statement used to make every Frobenius twist of
 the same mixed-basis test available over the rational ground space. -/
theorem twist_entries {K L : Type} (sigma inclusion : K → L) (tau : K → K)
    (h : ∀ x, sigma (tau x)=inclusion x) {n m : Nat}
    (A : Fin n → Fin m → K) :
    (fun i j => sigma (tau (A i j))) = (fun i j => inclusion (A i j)) := by
  funext i j
  exact h _

/-- Field embeddings commute with the finite linear combinations that occur
 in scalar extension of graph basis vectors. -/
def dot {K : Type} [CommRing K] : List (K × K) → K
  | [] => 0
  | (a,b)::xs => a*b + dot xs

theorem embedding_dot {K L : Type} [CommRing K] [CommRing L]
    (sigma : K → L) (hz : sigma 0=0)
    (ha : ∀ a b, sigma (a+b)=sigma a+sigma b)
    (hm : ∀ a b, sigma (a*b)=sigma a*sigma b) (xs : List (K × K)) :
    sigma (dot xs)=dot (xs.map (fun p => (sigma p.1,sigma p.2))) := by
  induction xs with
  | nil => exact hz
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    simp [dot,ha,hm,ih]

/-- The good-plane rank inequalities imply abstract independence of every
 rational subspace of the graph; this is the exact numerical implication
 after the rank-nullity identification, which is proved geometrically. -/
theorem graph_rank (d rM rN kerY kerProjection : Nat)
    (rankNullity : rN+kerY=d) (injectKernel : kerY ≤ kerProjection)
    (good : kerProjection ≤ rM) : d ≤ rM+rN := by omega

/-- The inverse direction: every abstract mixed basis produces a good plane
 by projecting the fixed partner's kernel. -/
theorem mixed_kernel_rank (d rM rN inter : Nat)
    (rankNullity : rN+inter=d) (independent : d ≤ rM+rN) : inter ≤ rM := by omega

/-- If every possible component has one bad plane and all embedding twists
 are available, no representation passes the finite mixed-basis tests.
 This lemma makes explicit that the witness may depend on the component
 and on the probe embedding. -/
theorem no_compatible_component {C Emb A P : Type}
    (component : P → C) (passes : P → Emb → A → Prop)
    (witness : C → Emb → A)
    (bad : ∀ p e, ¬ passes p e (witness (component p) e)) :
    ¬ ∃ p e, ∀ a, passes p e a := by
  rintro ⟨p,e,h⟩
  exact bad p e (h _)

/-- A uniform extension field can contain both an e-degree component and an
 r-degree geometric witness. The divisibility is the only arithmetic used
 by the explicit common probe-degree construction. -/
theorem common_degree (s e r L : Nat) (he : e ∣ L) (hr : r ∣ L) :
    e*s*r ∣ s*L*L := by
  obtain ⟨a,ha⟩ := he
  obtain ⟨b,hb⟩ := hr
  refine ⟨a*b,?_⟩
  calc
    s*L*L = s*(e*a)*(r*b) := by rw [← ha, ← hb]
    _ = e*s*r*(a*b) := by ac_rfl

#print axioms common_embedding
#print axioms twist_entries
#print axioms embedding_dot
#print axioms graph_rank
#print axioms mixed_kernel_rank
#print axioms no_compatible_component
#print axioms common_degree
end UniversalProbe63
