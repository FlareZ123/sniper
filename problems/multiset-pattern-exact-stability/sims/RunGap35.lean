import Std

/-! Run-gap combinatorics for fixed-count instability of repeated classical
patterns. The compressed run word has unequal neighboring letters. -/
namespace RunGap35

def hit (a x : Nat) : Nat := if x = a then 1 else 0

def sumOn (xs : List Nat) (f : Nat → Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: rest => f x + sumOn rest f

theorem sumOn_congr (xs : List Nat) (f g : Nat → Nat)
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumOn]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem sumOn_add (xs : List Nat) (f g : Nat → Nat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih => simp only [sumOn, ih]; omega

theorem sumOn_const (xs : List Nat) (c : Nat) :
    sumOn xs (fun _ => c) = c * xs.length := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih => simp [sumOn, ih, Nat.mul_add]; omega

theorem sumOn_zero_of_absent (xs : List Nat) (a : Nat) (ha : a ∉ xs) :
    sumOn xs (hit a) = 0 := by
  apply Eq.trans (sumOn_congr xs (hit a) (fun _ => 0) ?_) (by simp [sumOn_const])
  intro x hx
  simp [hit, show x ≠ a from fun h => ha (h ▸ hx)]

theorem sumOn_single (xs : List Nat) (a : Nat) (hn : xs.Nodup) (ha : a ∈ xs) :
    sumOn xs (hit a) = 1 := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hp := List.nodup_cons.mp hn
    by_cases h : x = a
    · subst x
      simp [sumOn, hit, sumOn_zero_of_absent xs a hp.1]
    · have ha' : a ∈ xs := by simpa [h, Ne.symm h] using ha
      simp [sumOn, hit, h, ih hp.2 ha']

theorem sumOn_except_const (xs : List Nat) (a c : Nat)
    (hn : xs.Nodup) (ha : a ∈ xs) :
    sumOn xs (fun b => if b = a then 0 else c) = c * (xs.length-1) := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hp := List.nodup_cons.mp hn
    by_cases h : x = a
    · subst x
      have he := sumOn_congr xs (fun b => if b = a then 0 else c) (fun _ => c)
        (fun b hb => by
          have h : b ≠ a := fun h => hp.1 (h ▸ hb)
          simp [h])
      simp [sumOn, he, sumOn_const]
    · have ha' : a ∈ xs := by simpa [h, Ne.symm h] using ha
      have hl : 1 ≤ xs.length := by
        cases xs with
        | nil => simp at ha'
        | cons y ys => simp
      simp only [sumOn, h, ite_false, List.length_cons, Nat.add_sub_cancel]
      rw [ih hp.2 ha']
      have hh : xs.length-1+1 = xs.length := by omega
      calc
        c+c*(xs.length-1) = c*(xs.length-1)+c*1 := by simp [Nat.add_comm]
        _ = c*(xs.length-1+1) := by rw [Nat.mul_add]
        _ = c*xs.length := by rw [hh]

-- Sum over adjacent ordered edges in a word.
def adjSum (f : Nat → Nat → Nat) : List Nat → Nat
  | [] => 0
  | [_] => 0
  | a :: b :: xs => f a b + adjSum f (b :: xs)

def adjDistinct : List Nat → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => a ≠ b ∧ adjDistinct (b :: xs)

def flag (p : Nat → Bool) (x : Nat) : Nat := if p x then 1 else 0

def blocks (p : Nat → Bool) : List Nat → Nat
  | [] => 0
  | [x] => flag p x
  | x :: y :: xs => flag p x * (1-flag p y) + blocks p (y :: xs)

theorem block_identity (p : Nat → Bool) (xs : List Nat) :
    blocks p xs + adjSum (fun a b => flag p a * flag p b) xs = sumOn xs (flag p) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil => simp [blocks, adjSum, sumOn]
    | cons y ys =>
      simp only [blocks, adjSum, sumOn]
      change blocks p (y::ys) + adjSum (fun a b => flag p a * flag p b) (y::ys) = sumOn (y::ys) (flag p) at ih
      simp only [sumOn] at ih
      cases hx : p x <;> cases hy : p y <;> simp [flag, hx, hy] at * <;> omega

-- A selected adjacent edge of a run word is a cross edge when only two
-- distinct ranks are selected.
def selectTwo (a b : Nat) (x : Nat) : Bool := x == a || x == b

def cross (a b x y : Nat) : Nat :=
  if a ≠ b ∧ ((x = a ∧ y = b) ∨ (x = b ∧ y = a)) then 1 else 0

def crossCount (a b : Nat) (xs : List Nat) : Nat := adjSum (cross a b) xs

theorem two_flag_add (a b x : Nat) (hab : a ≠ b) :
    flag (selectTwo a b) x = hit a x + hit b x := by
  by_cases ha : x = a <;> by_cases hb : x = b <;>
    simp_all [flag, selectTwo, hit]

theorem selected_edge_cross (a b x y : Nat) (hab : a ≠ b) (hxy : x ≠ y) :
    flag (selectTwo a b) x * flag (selectTwo a b) y = cross a b x y := by
  by_cases hxa : x = a <;> by_cases hxb : x = b <;>
    by_cases hya : y = a <;> by_cases hyb : y = b <;>
    simp_all [flag, selectTwo, cross]

theorem adjSum_congr_distinct (f g : Nat → Nat → Nat) (xs : List Nat)
    (hd : adjDistinct xs) (h : ∀ x y, x ≠ y → f x y = g x y) :
    adjSum f xs = adjSum g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil => rfl
    | cons y ys =>
      have hd' : x ≠ y ∧ adjDistinct (y::ys) := hd
      simp only [adjSum]
      rw [h x y hd'.1, ih hd'.2]

theorem blocks_cross_identity (a b : Nat) (xs : List Nat)
    (hab : a ≠ b) (hd : adjDistinct xs) :
    blocks (selectTwo a b) xs + crossCount a b xs =
      sumOn xs (hit a) + sumOn xs (hit b) := by
  have h := block_identity (selectTwo a b) xs
  rw [adjSum_congr_distinct _ (cross a b) xs hd (fun x y hxy => selected_edge_cross a b x y hab hxy)] at h
  rw [sumOn_congr xs (flag (selectTwo a b)) (fun x => hit a x + hit b x)
    (fun x _ => two_flag_add a b x hab), sumOn_add] at h
  exact h

def firstFlag (a : Nat) : List Nat → Nat
  | [] => 0
  | x::_ => hit a x

def lastValue : List Nat → Nat
  | [] => 0
  | [x] => x
  | _::y::ys => lastValue (y::ys)

def lastFlag (a : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => hit a (lastValue (x::xs))

def degree (a : Nat) (xs : List Nat) : Nat := adjSum (fun x y => hit a x + hit a y) xs

theorem degree_endpoint_identity (a : Nat) (xs : List Nat) :
    degree a xs + firstFlag a xs + lastFlag a xs = 2*sumOn xs (hit a) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil => simp [degree, adjSum, firstFlag, lastFlag, lastValue, sumOn]; omega
    | cons y ys =>
      simp only [degree, firstFlag, lastFlag, lastValue, sumOn, adjSum] at *
      -- Both sides count every nonendpoint position twice.
      change adjSum (fun x y => hit a x + hit a y) (y::ys) + hit a y +
        hit a (lastValue (y::ys)) = 2 * (hit a y + sumOn ys (hit a)) at ih
      omega

theorem sum_cross_edge (rs : List Nat) (a x y : Nat)
    (hn : rs.Nodup) (hx : x ∈ rs) (hy : y ∈ rs) (hxy : x ≠ y) :
    sumOn rs (fun b => cross a b x y) = hit a x + hit a y := by
  by_cases hax : a = x
  · subst a
    have he := sumOn_congr rs (fun b => cross x b x y) (hit y)
      (fun b _ => by
        by_cases hb : b = y
        · simp_all [cross, hit]
        · simp_all [cross, hit, Ne.symm hb])
    rw [he, sumOn_single rs y hn hy]
    simp [hit, Ne.symm hxy]
  · by_cases hay : a = y
    · subst a
      have he := sumOn_congr rs (fun b => cross y b x y) (hit x)
        (fun b _ => by
          by_cases hb : b = x
          · simp_all [cross, hit]
          · simp_all [cross, hit, Ne.symm hb])
      rw [he, sumOn_single rs x hn hx]
      simp [hit, hxy]
    · have he := sumOn_congr rs (fun b => cross a b x y) (fun _ => 0)
        (fun b _ => by simp [cross, Ne.symm hax, Ne.symm hay])
      rw [he, sumOn_const]
      simp [hit, Ne.symm hax, Ne.symm hay]

theorem sum_cross_degree (rs xs : List Nat) (a : Nat)
    (hn : rs.Nodup) (hd : adjDistinct xs) (hv : ∀ x ∈ xs, x ∈ rs) :
    sumOn rs (fun b => crossCount a b xs) = degree a xs := by
  induction xs with
  | nil => simp [crossCount, adjSum, degree, sumOn_const]
  | cons x xs ih =>
    cases xs with
    | nil => simp [crossCount, adjSum, degree, sumOn_const]
    | cons y ys =>
      have hh : x ≠ y ∧ adjDistinct (y::ys) := hd
      have hx := hv x (by simp)
      have hy := hv y (by simp)
      have hv' : ∀ z ∈ y::ys, z ∈ rs := fun z hz => hv z (by simp [hz])
      simp only [crossCount, adjSum, degree] at *
      rw [sumOn_add, sum_cross_edge rs a x y hn hx hy hh.1, ih hh.2 hv']

theorem uniform_cross_degree (rs xs : List Nat) (a c : Nat)
    (hn : rs.Nodup) (ha : a ∈ rs) (hd : adjDistinct xs)
    (hv : ∀ x ∈ xs, x ∈ rs)
    (hc : ∀ b ∈ rs, b ≠ a → crossCount a b xs = c) :
    degree a xs = c * (rs.length-1) := by
  have h := sum_cross_degree rs xs a hn hd hv
  rw [← h]
  have he : ∀ w : List Nat, crossCount a a w = 0 := by
    intro w
    induction w with
    | nil => rfl
    | cons x w ih =>
      cases w with
      | nil => rfl
      | cons y ys => simp [crossCount, adjSum, cross] at ih ⊢; exact ih
  rw [sumOn_congr rs (fun b => crossCount a b xs) (fun b => if b = a then 0 else c)
    (fun b hb => by
      by_cases hba : b = a
      · subst b; simp [he]
      · simp [hba, hc b hb hba]), sumOn_except_const rs a c hn ha]

theorem exists_away_endpoints (rs : List Nat) (x y : Nat)
    (hn : rs.Nodup) (hl : 3 ≤ rs.length) :
    ∃ a ∈ rs, a ≠ x ∧ a ≠ y := by
  cases rs with
  | nil => simp at hl
  | cons a rs =>
    cases rs with
    | nil => simp at hl
    | cons b rs =>
      cases rs with
      | nil => simp at hl
      | cons c tail =>
        have hp := List.nodup_cons.mp hn
        have hq := List.nodup_cons.mp hp.2
        have hab : a ≠ b := fun h => hp.1 (by simp [h])
        have hac : a ≠ c := fun h => hp.1 (by simp [h])
        have hbc : b ≠ c := fun h => hq.1 (by simp [h])
        by_cases ha : a ≠ x ∧ a ≠ y
        · exact ⟨a, by simp, ha⟩
        by_cases hb : b ≠ x ∧ b ≠ y
        · exact ⟨b, by simp, hb⟩
        by_cases hc : c ≠ x ∧ c ≠ y
        · exact ⟨c, by simp, hc⟩
        omega

-- Full structural contradiction: if all run counts agree and there are
-- at least three ranks, the number of selected two-rank blocks cannot
-- be independent of the selected pair.
theorem unequal_pair_blocks (rs xs : List Nat) (R K : Nat)
    (hn : rs.Nodup) (hl : 3 ≤ rs.length) (hne : xs ≠ [])
    (hd : adjDistinct xs) (hv : ∀ x ∈ xs, x ∈ rs)
    (hR : ∀ a ∈ rs, sumOn xs (hit a) = R) :
    ¬ (∀ a ∈ rs, ∀ b ∈ rs, a ≠ b → blocks (selectTwo a b) xs = K) := by
  intro hK
  have hc : ∀ a ∈ rs, ∀ b ∈ rs, a ≠ b → crossCount a b xs = 2*R-K := by
    intro a ha b hb hab
    have he := blocks_cross_identity a b xs hab hd
    rw [hK a ha b hb hab, hR a ha, hR b hb] at he
    omega
  have hdeg : ∀ a ∈ rs, degree a xs = (2*R-K)*(rs.length-1) := by
    intro a ha
    exact uniform_cross_degree rs xs a (2*R-K) hn ha hd hv
      (fun b hb hba => hc a ha b hb (Ne.symm hba))
  cases xs with
  | nil => contradiction
  | cons x xs =>
    have hx : x ∈ rs := hv x (by simp)
    obtain ⟨b, hb, hbx, hby⟩ := exists_away_endpoints rs x (lastValue (x::xs)) hn hl
    have he := degree_endpoint_identity x (x::xs)
    have hf := degree_endpoint_identity b (x::xs)
    rw [hdeg x hx, hR x hx] at he
    rw [hdeg b hb, hR b hb] at hf
    simp [firstFlag, lastFlag, hit, Ne.symm hbx, Ne.symm hby] at he hf
    omega

-- Gap geometry / one-variable degree estimates. Each occupied run has
-- at most i+d-1 copies when its binomial count is positive and <= i.
def boundedRuns (i : Nat) : List Nat → List Nat → Prop
  | [], [] => True
  | d::ds, t::ts => t+1 ≤ i+d ∧ boundedRuns i ds ts
  | _, _ => False

theorem bounded_run_total (ds ts : List Nat) (i : Nat)
    (h : boundedRuns i ds ts) :
    ts.sum + ds.length ≤ ds.sum + ds.length*i := by
  induction ds generalizing ts with
  | nil => cases ts <;> simp [boundedRuns] at h ⊢
  | cons d ds ih =>
    cases ts with
    | nil => simp [boundedRuns] at h
    | cons t ts =>
      have hp : t+1 ≤ i+d ∧ boundedRuns i ds ts := h
      have ht := ih ts hp.2
      simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
      omega

-- A capped subsequence-count state cannot have all letters as self-loops
-- while its final count is strictly below cap. The equalities are exactly
-- the component conditions imposed by applying each target letter.
theorem capped_all_loops (L cap : Nat) (c : Nat → Nat)
    (hc0 : c 0 = 1) (_hcap : 0 < cap)
    (hstep : ∀ j < L, c (j+1) = min cap (c (j+1)+c j))
    (hL : 0 < L) : c L = cap := by
  have hh : ∀ j, j < L → c (j+1) = cap := by
    intro j hj
    induction j with
    | zero =>
      have he := hstep 0 hj
      rw [hc0] at he
      simp only [Nat.min_def] at he
      split at he <;> omega
    | succ j ih =>
      have hp := ih (by omega)
      have he := hstep (j+1) hj
      rw [hp] at he
      simp only [Nat.min_def] at he
      split at he <;> omega
  have he := hh (L-1) (by omega)
  have hidx : L-1+1 = L := by omega
  simpa only [hidx] using he

-- Literal subsequence count, rather than counting only distinct subwords.
def literalCount (p : List Nat) : List Nat → Nat
  | [] => if p.isEmpty then 1 else 0
  | a::w => match p with
    | [] => 1
    | x::xs => literalCount (x::xs) w + (if a = x then literalCount xs w else 0)

-- Padding before a word with letters avoiding the first required symbol
-- cannot change any positive or zero exact literal-subsequence count.
theorem prepend_avoids_first (x : Nat) (p v w : List Nat)
    (h : ∀ a ∈ v, a ≠ x) : literalCount (x::p) (v++w) = literalCount (x::p) w := by
  induction v with
  | nil => rfl
  | cons a v ih =>
    have ha := h a (by simp)
    have hv : ∀ b ∈ v, b ≠ x := fun b hb => h b (by simp [hb])
    simp [literalCount, ha, ih hv]

theorem literalCount_too_short (p w : List Nat) (h : w.length < p.length) :
    literalCount p w = 0 := by
  induction w generalizing p with
  | nil => cases p <;> simp [literalCount] at h ⊢
  | cons a w ih =>
    cases p with
    | nil => simp at h
    | cons x p =>
      have h1 : w.length < (x::p).length := by simp at h ⊢; omega
      have h2 : w.length < p.length := by simp at h; omega
      simp [literalCount, ih _ h1, ih _ h2]

theorem literalCount_self (p : List Nat) : literalCount p p = 1 := by
  induction p with
  | nil => rfl
  | cons x p ih =>
    simp [literalCount, literalCount_too_short (x::p) p (by simp), ih]

-- A projection of a word in which every run has length at least two
-- must either be empty or begin with two copies of the same symbol.
def inflateRuns (rs : List (Nat × Nat)) : List Nat :=
  rs.flatMap (fun r => List.replicate r.2 r.1)

theorem projection_starts_double (rs : List (Nat × Nat)) (keep : Nat → Bool)
    (h : ∀ r ∈ rs, 2 ≤ r.2) :
    (inflateRuns rs).filter keep = [] ∨
      ∃ a w, (inflateRuns rs).filter keep = a::a::w := by
  induction rs with
  | nil => simp [inflateRuns]
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht : ∀ r ∈ rs, 2 ≤ r.2 := fun r hr => h r (by simp [hr])
    rcases r with ⟨a,n⟩
    by_cases hk : keep a = true
    · right
      refine ⟨a, List.replicate (n-2) a ++ (inflateRuns rs).filter keep, ?_⟩
      simp only [inflateRuns, List.flatMap_cons, List.filter_append, List.filter_replicate, hk, ite_true]
      have hrepl : List.replicate n a = a::a::List.replicate (n-2) a := by
        have hN : n = (n-2+1)+1 := by omega
        calc
          List.replicate n a = List.replicate ((n-2+1)+1) a :=
            congrArg (fun t => List.replicate t a) hN
          _ = _ := by rw [List.replicate_succ, List.replicate_succ]
      simp [hrepl]
    · simpa [inflateRuns, List.filter_append, List.filter_replicate, hk] using ih ht

theorem first_copy_prefix_forbids_multi (rs : List (Nat × Nat))
    (keep : Nat → Bool) (pre rest : List Nat)
    (h : ∀ r ∈ rs, 2 ≤ r.2) (hn : pre.Nodup)
    (hsize : 2 ≤ (pre.filter keep).length) :
    (inflateRuns rs).filter keep ≠ (pre++rest).filter keep := by
  have hh := projection_starts_double rs keep h
  have hp := (List.filter_sublist (p := keep) (l := pre)).nodup hn
  cases hpre : pre.filter keep with
  | nil => simp [hpre] at hsize
  | cons x xs =>
    cases xs with
    | nil => simp [hpre] at hsize
    | cons y ys =>
      have hxy : x ≠ y := by
        rw [hpre] at hp
        exact fun h => (List.nodup_cons.mp hp).1 (by simp [h])
      intro he
      rw [List.filter_append, hpre] at he
      rcases hh with hh | ⟨a,w,hh⟩
      · rw [hh] at he; simp at he
      · rw [hh] at he
        simp only [List.cons_append, List.cons.injEq] at he
        exact hxy (he.1.symm.trans he.2.1)

#print axioms block_identity
#print axioms blocks_cross_identity
#print axioms degree_endpoint_identity
#print axioms sum_cross_degree
#print axioms uniform_cross_degree
#print axioms exists_away_endpoints
#print axioms unequal_pair_blocks
#print axioms bounded_run_total
#print axioms capped_all_loops
#print axioms prepend_avoids_first
#print axioms literalCount_self
#print axioms projection_starts_double
#print axioms first_copy_prefix_forbids_multi
end RunGap35
