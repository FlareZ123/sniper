import Std

namespace Agent10OrderedSwitch

def bx (a b : Bool) : Bool := if a then !b else b

theorem bx_assoc (a b c : Bool) : bx (bx a b) c = bx a (bx b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem bx_comm (a b : Bool) : bx a b = bx b a := by
  cases a <;> cases b <;> decide

def phaseAfter (p : Bool) : Nat → Bool
  | 0 => p
  | n+1 => !(phaseAfter p n)

theorem phaseAfter_flip (p : Bool) (n : Nat) :
    phaseAfter (!p) n = !(phaseAfter p n) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [phaseAfter, ih]

def alt : Bool → List Bool → Bool
  | _, [] => true
  | p, b :: bs => (b == p) && alt (!p) bs

theorem alt_append (p : Bool) (xs ys : List Bool) :
    alt p (xs ++ ys) = (alt p xs && alt (phaseAfter p xs.length) ys) := by
  induction xs generalizing p with
  | nil => simp [alt, phaseAfter]
  | cons x xs ih =>
    simp [alt, ih, phaseAfter, phaseAfter_flip, Bool.and_assoc]

theorem alt_valid_pair (p : Bool) (ys : List Bool) :
    alt p (p :: (!p) :: ys) = alt p ys := by
  simp [alt]

theorem insert_adjacent_pair (p : Bool) (xs ys : List Bool) :
    alt p (xs ++ [phaseAfter p xs.length, !(phaseAfter p xs.length)] ++ ys)
      = alt p (xs ++ ys) := by
  rw [List.append_assoc, alt_append p xs _, alt_append p xs ys]
  exact congrArg (fun z => alt p xs && z) (alt_valid_pair (phaseAfter p xs.length) ys)

def sumBits {α : Type} (f : α → Bool) : List α → Bool
  | [] => false
  | x :: xs => bx (f x) (sumBits f xs)

theorem sumBits_append {α : Type} (f : α → Bool) (xs ys : List α) :
    sumBits f (xs ++ ys) = bx (sumBits f xs) (sumBits f ys) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumBits, ih, bx_assoc]

def chosenPair {α : Type} (b : Bool) (x z : α) : List α :=
  if b then [x,z] else []

theorem pair_syndrome {α : Type} (f : α → Bool) (b : Bool) (x z : α) :
    sumBits f (chosenPair b x z) = (b && bx (f x) (f z)) := by
  cases b <;> simp [chosenPair, sumBits, bx]

def chosenPairs {α : Type} : List (Bool × α × α) → List α
  | [] => []
  | (b,x,z) :: ps => chosenPair b x z ++ chosenPairs ps

theorem affine_syndromes {α : Type} (f : α → Bool)
    (ps : List (Bool × α × α)) :
    sumBits f (chosenPairs ps) =
      sumBits (fun t => t.1 && bx (f t.2.1) (f t.2.2)) ps := by
  induction ps with
  | nil => rfl
  | cons t ts ih =>
    rcases t with ⟨b,x,z⟩
    simp [chosenPairs, sumBits_append, pair_syndrome, ih, sumBits]

theorem sumBits_exclude_self {α : Type} (f : α → Bool)
    (xs ys : List α) (x : α) :
    sumBits f (xs ++ ys) = bx (sumBits f (xs ++ x :: ys)) (f x) := by
  simp only [sumBits_append, sumBits]
  generalize sumBits f xs = a
  generalize sumBits f ys = b
  generalize f x = c
  cases a <;> cases b <;> cases c <;> decide

def featureSum {G : Type} (zero : G) (plus : G → G → G) : List G → G
  | [] => zero
  | x :: xs => plus x (featureSum zero plus xs)

theorem bilinear_eval_sum {G : Type} (zero : G) (plus : G → G → G)
    (f : G → Bool) (h0 : f zero = false)
    (hadd : ∀ a b, f (plus a b) = bx (f a) (f b)) (xs : List G) :
    f (featureSum zero plus xs) = sumBits f xs := by
  induction xs with
  | nil => exact h0
  | cons x xs ih => simp [featureSum, sumBits, hadd, ih]

theorem bilinear_excluding_self {G : Type} (zero : G) (plus : G → G → G)
    (f : G → Bool) (h0 : f zero = false)
    (hadd : ∀ a b, f (plus a b) = bx (f a) (f b))
    (xs ys : List G) (x : G) :
    sumBits f (xs ++ ys) = bx (f (featureSum zero plus (xs ++ x :: ys))) (f x) := by
  rw [bilinear_eval_sum zero plus f h0 hadd]
  exact sumBits_exclude_self f xs ys x

theorem common_parity_from_total (h c : Nat) (hc : c < 2)
    (hs : ((2*h+1)*c)%2 = ((2*h+1)*h)%2) : c = h%2 := by
  have hodd : (2*h+1)%2 = 1 := by omega
  have hm (x : Nat) : ((2*h+1)*x)%2 = x%2 := by
    calc
      ((2*h+1)*x)%2 = (((2*h+1)%2)*(x%2))%2 := Nat.mul_mod _ _ _
      _ = x%2 := by rw [hodd]; simp
  rw [hm c, hm h] at hs
  omega

theorem support_hitting_arithmetic (h j c t c' : Nat) (hj : j ≤ h)
    (hc : c < 2) (ht : t < 2) (hc' : c' < 2)
    (hOld : ((2*h+1)*c)%2 = ((2*h+1)*h)%2)
    (hNew : ((2*(h-j)+1)*c')%2 = ((2*(h-j)+1)*(h-j))%2)
    (hRel : c' = (c+t)%2) : t = j%2 := by
  have a := common_parity_from_total h c hc hOld
  have b := common_parity_from_total (h-j) c' hc' hNew
  omega

#print axioms insert_adjacent_pair
#print axioms affine_syndromes
#print axioms bilinear_excluding_self
#print axioms support_hitting_arithmetic

end Agent10OrderedSwitch
