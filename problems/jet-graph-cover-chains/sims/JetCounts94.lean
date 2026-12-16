import Std

/-! Exact all-length counting of weak chains by strict chains. An arbitrary
finite successor list models the strict upper elements of each poset element.
No bound on chain length or number of elements. -/
namespace JetCounts94

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, r+1 => choose n r + choose n (r+1)

def sumTo (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumTo f n + f n

theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl

theorem choose_above (n r : Nat) (h : n < r) : choose n r = 0 := by
  induction n generalizing r with
  | zero => cases r <;> simp [choose] at *
  | succ n ih =>
    cases r with
    | zero => omega
    | succ r => simp [choose,ih r (by omega),ih (r+1) (by omega)]

theorem sum_shift (f : Nat → Nat) (n : Nat) :
    sumTo f (n+1) = f 0 + sumTo (fun r => f (r+1)) n := by
  induction n with
  | zero => simp [sumTo]
  | succ n ih => simp only [sumTo] at ih ⊢; omega

theorem sum_add (f g : Nat → Nat) (n : Nat) :
    sumTo (fun r => f r + g r) n = sumTo f n + sumTo g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumTo,ih]; omega

theorem sum_mul (a : Nat) (f : Nat → Nat) (n : Nat) :
    sumTo (fun r => a * f r) n = a * sumTo f n := by
  induction n with
  | zero => simp [sumTo]
  | succ n ih => simp only [sumTo,ih,Nat.mul_add]

def binSum (n : Nat) (f : Nat → Nat) : Nat := sumTo (fun r => choose n r * f r) (n+1)

theorem binSum_zero (f : Nat → Nat) : binSum 0 f = f 0 := by simp [binSum,sumTo,choose]

theorem binSum_succ (n : Nat) (f : Nat → Nat) :
    binSum (n+1) f = binSum n f + binSum n (fun r => f (r+1)) := by
  unfold binSum
  rw [sum_shift (fun r => choose (n+1) r * f r) (n+1)]
  simp only [choose,Nat.add_mul,Nat.one_mul,sum_add]
  have he : sumTo (fun r => choose n (r+1) * f (r+1)) (n+1) =
      sumTo (fun r => choose n (r+1) * f (r+1)) n := by
    rw [sumTo,choose_above n (n+1) (by omega)]; simp
  rw [he,sum_shift (fun r => choose n r * f r) n,choose_zero,Nat.one_mul]
  omega

theorem sumTo_list {A : Type} (L : List A) (g : Nat → A → Nat) (n : Nat) :
    sumTo (fun r => (L.map (g r)).sum) n = (L.map (fun b => sumTo (fun r => g r b) n)).sum := by
  induction L with
  | nil => induction n <;> simp_all [sumTo]
  | cons a L ih => simp only [List.map_cons,List.sum_cons,sum_add,ih]

theorem binSum_list {A : Type} (L : List A) (f : Nat → A → Nat) (n : Nat) :
    binSum n (fun r => (L.map (f r)).sum) = (L.map (fun b => binSum n (fun r => f r b))).sum := by
  unfold binSum
  have h : ∀ r : Nat, choose n r * (L.map (f r)).sum = (L.map (fun b => choose n r * f r b)).sum := by
    intro r
    induction L with
    | nil => simp
    | cons a L ih => simp [Nat.mul_add,ih]
  have hf : (fun r => choose n r * (L.map (f r)).sum) = fun r => (L.map (fun b => choose n r * f r b)).sum := funext h
  rw [hf,sumTo_list]

variable {A : Type} (succs : A → List A) (terminal : A → Bool)

-- A path lists the actual elements at each of its m positions. The initial
-- vertex a is virtual, and terminal is a predicate on the last position.
def strictPaths : Nat → A → List (List A)
  | 0, a => if terminal a then [[]] else []
  | m+1, a => (succs a).flatMap (fun b => (strictPaths m b).map (List.cons b))

def weakPaths : Nat → A → List (List A)
  | 0, a => if terminal a then [[]] else []
  | m+1, a => (weakPaths m a).map (List.cons a) ++
      (succs a).flatMap (fun b => (weakPaths m b).map (List.cons b))

theorem paths_binomial (m : Nat) (a : A) :
    (weakPaths succs terminal m a).length =
      binSum m (fun r => (strictPaths succs terminal r a).length) := by
  induction m generalizing a with
  | zero => simp [binSum_zero,weakPaths,strictPaths]
  | succ m ih =>
    rw [weakPaths,List.length_append,List.length_map,List.length_flatMap,ih,binSum_succ]
    have he : (fun r => (strictPaths succs terminal (r+1) a).length) =
        fun r => ((succs a).map (fun b => (strictPaths succs terminal r b).length)).sum := by
      funext r
      simp [strictPaths,List.length_flatMap]
    rw [he,binSum_list]
    simp [ih]

#print axioms choose_above
#print axioms binSum_succ
#print axioms paths_binomial

end JetCounts94
