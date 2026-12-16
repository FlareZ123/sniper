import Std

/-! Weighted lexicographic canonical forms for the signed-cell algorithm.
The concrete score-then-lex order is translation invariant and has the
sum-splitting property. The finite relation-generator hypothesis is
provided by the torsion-scaled circuit bound in the accompanying proof. -/
namespace NormalCellOmega34

abbrev Counts (n : Nat) := Fin n → Nat

def zeroV {n : Nat} : Counts n := fun _ => 0

def addV {n : Nat} (a b : Counts n) : Counts n := fun j => a j + b j

def Below {n : Nat} (a b : Counts n) : Prop := ∀ j, a j ≤ b j

def len {n : Nat} (a : Counts n) : Nat := (List.ofFn a).sum

-- A list is lex-positive iff its first nonzero entry is positive.
def LexPos : List Int → Prop
  | [] => False
  | a::as => a > 0 ∨ (a = 0 ∧ LexPos as)

def plusL (a b : List Int) : List Int := List.zipWith (· + ·) a b

def negL (a : List Int) : List Int := a.map (- ·)

theorem lexpos_split (a b : List Int) (hlen : a.length = b.length) :
    LexPos (plusL a b) → LexPos a ∨ LexPos b := by
  induction a generalizing b with
  | nil => simp [plusL, LexPos]
  | cons x xs ih =>
    cases b with
    | nil => simp at hlen
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at hlen
      simp only [plusL, List.zipWith_cons_cons, LexPos]
      intro h
      by_cases hx : x > 0
      · exact Or.inl (Or.inl hx)
      by_cases hy : y > 0
      · exact Or.inr (Or.inl hy)
      have hz : x+y = 0 := by rcases h with hp|⟨he,_⟩ <;> omega
      have hx0 : x=0 := by omega
      have hy0 : y=0 := by omega
      have ht : LexPos (plusL xs ys) := by
        rcases h with hp|⟨_,ht⟩
        · omega
        · exact ht
      rcases ih ys hlen ht with ha|hb
      · exact Or.inl (Or.inr ⟨hx0,ha⟩)
      · exact Or.inr (Or.inr ⟨hy0,hb⟩)

theorem lexpos_neg_total (a : List Int) (hn : ∃ z ∈ a, z ≠ 0) :
    LexPos a ∨ LexPos (negL a) := by
  induction a with
  | nil => simp at hn
  | cons x xs ih =>
    by_cases hx : x > 0
    · exact Or.inl (Or.inl hx)
    by_cases hy : x < 0
    · right
      simp only [negL, List.map_cons, LexPos]
      exact Or.inl (by omega)
    have he : x=0 := by omega
    obtain ⟨z,hz,hne⟩ := hn
    have hz' : z ∈ xs := by
      simp only [List.mem_cons] at hz
      rcases hz with h|h
      · exact False.elim (hne (h.trans he))
      · exact h
    rcases ih ⟨z,hz',hne⟩ with hp|hp
    · exact Or.inl (Or.inr ⟨he,hp⟩)
    · right
      simp only [negL, List.map_cons, LexPos]
      exact Or.inr ⟨by omega,hp⟩

theorem lexpos_same_tail (a : List Int) (h : ∀ z ∈ a, z=0) : ¬ LexPos a := by
  induction a with
  | nil => simp [LexPos]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ z ∈ xs, z=0 := fun z hz => h z (by simp [hz])
    simp [LexPos,hx,ih ht]

-- Concrete score (integer linear function) and count difference.
def gain {n : Nat} (w : Fin n → Int) (a : Counts n) : Int :=
  (List.ofFn fun j => w j * Int.ofNat (a j)).sum

def countDiff {n : Nat} (a b : Counts n) : List Int :=
  List.ofFn fun j => Int.ofNat (a j) - Int.ofNat (b j)

def keyDiff {n : Nat} (w : Fin n → Int) (a b : Counts n) : List Int :=
  (gain w b - gain w a) :: countDiff a b

def Better {n : Nat} (w : Fin n → Int) (a b : Counts n) : Prop :=
  LexPos (keyDiff w a b)

-- zipWith addition and ofFn commute; proved without assuming ring tactics.
theorem ofFn_plus {n : Nat} (a b : Fin n → Int) :
    List.ofFn (fun j => a j+b j) = plusL (List.ofFn a) (List.ofFn b) := by
  induction n with
  | zero => simp [plusL]
  | succ n ih =>
    simp only [List.ofFn_succ, plusL, List.zipWith_cons_cons]
    congr 1
    exact ih (fun i => a i.succ) (fun i => b i.succ)

theorem sum_plusL (a b : List Int) (h : a.length = b.length) :
    (plusL a b).sum = a.sum + b.sum := by
  induction a generalizing b with
  | nil =>
    cases b with
    | nil => simp [plusL]
    | cons y ys => simp at h
  | cons x xs ih =>
    cases b with
    | nil => simp at h
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [plusL, List.zipWith_cons_cons, List.sum_cons]
      have ht := ih ys h
      unfold plusL at ht
      omega

theorem gain_add {n : Nat} (w : Fin n → Int) (a b : Counts n) :
    gain w (addV a b) = gain w a + gain w b := by
  unfold gain
  have he : (fun j => w j * Int.ofNat (addV a b j)) =
      (fun j => w j * Int.ofNat (a j) + w j * Int.ofNat (b j)) := by
    funext j
    simp [addV, Int.mul_add]
  rw [he,ofFn_plus]
  apply sum_plusL
  simp

theorem countDiff_add {n : Nat} (a b c d : Counts n) :
    countDiff (addV a c) (addV b d) = plusL (countDiff a b) (countDiff c d) := by
  unfold countDiff
  rw [← ofFn_plus]
  congr 1
  funext j
  simp [addV]
  omega

theorem keyDiff_add {n : Nat} (w : Fin n → Int) (a b c d : Counts n) :
    keyDiff w (addV a c) (addV b d) = plusL (keyDiff w a b) (keyDiff w c d) := by
  unfold keyDiff
  rw [gain_add,gain_add,countDiff_add]
  simp only [plusL,List.zipWith_cons_cons]
  congr 1
  omega

theorem better_split {n : Nat} (w : Fin n → Int) (a b c d : Counts n)
    (h : Better w (addV a c) (addV b d)) : Better w a b ∨ Better w c d := by
  unfold Better at *
  rw [keyDiff_add] at h
  exact lexpos_split _ _ (by simp [keyDiff,countDiff]) h

theorem countDiff_shift {n : Nat} (a b c : Counts n) :
    countDiff (addV a c) (addV b c) = countDiff a b := by
  unfold countDiff
  congr 1
  funext j
  simp [addV]
  omega

theorem better_shift {n : Nat} (w : Fin n → Int) (a b c : Counts n) :
    Better w (addV a c) (addV b c) ↔ Better w a b := by
  unfold Better keyDiff
  rw [gain_add,gain_add,countDiff_shift]
  have he : gain w b + gain w c - (gain w a + gain w c) = gain w b - gain w a := by omega
  rw [he]

theorem ofFn_neg {n : Nat} (a : Fin n → Int) :
    List.ofFn (fun j => -a j) = negL (List.ofFn a) := by
  simp [negL,List.map_ofFn,Function.comp_def]

theorem keyDiff_neg {n : Nat} (w : Fin n → Int) (a b : Counts n) :
    keyDiff w b a = negL (keyDiff w a b) := by
  unfold keyDiff countDiff
  simp only [negL,List.map_cons,List.map_ofFn]
  congr 1
  · omega
  · congr 1
    funext j
    simp
    omega

theorem better_total {n : Nat} (w : Fin n → Int) (a b : Counts n) (hne : a ≠ b) :
    Better w a b ∨ Better w b a := by
  classical
  have h : ∃ j, a j ≠ b j := by
    by_cases hn : ∃ j, a j ≠ b j
    · exact hn
    · exfalso
      apply hne
      funext j
      by_cases hj : a j = b j
      · exact hj
      · exact False.elim (hn ⟨j,hj⟩)
  obtain ⟨j,hj⟩ := h
  have hm : Int.ofNat (a j)-Int.ofNat (b j) ∈ keyDiff w a b := by
    simp only [keyDiff,List.mem_cons,countDiff]
    right
    exact List.mem_ofFn.mpr ⟨j,rfl⟩
  have hnn : Int.ofNat (a j)-Int.ofNat (b j) ≠ 0 := by
    intro hz
    exact hj (Int.ofNat.inj (Int.sub_eq_zero.mp hz))
  rcases lexpos_neg_total (keyDiff w a b) ⟨_,hm,hnn⟩ with hp|hp
  · exact Or.inl hp
  · right
    unfold Better
    rwa [keyDiff_neg]

theorem better_irrefl {n : Nat} (w : Fin n → Int) (a : Counts n) : ¬ Better w a a := by
  unfold Better
  apply lexpos_same_tail
  intro z hz
  simp only [keyDiff,List.mem_cons,countDiff] at hz
  rcases hz with h|h
  · omega
  · obtain ⟨j,hj⟩ := List.mem_ofFn.mp h
    omega

-- A finite generating family of equality pairs suffices to generate the
-- entire upward-closed nonoptimal ideal using the worse oriented sides.
def Bad {n : Nat} (R : Counts n → Counts n → Prop) (w : Fin n → Int) (a : Counts n) : Prop :=
  ∃ b, R a b ∧ Better w a b

def Normal {n : Nat} (R : Counts n → Counts n → Prop) (w : Fin n → Int) (a : Counts n) : Prop :=
  ¬ Bad R w a

def leftSum {n : Nat} (L : List (Counts n × Counts n)) : Counts n :=
  L.foldr (fun q a => addV q.1 a) zeroV

def rightSum {n : Nat} (L : List (Counts n × Counts n)) : Counts n :=
  L.foldr (fun q a => addV q.2 a) zeroV

theorem sum_left_below {n : Nat} (L : List (Counts n × Counts n)) (a b : Counts n)
    (h : (a,b) ∈ L) : Below a (leftSum L) := by
  induction L with
  | nil => simp at h
  | cons p ps ih =>
    simp only [List.mem_cons] at h
    intro j
    change a j ≤ p.1 j + leftSum ps j
    rcases h with he|hm
    · cases he
      change a j ≤ a j + leftSum ps j
      omega
    · have h' := ih hm j
      omega

theorem better_sum_has_pair {n : Nat} (w : Fin n → Int) (L : List (Counts n × Counts n))
    (h : Better w (leftSum L) (rightSum L)) :
    ∃ a b, (a,b) ∈ L ∧ Better w a b := by
  induction L with
  | nil => exact False.elim (better_irrefl w zeroV h)
  | cons p ps ih =>
    change Better w (addV p.1 (leftSum ps)) (addV p.2 (rightSum ps)) at h
    rcases better_split w _ _ _ _ h with hp|ht
    · exact ⟨p.1,p.2,by simp,hp⟩
    · obtain ⟨a,b,hm,hb⟩ := ih ht
      exact ⟨a,b,by simp [hm],hb⟩

theorem small_bad_generator {n : Nat} (R : Counts n → Counts n → Prop) (w : Fin n → Int)
    (H : List (Counts n × Counts n)) (K : Nat)
    (hH : ∀ a b, (a,b) ∈ H → R a b ∧ len a ≤ K ∧ len b ≤ K)
    (hgen : ∀ a b, R a b → ∃ L : List (Counts n × Counts n),
      (∀ q ∈ L, q ∈ H) ∧ leftSum L = a ∧ rightSum L = b)
    (v : Counts n) (hv : Bad R w v) : ∃ a, Below a v ∧ len a ≤ K ∧ Bad R w a := by
  obtain ⟨u,hR,hbetter⟩ := hv
  obtain ⟨L,hL,hleft,hright⟩ := hgen v u hR
  rw [← hleft,← hright] at hbetter
  obtain ⟨a,b,hab,hbetter'⟩ := better_sum_has_pair w L hbetter
  have hb := sum_left_below L a b hab
  rw [hleft] at hb
  obtain ⟨hr,hk,_⟩ := hH a b (hL (a,b) hab)
  exact ⟨a,hb,hk,⟨b,hr,hbetter'⟩⟩

theorem bad_upward {n : Nat} (R : Counts n → Counts n → Prop) (w : Fin n → Int)
    (hrefl : ∀ a, R a a) (hadd : ∀ a b c d, R a b → R c d → R (addV a c) (addV b d))
    (a b : Counts n) (hab : Below a b) (ha : Bad R w a) : Bad R w b := by
  let c : Counts n := fun j => b j-a j
  have hc : addV a c = b := by
    funext j
    have h := hab j
    simp [addV,c]
    omega
  obtain ⟨v,hR,hbetter⟩ := ha
  refine ⟨addV v c,?_,?_⟩
  · rw [← hc]
    exact hadd a v c c hR (hrefl c)
  · rw [← hc]
    exact (better_shift w a v c).mpr hbetter

theorem bad_ideal_exact {n : Nat} (R : Counts n → Counts n → Prop) (w : Fin n → Int)
    (hrefl : ∀ a, R a a) (hadd : ∀ a b c d, R a b → R c d → R (addV a c) (addV b d))
    (H : List (Counts n × Counts n)) (K : Nat)
    (hH : ∀ a b, (a,b) ∈ H → R a b ∧ len a ≤ K ∧ len b ≤ K)
    (hgen : ∀ a b, R a b → ∃ L : List (Counts n × Counts n),
      (∀ q ∈ L, q ∈ H) ∧ leftSum L = a ∧ rightSum L = b)
    (v : Counts n) : Bad R w v ↔ ∃ a, Below a v ∧ len a ≤ K ∧ Bad R w a := by
  constructor
  · exact small_bad_generator R w H K hH hgen v
  · rintro ⟨a,hab,_,hbad⟩
    exact bad_upward R w hrefl hadd a v hab hbad

-- Two canonical vectors of the same group value coincide. In a normal
-- free-coordinate cell, translate two residual vectors by its offset;
-- equality of their values then forces equality of residuals. The
-- manuscript scales any rational kernel relation by the torsion exponent
-- to use this result, proving free-column independence.
theorem normal_unique {n : Nat} (R : Counts n → Counts n → Prop) (w : Fin n → Int)
    (hsymm : ∀ a b, R a b → R b a) (a b : Counts n)
    (ha : Normal R w a) (hb : Normal R w b) (hr : R a b) : a=b := by
  classical
  by_cases hne : a = b
  · exact hne
  · exfalso
    rcases better_total w a b hne with hp|hp
    · exact ha ⟨b,hr,hp⟩
    · exact hb ⟨a,hsymm a b hr,hp⟩

theorem normal_cell_injective {n : Nat} (R : Counts n → Counts n → Prop) (w : Fin n → Int)
    (hrefl : ∀ a, R a a) (hsymm : ∀ a b, R a b → R b a)
    (hadd : ∀ a b c d, R a b → R c d → R (addV a c) (addV b d))
    (offset a b : Counts n) (ha : Normal R w (addV offset a))
    (hb : Normal R w (addV offset b)) (hr : R a b) : a=b := by
  have he := normal_unique R w hsymm _ _ ha hb (hadd offset offset a b (hrefl offset) hr)
  funext j
  have h := congrFun he j
  simp [addV] at h
  omega

#print axioms lexpos_split
#print axioms lexpos_neg_total
#print axioms better_split
#print axioms better_shift
#print axioms better_total
#print axioms better_irrefl
#print axioms better_sum_has_pair
#print axioms small_bad_generator
#print axioms bad_upward
#print axioms bad_ideal_exact
#print axioms normal_unique
#print axioms normal_cell_injective
end NormalCellOmega34
