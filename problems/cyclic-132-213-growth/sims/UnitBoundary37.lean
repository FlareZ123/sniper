import Std
namespace UnitBoundary37

abbrev State := Nat × Nat × List Nat
private def cap (x : Nat) := min 3 x
private def mk (b d : Nat) (i : List Nat) : State := (cap b, cap d, i)
def states : List State :=
  ([1,2,3] : List Nat).flatMap fun b =>
  ([1,2,3] : List Nat).flatMap fun d =>
    [(b,d,[])] ++ ([1,2,3] : List Nat).map (fun u => (b,d,[u])) ++
      ([1,2,3] : List Nat).flatMap (fun u => ([1,2,3] : List Nat).map (fun v => (b,d,[u,v])))

def next (s : State) : List (Nat × State) :=
  let (b,d,i) := s
  let a := cap (b+d)
  let A := (d,mk a d i)
  let side := fun (p q : Nat) (j : List Nat) =>
    match j with
    | [] => [(q,mk q (p+q) []),(p,mk p p [q])]
    | [u] => [(u,mk u (p+u) [q]),(p,mk p p [u,q])]
    | u::_ => [(u,mk u (p+u) [1,q]),(p,mk p p [u,q])]
  A :: (side a b i ++ side b a i.reverse)

def values : Array Nat := #[11,26,11,9,36,24,22,25,13,12,23,12,10,8,20,8,6,27,18,16,19,10,8,17,9,7,8,19,8,6,25,17,15,18,10,8,17,8,7,3,12,4,3,22,14,13,14,7,6,13,6,4,2,9,3,2,17,11,10,11,5,4,10,4,3,2,9,3,2,15,10,9,10,5,4,9,4,3,3,10,3,3,20,13,12,13,6,5,12,5,4,2,7,3,2,15,10,9,10,5,4,9,4,3,2,7,2,2,14,9,8,9,4,3,8,3,3]

def idx (s : State) : Nat :=
  let (b,d,i) := s
  13 * (3*(b-1)+(d-1)) + (match i with | [] => 0 | [u] => u | u::v::_ => 4+3*(u-1)+(v-1))
def v (s : State) : Nat := values[idx s]!
def D : Nat := 25^3
def w (c : Nat) : Nat := 9^c * 25^(3-c)
def row (s : State) : Bool :=
  decide (1 ≤ v s ∧ v s ≤ 36 ∧ D + ((next s).map fun (c,t) => w c * v t).sum ≤ D*v s) &&
  (next s).all (fun (c,t) => decide (1 ≤ c ∧ c ≤ 3) && states.contains t)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactRows : states.length = 117 ∧ states.all row = true ∧ v (1,1,[]) + v (1,1,[1]) + v (1,1,[1,1]) = 73 := by decide

def h : Array Nat := #[0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584]
def f : Array Nat := #[1,1,1,1,1,2,3,6,10,17,29,53,88,146,246,429,720,1212,2033,3462,5836,9869]
theorem renewal : 5^22 < ((List.range 23).map fun j => h[j]! * 3^j * 5^(22-j)).sum := by decide
theorem renewalInitial :
  f[0]! = 1 ∧ (List.range 22).all (fun t => decide (f[t]! * 5^4 * 3^t ≥ 3^4 * 5^t)) = true ∧
  (List.range 21).all (fun i => let t := i+1; decide (f[t]! = ((List.range t).map fun j => h[j+1]! * f[t-j-1]!).sum)) = true := by decide

-- The coefficientwise cumulative-tail calculation, x=3/5.
-- F=(x+3*x^2)*(1+4*x^2*73)/(1-x)^2; K=2*(1+(78125/2187)*F).
theorem densityConstant :
  2 * (2187 * 25 * 25 * 4 + 78125 * (3*5+3*9) * (25+4*9*73) * 25) ≤ 79611 * (2187 * 25 * 25 * 4) := by decide

-- A generic kernel-checked max-potential induction, with actual deterministic
-- labels and a bound on each actual child provided by an abstraction.
def total {S : Type} (D : Nat) (edges : S → List (Nat × Nat × S)) : Nat → S → Nat
  | 0, _ => 1
  | n+1, s => D^(n+1) + ((edges s).map (fun (_,w,t) => w * total D edges n t)).sum

theorem sumLe {α : Type} (l : List α) (f g : α → Nat) (hh : ∀ x ∈ l, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (hh a (by simp)) (ih (fun x hx => hh x (by simp [hx])))

theorem sumScale {α : Type} (l : List α) (f : α → Nat) (c : Nat) :
    (l.map (fun x => c * f x)).sum = c * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.mul_add]

theorem maxPotential {S A : Type} (D : Nat) (edges : S → List (Nat × Nat × S))
    (rel : S → A → Prop) (V : A → Nat) (budget : A → Nat → Nat)
    (positive : ∀ a, 1 ≤ V a)
    (step : ∀ s a, rel s a → ∀ e ∈ edges s, ∃ t, rel e.2.2 t ∧ e.2.1 * V t ≤ budget a e.1)
    (rowBound : ∀ s a, rel s a → D + ((edges s).map fun e => budget a e.1).sum ≤ D * V a)
    (n : Nat) (s : S) (a : A) (ha : rel s a) : total D edges n s ≤ D^n * V a := by
  induction n generalizing s a with
  | zero => simpa [total] using positive a
  | succ n ih =>
    let es := edges s
    have H : (es.map (fun e => e.2.1 * total D edges n e.2.2)).sum ≤
        (es.map (fun e => D^n * budget a e.1)).sum := by
      apply sumLe
      intro e he
      obtain ⟨t, ht, hb⟩ := step s a ha e he
      calc
        e.2.1 * total D edges n e.2.2 ≤ e.2.1 * (D^n * V t) := Nat.mul_le_mul_left _ (ih e.2.2 t ht)
        _ = D^n * (e.2.1 * V t) := by simp [Nat.mul_left_comm]
        _ ≤ D^n * budget a e.1 := Nat.mul_le_mul_left _ hb
    rw [sumScale] at H
    change D^(n+1) + (es.map fun e => e.2.1 * total D edges n e.2.2).sum ≤ D^(n+1) * V a
    calc
      _ ≤ D^(n+1) + D^n * (es.map fun e => budget a e.1).sum := Nat.add_le_add_left H _
      _ = D^n * (D + (es.map fun e => budget a e.1).sum) := by rw [Nat.pow_succ, Nat.mul_add]
      _ ≤ D^n * (D * V a) := Nat.mul_le_mul_left _ (rowBound s a ha)
      _ = _ := by rw [Nat.pow_succ, Nat.mul_assoc]

#print axioms exactRows
#print axioms renewal
#print axioms renewalInitial
#print axioms densityConstant
#print axioms maxPotential
end UnitBoundary37
