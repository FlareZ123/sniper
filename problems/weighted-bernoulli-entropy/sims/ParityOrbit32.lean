import Std.Tactic

namespace ParityOrbit32

inductive Mask : Nat -> Type where
  | nil : Mask 0
  | cons : Bool -> Mask n -> Mask (n+1)

def xor : Mask n -> Mask n -> Mask n
  | .nil, .nil => .nil
  | .cons a x, .cons b y => .cons (a ^^ b) (xor x y)

def zero : (n : Nat) -> Mask n
  | 0 => .nil
  | n+1 => .cons false (zero n)

def parity : Mask n -> Bool
  | .nil => false
  | .cons a x => a ^^ parity x

def dot : Mask n -> Mask n -> Bool
  | .nil, .nil => false
  | .cons a x, .cons b y => (a && b) ^^ dot x y

def weight : Mask n -> Nat
  | .nil => 0
  | .cons a x => (if a then 1 else 0) + weight x

def sumMask : List (Mask n) -> Mask n
  | [] => zero n
  | a :: xs => xor a (sumMask xs)

def parityList : List Bool -> Bool
  | [] => false
  | a :: xs => a ^^ parityList xs

theorem parity_zero (n : Nat) : parity (zero n) = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [zero, parity, ih]

theorem dot_zero (x : Mask n) : dot (zero n) x = false := by
  induction x with
  | nil => rfl
  | cons b x ih => cases b <;> simp [zero, dot, ih]

theorem xor_parity (a b : Mask n) : parity (xor a b) = (parity a ^^ parity b) := by
  induction a with
  | nil => cases b; rfl
  | cons x a ih => cases b with
    | cons y b =>
      simp only [xor, parity, ih]
      cases x <;> cases y <;> cases parity a <;> cases parity b <;> decide

theorem xor_dot (a b x : Mask n) : dot (xor a b) x = (dot a x ^^ dot b x) := by
  induction a with
  | nil => cases b; cases x; rfl
  | cons u a ih => cases b with
    | cons v b => cases x with
      | cons w x =>
        simp only [xor, dot, ih]
        cases u <;> cases v <;> cases w <;> cases dot a x <;> cases dot b x <;> decide

theorem parity_weight (a : Mask n) : parity a = (weight a % 2 == 1) := by
  induction a with
  | nil => rfl
  | cons b a ih =>
    simp only [parity, weight, ih]
    cases b <;> simp
    have h : (weight a + 1) % 2 = 1 - weight a % 2 := by omega
    rw [Nat.add_comm, h]
    have hb : weight a % 2 < 2 := Nat.mod_lt _ (by decide)
    have he : weight a % 2 = 0 ∨ weight a % 2 = 1 := by omega
    rcases he with he | he <;> simp [he]

theorem sum_parity (xs : List (Mask n)) :
    parity (sumMask xs) = parityList (xs.map parity) := by
  induction xs with
  | nil => simp [sumMask, parityList, parity_zero]
  | cons a xs ih => simp [sumMask, parityList, xor_parity, ih]

theorem sum_dot (xs : List (Mask n)) (x : Mask n) :
    dot (sumMask xs) x = parityList (xs.map (fun a => dot a x)) := by
  induction xs with
  | nil => simp [sumMask, parityList, dot_zero]
  | cons a xs ih => simp [sumMask, parityList, xor_dot, ih]

theorem replicate_parity (b : Bool) (n : Nat) :
    parityList (List.replicate (2*n) b) = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h : 2*(n+1) = 2*n+1+1 := by omega
    rw [h]
    simp only [List.replicate_succ, parityList, ih]
    cases b <;> decide

theorem even_xor_weight (xs : List (Mask n)) (m : Nat) (b : Bool)
    (h : xs.map parity = List.replicate (2*m) b) : weight (sumMask xs) % 2 = 0 := by
  have he : parity (sumMask xs) = false := by rw [sum_parity, h, replicate_parity]
  rw [parity_weight] at he
  have hb : weight (sumMask xs) % 2 < 2 := Nat.mod_lt _ (by decide)
  have hh : weight (sumMask xs) % 2 = 0 ∨ weight (sumMask xs) % 2 = 1 := by omega
  rcases hh with hh | hh
  · exact hh
  · simp [hh] at he

#print axioms parity_zero
#print axioms dot_zero
#print axioms xor_parity
#print axioms xor_dot
#print axioms parity_weight
#print axioms sum_parity
#print axioms sum_dot
#print axioms replicate_parity
#print axioms even_xor_weight

end ParityOrbit32
