import Lean

/-! Finite combinatorial cores of terminal-kernel filtration for medial modes.
The manuscript supplies finite-mode decomposition, group cardinalities and entropy. -/
namespace MedialTerminal13

-- The three-status chain encoding: outside a principal ideal all bits forced 1;
-- inside but inactive all forced 0; active has the q allowed prefix lengths.
def Allowed {I : Type} (D U : I → Prop) (q : Nat) (i : I) (k : Nat) : Prop :=
  k ≤ q ∧ (D i → ¬ U i → k = 0) ∧ (¬ D i → k = q)

theorem chainUnion {I : Type} (join : I → I → I) (D U : I → Prop) (q : Nat)
    (joinD : ∀ i j, D (join i j) ↔ D i ∧ D j)
    (upL : ∀ i j, D (join i j) → U i → U (join i j))
    (upR : ∀ i j, D (join i j) → U j → U (join i j))
    {i j : I} {a b : Nat} (ha : Allowed D U q i a) (hb : Allowed D U q j b) :
    Allowed D U q (join i j) (max a b) := by
  refine ⟨Nat.max_le.mpr ⟨ha.1,hb.1⟩, ?_, ?_⟩
  · intro hd hn
    have hdi := (joinD i j).mp hd
    have hni : ¬ U i := fun hi => hn (upL i j hd hi)
    have hnj : ¬ U j := fun hj => hn (upR i j hd hj)
    rw [ha.2.1 hdi.1 hni, hb.2.1 hdi.2 hnj]
    rfl
  · intro hd
    classical
    by_cases hi : D i
    · have hj : ¬ D j := fun hj => hd ((joinD i j).mpr ⟨hi,hj⟩)
      rw [hb.2.2 hj]
      exact Nat.max_eq_right ha.1
    · rw [ha.2.2 hi]
      exact Nat.max_eq_left hb.1

-- The literal bit membership of a chain prefix is compatible with union.
theorem prefixUnion (a b t : Nat) : t < max a b ↔ t < a ∨ t < b := by omega

-- A nonzero bit can occur only in an active or outside-ideal fiber.
theorem bitSupport {I : Type} (D U : I → Prop) (q : Nat) {i : I} {k t : Nat}
    (ha : Allowed D U q i k) (ht : t < k) : U i ∨ ¬ D i := by
  classical
  by_cases hd : D i
  · by_cases hu : U i
    · exact Or.inl hu
    · have hz := ha.2.1 hd hu
      omega
  · exact Or.inr hd

-- Principal-ideal complement is an exact join/OR representation bit.
theorem indexBitUnion {I : Type} (join : I → I → I) (le : I → I → Prop)
    (joinBelow : ∀ i j u, le (join i j) u ↔ le i u ∧ le j u)
    (i j u : I) : ¬ le (join i j) u ↔ ¬ le i u ∨ ¬ le j u := by
  classical
  rw [joinBelow]
  constructor
  · intro h
    by_cases hi : le i u
    · exact Or.inr (fun hj => h ⟨hi,hj⟩)
    · exact Or.inl hi
  · intro h h'
    exact h.elim (fun hi => hi h'.1) (fun hj => hj h'.2)

-- If u has a unique least strict upper v, the projection pair has the same join
-- against every index not below u. This is the base-frequency witness.
theorem projectionJoin {I : Type} (join : I → I → I) (le : I → I → Prop)
    (upL : ∀ i j, le i (join i j)) (upR : ∀ i j, le j (join i j))
    (lub : ∀ i j k, le i k → le j k → le (join i j) k)
    (trans : ∀ i j k, le i j → le j k → le i k)
    (anti : ∀ i j, le i j → le j i → i = j)
    {u v j : I} (huv : le u v)
    (least : ∀ x, le u x → x ≠ u → le v x) (hj : ¬ le j u) :
    join u j = join v j := by
  have hne : join u j ≠ u := fun h => hj (by simpa [h] using upR u j)
  have hv := least (join u j) (upL u j) hne
  exact anti _ _ (lub u j (join v j) (trans u v _ huv (upL v j)) (upR v j))
    (lub v j (join u j) hv (upR u j))

-- Actual row matching core: translating an input by a preimage of the row
-- difference preserves the output sum (and hence any fixed output isotope).
theorem shiftedSum {G : Type} (add : G → G → G)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (a x d : G) : add a (add x d) = add (add a d) x := by
  rw [assoc, comm d x]

theorem shiftedImage {A B : Type} (addA : A → A → A) (addB : B → B → B)
    (f : A → B) (hom : ∀ x y, f (addA x y) = addB (f x) (f y))
    (assoc : ∀ a b c, addB (addB a b) c = addB a (addB b c))
    (comm : ∀ a b, addB a b = addB b a)
    (a : B) (x d : A) :
    addB a (f (addA x d)) = addB (addB a (f d)) (f x) := by
  rw [hom]
  exact shiftedSum addB assoc comm a (f x) (f d)

-- A group translation is injective using its inverse; matching is not a
-- multiplicity-free support comparison.
theorem shiftInjective {A : Type} (shift unshift : A → A)
    (inv : ∀ x, unshift (shift x) = x) : Function.Injective shift := by
  intro x y h
  exact (inv x).symm.trans ((congrArg unshift h).trans (inv y))

-- Weighted frequency: the count of a bit on each fiber is bounded by the
-- fiber weight if good, and is zero otherwise.
theorem weightedSupport (rows : List (Nat × Nat × Bool))
    (h : ∀ t ∈ rows, t.2.1 ≤ (if t.2.2 then t.1 else 0)) :
    (rows.map (fun t => t.2.1)).sum ≤
      (rows.map (fun t => if t.2.2 then t.1 else 0)).sum := by
  induction rows with
  | nil => simp
  | cons a rs ih =>
    have h0 := h a (by simp)
    have ht : ∀ t ∈ rs, t.2.1 ≤ (if t.2.2 then t.1 else 0) := by
      intro t ht
      exact h t (by simp [ht])
    simp only [List.map_cons,List.sum_cons]
    exact Nat.add_le_add h0 (ih ht)

-- Cardinality of a product of prime-power clone digits.
theorem primeDigits (p e : Nat) : (List.replicate e p).prod = p^e := by
  induction e with
  | zero => simp
  | succ e ih => simp [List.replicate_succ, ih, Nat.pow_succ, Nat.mul_comm]

-- Projections preceding l in a reverse linear extension.
def InPrefix {I : Type} (G : I → Type) (le : I → I → Prop)
    (rank : I → Nat) (zero : (i : I) → G i)
    (f : (i j : I) → G i → G j) (i l : I) (x : G i) : Prop :=
  ∀ m, le i m → rank m < rank l → f i m x = zero m

def ImageAt {I : Type} (G : I → Type) (le : I → I → Prop)
    (rank : I → Nat) (zero : (i : I) → G i)
    (f : (i j : I) → G i → G j) (i l : I) (y : G l) : Prop :=
  le i l ∧ ∃ x : G i, InPrefix G le rank zero f i l x ∧ f i l x = y

theorem imageAtMono {I : Type} (G : I → Type) (le : I → I → Prop)
    (rank : I → Nat) (zero : (i : I) → G i)
    (f : (i j : I) → G i → G j)
    (trans : ∀ i j k, le i j → le j k → le i k)
    (compose : ∀ i j k, le i j → le j k → ∀ x, f j k (f i j x) = f i k x)
    {i j l : I} (hij : le i j) (hjl : le j l) {y : G l}
    (hy : ImageAt G le rank zero f i l y) :
    ImageAt G le rank zero f j l y := by
  obtain ⟨_, x, hx, hxy⟩ := hy
  refine ⟨hjl, f i j x, ?_, ?_⟩
  · intro m hjm hm
    rw [compose i j m hij hjm]
    exact hx m (trans i j m hij hjm) hm
  · rw [compose i j l hij hjl, hxy]

theorem imageAtTerminal {I : Type} (G : I → Type) (le : I → I → Prop)
    (rank : I → Nat) (zero : (i : I) → G i)
    (f : (i j : I) → G i → G j)
    (trans : ∀ i j k, le i j → le j k → le i k)
    (compose : ∀ i j k, le i j → le j k → ∀ x, f j k (f i j x) = f i k x)
    (reverse : ∀ l m, le l m → l ≠ m → rank m < rank l)
    {i l m : I} (hlm : le l m) (hne : l ≠ m) {y : G l}
    (hy : ImageAt G le rank zero f i l y) : f l m y = zero m := by
  obtain ⟨hil, x, hx, hxy⟩ := hy
  rw [← hxy, compose i l m hil hlm]
  exact hx m (trans i l m hil hlm) (reverse l m hlm hne)

-- The actual filtration telescope with positive terminal cardinality.
inductive Filtration : Nat → List Nat → Prop where
  | done : Filtration 1 []
  | step {n k d : Nat} {ds : List Nat} : n = k*d →
      Filtration k ds → Filtration n (d::ds)

theorem filtrationProduct {n : Nat} {ds : List Nat}
    (h : Filtration n ds) : n = ds.prod := by
  induction h with
  | done => rfl
  | step eq _ ih => simp [eq, ih, Nat.mul_comm]

-- Exact frequency bound with an arbitrary number of terminal projective lines.
-- out+each line mass ≤ R, and total active mass is covered by the line masses.
theorem lineSumBound (out R : Nat) (lines : List Nat)
    (hline : ∀ v ∈ lines, out + v ≤ R) :
    lines.sum + lines.length * out ≤ lines.length * R := by
  induction lines with
  | nil => simp
  | cons a rs ih =>
    have ha := hline a (by simp)
    have ht : ∀ v ∈ rs, out + v ≤ R := by
      intro v hv
      exact hline v (by simp [hv])
    have hi := ih ht
    simp only [List.sum_cons,List.length_cons,Nat.succ_mul]
    omega

theorem terminalLineBudget (out R active : Nat) (lines : List Nat)
    (hline : ∀ v ∈ lines, out + v ≤ R)
    (hcover : active ≤ lines.sum) :
    active + lines.length * out ≤ lines.length * R := by
  have hsum := lineSumBound out R lines hline
  omega

-- If the terminal p-torsion is cyclic, a single line covers all active fibers.
theorem oneLineFrequency (out R active freq : Nat)
    (hcover : out+active ≤ R) (hfreq : freq ≤ out+active) : freq ≤ R :=
  Nat.le_trans hfreq hcover

#print axioms chainUnion
#print axioms prefixUnion
#print axioms bitSupport
#print axioms indexBitUnion
#print axioms projectionJoin
#print axioms shiftedSum
#print axioms shiftedImage
#print axioms shiftInjective
#print axioms weightedSupport
#print axioms primeDigits
#print axioms imageAtMono
#print axioms imageAtTerminal
#print axioms filtrationProduct
#print axioms lineSumBound
#print axioms terminalLineBudget
#print axioms oneLineFrequency
end MedialTerminal13
