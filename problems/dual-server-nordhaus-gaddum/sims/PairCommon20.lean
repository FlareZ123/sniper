import Std
namespace PairCommon20
def total {α : Type} (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum
theorem total_le {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ a ∈ xs, f a ≤ g a) : total xs f ≤ total xs g := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs := ih (fun z hz => h z (by simp [hz]))
    simp only [total, List.map_cons, List.sum_cons] at *
    omega
theorem total_const {α : Type} (xs : List α) (c : Nat) :
    total xs (fun _ => c) = xs.length * c := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    simp only [total, List.map_cons, List.sum_cons, List.length_cons] at *
    rw [ih, Nat.add_mul]
    omega
theorem total_add {α : Type} (xs : List α) (f g : α → Nat) :
    total xs (fun a => f a + g a) = total xs f + total xs g := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [ih]
    omega
theorem total_mul {α : Type} (xs : List α) (f : α → Nat) (c : Nat) :
    total xs (fun a => c * f a) = c * total xs f := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [ih, Nat.mul_add]
theorem total_swap {α β : Type} (xs : List α) (ys : List β)
    (f : α → β → Nat) :
    total xs (fun x => total ys (f x)) = total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = total ys (fun _ => 0)
    rw [total_const]
    simp
  | cons a xs ih =>
    change total ys (f a) + total xs (fun x => total ys (f x)) = _
    rw [ih]
    have h : (fun y => total (a::xs) (fun x => f x y)) =
        (fun y => f a y + total xs (fun x => f x y)) := by
      funext y; rfl
    rw [h, total_add]
def pop (d t : Nat) : Nat := (List.range d).countP (fun i => t.testBit i)
def splits (d r : Nat) : List Nat := (List.range (2^d)).filter (fun t => pop d t == r)
def valid (d t : Nat) : Bool := t < 2^d && 2 ≤ pop d t
def bad (d t s : Nat) : Bool := (t &&& s == 0) || (t &&& ((2^d-1) ^^^ s) == 0)
def failure (d t s : Nat) : Nat := if bad d t s then 1 else 0
def largeFailure (d t s : Nat) : Nat := if bad d t s && 3 ≤ pop d t then 1 else 0
def score (d extra t s : Nat) : Nat := failure d t s + extra * largeFailure d t s
def profileCheck (d r extra maxScore : Nat) : Bool :=
  (List.range (2^d)).all fun t => !valid d t ||
    total (splits d r) (score d extra t) ≤ maxScore
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d5_profiles : profileCheck 5 2 3 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d6_profiles : profileCheck 6 3 3 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d7_profiles : profileCheck 7 3 2 15 = true := by decide
theorem profileCheck_sound (d r extra cap t : Nat)
    (hc : profileCheck d r extra cap = true) (hv : valid d t = true) :
    total (splits d r) (score d extra t) ≤ cap := by
  have ht : t ∈ List.range (2^d) := by
    apply List.mem_range.mpr
    have hv' : t < 2^d ∧ 2 ≤ pop d t := by simpa [valid] using hv
    exact hv'.1
  unfold profileCheck at hc
  have h := List.all_eq_true.mp hc t ht
  simpa [hv] using h
theorem weighted_split (d r extra cap budget : Nat) (traces : List Nat)
    (hc : profileCheck d r extra cap = true)
    (hv : ∀ t ∈ traces, valid d t = true)
    (hs : traces.length * cap < (splits d r).length * (budget+1)) :
    ∃ s ∈ splits d r, total traces (fun t => failure d t s) +
      extra * total traces (fun t => largeFailure d t s) ≤ budget := by
  have hup : total traces (fun t => total (splits d r) (score d extra t)) ≤ traces.length * cap := by
    rw [← total_const traces cap]
    exact total_le traces _ _ (fun t ht => profileCheck_sound d r extra cap t hc (hv t ht))
  rw [total_swap] at hup
  apply Classical.byContradiction
  intro hn
  have hlo : (splits d r).length * (budget+1) ≤ total (splits d r)
      (fun s => total traces (fun t => score d extra t s)) := by
    rw [← total_const (splits d r) (budget+1)]
    apply total_le
    intro s hmem
    unfold score
    rw [total_add, total_mul]
    have hh : ¬ (total traces (fun t => failure d t s) +
        extra * total traces (fun t => largeFailure d t s) ≤ budget) :=
      fun h => hn ⟨s,hmem,h⟩
    omega
  omega
theorem weighted5 (traces : List Nat) (h : traces.length ≤ 18)
    (hv : ∀ t ∈ traces, valid 5 t = true) :
    ∃ s ∈ splits 5 2,
      total traces (fun t => failure 5 t s) +
        3 * total traces (fun t => largeFailure 5 t s) ≤ 7 := by
  apply weighted_split 5 2 3 4 7 traces d5_profiles hv
  have hs : (splits 5 2).length = 10 := by decide
  rw [hs]; omega
theorem weighted6 (traces : List Nat) (h : traces.length ≤ 17)
    (hv : ∀ t ∈ traces, valid 6 t = true) :
    ∃ s ∈ splits 6 3,
      total traces (fun t => failure 6 t s) +
        3 * total traces (fun t => largeFailure 6 t s) ≤ 6 := by
  apply weighted_split 6 3 3 8 6 traces d6_profiles hv
  have hs : (splits 6 3).length = 20 := by decide
  rw [hs]; omega
theorem weighted7 (traces : List Nat) (h : traces.length ≤ 16)
    (hv : ∀ t ∈ traces, valid 7 t = true) :
    ∃ s ∈ splits 7 3,
      total traces (fun t => failure 7 t s) +
        2 * total traces (fun t => largeFailure 7 t s) ≤ 6 := by
  apply weighted_split 7 3 2 15 6 traces d7_profiles hv
  have hs : (splits 7 3).length = 35 := by decide
  rw [hs]; omega
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n
def choose (n k : Nat) : Nat := if k ≤ n then fact n / (fact k * fact (n-k)) else 0
structure Fr where
  num : Int
  den : Nat
def fr (n : Int) (d : Nat) : Fr := ⟨n,d⟩
def natFr (n : Nat) : Fr := fr (Int.ofNat n) 1
def add (a b : Fr) : Fr := fr (a.num * Int.ofNat b.den + b.num * Int.ofNat a.den) (a.den*b.den)
def mul (a b : Fr) : Fr := fr (a.num*b.num) (a.den*b.den)
def neg (a : Fr) : Fr := fr (-a.num) a.den
def sub (a b : Fr) : Fr := add a (neg b)
instance : Add Fr := ⟨add⟩
instance : Mul Fr := ⟨mul⟩
instance : Neg Fr := ⟨neg⟩
instance : Sub Fr := ⟨sub⟩
def leB (a b : Fr) : Bool := decide (a.num * Int.ofNat b.den ≤ b.num * Int.ofNat a.den)
def ltB (a b : Fr) : Bool := decide (a.num * Int.ofNat b.den < b.num * Int.ofNat a.den)
def eqB (a b : Fr) : Bool := leB a b && leB b a
def miss (N k h : Nat) : Fr := fr (Int.ofNat (choose (N-h) k)) (choose N k)
def bothFail (N k h : Nat) : Fr := miss N (k/2) h + miss N ((k+1)/2) h - miss N k h
def globalCost (n d k : Nat) : Fr := natFr k + natFr (n-k)*bothFail (n-1) k d
def neighborhoodCost (n d l k : Nat) : Fr :=
  natFr k + natFr (n-1-d)*bothFail d k l +
    (if k=d then natFr 0 else natFr (d-k)*bothFail (d-1) k l)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem low_high_scalar :
    (ltB (neighborhoodCost 24 3 2 3) (natFr 12) &&
      ltB (neighborhoodCost 24 4 2 4) (natFr 12) &&
      ltB (globalCost 24 9 8) (natFr 12)) = true := by decide
def profileCost (n d : Nat) (g : Bool) (h j : Nat)
    (u : Bool) (r s t v : Nat) : Fr :=
  let m := n-d-1
  let M := if g then m else d
  let k := if g then t+v else r+s
  if k=M then natFr 1 else
    let N := d - (if g then 0 else 1)
    let W := m - (if g then 1 else 0)
    let blue := miss N s h * miss W v j
    let red := if u && !g then natFr 0 else miss N r h * miss W t j
    let zero := if u && !g then natFr 0 else miss N (r+s) h * miss W (t+v) j
    fr (Int.ofNat k) M + fr (Int.ofNat (M-k)) M * (red+blue-zero)
def mixed (n : Nat) (g : Bool) (h j : Nat) : Fr :=
  fr 3 4 * profileCost n 8 g h j false 5 1 0 3 +
  fr 1 20 * profileCost n 8 g h j true 0 0 3 5 +
  fr 1 5 * profileCost n 8 g h j true 0 1 3 4 +
  fr 3 500 * (if g then -(natFr h) else natFr j)
def checkRegion (n : Nat) (g : Bool) (cap : Fr) : Bool :=
  let m := n-9
  (List.range (if g then 9 else 8)).all fun h =>
    (List.range (if g then m else m+1)).all fun j =>
      if 2 ≤ h ∧ 8 ≤ h+j+(if g then 0 else 1) then leB (mixed n g h j) cap else true
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d8_n23_T : checkRegion 23 false (fr 4763 7000) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d8_n23_W : checkRegion 23 true (fr 43681 104000) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d8_n24_T : checkRegion 24 false (fr 961 1400) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem d8_n24_W : checkRegion 24 true (fr 4728 11375) = true := by decide
theorem d8_totals :
    (eqB (fr 1 4 + natFr 8 * fr 4763 7000 + natFr 14 * fr 43681 104000) (fr 4212777 364000) &&
      eqB (fr 1 4 + natFr 8 * fr 961 1400 + natFr 15 * fr 4728 11375) (fr 15569 1300) &&
      ltB (fr 4212777 364000) (natFr 12) && ltB (fr 15569 1300) (natFr 12)) = true := by decide
#print axioms weighted5
#print axioms weighted6
#print axioms weighted7
#print axioms low_high_scalar
#print axioms d8_n23_T
#print axioms d8_n23_W
#print axioms d8_n24_T
#print axioms d8_n24_W
#print axioms d8_totals
end PairCommon20
