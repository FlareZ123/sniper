import Std

namespace OddStarMarkedParity11

/-- A nonempty alternating word of two group labels. -/
inductive AltPath : List Bool -> Prop where
  | one (a : Bool) : AltPath [a]
  | cons (a : Bool) (b : Bool) (xs : List Bool) :
      a != b -> AltPath (b :: xs) -> AltPath (a :: b :: xs)

def balance : List Bool -> Int
  | [] => 0
  | b :: bs => (if b then 1 else -1) + balance bs

def sign (b : Bool) : Int := if b then 1 else -1

def firstSign (xs : List Bool) : Int :=
  match xs with | [] => 0 | b :: _ => sign b

def lastSign : List Bool -> Int
  | [] => 0
  | [b] => sign b
  | _ :: b :: bs => lastSign (b :: bs)

/-- The imbalance is half the signed endpoint count (singletons counted twice). -/
theorem alt_balance {xs : List Bool} (h : AltPath xs) :
    2 * balance xs = firstSign xs + lastSign xs := by
  induction h with
  | one a => cases a <;> decide
  | cons a b xs hab h ih =>
    cases a <;> cases b <;> simp [balance, sign, firstSign, lastSign] at hab ih ⊢ <;> omega

/-- Sum over fully marked paths, with endpoint signed totals. -/
theorem path_sum (ps : List (List Bool))
    (h : ∀ xs ∈ ps, AltPath xs) :
    2 * (ps.map balance).sum = (ps.map firstSign).sum + (ps.map lastSign).sum := by
  induction ps with
  | nil => simp
  | cons xs ps ih =>
    have hx : AltPath xs := h xs (by simp)
    have ht : ∀ ys ∈ ps, AltPath ys := fun ys hy => h ys (by simp [hy])
    have hb := alt_balance hx
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons]
    omega

/-- If all ordinary fully marked paths belong to an unordered pair of groups,
    their endpoint counts give imbalance a-b. Capacity uses selected centers
    in the opposite direction. Extra occupation and bad leaves must balance. -/
theorem complete_pair_balance (a b eA eB qA qB extraA extraB : Nat)
    (hpath : (qA : Int) - qB = (a : Int) - b)
    (hA : qA + extraA + b + eA = 5)
    (hB : qB + extraB + a + eB = 5) :
    extraA + eA = extraB + eB := by omega

/-- Version when A is also the target of an exceptional bundle. -/
theorem complete_pair_extra_target (a b eA eB qA qB extraA extraB : Nat)
    (hpath : (qA : Int) - qB = (a : Int) - b)
    (hA : qA + extraA + b + eA + 1 = 5)
    (hB : qB + extraB + a + eB = 5) :
    extraA + eA + 1 = extraB + eB := by omega

/-- Unselected full groups need five occurrences in the sum of bad leaves and
    path visits; a total of three extras cannot fill an outside endpoint group. -/
theorem outside_group_not_full (e path p x : Nat)
    (hp : p ≤ 3) (he : e + x ≤ p) (hpath : path ≤ x) :
    e + path < 5 := by omega

/-- New unselected full group with two/three visits in an unmarked path
    leaves too little budget to absorb the alternating partner. -/
theorem unmarked_partner_budget (g e p x l other z : Nat)
    (hg : g + e = 5) (hg2 : 2 ≤ g) (hg3 : g ≤ 3)
    (hp : p ≤ 3) (hbudget : e + other + x ≤ p)
    (hl : g ≤ l + 1) (hz : z ≤ x) :
    other + z < l := by omega

/-- A single failed bundle with only one visit to its complete-pair target
    consumes at least two extra units on that pair. -/
theorem failed_partner_budget (e p x b other z : Nat)
    (he : 2 ≤ e) (hp : p ≤ 3) (hbudget : e + other + x ≤ p)
    (hb : 1 ≤ b) (hz : z ≤ x) : other + z < b + 1 := by omega

/-- Larger deficits have enough local slack to pay for their full deficit. -/
theorem high_deficit (k A L : Nat) (hk : 3 ≤ k)
    (hA : 10 * A ≤ 91 * k) (hL : A + 4 + L = 12 * k) :
    3 * k ≤ 2 * L := by omega

/-- Refined clean-center surplus and previous near-clean and unused-budget
    inequalities imply the new uniform coefficient. -/
theorem clean_global (C G N H I W L K Delta n : Nat)
    (hK : K = C + G + N + H)
    (hI1 : 2*C ≤ I) (hI2 : C+G ≤ I)
    (hW : G+2*N ≤ W) (hL : 3*H ≤ 2*L)
    (hD : Delta = I+W+L) (hD2 : Delta+4*n = 12*K) :
    21*K ≥ 8*n := by
  omega

theorem edge_bound (D n m K : Nat)
    (hK : K + 2*m = D*n) (h : 21*K ≥ 8*n) :
    42*m + 8*n ≤ 21*(D*n) := by omega

#print axioms alt_balance
#print axioms path_sum
#print axioms complete_pair_balance
#print axioms complete_pair_extra_target
#print axioms outside_group_not_full
#print axioms unmarked_partner_budget
#print axioms failed_partner_budget
#print axioms high_deficit
#print axioms clean_global
#print axioms edge_bound
end OddStarMarkedParity11
