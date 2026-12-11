import Std

namespace OddUnitAllCuts58

def weightSum {α : Type} (w : α → Nat) (xs : List α) : Nat := (xs.map w).sum

theorem weight_append {α : Type} (w : α → Nat) (xs ys : List α) :
    weightSum w (xs ++ ys) = weightSum w xs + weightSum w ys := by
  simp [weightSum, List.sum_append]

theorem weight_nonempty_pos {α : Type} (w : α → Nat) (hw : ∀ a, 0 < w a)
    (xs : List α) (h : xs ≠ []) : 0 < weightSum w xs := by
  cases xs with
  | nil => contradiction
  | cons a xs => simp only [weightSum, List.map_cons, List.sum_cons]; have := hw a; omega

/-- A positive-weight prefix is uniquely identified by its total weight. -/
theorem prefix_unique {α : Type} (w : α → Nat) (hw : ∀ a, 0 < w a)
    (p q r s : List α) (h : p ++ r = q ++ s) (hs : weightSum w p = weightSum w q) :
    p = q ∧ r = s := by
  rcases List.append_eq_append_iff.mp h with ⟨a,hq,hr⟩ | ⟨a,hp,ht⟩
  · have hz : weightSum w a = 0 := by
      rw [hq, weight_append] at hs; omega
    have ha : a = [] := by
      by_cases hh : a = []
      · exact hh
      · have := weight_nonempty_pos w hw a hh; omega
    subst a; simp at hq hr; exact ⟨hq.symm,hr⟩
  · have hz : weightSum w a = 0 := by
      rw [hp,weight_append] at hs; omega
    have ha : a = [] := by
      by_cases hh : a = []
      · exact hh
      · have := weight_nonempty_pos w hw a hh; omega
    subst a; simp at hp ht; exact ⟨hp,ht.symm⟩

/-- Core of the encoding: the ordered internal tokens and the required
    per-chain internal lengths uniquely determine every row's token list.
    Empty rows are permitted. Tokens themselves, not just lengths, are recovered. -/
theorem rows_unique {α : Type} (w : α → Nat) (hw : ∀ a, 0 < w a)
    (rows rows' : List (List α)) (hf : rows.flatten = rows'.flatten)
    (hs : rows.map (weightSum w) = rows'.map (weightSum w)) : rows = rows' := by
  induction rows generalizing rows' with
  | nil => cases rows' <;> simp_all
  | cons r rs ih =>
    cases rows' with
    | nil => simp at hs
    | cons s ss =>
      simp only [List.map_cons, List.cons.injEq] at hs
      simp only [List.flatten_cons] at hf
      obtain ⟨hr,ht⟩ := prefix_unique w hw r s rs.flatten ss.flatten hf hs.1
      have he := ih ss ht hs.2
      simp [hr,he]

/-- Uniform exterior suffix ranges are disjoint, even when each chain
    chooses a different compatible terminal start. -/
theorem disjoint_suffix_range (outerEnd innerEnd outerMax innerMin : Nat)
    (hb : innerEnd < outerEnd) (ha : outerMax < innerMin) :
    ∀ a b, a ≤ outerMax → innerMin ≤ b → b ≤ innerEnd → innerEnd-b < outerEnd-a := by
  intro a b h1 h2 h3; omega

theorem succ_le_pow (n : Nat) : n+1 ≤ 2^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.pow_succ]; omega

def excess (ns : List Nat) : Nat := (ns.map (fun x => x-1)).sum

/-- One exterior token per range; n_i-1 tokens remain internal. -/
theorem choices_le_pow (ns : List Nat) (h : ∀ x ∈ ns, 1 ≤ x) :
    ns.prod ≤ 2^(excess ns) := by
  induction ns with
  | nil => simp [excess]
  | cons n ns ih =>
    have hn := h n (by simp)
    have ht : ∀ x ∈ ns, 1 ≤ x := by intro x hx; exact h x (by simp [hx])
    have hp : n ≤ 2^(n-1) := by
      have he := succ_le_pow (n-1)
      omega
    have he := Nat.mul_le_mul hp (ih ht)
    simpa [List.prod_cons, excess, List.map_cons, List.sum_cons, Nat.pow_add] using he

theorem choices_internal_budget (ns : List Nat) (m : Nat)
    (h : ∀ x ∈ ns, 1 ≤ x) (hb : excess ns ≤ m) : ns.prod ≤ 2^m :=
  Nat.le_trans (choices_le_pow ns h) (Nat.pow_le_pow_right (by decide) hb)

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

/-- The abundant-omission case, without division/binomial coefficients. -/
theorem abundant_mass (m z : Nat) (h : m ≤ z) :
    2^m * fact m * fact z ≤ fact (z+m) := by
  induction m with
  | zero => simp [fact]
  | succ m ih =>
    have hi := ih (by omega)
    calc
      2^(m+1) * fact (m+1) * fact z = (2*(m+1))*(2^m*fact m*fact z) := by
        rw [Nat.pow_succ, show fact (m+1) = (m+1)*fact m by rfl]; ac_rfl
      _ ≤ (z+m+1)*fact (z+m) := Nat.mul_le_mul (by omega) hi
      _ = fact (z+(m+1)) := by rfl

/-- The many-internal-segments case: cancel s! from the binomial bound.
    At least two internal length types give the 2*m! factor. -/
theorem scarce_mass (m s f : Nat) (hm : s+1 ≤ m) (hf : 1 ≤ f) :
    fact (f+s)*2*fact (m+s) ≤ fact s*fact (m+f+s) := by
  obtain ⟨g, hg⟩ : ∃ g, f=g+1 := ⟨f-1, by omega⟩
  subst f
  induction g with
  | zero =>
    have he : 2*(s+1) ≤ m+s+1 := by omega
    calc
      fact (0+1+s)*2*fact (m+s) = (2*(s+1))*(fact s*fact (m+s)) := by
        rw [show 0+1+s=s+1 by omega, show fact (s+1)=(s+1)*fact s by rfl]; ac_rfl
      _ ≤ (m+s+1)*(fact s*fact (m+s)) := Nat.mul_le_mul_right _ he
      _ = fact s*fact (m+(0+1)+s) := by
        rw [show m+(0+1)+s=m+s+1 by omega, show fact (m+s+1)=(m+s+1)*fact (m+s) by rfl]; ac_rfl
  | succ g ih =>
    calc
      fact (g+1+1+s)*2*fact (m+s) = (g+s+2)*(fact (g+1+s)*2*fact (m+s)) := by
        rw [show g+1+1+s=(g+1+s)+1 by omega, show fact ((g+1+s)+1)=((g+1+s)+1)*fact (g+1+s) by rfl]
        rw [show g+1+s+1=g+s+2 by omega]; ac_rfl
      _ ≤ (m+g+s+2)*(fact s*fact (m+(g+1)+s)) := Nat.mul_le_mul (by omega) (ih (by omega))
      _ = fact s*fact (m+(g+1+1)+s) := by
        rw [show m+(g+1+1)+s=(m+(g+1)+s)+1 by omega, show fact ((m+(g+1)+s)+1)=((m+(g+1)+s)+1)*fact (m+(g+1)+s) by rfl]
        rw [show m+g+s+2=m+(g+1)+s+1 by omega]; ac_rfl

/-- When all internal lengths are the same, all choice excess is in
    a single exterior range, and its mass is at most (m+1)!. -/
theorem mono_mass (m z : Nat) (hz : 1 ≤ z) :
    fact z * ((m+1)*fact m) ≤ fact (z+m) := by
  induction m with
  | zero => simp [fact]
  | succ m ih =>
    calc
      fact z*((m+1+1)*fact (m+1)) = (m+2)*(fact z*((m+1)*fact m)) := by
        rw [show fact (m+1)=(m+1)*fact m by rfl]; ac_rfl
      _ ≤ (z+m+1)*fact (z+m) := Nat.mul_le_mul (by omega) ih
      _ = fact (z+(m+1)) := by rfl

#print axioms weight_append
#print axioms weight_nonempty_pos
#print axioms prefix_unique
#print axioms rows_unique
#print axioms disjoint_suffix_range
#print axioms succ_le_pow
#print axioms choices_le_pow
#print axioms choices_internal_budget
#print axioms abundant_mass
#print axioms scarce_mass
#print axioms mono_mass
end OddUnitAllCuts58
