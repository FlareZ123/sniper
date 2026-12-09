import Std

namespace PairedOddCycle33

-- All numbers are integral except for matching credits, represented doubled.
theorem pairParity (e o : Nat) (h : (e + o) % 2 = 0) :
    e % 2 = o % 2 := by omega

theorem pairDegree (l₁ l₂ δ : Nat)
    (h₁ : l₁ % 2 = 1) (h₂ : l₂ % 2 = 1)
    (s₁ : 3 ≤ l₁) (s₂ : 3 ≤ l₂) (hd : δ ≤ 1) :
    let k := (l₁ + l₂) / 2 - δ
    2 ≤ k ∧ 2 * k + δ = l₁ + l₂ - δ := by omega

theorem pairSurplus (l₁ l₂ δ hits : Nat)
    (h₁ : l₁ % 2 = 1) (h₂ : l₂ % 2 = 1)
    (s₁ : 3 ≤ l₁) (s₂ : 3 ≤ l₂) (hd : δ ≤ 1)
    (hh : hits ≤ l₁ + l₂)
    (hs : hits / 2 > (l₁ + l₂) / 2 - δ) :
    δ = 1 ∧ hits = l₁ + l₂ := by omega

theorem pairRepairCredit (l₁ l₂ : Nat)
    (h₁ : l₁ % 2 = 1) (h₂ : l₂ % 2 = 1) :
    (l₁ - 1) / 2 + (l₂ - 1) / 2 + 1 = (l₁ + l₂) / 2 := by omega

theorem floorAddIfOneEven (x y : Nat) (h : x % 2 + y % 2 ≤ 1) :
    (x + y) / 2 = x / 2 + y / 2 := by omega

theorem sumFloorIfAtMostOneOdd (xs : List Nat)
    (h : (xs.map (· % 2)).sum ≤ 1) :
    xs.sum / 2 = (xs.map (· / 2)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons] at h ⊢
    have ht : (xs.map (· % 2)).sum ≤ 1 := by omega
    have ih' := ih ht
    have hp : xs.sum % 2 = (xs.map (· % 2)).sum % 2 := by
      clear h ht ih ih'
      induction xs with
      | nil => simp
      | cons y ys hy =>
        simp only [List.map_cons, List.sum_cons]
        omega
    omega

-- Aggregate degree K, integer credit D of cycle pairs. Remainder has
-- m old edges, H hits among them, S unused Q-tokens. Extra Q-tokens
-- can be transferred only from S, never from occupied edge capacity.
theorem splitBudget (K D m H S b : Nat)
    (hd : D ≤ K) (hh : H ≤ m) (hk : b ≤ K + m)
    (hc : b ≤ D + H + S) :
    ∃ r b₀ b₁ : Nat,
      r ≤ S ∧ r ≤ K - D ∧ b₀ + b₁ = b ∧
      b₀ ≤ D + r ∧ b₀ ≤ K ∧ b₁ ≤ m ∧ b₁ ≤ H + S - r := by
  let r := b - (D + m)
  let b₀ := min b (D + r)
  let b₁ := b - b₀
  refine ⟨r, b₀, b₁, ?_⟩
  simp only [r, b₀, b₁, Nat.min_def]
  split <;> omega

theorem distributeTwo (c₁ c₂ t : Nat) (h : t ≤ c₁ + c₂) :
    ∃ t₁ t₂ : Nat, t₁ ≤ c₁ ∧ t₂ ≤ c₂ ∧ t₁ + t₂ = t := by
  refine ⟨min t c₁, t - min t c₁, ?_⟩
  simp only [Nat.min_def]
  split <;> omega

inductive BudgetList : List Nat → List Nat → Prop where
  | nil : BudgetList [] []
  | cons {c t : Nat} {cs ts : List Nat} : t ≤ c → BudgetList cs ts → BudgetList (c :: cs) (t :: ts)

theorem distributeList (cs : List Nat) (t : Nat) (h : t ≤ cs.sum) :
    ∃ ts : List Nat, BudgetList cs ts ∧ ts.sum = t := by
  induction cs generalizing t with
  | nil =>
    simp at h
    subst t
    exact ⟨[], .nil, rfl⟩
  | cons c cs ih =>
    simp only [List.sum_cons] at h
    obtain ⟨u, v, hu, hv, he⟩ := distributeTwo c cs.sum t h
    obtain ⟨ts, hs, ht⟩ := ih v hv
    exact ⟨u :: ts, .cons hu hs, by simp [ht, he]⟩

theorem baseUpgrade (b d U cost : Nat) (h : cost + d ≤ U) :
    cost + b ≤ U + (b - d) := by omega

-- If the weight threshold is missed by every integral matching on an
-- optimal pair, each cross edge has strict doubled slack above parity.
-- An integer exact-degree packing with odd total capacity on either part
-- must use at least one cross edge.
theorem oddPartNeedsCross (internal cross total : Nat)
    (h : total = 2 * internal + cross) (ho : total % 2 = 1) :
    1 ≤ cross := by omega

theorem repeatedEdgeOddPart (total t : Nat) (h : total % 2 = 1) :
    (total + 2 * t) % 2 = 1 := by omega

theorem crossSlackObstruction (b parity addCredit ordinaryCredit slack : Int)
    (_hp₀ : 0 ≤ parity) (_hp₁ : parity ≤ 1)
    (hs : parity < slack)
    (he : 2 * ordinaryCredit + slack = 2 * b + parity + 2 * addCredit) :
    ordinaryCredit < b + addCredit := by omega

theorem optimumFloor (W : Nat) (k : Nat) (h : W / 2 ≤ k) :
    ∃ b p : Nat, b ≤ k ∧ p ≤ 1 ∧ W = 2 * b + p := by
  refine ⟨W / 2, W % 2, ?_⟩
  omega

def primeDoubledTriangleCredit (q : Nat) : Nat :=
  if q = 0 then 0 else if q = 1 then 2 else 3

def pathIntegralCredit (q : Nat) : Nat := if q = 0 then 0 else 1

def triangleIntegralCredit (q : Nat) : Nat := min q 2

theorem fiveOldPrimePair (s t : Nat) (_hs : s ≤ 2) (ht : t ≤ 3) :
    (primeDoubledTriangleCredit s + primeDoubledTriangleCredit t) / 2 ≤
      pathIntegralCredit s + triangleIntegralCredit t := by
  unfold primeDoubledTriangleCredit pathIntegralCredit triangleIntegralCredit
  simp only [Nat.min_def]
  repeat
    first | omega | split

theorem fiveOldColoredPair (p t : Nat) (hp : p ≤ 1) (ht : t ≤ 3) :
    (p + t) / 2 ≤ p + (if t = 0 then 0 else 1) := by
  split <;> omega

def hit (n : Nat) : Nat := if n = 0 then 0 else 1

-- For two triangles and one cross edge, s,t count Q-vertices and
-- u,v mark the cross-edge endpoints. Exact count of hit matching edges.
theorem sixOldBridgeBad (s t u v : Nat)
    (hu : u ≤ 1) (hv : v ≤ 1) (hus : u ≤ s) (hvt : v ≤ t)
    (hs : s - u ≤ 2) (ht : t - v ≤ 2) :
    hit (u+v) + hit (s-u) + hit (t-v) <
      (primeDoubledTriangleCredit s + primeDoubledTriangleCredit t)/2 ↔
    (s=1 ∧ t=1 ∧ u=1 ∧ v=1) ∨ (s=2 ∧ t=2 ∧ u=0 ∧ v=0) := by
  unfold hit primeDoubledTriangleCredit
  repeat
    first | omega | split

#print axioms pairParity
#print axioms pairDegree
#print axioms pairSurplus
#print axioms pairRepairCredit
#print axioms floorAddIfOneEven
#print axioms sumFloorIfAtMostOneOdd
#print axioms splitBudget
#print axioms distributeTwo
#print axioms distributeList
#print axioms baseUpgrade
#print axioms oddPartNeedsCross
#print axioms repeatedEdgeOddPart
#print axioms crossSlackObstruction
#print axioms optimumFloor
#print axioms fiveOldPrimePair
#print axioms fiveOldColoredPair
#print axioms sixOldBridgeBad

end PairedOddCycle33
