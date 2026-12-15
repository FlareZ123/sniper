import Std
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace OuyangDomain70

-- Literal columnwise restriction. Lists with Nodup represent finite subsets.
variable {p : Nat}

def sumP (a b : Fin p) : Fin p := ⟨(a.val+b.val)%p, Nat.mod_lt _ (Nat.zero_lt_of_lt a.isLt)⟩

def columnHits (A C : List (Fin p)) (b : (Fin p)) : List (Fin p) :=
  A.filter (fun a => C.contains (sumP a b))

def avoiding (A B C : List (Fin p)) : Prop := ∀ b ∈ B, (columnHits A C b).length ≤ 1

def sourceDisjoint (A B C : List (Fin p)) (R : (Fin p) → (Fin p)) : Prop :=
  ∀ a ∈ A, ∀ b ∈ B, a ≠ R b → sumP a b ∉ C

theorem uniqueList (xs : List (Fin p)) (nd : xs.Nodup) (a : (Fin p))
    (h : ∀ x ∈ xs, x=a) : xs.length ≤ 1 := by
  cases xs with
  | nil => simp
  | cons x xs =>
    have hx : x=a := h x (by simp)
    have nh : x ∉ xs := (List.nodup_cons.mp nd).1
    cases xs with
    | nil => simp
    | cons y ys =>
      have hy : y=a := h y (by simp)
      exfalso
      exact nh (by simp [hx,hy])

theorem sourceToAvoiding (A B C : List (Fin p)) (R : (Fin p) → (Fin p)) (nd : A.Nodup)
    (h : sourceDisjoint A B C R) : avoiding A B C := by
  intro b hb
  apply uniqueList (columnHits A C b) (List.Nodup.sublist (List.filter_sublist) nd) (R b)
  intro a ha
  have hp := List.mem_filter.mp ha
  have hC : sumP a b ∈ C := by simpa using hp.2
  by_cases hn : a = R b
  · exact hn
  · exact False.elim (h a hp.1 b hb hn hC)

-- Given a nonempty A, extend a partial bad-column function to an arbitrary total function.
def chooseBad (A C : List (Fin p)) (defaultA : (Fin p)) (b : (Fin p)) : (Fin p) :=
  (columnHits A C b).headD defaultA

theorem singletonHead (xs : List (Fin p)) (h : xs.length ≤ 1) (a d : (Fin p)) (ha : a ∈ xs) :
    a=xs.headD d := by
  cases xs with
  | nil => simp at ha
  | cons x xs =>
    cases xs with
    | nil => simpa using ha
    | cons y ys => simp at h

theorem avoidingToSource (A B C : List (Fin p)) (d : (Fin p)) (h : avoiding A B C) :
    sourceDisjoint A B C (chooseBad A C d) := by
  intro a ha b hb hn hc
  have hit : a ∈ columnHits A C b := by
    apply List.mem_filter.mpr
    exact ⟨ha, by simpa using hc⟩
  exact hn (singletonHead _ (h b hb) a d hit)

theorem chosenInA (A C : List (Fin p)) (d b : (Fin p)) (hd : d ∈ A) :
    chooseBad A C d b ∈ A := by
  unfold chooseBad
  cases h : columnHits A C b with
  | nil => simpa using hd
  | cons a xs =>
    have ha : a ∈ columnHits A C b := by simp [h]
    exact (List.mem_filter.mp ha).1

theorem sourceColumnEquivalence (A B C : List (Fin p)) (nd : A.Nodup) (d : (Fin p)) (hd : d ∈ A) :
    avoiding A B C ↔ ∃ R : (Fin p) → (Fin p), (∀ b ∈ B, R b ∈ A) ∧ sourceDisjoint A B C R := by
  constructor
  · intro h
    exact ⟨chooseBad A C d, fun b _ => chosenInA A C d b hd, avoidingToSource A B C d h⟩
  · intro ⟨R, _, h⟩
    exact sourceToAvoiding A B C R nd h

-- Count the actual distinct restricted sums, enumerating each field element once.
def hasGood (A B : List (Fin p)) (R : (Fin p) → (Fin p)) (s : (Fin p)) : Bool :=
  A.any (fun a => B.any (fun b => (a != R b) && (sumP a b == s)))

def goodSums (A B : List (Fin p)) (R : (Fin p) → (Fin p)) : List (Fin p) :=
  (List.finRange p).filter (hasGood A B R)

def complementSums (A B : List (Fin p)) (R : (Fin p) → (Fin p)) : List (Fin p) :=
  (List.finRange p).filter (fun x => !(hasGood A B R x))

theorem filterPartition {α : Type} (l : List α) (f : α → Bool) :
    (l.filter f).length + (l.filter (fun x => !(f x))).length = l.length := by
  induction l with
  | nil => simp
  | cons a xs ih => cases h : f a <;> simp [h] at * <;> omega

theorem goodComplementSize (A B : List (Fin p)) (R : (Fin p) → (Fin p)) :
    (goodSums A B R).length + (complementSums A B R).length = p := by
  simpa [goodSums, complementSums] using filterPartition (List.finRange p) (hasGood A B R)

theorem goodMem (A B : List (Fin p)) (R : (Fin p) → (Fin p)) (s : (Fin p)) :
    s ∈ goodSums A B R ↔ ∃ a ∈ A, ∃ b ∈ B, a ≠ R b ∧ sumP a b=s := by
  simp [goodSums, hasGood, List.any_eq_true]

theorem sourceDisjointIff (A B C : List (Fin p)) (R : (Fin p) → (Fin p)) :
    sourceDisjoint A B C R ↔ C ⊆ complementSums A B R := by
  constructor
  · intro h s hs
    simp only [complementSums, List.mem_filter, List.mem_finRange, true_and]
    cases hh : hasGood A B R s with
    | false => rfl
    | true =>
      have hg : s ∈ goodSums A B R := List.mem_filter.mpr ⟨List.mem_finRange _, hh⟩
      obtain ⟨a, ha, b, hb, hn, he⟩ := (goodMem A B R s).mp hg
      exact False.elim (h a ha b hb hn (he.symm ▸ hs))
  · intro h a ha b hb hn hc
    have hgood := (goodMem A B R (sumP a b)).mpr ⟨a, ha, b, hb, hn, rfl⟩
    have hh := List.mem_filter.mp (h hc)
    have hg := List.mem_filter.mp hgood
    simp at hh hg
    simp [hg] at hh

-- Exact cardinality reduction for the original source at every p and n>=5.
theorem sourceCardinalityEquivalence (A B : List (Fin p)) (nd : A.Nodup)
    (hn : 5 ≤ B.length) (hm : B.length ≤ A.length)
    (hp : A.length+2*B.length ≤ p) :
    (∃ R : (Fin p) → (Fin p), (∀ b ∈ B, R b ∈ A) ∧ (goodSums A B R).length < A.length+B.length-3) ↔
    (∃ C : List (Fin p), C.Nodup ∧ C.length=p+4-(A.length+B.length) ∧ avoiding A B C) := by
  constructor
  · intro ⟨R, _, hR⟩
    let bad := complementSums A B R
    let C := bad.take (p+4-(A.length+B.length))
    have hn : bad.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange p)
    have hpart := goodComplementSize A B R
    have hlen : p+4-(A.length+B.length) ≤ bad.length := by dsimp [bad]; omega
    have hC : C.length = p+4-(A.length+B.length) := by simp [C, List.length_take, Nat.min_eq_left hlen]
    exact ⟨C, hn.sublist (List.take_sublist _ _), hC,
      sourceToAvoiding A B C R nd ((sourceDisjointIff A B C R).mpr (fun _ hx => List.mem_of_mem_take hx))⟩
  · intro ⟨C, hc, hlen, hav⟩
    have ha : A ≠ [] := by intro h; simp [h] at hm; simp [hm] at hn
    obtain ⟨d, hd⟩ := List.exists_mem_of_ne_nil A ha
    obtain ⟨R, hR, hdis⟩ := (sourceColumnEquivalence A B C nd d hd).mp hav
    have hsub := (sourceDisjointIff A B C R).mp hdis
    have hle := hc.length_le_of_subset hsub
    have hpart := goodComplementSize A B R
    exact ⟨R, hR, by omega⟩

-- Every prime-size instance of the source is exactly the no-avoiding-set assertion.
def Source (p n : Nat) : Prop := ∀ (A B : List (Fin p)),
  A.Nodup → B.Nodup → B.length = n → n ≤ A.length → A.length+2*n ≤ p →
  ∀ R : Fin p → Fin p, (∀ b ∈ B, R b ∈ A) → A.length+n-3 ≤ (goodSums A B R).length

def NoAvoiding (p n : Nat) : Prop := ∀ (A B C : List (Fin p)),
  A.Nodup → B.Nodup → C.Nodup → B.length=n → n ≤ A.length → A.length+2*n ≤ p →
  C.length=p+4-(A.length+n) → ¬ avoiding A B C

theorem literalSourceEquivalence (p n : Nat) (hn : 5 ≤ n) : Source p n ↔ NoAvoiding p n := by
  constructor
  · intro h A B C ha hb hc hB hm hp hC hav
    have H := (sourceCardinalityEquivalence A B ha (by omega) (by omega) (by omega)).2
      ⟨C,hc,by omega,hav⟩
    obtain ⟨R,hR,hr⟩ := H
    have hgood := h A B ha hb hB hm hp R hR
    omega
  · intro h A B ha hb hB hm hp R hR
    by_cases hs : A.length+n-3 ≤ (goodSums A B R).length
    · exact hs
    · exfalso
      have H := (sourceCardinalityEquivalence A B ha (by omega) (by omega) (by omega)).1
        ⟨R,hR,by omega⟩
      obtain ⟨C,hc,hC,hav⟩ := H
      exact h A B C ha hb hc hB hm hp (by omega) hav

-- Arithmetic table for the two determinant bounds; it does not assert rank stability.
def lowCut (w : Nat) := w*2^(15-w)
def highCut (w : Nat) := w*3^(15-w)
def replayCut (w : Nat) := if w=8 then 1024 else if w=9 then 576 else if w=10 then 320 else if w=11 then 891 else if w=12 then 324 else if w=13 then 117 else 42

theorem cutoffCoverage : ∀ w : Fin 15, 8 ≤ w.val →
  lowCut w.val ≤ replayCut w.val ∧ (11 ≤ w.val → highCut w.val ≤ replayCut w.val) ∧
  replayCut w.val ≤ 1024 := by decide

-- Composite gaps between the exact replay intervals are all excluded by a divisor.
def noSmallDivisor (p : Nat) : Prop := ∀ d : Fin p, 2 ≤ d.val → p % d.val ≠ 0
instance (p : Nat) : Decidable (noSmallDivisor p) := by unfold noSmallDivisor; infer_instance

theorem finitePrimePartition : ∀ p : Fin 257, 45 ≤ p.val → noSmallDivisor p.val →
  p.val=47 ∨ (53 ≤ p.val ∧ p.val ≤ 101) ∨ (103 ≤ p.val ∧ p.val ≤ 251) := by decide

theorem primePartition (p : Nat) (hp : 45 ≤ p) (hprime : noSmallDivisor p) :
  p=47 ∨ (53 ≤ p ∧ p ≤ 101) ∨ (103 ≤ p ∧ p ≤ 251) ∨ 257 ≤ p := by
  by_cases h : p < 257
  · let i : Fin 257 := ⟨p,h⟩
    have ht := finitePrimePartition i hp hprime
    exact ht.elim Or.inl (fun h => Or.inr (h.elim Or.inl (fun h => Or.inr (Or.inl h))))
  · exact Or.inr (Or.inr (Or.inr (by omega)))

-- Assemble exactly the four checked prime intervals. Hypotheses are the mathematical
-- exclusion theorems; native computation is not smuggled into the Lean kernel.
theorem assembleSize15
    (h47 : NoAvoiding 47 15)
    (hdense : ∀ p : Nat, noSmallDivisor p → 53 ≤ p → p ≤ 101 → NoAvoiding p 15)
    (hhigh : ∀ p : Nat, noSmallDivisor p → 103 ≤ p → p ≤ 251 → NoAvoiding p 15)
    (hwide : ∀ p : Nat, noSmallDivisor p → 257 ≤ p → NoAvoiding p 15) :
    ∀ p : Nat, noSmallDivisor p → Source p 15 := by
  intro p hprime
  apply (literalSourceEquivalence p 15 (by decide)).mpr
  by_cases hp : 45 ≤ p
  · rcases primePartition p hp hprime with h | h | h | h
    · simpa [h] using h47
    · exact hdense p hprime h.1 h.2
    · exact hhigh p hprime h.1 h.2
    · exact hwide p hprime h
  · intro A B C hA hB hC hn hm hd hc
    omega

#print axioms sourceCardinalityEquivalence
#print axioms literalSourceEquivalence
#print axioms cutoffCoverage
#print axioms primePartition
#print axioms assembleSize15
end OuyangDomain70
