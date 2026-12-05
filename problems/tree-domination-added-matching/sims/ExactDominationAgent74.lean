import Std

/-! Independent integer proof of the short-spider allocation lemma.
    Lean 4.36.0-rc2, Std only. No graph library or finite census.
    The graph-to-block decomposition and matching completion are proved separately
    in the accompanying manuscript. All natural counts below are exact. -/
namespace ExactDomination74

-- Choose the cheaper member of each of h disjoint pairs, with no sorting.
-- The selected list is a genuine sublist, so identical costs cause no ambiguity.
theorem pairPick (h : Nat) (cs : List Nat)
    (hc : ∀ c ∈ cs, 2 ≤ c) (hp : 2*h ≤ cs.length) :
    ∃ xs : List Nat, xs.Sublist cs ∧ xs.length = h ∧
      2*h ≤ xs.sum ∧ 2*xs.sum + 2*cs.length ≤ cs.sum + 4*h := by
  induction h generalizing cs with
  | zero =>
    refine ⟨[], List.nil_sublist _, rfl, by simp, ?_⟩
    have aux (ls : List Nat) (hh : ∀ c ∈ ls, 2 ≤ c) : 2*ls.length ≤ ls.sum := by
      induction ls with
      | nil => simp
      | cons a as ih =>
        have ha := hh a (by simp)
        have hb := ih (fun c hm => hh c (by simp [hm]))
        simp only [List.length_cons, List.sum_cons]
        omega
    simpa using aux cs hc
  | succ h ih =>
    cases cs with
    | nil => simp at hp
    | cons a rest =>
      cases rest with
      | nil => simp at hp; omega
      | cons b tail =>
        have ha : 2 ≤ a := hc a (by simp)
        have hb : 2 ≤ b := hc b (by simp)
        have htail : 2*h ≤ tail.length := by simpa only [List.length_cons] using (show 2*h ≤ tail.length by simp only [List.length_cons] at hp; omega)
        obtain ⟨xs, hs, hl, hlow, hhigh⟩ := ih tail (fun c hm => hc c (by simp [hm])) htail
        by_cases hab : a ≤ b
        · refine ⟨a::xs, ?_, ?_, ?_, ?_⟩
          · exact List.Sublist.cons_cons a (List.Sublist.cons b hs)
          · simp [hl]
          · simp only [List.sum_cons]; omega
          · simp only [List.sum_cons, List.length_cons]; omega
        · refine ⟨b::xs, ?_, ?_, ?_, ?_⟩
          · exact List.Sublist.cons a (List.Sublist.cons_cons b hs)
          · simp [hl]
          · simp only [List.sum_cons]; omega
          · simp only [List.sum_cons, List.length_cons]; omega

-- Abstract short-spider blocks. P3 is a star; pure P5 is the separate upgrade.
-- A pure long block has c+1 length-two arms, c≥2.
inductive Block where
  | star (m : Nat) (hm : 3 ≤ m)
  | mixed (t l : Nat) (ht : 1 ≤ t) (hl : 1 ≤ l)
  | p5
  | long (c : Nat) (hc : 2 ≤ c)

def Block.order : Block → Nat
  | .star m _ => m
  | .mixed t l _ _ => 2*t+l+1
  | .p5 => 5
  | .long c _ => 2*c+3

def Block.baseCenters : Block → Nat
  | .p5 => 2
  | _ => 1

def Block.surplus : Block → Nat
  | .star m _ => m-1
  | .mixed t l _ _ => t+l
  | .p5 => 3
  | .long c _ => c+1

def Block.oneCoverage : Block → Nat
  | .star m _ => m
  | .mixed t l _ _ => t+l+1
  | .p5 => 3
  | .long c _ => c+2

def Block.costs : Block → List Nat
  | .long c _ => [c]
  | _ => []

def Block.saturationCost : Block → Nat
  | .star _ _ => 1
  | .mixed t _ _ _ => t+1
  | .p5 => 2
  | .long c _ => c+1

def Block.upgrades : Block → Nat
  | .p5 => 1
  | _ => 0

-- The one-center and initialized surplus inequalities hold in every block.
theorem blockOne (b : Block) : 3 ≤ b.oneCoverage ∧
    b.order + 10 ≤ 5*b.oneCoverage := by
  cases b <;> simp [Block.order, Block.oneCoverage] <;> omega

theorem blockSurplus (b : Block) : b.order ≤ 2*b.surplus + b.costs.length := by
  cases b <;> simp [Block.order, Block.surplus, Block.costs] <;> omega

theorem blockCharge (b : Block) :
    b.order + 5*b.baseCenters + 3*b.costs.sum ≤ 5*b.surplus + 3*b.costs.length := by
  cases b <;> simp [Block.order, Block.baseCenters, Block.surplus, Block.costs] <;> omega

theorem blockSaturation (b : Block) : 2*b.saturationCost ≤ b.order := by
  cases b <;> simp [Block.order, Block.saturationCost] <;> omega

theorem blockUpgrade (b : Block) : b.baseCenters = 1+b.upgrades ∧
    b.baseCenters+b.surplus = b.oneCoverage+2*b.upgrades := by
  cases b <;> simp [Block.baseCenters, Block.surplus, Block.oneCoverage, Block.upgrades] <;> omega

theorem blockCosts (b : Block) : ∀ c ∈ b.costs, 2 ≤ c := by
  cases b <;> simp_all [Block.costs]

def order (bs : List Block) : Nat := (bs.map Block.order).sum
def centers (bs : List Block) : Nat := (bs.map Block.baseCenters).sum
def surplus (bs : List Block) : Nat := (bs.map Block.surplus).sum
def oneCoverage (bs : List Block) : Nat := (bs.map Block.oneCoverage).sum
def costs (bs : List Block) : List Nat := bs.flatMap Block.costs
def saturationCost (bs : List Block) : Nat := (bs.map Block.saturationCost).sum
def upgrades (bs : List Block) : Nat := (bs.map Block.upgrades).sum

theorem aggregateOne (bs : List Block) : order bs + 10*bs.length ≤ 5*oneCoverage bs := by
  induction bs with
  | nil => simp [order, oneCoverage]
  | cons b bs ih =>
    have hb := (blockOne b).2
    simp only [order, oneCoverage, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem aggregateSurplus (bs : List Block) : order bs ≤ 2*surplus bs + (costs bs).length := by
  induction bs with
  | nil => simp [order, surplus, costs]
  | cons b bs ih =>
    have hb := blockSurplus b
    simp only [order, surplus, costs, List.map_cons, List.sum_cons, List.flatMap_cons, List.length_append] at *
    omega

theorem aggregateCharge (bs : List Block) :
    order bs + 5*centers bs + 3*(costs bs).sum ≤ 5*surplus bs + 3*(costs bs).length := by
  induction bs with
  | nil => simp [order, centers, surplus, costs]
  | cons b bs ih =>
    have hb := blockCharge b
    simp only [order, centers, surplus, costs, List.map_cons, List.sum_cons,
      List.flatMap_cons, List.length_append, List.sum_append] at *
    omega

theorem aggregateSaturation (bs : List Block) : 2*saturationCost bs ≤ order bs := by
  induction bs with
  | nil => simp [order, saturationCost]
  | cons b bs ih =>
    have hb := blockSaturation b
    simp only [order, saturationCost, List.map_cons, List.sum_cons] at *
    omega

theorem aggregateUpgrade (bs : List Block) : centers bs = bs.length+upgrades bs ∧
    centers bs+surplus bs = oneCoverage bs+2*upgrades bs := by
  induction bs with
  | nil => simp [centers, surplus, oneCoverage, upgrades]
  | cons b bs ih =>
    have hb := blockUpgrade b
    simp only [centers, surplus, oneCoverage, upgrades, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem aggregateCosts (bs : List Block) : ∀ c ∈ costs bs, 2 ≤ c := by
  intro c hc
  simp only [costs, List.mem_flatMap] at hc
  obtain ⟨b, _, hm⟩ := hc
  exact blockCosts b c hm

-- The entire integrality difficulty reduces to this one inequality. No mean,
-- sorting, residue cases or division by the number of long blocks are needed.
theorem affordable (cs : List Nat) (n s A D h : Nat)
    (hc : ∀ c ∈ cs, 2 ≤ c) (hh : 2*h ≤ cs.length)
    (charge : n + 5*A + 3*cs.sum ≤ 5*D + 3*cs.length)
    (budget : D+h ≤ s+(n+4)/5) :
    ∃ xs : List Nat, xs.Sublist cs ∧ xs.length=h ∧ A+xs.sum ≤ s := by
  obtain ⟨xs, hs, hl, hlow, hhigh⟩ := pairPick h cs hc hh
  have pairCharge : 5*xs.sum+3*cs.length ≤ 3*cs.sum+5*h := by omega
  have lower : n+5*(A+xs.sum) ≤ 5*(D+h) := by omega
  refine ⟨xs,hs,hl,?_⟩
  omega

def ceil5 (n : Nat) : Nat := (n+4)/5

def targetSurplus (n s : Nat) : Nat := min (2*s) (min (s+ceil5 n) (n/2))

-- All budgets beyond the initialized one/P5 allocation. The selected long
-- blocks cost at most the available budget and provide the necessary surplus.
theorem lateAllocation (bs : List Block) (s : Nat) (hA : centers bs ≤ s) :
    ∃ xs : List Nat, xs.Sublist (costs bs) ∧ centers bs+xs.sum ≤ s ∧
      targetSurplus (order bs) s ≤ surplus bs+xs.length := by
  let d := targetSurplus (order bs) s
  have hdv : d ≤ order bs/2 := by
    dsimp [d, targetSurplus]
    exact Nat.le_trans (Nat.min_le_right ..) (Nat.min_le_right ..)
  have hdu : d ≤ s+ceil5 (order bs) := by
    dsimp [d, targetSurplus]
    exact Nat.le_trans (Nat.min_le_right ..) (Nat.min_le_left ..)
  by_cases h : d ≤ surplus bs
  · exact ⟨[], List.nil_sublist _, by simpa using hA, by simpa using h⟩
  · let k := d-surplus bs
    have hb := aggregateSurplus bs
    have hk : 2*k ≤ (costs bs).length := by dsimp [k]; omega
    have hbudget : surplus bs+k ≤ s+(order bs+4)/5 := by dsimp [k, ceil5] at *; omega
    obtain ⟨xs, hxs, hlen, hcost⟩ := affordable (costs bs) (order bs) s (centers bs) (surplus bs) k
      (aggregateCosts bs) hk (aggregateCharge bs) hbudget
    refine ⟨xs,hxs,hcost,?_⟩
    change d ≤ surplus bs + xs.length
    rw [hlen]
    dsimp [k]
    omega

-- Intermediate budgets: one per block, plus selected P5 upgrades.
theorem middleAllocation (bs : List Block) (s : Nat) (hlo : bs.length ≤ s)
    (hhi : s ≤ centers bs) :
    s-bs.length ≤ upgrades bs ∧
      2*s+ceil5 (order bs) ≤ oneCoverage bs+2*(s-bs.length) := by
  have h1 := aggregateUpgrade bs
  have h2 := aggregateOne bs
  unfold ceil5
  omega

theorem saturationAllocation (bs : List Block) : saturationCost bs ≤ order bs/2 := by
  have h := aggregateSaturation bs
  omega

-- The exact graph extremal profile (conditional on the graph-to-block lemma,
-- and on the explicit extremal witness constructions in the manuscript).
def profile (n s : Nat) : Nat :=
  if n/2 ≤ s then n else min (3*s) (min (2*s+ceil5 n) (s+n/2))

theorem unsaturatedProfile (n s : Nat) (hs : s < n/2) :
    profile n s = s+targetSurplus n s := by
  simp only [profile, if_neg (by omega : ¬ n/2 ≤ s), targetSurplus]
  omega

def matchingBound (n : Nat) : Nat := max ((n+3)/4) ((4*n/5+2)/3)

-- Literal all-order matching threshold, not just the asymptotic coefficient.
theorem matchingThreshold (n s : Nat) (hn : 4 ≤ n) (he : n % 2 = 0) :
    n ≤ profile n s + s ↔ matchingBound n ≤ s := by
  unfold profile matchingBound ceil5
  split <;> omega

end ExactDomination74

#print axioms ExactDomination74.pairPick
#print axioms ExactDomination74.affordable
#print axioms ExactDomination74.lateAllocation
#print axioms ExactDomination74.middleAllocation
#print axioms ExactDomination74.saturationAllocation
#print axioms ExactDomination74.unsaturatedProfile
#print axioms ExactDomination74.matchingThreshold
