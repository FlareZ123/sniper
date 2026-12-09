import Std

namespace Width30

-- Discrete forward difference, with values in Int.
def delta : Nat -> (Nat -> Int) -> Nat -> Int
  | 0, f, x => f x
  | n+1, f, x => delta n f (x+1) - delta n f x

theorem delta_add_const (n : Nat) (c : Int) (f : Nat -> Int) (x : Nat) :
    delta (n+1) (fun y => c+f y) x = delta (n+1) f x := by
  induction n generalizing x with
  | zero => simp [delta]; omega
  | succ n ih =>
    change delta (n+1) (fun y => c+f y) (x+1) - delta (n+1) (fun y => c+f y) x =
      delta (n+1) f (x+1) - delta (n+1) f x
    rw [ih (x+1), ih x]

theorem delta_mul_var (n : Nat) (f : Nat -> Int) (x : Nat) :
    delta (n+1) (fun y => (y:Int)*f y) x =
      (x:Int)*delta (n+1) f x + (n+1:Int)*delta n f (x+1) := by
  induction n generalizing x with
  | zero =>
    simp [delta, Int.natCast_succ]
    grind
  | succ n ih =>
    change delta (n+1) (fun y => (y:Int)*f y) (x+1) -
      delta (n+1) (fun y => (y:Int)*f y) x =
      (x:Int)*(delta (n+1) f (x+1) - delta (n+1) f x) +
        (((n+1:Nat):Int)+1)*delta (n+1) f (x+1)
    rw [ih (x+1), ih x]
    have he : delta (n+1) f (x+1) = delta n f (x+1+1) - delta n f (x+1) := rfl
    rw [he]
    simp only [Int.natCast_succ]
    clear ih he
    grind

-- Horner evaluation for nonnegative integer coefficients.
def eval (cs : List Nat) (x : Nat) : Int :=
  match cs with
  | [] => 0
  | c::ds => (c:Int) + (x:Int) * eval ds x

theorem delta_zero (n x : Nat) : delta n (fun _ => 0) x = 0 := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp [delta, ih]

theorem delta_eval_nonneg (cs : List Nat) (n x : Nat) : 0 <= delta n (eval cs) x := by
  induction cs generalizing n x with
  | nil => simp only [eval, delta_zero]; omega
  | cons c cs ih =>
    cases n with
    | zero =>
      simp only [delta, eval]
      have h := ih 0 x
      change 0 <= eval cs x at h
      have hm := Int.mul_nonneg (Int.natCast_nonneg x) h
      omega
    | succ n =>
      simp only [eval, delta_add_const, delta_mul_var]
      have h1 := Int.mul_nonneg (Int.natCast_nonneg x) (ih (n+1) x)
      have h2 := Int.mul_nonneg (show (0:Int) <= (n:Int)+1 by omega) (ih n (x+1))
      omega

theorem delta_tail_congr (f g : Nat -> Int) (h : forall x, 0 < x -> f x = g x)
    (n x : Nat) (hx : 0 < x) : delta n f x = delta n g x := by
  induction n generalizing x with
  | zero => exact h x hx
  | succ n ih => simp only [delta, ih (x+1) (by omega), ih x hx]

theorem delta_at_zero (f g : Nat -> Int) (h : forall x, 0 < x -> f x = g x)
    (n : Nat) : delta n f 0 = delta n g 0 + (-1:Int)^n*(f 0-g 0) := by
  induction n with
  | zero => simp [delta]; omega
  | succ n ih =>
    simp only [delta, Nat.zero_add, delta_tail_congr f g h n 1 (by decide), ih, Int.pow_succ]
    grind

def values (f : Nat -> Int) (x len : Nat) : List Int :=
  (List.range len).map (fun i => f (x+i))

def step (xs : List Int) : List Int := List.zipWith (fun a b => b-a) xs xs.tail

theorem step_values (f : Nat -> Int) (x len : Nat) :
    step (values f x len) = values (fun y => f (y+1)-f y) x (len-1) := by
  apply List.ext_getElem
  · simp [step, values, List.length_zipWith, List.length_tail]
  · intro i h1 h2
    simp only [step, values, List.getElem_zipWith, List.getElem_tail, List.getElem_map, List.getElem_range]
    rw [Nat.add_assoc]

def tableDiff : Nat -> List Int -> List Int
  | 0, xs => xs
  | n+1, xs => step (tableDiff n xs)

theorem tableDiff_values (f : Nat -> Int) (x len n : Nat) :
    tableDiff n (values f x len) = values (delta n f) x (len-n) := by
  induction n with
  | zero => simp [tableDiff, delta]
  | succ n ih =>
    rw [tableDiff, ih, step_values]
    have he : len-n-1 = len-(n+1) := by omega
    rw [he]
    rfl

theorem tableDiff_head (f : Nat -> Int) (n : Nat) :
    (tableDiff n (values f 0 (n+1))).head! = delta n f 0 := by
  rw [tableDiff_values]
  have he : n+1-n=1 := by omega
  rw [he]
  rfl

end Width30
