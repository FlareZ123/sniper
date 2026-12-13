import Std

/-! Core of the filtered group-algebra moment amplifier.
The ambient quotient ring is F_p[V^r]/J^(2d). Perturbations in
J^d/J^(2d) multiply to zero. This file checks the arbitrary-length
product expansion, the cyclic schedule (not an assumed count), and
the ordered filtration kernel. The group-algebra identification and
finite-group construction are established in the paired manuscript. -/
namespace FilteredMoment72

structure Algebra (R : Type) where
  zero : R
  one : R
  add : R -> R -> R
  mul : R -> R -> R
  add_assoc : forall a b c, add (add a b) c = add a (add b c)
  add_comm : forall a b, add a b = add b a
  zero_add : forall a, add zero a = a
  add_zero : forall a, add a zero = a
  one_mul : forall a, mul one a = a
  mul_one : forall a, mul a one = a
  mul_add : forall a b c, mul a (add b c) = add (mul a b) (mul a c)
  add_mul : forall a b c, mul (add a b) c = add (mul a c) (mul b c)

variable {R : Type} (A : Algebra R)

def sum : List R -> R
  | [] => A.zero
  | x :: xs => A.add x (sum xs)

def prod : List R -> R
  | [] => A.one
  | x :: xs => A.mul x (prod xs)

def nsmul : Nat -> R -> R
  | 0, _ => A.zero
  | n+1, x => A.add x (nsmul n x)

theorem sum_map_add {B : Type} (xs : List B) (f g : B -> R) :
    sum A (xs.map (fun x => A.add (f x) (g x))) =
      A.add (sum A (xs.map f)) (sum A (xs.map g)) := by
  induction xs with
  | nil => simp [sum, A.zero_add]
  | cons x xs ih =>
    simp only [List.map_cons, sum, ih]
    calc
      A.add (A.add (f x) (g x)) (A.add (sum A (xs.map f)) (sum A (xs.map g)))
          = A.add (f x) (A.add (g x) (A.add (sum A (xs.map f)) (sum A (xs.map g)))) := A.add_assoc _ _ _
      _ = A.add (f x) (A.add (A.add (g x) (sum A (xs.map f))) (sum A (xs.map g))) := by rw [A.add_assoc]
      _ = A.add (f x) (A.add (A.add (sum A (xs.map f)) (g x)) (sum A (xs.map g))) := by rw [A.add_comm (g x)]
      _ = A.add (A.add (f x) (sum A (xs.map f))) (A.add (g x) (sum A (xs.map g))) := by rw [A.add_assoc, A.add_assoc]

theorem sum_map_const {B : Type} (xs : List B) (x : R) :
    sum A (xs.map (fun _ => x)) = nsmul A xs.length x := by
  induction xs with
  | nil => rfl
  | cons b bs ih => simp [sum,nsmul,ih]

theorem sum_map_congr {B : Type} (xs : List B) (f g : B -> R)
    (h : forall x, x ∈ xs -> f x = g x) :
    sum A (xs.map f) = sum A (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,sum]
    rw [h x (by simp), ih (fun y hy => h y (List.mem_cons_of_mem _ hy))]

theorem sum_closed (W : R -> Prop) (h0 : W A.zero)
    (hadd : forall x y, W x -> W y -> W (A.add x y))
    (xs : List R) (hx : forall x, x ∈ xs -> W x) : W (sum A xs) := by
  induction xs with
  | nil => exact h0
  | cons x xs ih =>
    exact hadd _ _ (hx x (by simp)) (ih (fun y hy => hx y (List.mem_cons_of_mem _ hy)))

/-- The noncommutative product expansion in a quotient where all
products of two perturbations vanish. No commutativity of mul is used. -/
theorem square_zero_product (W : R -> Prop) (h0 : W A.zero)
    (hadd : forall x y, W x -> W y -> W (A.add x y))
    (hsq : forall x y, W x -> W y -> A.mul x y = A.zero)
    (xs : List R) (hx : forall x, x ∈ xs -> W x) :
    prod A (xs.map (fun x => A.add A.one x)) = A.add A.one (sum A xs) := by
  induction xs with
  | nil => simp [prod,sum,A.add_zero]
  | cons x xs ih =>
    have ht : forall y, y ∈ xs -> W y := fun y hy => hx y (List.mem_cons_of_mem _ hy)
    have hs := sum_closed A W h0 hadd xs ht
    simp only [List.map_cons,prod,sum,ih ht]
    rw [A.mul_add,A.add_mul,A.add_mul,A.one_mul,A.mul_one,A.one_mul,
      hsq x (sum A xs) (hx x (by simp)) hs,A.add_zero,A.add_assoc]

/-- The selected perturbation is either the block value or zero. -/
def select (r : Nat -> Bool) (i : Nat) (x : R) : R :=
  if r i then x else A.zero

def row (r : Nat -> Bool) (i : Nat) : List R -> List R
  | [] => []
  | x :: xs => select A r i x :: row r (i+1) xs

def countAt (rs : List (Nat -> Bool)) (i : Nat) : Nat :=
  match rs with
  | [] => 0
  | r :: rs => (if r i then 1 else 0) + countAt rs i

theorem selected_closed (W : R -> Prop) (h0 : W A.zero)
    (xs : List R) (hx : forall x, x ∈ xs -> W x)
    (r : Nat -> Bool) (i : Nat) : forall y, y ∈ row A r i xs -> W y := by
  induction xs generalizing i with
  | nil => simp [row]
  | cons x xs ih =>
    intro y hy
    simp only [row,List.mem_cons] at hy
    rcases hy with he | ht
    · subst y
      unfold select
      split
      · exact hx x (by simp)
      · exact h0
    · exact ih (fun z hz => hx z (List.mem_cons_of_mem _ hz)) (i+1) y ht

theorem sum_select (rs : List (Nat -> Bool)) (i : Nat) (x : R) :
    sum A (rs.map (fun r => select A r i x)) = nsmul A (countAt rs i) x := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp only [List.map_cons,sum,countAt,select] at *
    by_cases h : r i
    · simp [h,nsmul,Nat.add_comm,ih]
    · simp [h,A.zero_add,ih]

theorem sum_rows_zero (p : Nat) (rs : List (Nat -> Bool))
    (i : Nat) (xs : List R)
    (hc : forall k, k < xs.length -> countAt rs (i+k) = p)
    (hp : forall x, nsmul A p x = A.zero) :
    sum A (rs.map (fun r => sum A (row A r i xs))) = A.zero := by
  induction xs generalizing i with
  | nil =>
    simp only [row,sum]
    rw [sum_map_const]
    induction rs with
    | nil => rfl
    | cons r rs ih => simp [nsmul,A.zero_add,ih]
  | cons x xs ih =>
    simp only [row,sum]
    rw [sum_map_add]
    rw [sum_select]
    have hfirst : countAt rs i = p := by simpa using hc 0 (by simp)
    rw [hfirst,hp]
    have ht : forall k, k < xs.length -> countAt rs (i+1+k) = p := by
      intro k hk
      have hh := hc (k+1) (by simp; omega)
      have he : i+1+k = i+(k+1) := by omega
      rw [he]
      exact hh
    rw [ih (i+1) ht,A.zero_add]

/-- A square-zero product with p active copies per column has
unnormalized rotation sum equal to the number of rotations times 1. -/
theorem wreath_step (p : Nat) (W : R -> Prop)
    (h0 : W A.zero) (hadd : forall x y, W x -> W y -> W (A.add x y))
    (hsq : forall x y, W x -> W y -> A.mul x y = A.zero)
    (hp : forall x, nsmul A p x = A.zero)
    (xs : List R) (hx : forall x, x ∈ xs -> W x)
    (rs : List (Nat -> Bool)) (hc : forall k, k < xs.length -> countAt rs k = p) :
    sum A (rs.map (fun r => prod A ((row A r 0 xs).map (fun x => A.add A.one x)))) =
      nsmul A rs.length A.one := by
  rw [sum_map_congr A rs _ (fun r => A.add A.one (sum A (row A r 0 xs)))
      (fun r _ => square_zero_product A W h0 hadd hsq _ (selected_closed A W h0 xs hx r 0))]
  rw [sum_map_add,sum_map_const]
  have hc' : forall k, k < xs.length -> countAt rs (0+k) = p := by simpa using hc
  rw [sum_rows_zero A p rs 0 xs hc' hp,A.add_zero]

/-- Counts of true values in a consecutive integer interval. -/
def cnt (f : Nat -> Bool) : Nat -> Nat -> Nat
  | 0, _ => 0
  | n+1, s => (if f s then 1 else 0) + cnt f n (s+1)

theorem cnt_append (f : Nat -> Bool) (n s : Nat) :
    cnt f (n+1) s = cnt f n s + (if f (s+n) then 1 else 0) := by
  induction n generalizing s with
  | zero => simp [cnt]
  | succ n ih =>
    change (if f s then 1 else 0) + cnt f (n+1) (s+1) =
      ((if f s then 1 else 0) + cnt f n (s+1)) + (if f (s+(n+1)) then 1 else 0)
    rw [ih (s+1)]
    have he : s+1+n = s+(n+1) := by omega
    rw [he]
    omega

theorem cnt_period (f : Nat -> Bool) (r : Nat)
    (hper : forall t, f (t+r) = f t) (s : Nat) : cnt f r s = cnt f r 0 := by
  induction s with
  | zero => rfl
  | succ s ih =>
    have h1 := cnt_append f r s
    have h2 : cnt f (r+1) s = (if f s then 1 else 0) + cnt f r (s+1) := rfl
    rw [hper] at h1
    omega

theorem cnt_congr (f g : Nat -> Bool) (n s : Nat)
    (h : forall t, s <= t -> t < s+n -> f t = g t) : cnt f n s = cnt g n s := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    simp only [cnt]
    rw [h s (by omega) (by omega)]
    rw [ih (s+1) (fun t ht hu => h t (by omega) (by omega))]

theorem cnt_initial (p n : Nat) (h : p <= n) :
    cnt (fun t => decide (t < p)) n 0 = p := by
  induction n generalizing p with
  | zero =>
    have he : p=0 := by omega
    subst p
    rfl
  | succ n ih =>
    rw [cnt_append]
    simp only [Nat.zero_add]
    by_cases hp : p <= n
    · rw [ih p hp]
      simp [show ¬ n < p by omega]
    · have he : p=n+1 := by omega
      have hcnt : cnt (fun t => decide (t < p)) n 0 = n := by
        rw [cnt_congr _ (fun t => decide (t < n)) n 0
          (fun t _ ht => by simp [show t < p by omega, show t < n by omega])]
        exact ih n (Nat.le_refl n)
      rw [hcnt]
      simp [he]

/-- All r consecutive shifts contain exactly p active columns
when p<=r. This is proved for arbitrary r,p, not a finite test. -/
theorem cyclic_count (r p i : Nat) (h : p <= r) :
    cnt (fun t => decide (t % r < p)) r i = p := by
  rw [cnt_period _ r (fun t => by simp) i]
  rw [cnt_congr _ (fun t => decide (t < p)) r 0
    (fun t _ ht => by simp [Nat.mod_eq_of_lt (by omega : t < r)])]
  exact cnt_initial p r h

def rotations (r p : Nat) : Nat -> Nat -> List (Nat -> Bool)
  | 0, _ => []
  | n+1, t => (fun i => decide ((i+t) % r < p)) :: rotations r p n (t+1)

theorem rotation_count (r p n t i : Nat) :
    countAt (rotations r p n t) i = cnt (fun s => decide (s % r < p)) n (i+t) := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih =>
    simp only [rotations,countAt,cnt,ih]
    have he : i + (t+1) = i+t+1 := by omega
    rw [he]

theorem cyclic_wreath_step (p r : Nat) (hpr : p <= r) (W : R -> Prop)
    (h0 : W A.zero) (hadd : forall x y, W x -> W y -> W (A.add x y))
    (hsq : forall x y, W x -> W y -> A.mul x y = A.zero)
    (hp : forall x, nsmul A p x = A.zero)
    (xs : List R) (hx : forall x, x ∈ xs -> W x) :
    sum A ((rotations r p r 0).map (fun s => prod A ((row A s 0 xs).map (fun x => A.add A.one x)))) =
      nsmul A (rotations r p r 0).length A.one := by
  apply wreath_step A p W h0 hadd hsq hp xs hx
  intro k _
  rw [rotation_count]
  exact cyclic_count r p (k+0) hpr

/-- Ordered multiplication respects the total augmentation degree,
including arbitrary word length and noncommuting factors. -/
def degreeSum : List (Nat × R) -> Nat
  | [] => 0
  | x :: xs => x.1 + degreeSum xs

theorem ordered_filtration (I : Nat -> R -> Prop)
    (h1 : I 0 A.one)
    (hm : forall a b x y, I a x -> I b y -> I (a+b) (A.mul x y))
    (xs : List (Nat × R)) (hx : forall x, x ∈ xs -> I x.1 x.2) :
    I (degreeSum xs) (prod A (xs.map Prod.snd)) := by
  induction xs with
  | nil => exact h1
  | cons x xs ih =>
    exact hm _ _ _ _ (hx x (by simp)) (ih (fun y hy => hx y (List.mem_cons_of_mem _ hy)))

end FilteredMoment72

#print axioms FilteredMoment72.square_zero_product
#print axioms FilteredMoment72.sum_rows_zero
#print axioms FilteredMoment72.wreath_step
#print axioms FilteredMoment72.cyclic_count
#print axioms FilteredMoment72.rotation_count
#print axioms FilteredMoment72.cyclic_wreath_step
#print axioms FilteredMoment72.ordered_filtration
