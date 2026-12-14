import Std

/-! Exact finite arithmetic core of the q-ary largest-fiber coupling.
The statements below certify the cyclic permutation and wrap identity, and
that each digit has exactly two incidences in a uniform distance-one/two
pair sampler. They do not claim formalization of real-valued entropy,
Fourier analysis, or the largest-fiber probabilistic inequalities. -/
namespace LiCyclicCoupling88

def shift (q y z : Nat) : Nat := if y + z < q then y + z else y + z - q
def wrap (q y z : Nat) : Nat := if y + z < q then 0 else 1

theorem shift_lt (q y z : Nat) (hy : y < q) (hz : z < q) : shift q y z < q := by
  unfold shift
  split <;> omega

theorem wrap_bit (q y z : Nat) : wrap q y z = 0 ∨ wrap q y z = 1 := by
  unfold wrap
  split <;> simp

theorem shift_wrap_nat (q y z : Nat) (_hy : y < q) (_hz : z < q) :
    shift q y z + q * wrap q y z = y + z := by
  unfold shift wrap
  split <;> simp_all <;> omega

theorem shift_injective (q z y₁ y₂ : Nat) (_hz : z < q) (h₁ : y₁ < q) (h₂ : y₂ < q)
    (he : shift q y₁ z = shift q y₂ z) : y₁ = y₂ := by
  unfold shift at he
  split at he <;> split at he <;> omega

theorem shift_surjective (q z x : Nat) (hz : z < q) (hx : x < q) :
    ∃ y, y < q ∧ shift q y z = x := by
  by_cases h : z ≤ x
  · refine ⟨x - z, by omega, ?_⟩
    unfold shift
    split <;> omega
  · refine ⟨x + q - z, by omega, ?_⟩
    unfold shift
    split <;> omega

theorem shift_comm (q y z : Nat) : shift q y z = shift q z y := by
  unfold shift
  rw [Nat.add_comm y z]

def cyc {q : Nat} (y z : Fin q) : Fin q := ⟨shift q y.val z.val, shift_lt q _ _ y.isLt z.isLt⟩

theorem cyc_injective {q : Nat} (z : Fin q) : Function.Injective (fun y : Fin q => cyc y z) := by
  intro a b h
  apply Fin.ext
  exact shift_injective q z.val a.val b.val z.isLt a.isLt b.isLt (congrArg Fin.val h)

theorem cyc_surjective {q : Nat} (z : Fin q) : Function.Surjective (fun y : Fin q => cyc y z) := by
  intro x
  obtain ⟨y, hy, he⟩ := shift_surjective q z.val x.val z.isLt x.isLt
  exact ⟨⟨y, hy⟩, Fin.ext he⟩

theorem vector_cyc_injective {n q : Nat} (z : Fin n → Fin q) :
    Function.Injective (fun y : Fin n → Fin q => fun i => cyc (y i) (z i)) := by
  intro a b h
  funext i
  exact cyc_injective (z i) (congrFun h i)

theorem vector_cyc_surjective {n q : Nat} (z : Fin n → Fin q) :
    Function.Surjective (fun y : Fin n → Fin q => fun i => cyc (y i) (z i)) := by
  intro x
  let y (i : Fin n) : Fin q :=
    ⟨if (z i).val ≤ (x i).val then (x i).val - (z i).val
      else (x i).val + q - (z i).val,
      by have hz := (z i).isLt; have hx := (x i).isLt; split <;> omega⟩
  refine ⟨y, ?_⟩
  funext i
  apply Fin.ext
  change shift q (y i).val (z i).val = (x i).val
  have hz := (z i).isLt
  have hx := (x i).isLt
  simp only [y]
  unfold shift
  split <;> split <;> omega

theorem weighted_wrap_int (q y z : Nat) (w : Int) (hy : y < q) (hz : z < q) :
    w * (shift q y z : Int) + (q : Int) * (w * (wrap q y z : Int)) =
      w * (y : Int) + w * (z : Int) := by
  have h := shift_wrap_nat q y z hy hz
  have h' : (shift q y z : Int) + (q : Int) * (wrap q y z : Int) =
      (y : Int) + (z : Int) := by exact_mod_cast h
  rw [← Int.mul_assoc, Int.mul_comm (q : Int) w, Int.mul_assoc, ← Int.mul_add, h', Int.mul_add]

-- A list of weighted pairs, so the exact identity scales to every dimension.
def leftSum (xs : List (Int × Nat × Nat)) : Int := (xs.map fun p => p.1 * (p.2.1 : Int)).sum
def rightSum (xs : List (Int × Nat × Nat)) : Int := (xs.map fun p => p.1 * (p.2.2 : Int)).sum
def shiftedSum (q : Nat) (xs : List (Int × Nat × Nat)) : Int :=
  (xs.map fun p => p.1 * (shift q p.2.1 p.2.2 : Int)).sum
def wrapSum (q : Nat) (xs : List (Int × Nat × Nat)) : Int :=
  (xs.map fun p => p.1 * (wrap q p.2.1 p.2.2 : Int)).sum

theorem sum_wrap (q : Nat) (xs : List (Int × Nat × Nat))
    (h : ∀ p ∈ xs, p.2.1 < q ∧ p.2.2 < q) :
    shiftedSum q xs + (q : Int) * wrapSum q xs = leftSum xs + rightSum xs := by
  induction xs with
  | nil => simp [shiftedSum, wrapSum, leftSum, rightSum]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ a ∈ ps, a.2.1 < q ∧ a.2.2 < q := by
      intro a ha
      exact h a (by simp [ha])
    have ha := weighted_wrap_int q p.2.1 p.2.2 p.1 hp.1 hp.2
    have hb := ih ht
    simp only [shiftedSum, wrapSum, leftSum, rightSum, List.map_cons, List.sum_cons] at ⊢ hb
    rw [Int.mul_add]
    omega

-- Uniform sampling by adjacent pairs when q is even, and a triangle
-- {0,1,2} plus adjacent pairs on the remaining digits when q is odd.
def pairEven (j b : Nat) : Nat := 2 * (j / 2) + b
def pairOdd (j b : Nat) : Nat :=
  if j = 0 then b else if j = 1 then 1+b else if j = 2 then 2*b
  else 3 + 2 * ((j-3)/2) + b

theorem pair_even_range (q j b : Nat) (hq : q % 2 = 0) (hj : j < q) (hb : b < 2) :
    pairEven j b < q := by
  unfold pairEven
  omega

theorem pair_odd_range (q j b : Nat) (hq : q % 2 = 1) (hq3 : 3 ≤ q) (hj : j < q) (hb : b < 2) :
    pairOdd j b < q := by
  unfold pairOdd
  split <;> try omega
  split <;> try omega
  split <;> omega

theorem pair_even_distance (j : Nat) : pairEven j 1 = pairEven j 0 + 1 := by
  simp [pairEven]

theorem pair_odd_distance (j : Nat) :
    pairOdd j 1 = pairOdd j 0 + 1 ∨ pairOdd j 1 = pairOdd j 0 + 2 := by
  unfold pairOdd
  by_cases h0 : j = 0
  · simp [h0]
  by_cases h1 : j = 1
  · simp [h1]
  by_cases h2 : j = 2
  · simp [h2]
  · simp [h0, h1, h2]

theorem pair_even_fibers (q d : Nat) (hq : q % 2 = 0) (hd : d < q) :
    ∃ j₀ b₀ j₁ b₁ : Nat,
      j₀ < q ∧ b₀ < 2 ∧ j₁ < q ∧ b₁ < 2 ∧ (j₀ ≠ j₁ ∨ b₀ ≠ b₁) ∧
      ∀ j b, j < q → b < 2 →
        (pairEven j b = d ↔ (j=j₀ ∧ b=b₀) ∨ (j=j₁ ∧ b=b₁)) := by
  refine ⟨2*(d/2), d%2, 2*(d/2)+1, d%2, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals try omega
  intro j b hj hb
  unfold pairEven
  omega

theorem pair_odd_fibers (q d : Nat) (hq : q % 2 = 1) (hq3 : 3 ≤ q) (hd : d < q) :
    ∃ j₀ b₀ j₁ b₁ : Nat,
      j₀ < q ∧ b₀ < 2 ∧ j₁ < q ∧ b₁ < 2 ∧ (j₀ ≠ j₁ ∨ b₀ ≠ b₁) ∧
      ∀ j b, j < q → b < 2 →
        (pairOdd j b = d ↔ (j=j₀ ∧ b=b₀) ∨ (j=j₁ ∧ b=b₁)) := by
  by_cases h0 : d=0
  · refine ⟨0,0,2,0, ?_, ?_, ?_, ?_, ?_, ?_⟩
    all_goals try omega
    intro j b hj hb
    unfold pairOdd
    split <;> try omega
    split <;> try omega
    split <;> omega
  by_cases h1 : d=1
  · refine ⟨0,1,1,0, ?_, ?_, ?_, ?_, ?_, ?_⟩
    all_goals try omega
    intro j b hj hb
    unfold pairOdd
    split <;> try omega
    split <;> try omega
    split <;> omega
  by_cases h2 : d=2
  · refine ⟨1,1,2,1, ?_, ?_, ?_, ?_, ?_, ?_⟩
    all_goals try omega
    intro j b hj hb
    unfold pairOdd
    split <;> try omega
    split <;> try omega
    split <;> omega
  refine ⟨3+2*((d-3)/2), (d-3)%2, 4+2*((d-3)/2), (d-3)%2, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals try omega
  intro j b hj hb
  unfold pairOdd
  split <;> try omega
  split <;> try omega
  split <;> omega

-- Exact counting form of the largest-fiber coupling, for any finite
-- enumeration and a map which is a permutation in each argument.
private theorem nodup_map_inj {A B : Type} (f : A → B) (hf : Function.Injective f)
    (xs : List A) (hn : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hn.2⟩
    intro hm
    obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
    exact hn.1 (hf he ▸ hb)

private theorem perm_enum {A : Type} (L : List A) (hn : L.Nodup)
    (hc : ∀ a, a ∈ L) (f : A → A) (hi : Function.Injective f)
    (hs : Function.Surjective f) : (L.map f).Perm L := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj f hi L hn) hn).2
  intro a
  constructor
  · intro _
    exact hc a
  · intro _
    obtain ⟨b, he⟩ := hs a
    exact List.mem_map.mpr ⟨b, hc b, he⟩

private theorem sum_maps_add {A : Type} (xs : List A) (f g : A → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem countP_cons_eq (p : A → Bool) (x : A) (xs : List A) :
    (x::xs).countP p = (if p x then 1 else 0) + xs.countP p := by
  cases h : p x <;> simp [h, Nat.add_comm]

private theorem sum_countP {A : Type} (L : List A) (p : A → Bool) :
    (L.map (fun x => if p x then 1 else 0)).sum = L.countP p := by
  induction L with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, countP_cons_eq, ih]

private theorem countP_permuted {A : Type} (L : List A) (hn : L.Nodup)
    (hc : ∀ a, a ∈ L) (f : A → A) (hi : Function.Injective f)
    (hs : Function.Surjective f) (p : A → Bool) :
    L.countP (fun x => p (f x)) = L.countP p := by
  have hp := (perm_enum L hn hc f hi hs).filter p
  change L.countP (p ∘ f) = L.countP p
  rw [← List.countP_map]
  simp only [List.countP_eq_length_filter]
  exact hp.length_eq

-- The first conclusion is precisely the unnormalized inequality
-- P(S(X)=t | Z=z, Y in fiber) <= P(S(X)=t)/rho after division by |fiber|.
-- The second is the exact averaging identity, not a sampled test.
theorem finite_coupling_domination {A : Type} (L B : List A)
    (hn : L.Nodup) (hc : ∀ a, a ∈ L) (hB : B.Sublist L)
    (sh : A → A → A)
    (hi : ∀ z, Function.Injective (fun y => sh y z))
    (hs : ∀ z, Function.Surjective (fun y => sh y z))
    (p : A → Bool) (z : A) :
    B.countP (fun y => p (sh y z)) ≤ L.countP p := by
  rw [← countP_permuted L hn hc (fun y => sh y z) (hi z) (hs z) p]
  exact hB.countP_le

theorem finite_coupling_averaging {A : Type} (L B : List A)
    (hn : L.Nodup) (hc : ∀ a, a ∈ L)
    (sh : A → A → A)
    (hi : ∀ y, Function.Injective (fun z => sh y z))
    (hs : ∀ y, Function.Surjective (fun z => sh y z))
    (p : A → Bool) :
    (L.map (fun z => B.countP (fun y => p (sh y z)))).sum = B.length * L.countP p := by
  induction B with
  | nil =>
    simpa using (sum_countP L (fun _ => false))
  | cons y ys ih =>
    simp only [countP_cons_eq]
    rw [sum_maps_add]
    rw [sum_countP, countP_permuted L hn hc (fun z => sh y z) (hi y) (hs y) p, ih]
    simp [Nat.succ_mul, Nat.add_comm]

theorem qary_coupling_domination {n q : Nat} (L B : List (Fin n → Fin q))
    (hn : L.Nodup) (hc : ∀ a, a ∈ L) (hB : B.Sublist L)
    (p : (Fin n → Fin q) → Bool) (z : Fin n → Fin q) :
    B.countP (fun y => p (fun i => cyc (y i) (z i))) ≤ L.countP p :=
  finite_coupling_domination L B hn hc hB (fun y z i => cyc (y i) (z i))
    vector_cyc_injective vector_cyc_surjective p z

theorem qary_coupling_averaging {n q : Nat} (L B : List (Fin n → Fin q))
    (hn : L.Nodup) (hc : ∀ a, a ∈ L) (p : (Fin n → Fin q) → Bool) :
    (L.map (fun z => B.countP (fun y => p (fun i => cyc (y i) (z i))))).sum =
      B.length * L.countP p := by
  apply finite_coupling_averaging L B hn hc (fun y z i => cyc (y i) (z i))
  · intro y z₁ z₂ h
    funext i
    apply Fin.ext
    have he := congrArg Fin.val (congrFun h i)
    simp only [cyc] at he
    rw [shift_comm q (y i).val (z₁ i).val, shift_comm q (y i).val (z₂ i).val] at he
    exact shift_injective q (y i).val (z₁ i).val (z₂ i).val (y i).isLt (z₁ i).isLt (z₂ i).isLt he
  · intro y x
    obtain ⟨z, hz⟩ := vector_cyc_surjective y x
    refine ⟨z, ?_⟩
    funext i
    apply Fin.ext
    have he := congrArg Fin.val (congrFun hz i)
    simp only [cyc] at he ⊢
    rw [shift_comm]
    exact he

theorem wrap_count (q z : Nat) (hz : z ≤ q) :
    (List.range q).countP (fun y => decide (q ≤ y+z)) = z := by
  induction q generalizing z with
  | zero =>
    have he : z = 0 := by omega
    subst z
    simp
  | succ q ih =>
    by_cases h0 : z = 0
    · subst z
      apply List.countP_eq_zero.mpr
      intro y hy
      have h := List.mem_range.mp hy
      simp
      omega
    · rw [List.range_succ, List.countP_append]
      have hpos : 1 ≤ z := by omega
      have hdec : (fun y : Nat => decide (q+1 ≤ y+z)) = (fun y : Nat => decide (q ≤ y+(z-1))) := by
        funext y
        apply decide_eq_decide.mpr
        omega
      have hlast : decide (q+1 ≤ q+z) = true := by simp; omega
      simp only [List.countP_singleton, hlast, ite_true]
      rw [hdec, ih (z-1) (by omega)]
      omega

#print axioms qary_coupling_domination
#print axioms qary_coupling_averaging
#print axioms wrap_count
#print axioms finite_coupling_domination
#print axioms finite_coupling_averaging
#print axioms shift_wrap_nat
#print axioms cyc_injective
#print axioms cyc_surjective
#print axioms vector_cyc_injective
#print axioms vector_cyc_surjective
#print axioms weighted_wrap_int
#print axioms sum_wrap
#print axioms pair_even_fibers
#print axioms pair_odd_fibers
#print axioms pair_even_distance
#print axioms pair_odd_distance
end LiCyclicCoupling88
