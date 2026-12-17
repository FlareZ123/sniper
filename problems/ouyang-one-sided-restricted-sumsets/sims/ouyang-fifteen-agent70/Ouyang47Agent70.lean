import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace Ouyang47Agent70

def ch (s : Nat) : Nat := s * (s-1) / 2

def balanced (a k : Nat) : Nat := k * ch (a/k) + (a%k)*(a/k)

def feasible (m r w : Nat) : Prop :=
  14 ≤ r ∧ 105 ≤ r*w ∧
  r*(m-13) ≤ ch m ∧ r*(36-m-13) ≤ ch (36-m) ∧
  balanced (15*(m-1)) (m+11) ≤ 105*(m-13) + w*(ch m-r*(m-13)) ∧
  balanced (15*(36-m-1)) (36-m+11) ≤ 105*(36-m-13) + w*(ch (36-m)-r*(36-m-13)) ∧
  11*(630-21*r) ≤ ch w*(ch m-r*(m-13)+ (ch (36-m)-r*(36-m-13))) ∧
  (w=14 → r=14)

instance (m r w : Nat) : Decidable (feasible m r w) := by
  unfold feasible
  infer_instance

-- All numbers are cardinalities or pair counts, not a surrogate conjecture.
theorem finitePruning : ∀ (i : Fin 3) (r : Fin 24) (w : Fin 15),
    feasible (15+i.val) r.val w.val →
    8 ≤ w.val ∧ r.val ≤ 22 ∧ (20 ≤ r.val → 9 ≤ w.val) ∧
    (21 ≤ r.val → 10 ≤ w.val) ∧ (22 ≤ r.val → 12 ≤ w.val) := by
  decide

theorem literalPruning (m r w : Nat) (hm : 15 ≤ m ∧ m ≤ 17)
    (hr : r ≤ 23) (hw : w ≤ 14) (h : feasible m r w) :
    8 ≤ w ∧ r ≤ 22 ∧ (20 ≤ r → 9 ≤ w) ∧
    (21 ≤ r → 10 ≤ w) ∧ (22 ≤ r → 12 ≤ w) := by
  let i : Fin 3 := ⟨m-15, by omega⟩
  let j : Fin 24 := ⟨r, by omega⟩
  let k : Fin 15 := ⟨w, by omega⟩
  have he : 15+i.val=m := by simp [i]; omega
  exact finitePruning i j k (he.symm ▸ h)

theorem chooseLine : ∀ w : Fin 15, 6*w.val ≤ ch w.val+21 := by decide

theorem listMomentLower (xs : List (Fin 15)) :
    6*(xs.map (fun x => x.val)).sum ≤
      (xs.map (fun x => ch x.val)).sum + 21*xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have h := chooseLine a
    omega

theorem moment105 (xs : List (Fin 15)) (h : (xs.map (fun x => x.val)).sum=105) :
    630-21*xs.length ≤ (xs.map (fun x => ch x.val)).sum := by
  have t := listMomentLower xs
  omega

theorem chooseMono : ∀ (a b : Fin 15), a.val ≤ b.val → ch a.val ≤ ch b.val := by decide

theorem weightedMomentUpper (xs : List (Fin 15 × Nat)) (w : Fin 15)
    (h : ∀ q ∈ xs, q.1.val ≤ w.val) :
    (xs.map (fun q => ch q.1.val*q.2)).sum ≤ ch w.val*(xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := chooseMono a.1 w (h a (by simp))
    have hb := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right a.2 ha) hb

def zeroCount (xs : List Nat) : Nat := (xs.filter (fun x => x == 0)).length

theorem zeroAnchorBudget (xs : List Nat) : xs.length ≤ xs.sum+zeroCount xs := by
  induction xs with
  | nil => simp [zeroCount]
  | cons a xs ih =>
    by_cases h : a=0
    · subst a; simp [zeroCount] at *; omega
    · have hp : 1 ≤ a := by omega
      simp [zeroCount, h] at *
      omega

theorem fourDualAnchors (xs : List Nat) (h : xs.sum ≤ 15) (hc : 19 ≤ xs.length) :
    4 ≤ zeroCount xs := by
  have t := zeroAnchorBudget xs
  omega

-- Literal columnwise restriction. Lists with Nodup represent finite subsets.
abbrev F := Fin 47

def sum47 (a b : F) : F := ⟨(a.val+b.val)%47, Nat.mod_lt _ (by decide)⟩

def columnHits (A C : List F) (b : F) : List F :=
  A.filter (fun a => C.contains (sum47 a b))

def avoiding (A B C : List F) : Prop := ∀ b ∈ B, (columnHits A C b).length ≤ 1

def sourceDisjoint (A B C : List F) (R : F → F) : Prop :=
  ∀ a ∈ A, ∀ b ∈ B, a ≠ R b → sum47 a b ∉ C

theorem uniqueList (xs : List F) (nd : xs.Nodup) (a : F)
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

theorem sourceToAvoiding (A B C : List F) (R : F → F) (nd : A.Nodup)
    (h : sourceDisjoint A B C R) : avoiding A B C := by
  intro b hb
  apply uniqueList (columnHits A C b) (List.Nodup.sublist (List.filter_sublist) nd) (R b)
  intro a ha
  have hp := List.mem_filter.mp ha
  have hC : sum47 a b ∈ C := by simpa using hp.2
  by_cases hn : a = R b
  · exact hn
  · exact False.elim (h a hp.1 b hb hn hC)

-- Given a nonempty A, extend a partial bad-column function to an arbitrary total function.
def chooseBad (A C : List F) (defaultA : F) (b : F) : F :=
  (columnHits A C b).headD defaultA

theorem singletonHead (xs : List F) (h : xs.length ≤ 1) (a d : F) (ha : a ∈ xs) :
    a=xs.headD d := by
  cases xs with
  | nil => simp at ha
  | cons x xs =>
    cases xs with
    | nil => simpa using ha
    | cons y ys => simp at h

theorem avoidingToSource (A B C : List F) (d : F) (h : avoiding A B C) :
    sourceDisjoint A B C (chooseBad A C d) := by
  intro a ha b hb hn hc
  have hit : a ∈ columnHits A C b := by
    apply List.mem_filter.mpr
    exact ⟨ha, by simpa using hc⟩
  exact hn (singletonHead _ (h b hb) a d hit)

theorem chosenInA (A C : List F) (d b : F) (hd : d ∈ A) :
    chooseBad A C d b ∈ A := by
  unfold chooseBad
  cases h : columnHits A C b with
  | nil => simpa using hd
  | cons a xs =>
    have ha : a ∈ columnHits A C b := by simp [h]
    exact (List.mem_filter.mp ha).1

theorem sourceColumnEquivalence (A B C : List F) (nd : A.Nodup) (d : F) (hd : d ∈ A) :
    avoiding A B C ↔ ∃ R : F → F, (∀ b ∈ B, R b ∈ A) ∧ sourceDisjoint A B C R := by
  constructor
  · intro h
    exact ⟨chooseBad A C d, fun b _ => chosenInA A C d b hd, avoidingToSource A B C d h⟩
  · intro ⟨R, _, h⟩
    exact sourceToAvoiding A B C R nd h

-- Count the actual distinct restricted sums, enumerating each field element once.
def hasGood (A B : List F) (R : F → F) (s : F) : Bool :=
  A.any (fun a => B.any (fun b => (a != R b) && (sum47 a b == s)))

def goodSums (A B : List F) (R : F → F) : List F :=
  (List.finRange 47).filter (hasGood A B R)

def complementSums (A B : List F) (R : F → F) : List F :=
  (List.finRange 47).filter (fun x => !(hasGood A B R x))

theorem filterPartition {α : Type} (l : List α) (f : α → Bool) :
    (l.filter f).length + (l.filter (fun x => !(f x))).length = l.length := by
  induction l with
  | nil => simp
  | cons a xs ih => cases h : f a <;> simp [h] at * <;> omega

theorem goodComplementSize (A B : List F) (R : F → F) :
    (goodSums A B R).length + (complementSums A B R).length = 47 := by
  simpa [goodSums, complementSums] using filterPartition (List.finRange 47) (hasGood A B R)

theorem goodMem (A B : List F) (R : F → F) (s : F) :
    s ∈ goodSums A B R ↔ ∃ a ∈ A, ∃ b ∈ B, a ≠ R b ∧ sum47 a b=s := by
  simp [goodSums, hasGood, List.any_eq_true]

theorem sourceDisjointIff (A B C : List F) (R : F → F) :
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
    have hgood := (goodMem A B R (sum47 a b)).mpr ⟨a, ha, b, hb, hn, rfl⟩
    have hh := List.mem_filter.mp (h hc)
    have hg := List.mem_filter.mp hgood
    simp at hh hg
    simp [hg] at hh

-- Exact cardinality reduction of Conjecture 1.13 at p=47, |B|=15.
theorem sourceCardinalityEquivalence (A B : List F) (nd : A.Nodup)
    (hm : 15 ≤ A.length ∧ A.length ≤ 17) :
    (∃ R : F → F, (∀ b ∈ B, R b ∈ A) ∧ (goodSums A B R).length < A.length+12) ↔
    (∃ C : List F, C.Nodup ∧ C.length=36-A.length ∧ avoiding A B C) := by
  constructor
  · intro ⟨R, _, hR⟩
    let bad := complementSums A B R
    let C := bad.take (36-A.length)
    have hn : bad.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange 47)
    have hpart := goodComplementSize A B R
    have hlen : 36-A.length ≤ bad.length := by dsimp [bad]; omega
    have hC : C.length = 36-A.length := by simp [C, List.length_take, Nat.min_eq_left hlen]
    exact ⟨C, hn.sublist (List.take_sublist _ _), hC,
      sourceToAvoiding A B C R nd ((sourceDisjointIff A B C R).mpr (fun _ hx => List.mem_of_mem_take hx))⟩
  · intro ⟨C, hc, hlen, hav⟩
    have ha : A ≠ [] := by intro h; simp [h] at hm
    obtain ⟨d, hd⟩ := List.exists_mem_of_ne_nil A ha
    obtain ⟨R, hR, hdis⟩ := (sourceColumnEquivalence A B C nd d hd).mp hav
    have hsub := (sourceDisjointIff A B C R).mp hdis
    have hle := hc.length_le_of_subset hsub
    have hpart := goodComplementSize A B R
    exact ⟨R, hR, by omega⟩

#print axioms finitePruning
#print axioms literalPruning
#print axioms moment105
#print axioms weightedMomentUpper
#print axioms fourDualAnchors
#print axioms sourceColumnEquivalence
#print axioms sourceCardinalityEquivalence
end Ouyang47Agent70
