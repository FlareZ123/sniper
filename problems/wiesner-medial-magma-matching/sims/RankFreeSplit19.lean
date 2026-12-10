import Std

namespace RankFreeSplit19

def sm (xs : List α) (f : α → Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => f x + sm rest f

def pairs (xs : List α) (f : α → α → Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => sm rest (f x) + pairs rest f

theorem sm_add (xs : List α) (f g : α → Int) :
    sm xs (fun x => f x + g x) = sm xs f + sm xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sm, ih]; omega

theorem sm_mul (xs : List α) (f : α → Int) (r : Int) :
    sm xs (fun x => r * f x) = r * sm xs f := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih => simp [sm, ih, Int.mul_add]

theorem sm_congr (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x = g x) : sm xs f = sm xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sm, h x (by simp)]; rw [ih (fun y hy => h y (by simp [hy]))]

theorem sm_const (xs : List α) (r : Int) : sm xs (fun _ => r) = (xs.length : Int) * r := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih => simp only [sm, ih, List.length_cons, Int.natCast_succ, Int.add_mul, Int.one_mul]; omega

theorem sm_swap (xs : List α) (ys : List β) (f : α → β → Int) :
    sm xs (fun x => sm ys (f x)) = sm ys (fun y => sm xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [sm, sm_const]
  | cons x xs ih => simp only [sm]; rw [ih, sm_add]

theorem sm_append (xs ys : List α) (f : α → Int) :
    sm (xs ++ ys) f = sm xs f + sm ys f := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih => simp [sm, ih, Int.add_assoc]

theorem pairs_congr (xs : List α) (f g : α → α → Int)
    (h : ∀ x ∈ xs, ∀ y ∈ xs, f x y = g x y) : pairs xs f = pairs xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [pairs]
    rw [sm_congr xs (f x) (g x) (fun y hy => h x (by simp) y (by simp [hy])),
        ih (fun y hy z hz => h y (by simp [hy]) z (by simp [hz]))]

theorem pairs_swap (xs : List α) (ys : List β) (f : α → α → β → Int) :
    pairs xs (fun x y => sm ys (f x y)) = sm ys (fun z => pairs xs (fun x y => f x y z)) := by
  induction xs with
  | nil => simp [pairs, sm_const]
  | cons x xs ih => simp only [pairs]; rw [sm_swap xs ys (f x), ih, sm_add]

def indicator (k v : Nat) : Int := if k < v then 1 else 0

theorem level_mass (K v : Nat) :
    sm (List.range K) (fun k => indicator k v) = (min K v : Nat) := by
  induction K with
  | zero => simp [sm]
  | succ K ih =>
    rw [List.range_succ, sm_append, ih]
    simp only [sm, Int.add_zero, indicator]
    split <;> omega

theorem min_indicator (k a b : Nat) :
    min (indicator k a) (indicator k b) = indicator k (min a b) := by
  unfold indicator
  split <;> split <;> split <;> omega

theorem level_min (K a b : Nat) (ha : a ≤ K) (hb : b ≤ K) :
    sm (List.range K) (fun k => min (indicator k a) (indicator k b)) = min (a : Int) (b : Int) := by
  rw [sm_congr (List.range K) _ (fun k => indicator k (min a b)) (fun k _ => min_indicator k a b), level_mass]
  omega

def level (xs : List α) (f : α → Nat) (k : Nat) : Int :=
  sm xs (fun x => indicator k (f x))

theorem layer_degree (xs : List α) (f : α → Nat) (K : Nat)
    (h : ∀ x ∈ xs, f x ≤ K) :
    sm (List.range K) (level xs f) = sm xs (fun x => (f x : Int)) := by
  unfold level
  rw [sm_swap]
  apply sm_congr
  intro x hx
  rw [level_mass]
  have hx' := h x hx
  omega

theorem doubled_binary_pairs (xs : List α) (f : α → Int)
    (hf : ∀ x, f x = 0 ∨ f x = 1) :
    2*pairs xs (fun x y => min (f x) (f y)) = sm xs f * (sm xs f - 1) := by
  induction xs with
  | nil => simp [pairs, sm]
  | cons x xs ih =>
    rcases hf x with h0 | h1
    · have hh : sm xs (fun y => min (f x) (f y)) = 0 := by
        rw [sm_congr xs _ (fun _ => 0) (fun y _ => by rcases hf y with hy | hy <;> rw [h0, hy] <;> decide), sm_const]
        simp
      change 2*(sm xs (fun y => min (f x) (f y)) + pairs xs (fun x y => min (f x) (f y))) = (f x + sm xs f)*((f x + sm xs f)-1)
      rw [hh, h0, Int.zero_add, Int.zero_add]
      exact ih
    · have hh : sm xs (fun y => min (f x) (f y)) = sm xs f := by
        apply sm_congr
        intro y _
        rcases hf y with hy | hy <;> rw [h1, hy] <;> decide
      change 2*(sm xs (fun y => min (f x) (f y)) + pairs xs (fun x y => min (f x) (f y))) = (f x + sm xs f)*((f x + sm xs f)-1)
      rw [hh, h1, Int.mul_add, ih]
      have he : 1 + sm xs f - 1 = sm xs f := by omega
      rw [he, Int.add_mul, Int.one_mul, Int.mul_sub, Int.mul_one]
      omega

theorem layer_overlap (xs : List α) (f : α → Nat) (K : Nat)
    (h : ∀ x ∈ xs, f x ≤ K) :
    2*pairs xs (fun x y => min (f x : Int) (f y : Int)) =
      sm (List.range K) (fun k => level xs f k * (level xs f k - 1)) := by
  rw [pairs_congr xs _ (fun x y => sm (List.range K) (fun k => min (indicator k (f x)) (indicator k (f y))))
       (fun x hx y hy => (level_min K (f x) (f y) (h x hx) (h y hy)).symm), pairs_swap, ← sm_mul]
  apply sm_congr
  intro k _
  exact doubled_binary_pairs xs (fun x => indicator k (f x)) (fun x => by unfold indicator; split <;> simp)

theorem degree_sum (xs : List α) (b : α → α → Int) (sym : ∀ x y, b x y = b y x) :
    sm xs (fun x => sm xs (b x)) = sm xs (fun x => b x x) + 2*pairs xs b := by
  induction xs with
  | nil => simp [sm,pairs]
  | cons x xs ih =>
    simp only [sm,pairs]
    rw [sm_add, ih]
    rw [sm_congr xs (fun y => b y x) (b x) (fun y _ => sym y x)]
    omega

theorem square_step (n : Int) : (n-3)*(n-3) = n*(n-1) + (-5)*n + 9 := by
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_one]
  omega

theorem rankfree_identity (xs : List α) (b : α → α → Int) (f : α → Nat) (K : Nat)
    (sym : ∀ x y, b x y = b y x)
    (hf : ∀ x ∈ xs, (f x : Int) = sm xs (b x))
    (hcap : ∀ x ∈ xs, f x ≤ K) :
    2*(pairs xs (fun x y => min (f x : Int) (f y : Int)) - sm xs (fun x => b x x) - 5*pairs xs b + 14) =
      sm (List.range K) (fun k => (level xs f k - 3)*(level xs f k - 3)) +
        3*sm xs (fun x => b x x) + 28 - 9*(K : Int) := by
  have hd := layer_degree xs f K hcap
  rw [sm_congr xs _ (fun x => sm xs (b x)) hf, degree_sum xs b sym] at hd
  have hp := layer_overlap xs f K hcap
  rw [sm_congr (List.range K) _ (fun k => level xs f k * (level xs f k - 1) + (-5)*level xs f k + 9)
      (fun k _ => square_step (level xs f k)), sm_add, sm_add, sm_mul, sm_const, List.length_range]
  omega

-- The exact unary threshold used by the rank-free encoder.
-- At threshold q >= 1, use t = ceil(sqrt(q)). The next finite theorem
-- checks the literal 12 x 64 domain; the arithmetic threshold is integer-only.
def ceilRoot (q : Nat) : Nat := (List.range 9).find? (fun t => q ≤ t*t) |>.getD 9

theorem square_threshold : ∀ n : Fin 12, ∀ q : Fin 64,
    let t := ceilRoot (q.val+1)
    ((q.val+1 : Int) ≤ ((n.val : Int)-3)*((n.val : Int)-3)) ↔
       ((n.val : Int) ≤ 3-(t : Int) ∨ (3+t : Nat) ≤ n.val) := by decide

-- The gap gate is OR over j in [0,bcap]. This is its unbounded algebraic bridge.
theorem gap_gate (a b t cap : Nat) (hb : b ≤ cap) :
    (∃ j : Nat, j ≤ cap ∧ j+t ≤ a ∧ b ≤ j) ↔ b+t ≤ a := by
  constructor
  · rintro ⟨j,hj,h1,h2⟩; omega
  · intro h; exact ⟨b,hb,h,Nat.le_refl b⟩

theorem cancel_threshold (a b d e k : Int) (hk : 0 < k) :
    k ≤ min (max 0 (a-b)) (max 0 (e-d)) ↔ k ≤ a-b ∧ k ≤ e-d := by omega

theorem cancel_truncated (a b d e : Int) :
    0 ≤ min (max 0 (a-b)) (max 0 (e-d)) := by omega

theorem even_regret (J D F : Int) :
    (2*J - 2*D - 10*F + 28) % 2 = 0 := by omega

end RankFreeSplit19

#print axioms RankFreeSplit19.layer_degree
#print axioms RankFreeSplit19.layer_overlap
#print axioms RankFreeSplit19.degree_sum
#print axioms RankFreeSplit19.rankfree_identity
#print axioms RankFreeSplit19.square_threshold
#print axioms RankFreeSplit19.gap_gate
#print axioms RankFreeSplit19.cancel_threshold
#print axioms RankFreeSplit19.even_regret
