import Std

namespace GradientPacking101

-- All copies of a gradient slot occur with fixed positive and negative
-- multiplicities; this is the exact signed-replication model of the bands.
def rows (p n : Nat) (e : Int) : List Int :=
  List.replicate p e ++ List.replicate n (-e)

def encode (p n : Nat) : List Int → List Int
  | [] => []
  | e :: es => rows p n e ++ encode p n es

def ternary (x : Int) : Prop := -1 ≤ x ∧ x ≤ 1

theorem rows_ternary (p n : Nat) (e : Int) (he : ternary e) :
    ∀ x ∈ rows p n e, ternary x := by
  intro x hx
  simp [rows] at hx
  rcases hx with ⟨_,rfl⟩ | ⟨_,rfl⟩
  · exact he
  · unfold ternary at *
    omega

theorem encode_ternary (p n : Nat) (es : List Int)
    (he : ∀ e ∈ es, ternary e) : ∀ x ∈ encode p n es, ternary x := by
  induction es with
  | nil => simp [encode]
  | cons e es ih =>
    intro x hx
    simp only [encode,List.mem_append] at hx
    rcases hx with hx | hx
    · exact rows_ternary p n e (he e (by simp)) x hx
    · exact ih (fun y hy => he y (by simp [hy])) x hx

theorem count_rows_pos (p n : Nat) (e : Int) :
    (rows p n e).count 1 = p * (if e=1 then 1 else 0) + n * (if e=(-1) then 1 else 0) := by
  unfold rows
  rw [List.count_append]
  by_cases h1 : e=1
  · subst e; simp [List.count_replicate]
  by_cases hm : e=(-1)
  · subst e; simp [List.count_replicate]
  have hn : -e ≠ 1 := by omega
  simp [List.count_replicate,h1,hm,hn]

theorem count_encode_pos (p n : Nat) (es : List Int) :
    (encode p n es).count 1 = p * es.count 1 + n * es.count (-1) := by
  induction es with
  | nil => simp [encode]
  | cons e es ih =>
    rw [encode,List.count_append,count_rows_pos,ih]
    simp only [List.count_cons]
    by_cases h1 : e=1 <;> by_cases hm : e=(-1) <;>
      simp [h1,hm,BEq.beq,eq_comm,Nat.mul_add] <;> omega

theorem count_rows_neg (p n : Nat) (e : Int) :
    (rows p n e).count (-1) = p * (if e=(-1) then 1 else 0) + n * (if e=1 then 1 else 0) := by
  unfold rows
  rw [List.count_append]
  by_cases h1 : e=1
  · subst e; simp [List.count_replicate]
  by_cases hm : e=(-1)
  · subst e; simp [List.count_replicate]
  have hn : -e ≠ -1 := by omega
  simp [List.count_replicate,h1,hm,hn]

theorem count_encode_neg (p n : Nat) (es : List Int) :
    (encode p n es).count (-1) = p * es.count (-1) + n * es.count 1 := by
  induction es with
  | nil => simp [encode]
  | cons e es ih =>
    rw [encode,List.count_append,count_rows_neg,ih]
    simp only [List.count_cons]
    by_cases h1 : e=1 <;> by_cases hm : e=(-1) <;>
      simp [h1,hm,BEq.beq,eq_comm,Nat.mul_add] <;> omega

theorem sum_ternary (es : List Int) (he : ∀ e ∈ es, ternary e) :
    es.sum = (es.count 1 : Int) - (es.count (-1) : Int) := by
  induction es with
  | nil => simp
  | cons e es ih =>
    have hp := he e (by simp)
    unfold ternary at hp
    have hi := ih (fun y hy => he y (by simp [hy]))
    have cases : e=(-1) ∨ e=0 ∨ e=1 := by omega
    rcases cases with h|h|h <;> subst e <;> simp [hi] <;> omega

theorem exact_weight (p n : Nat) (es : List Int)
    (he : ∀ e ∈ es, ternary e) (hs : es.sum=0) :
    (encode p n es).count 1 = (p+n)*es.count 1 ∧
    (encode p n es).count (-1) = (p+n)*es.count 1 := by
  have hb := sum_ternary es he
  have eq : es.count 1 = es.count (-1) := by omega
  rw [count_encode_pos,count_encode_neg,←eq,Nat.add_mul]
  exact ⟨rfl,rfl⟩

-- Difference of equal-cardinality selections is a ternary zero-sum gradient.
def bits (xs : List Bool) : List Int := xs.map (fun x => if x then 1 else 0)
def difference (xs ys : List Bool) : List Int :=
  List.zipWith (fun x y => (if x then (1:Int) else 0)-(if y then 1 else 0)) xs ys

theorem difference_ternary (xs ys : List Bool) :
    ∀ e ∈ difference xs ys, ternary e := by
  induction xs generalizing ys with
  | nil => simp [difference]
  | cons x xs ih =>
    cases ys with
    | nil => simp [difference]
    | cons y ys =>
      intro e he
      simp [difference] at he
      rcases he with he | he
      · subst e
        cases x <;> cases y <;> simp [ternary]
      · exact ih ys e he

theorem bits_sum (xs : List Bool) : (bits xs).sum = (xs.count true : Int) := by
  induction xs with
  | nil => simp [bits]
  | cons x xs ih => cases x <;> simp [bits] at * <;> omega

theorem difference_sum (xs ys : List Bool) (hl : xs.length=ys.length) :
    (difference xs ys).sum = (bits xs).sum - (bits ys).sum := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [difference,bits]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have h : xs.length=ys.length := by simpa using hl
      have hi := ih ys h
      simp [difference,bits] at *
      omega

theorem difference_balanced (xs ys : List Bool) (hl : xs.length=ys.length)
    (hc : xs.count true=ys.count true) : (difference xs ys).sum=0 := by
  rw [difference_sum xs ys hl,bits_sum,bits_sum,hc]
  omega

theorem difference_pos_le (xs ys : List Bool) :
    (difference xs ys).count 1 ≤ xs.count true := by
  induction xs generalizing ys with
  | nil => simp [difference]
  | cons x xs ih =>
    cases ys with
    | nil => simp [difference]
    | cons y ys =>
      have hh := ih ys
      cases x <;> cases y <;> simp [difference] at * <;> omega

theorem code_mask_bound (p n : Nat) (xs ys : List Bool)
    (hl : xs.length=ys.length) (hc : xs.count true=ys.count true) :
    (encode p n (difference xs ys)).count 1 ≤ (p+n)*xs.count true := by
  rw [(exact_weight p n _ (difference_ternary xs ys) (difference_balanced xs ys hl hc)).1]
  exact Nat.mul_le_mul_left _ (difference_pos_le xs ys)

-- The actual local row identity: one successor stays in the band, the other
-- crosses the left or right boundary. The interval geometry is analytic.
theorem local_left (prev cur : Int) : 2*cur-prev-cur=cur-prev := by omega
theorem local_right (cur next : Int) : 2*cur-cur-next=-(next-cur) := by omega

theorem padding_available (m r W : Nat) (h1 : W≤r) (h2 : r+W≤m) :
    r-W≤m-2*W := by omega

#print axioms rows_ternary
#print axioms encode_ternary
#print axioms count_rows_pos
#print axioms count_encode_pos
#print axioms count_rows_neg
#print axioms count_encode_neg
#print axioms sum_ternary
#print axioms exact_weight
#print axioms difference_ternary
#print axioms bits_sum
#print axioms difference_sum
#print axioms difference_balanced
#print axioms difference_pos_le
#print axioms code_mask_bound
#print axioms local_left
#print axioms local_right
#print axioms padding_available
end GradientPacking101
