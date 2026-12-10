import Std

namespace CographSolo98

-- A finite sum, over a list so no Mathlib is needed.
def total {A : Type} (xs : List A) (f : A -> Int) : Int := (xs.map f).sum

theorem total_nil {A : Type} (f : A -> Int) : total [] f = 0 := rfl

theorem total_cons {A : Type} (x : A) (xs : List A) (f : A -> Int) :
    total (x::xs) f = f x + total xs f := rfl

theorem total_add {A : Type} (xs : List A) (f g : A -> Int) :
    total xs (fun x => f x+g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total_cons, ih]
    omega

theorem total_const {A : Type} (xs : List A) (c : Int) :
    total xs (fun _ => c) = (xs.length : Int)*c := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp [total_cons, ih, Int.add_mul, Int.add_comm]

theorem total_congr {A : Type} (xs : List A) (f g : A -> Int)
    (h : forall x, f x = g x) : total xs f = total xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [total_cons,h x,ih]

theorem total_mono {A : Type} (xs : List A) (f g : A -> Int)
    (h : forall x, f x <= g x) : total xs f <= total xs g := by
  induction xs with
  | nil => exact Int.le_refl _
  | cons x xs ih => simpa only [total_cons] using Int.add_le_add (h x) ih

theorem total_swap {A B : Type} (xs : List A) (ys : List B) (f : A -> B -> Int) :
    total xs (fun x => total ys (f x)) = total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    simp only [total_nil]
    rw [total_const]
    simp
  | cons x xs ih =>
    simp only [total_cons, ih]
    rw [total_add]

-- If both sides have one representative per solo-capable component,
-- at most two opposite components can be exceptions to domination.
-- bonusA/bonusB mark chosen special reps whose state occupies a non-solo
-- opposite component, leaving at most one exception among good reps.
-- The matrix contains 1 for A->B and 0 for B->A.
theorem matrix_budget {A B : Type} (xs : List A) (ys : List B)
    (M : A -> B -> Int) (bonusA : A -> Int) (bonusB : B -> Int)
    (row : forall x, (ys.length : Int)+bonusA x <= total ys (M x)+2)
    (col : forall y, (xs.length : Int)+bonusB y <= total xs (fun x => 1-M x y)+2) :
    (xs.length : Int)*(ys.length : Int)+total xs bonusA+total ys bonusB <=
      2*(xs.length : Int)+2*(ys.length : Int) := by
  have hr := total_mono xs (fun x => (ys.length:Int)+bonusA x)
    (fun x => total ys (M x)+2) row
  have hc := total_mono ys (fun y => (xs.length:Int)+bonusB y)
    (fun y => total xs (fun x => 1-M x y)+2) col
  rw [total_add,total_const,total_add,total_const] at hr hc
  have hs : total xs (fun x => total ys (M x)) +
      total ys (fun y => total xs (fun x => 1-M x y)) = (xs.length:Int)*(ys.length:Int) := by
    rw [total_swap xs ys M, <- total_add]
    have he : forall y, total xs (fun x => M x y) + total xs (fun x => 1-M x y) = (xs.length:Int) := by
      intro y
      rw [<- total_add]
      rw [total_congr xs _ (fun _ => 1) (fun x => by omega), total_const, Int.mul_one]
    rw [total_congr ys _ (fun _ => (xs.length:Int)) he,total_const,Int.mul_comm]
  rw [Int.mul_comm (ys.length:Int) (xs.length:Int)] at hc
  rw [Int.mul_comm (xs.length:Int) 2] at hr
  rw [Int.mul_comm (ys.length:Int) 2] at hc
  omega

-- The exact numerical obstruction. p=cA-a and q=cB-b, where a,b
-- each indicate the possible single non-solo component on that side.
-- No multiplication of unbounded integers has to be decided by a
-- tactic: use elementary product monotonicity on the shifted counts.
theorem product_form (p q a b : Nat) (hp : 2 <= p) (hq : 2 <= q)
    (h : p*q+a+b <= 2*p+2*q) : (p-2)*(q-2)+a+b <= 4 := by
  have hx : p = (p-2)+2 := by omega
  have hy : q = (q-2)+2 := by omega
  have hm : p*q = (p-2)*(q-2)+2*(p-2)+2*(q-2)+4 := by
    calc
      p*q = ((p-2)+2)*((q-2)+2) := Eq.trans (congrArg (fun t => t*q) hx) (congrArg (fun t => ((p-2)+2)*t) hy)
      _ = (p-2)*(q-2)+2*(p-2)+2*(q-2)+4 := by
        simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  omega

theorem boundary46 (a b : Nat) (ha : a <= 1) (hb : b <= 1) :
    4 < (4-a-2)*(6-b-2)+a+b := by
  have haa : a=0 \/ a=1 := by omega
  have hbb : b=0 \/ b=1 := by omega
  rcases haa with rfl|rfl <;> rcases hbb with rfl|rfl <;> decide

theorem boundary55 (a b : Nat) (ha : a <= 1) (hb : b <= 1) :
    4 < (5-a-2)*(5-b-2)+a+b := by
  have haa : a=0 \/ a=1 := by omega
  have hbb : b=0 \/ b=1 := by omega
  rcases haa with rfl|rfl <;> rcases hbb with rfl|rfl <;> decide

theorem impossible_46 (m n a b p q : Nat)
    (hm : 4<=m) (hn : 6<=n) (ha : a<=1) (hb : b<=1)
    (hp : p=m-a) (hq : q=n-b) : Not (p*q+a+b<=2*p+2*q) := by
  intro h
  have pp : 2<=p := by omega
  have qq : 2<=q := by omega
  have hprod := product_form p q a b pp qq h
  have h1 : 4-a-2 <= p-2 := by omega
  have h2 : 6-b-2 <= q-2 := by omega
  have h3 := Nat.mul_le_mul h1 h2
  have h4 := boundary46 a b ha hb
  omega

theorem impossible_55 (m n a b p q : Nat)
    (hm : 5<=m) (hn : 5<=n) (ha : a<=1) (hb : b<=1)
    (hp : p=m-a) (hq : q=n-b) : Not (p*q+a+b<=2*p+2*q) := by
  intro h
  have pp : 2<=p := by omega
  have qq : 2<=q := by omega
  have hprod := product_form p q a b pp qq h
  have h1 : 5-a-2 <= p-2 := by omega
  have h2 : 5-b-2 <= q-2 := by omega
  have h3 := Nat.mul_le_mul h1 h2
  have h4 := boundary55 a b ha hb
  omega

end CographSolo98

#print axioms CographSolo98.matrix_budget
#print axioms CographSolo98.product_form
#print axioms CographSolo98.impossible_46
#print axioms CographSolo98.impossible_55
