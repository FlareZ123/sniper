import Std

namespace MarkedTransition43

def pathCounts : Nat → Nat × Nat
  | 0 => (1, 0)
  | n+1 => let (a,b) := pathCounts n; (2*b, a+b)

theorem path_parity (n : Nat) : (pathCounts (n+1)).1 % 2 = 0 ∧
    (pathCounts (n+1)).2 % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    change (2 * (pathCounts (n+1)).2) % 2 = 0 ∧
      ((pathCounts (n+1)).1 + (pathCounts (n+1)).2) % 2 = 1
    omega

theorem path_sum_odd (n : Nat) : ((pathCounts n).1+(pathCounts n).2)%2=1 := by
  cases n with
  | zero => decide
  | succ n => have h:=path_parity n; omega

theorem mul_four (a b : Nat) (ha:a%2=0) (hb:b%2=0) : (a*b)%4=0 := by
  rw [Nat.mul_mod]
  have ha' : a%4=0 ∨ a%4=2 := by omega
  have hb' : b%4=0 ∨ b%4=2 := by omega
  rcases ha' with h|h <;> rcases hb' with k|k <;> simp [h,k]

theorem cyclic_tail_distinct (i j t : Nat) :
  ((pathCounts (i+1)).1*(pathCounts (j+1)).1*(pathCounts t).2 +
   (pathCounts (i+1)).2*(pathCounts (j+1)).2*((pathCounts t).1+(pathCounts t).2))%2=1 := by
  have hi:=path_parity i; have hj:=path_parity j
  have ht:=path_sum_odd t
  have h1 : ((pathCounts (i+1)).1*(pathCounts (j+1)).1*(pathCounts t).2)%2=0 := by
    rw [Nat.mul_mod, Nat.mul_mod ((pathCounts (i+1)).1) _, hi.1]; simp
  have h2 : ((pathCounts (i+1)).2*(pathCounts (j+1)).2*((pathCounts t).1+(pathCounts t).2))%2=1 := by
    rw [Nat.mul_mod, Nat.mul_mod ((pathCounts (i+1)).2) _, hi.2,hj.2,ht]
  omega

theorem cyclic_tail_same (i j t : Nat) :
  (((pathCounts (i+1)).1*(pathCounts (j+1)).1*(pathCounts t).1 +
   2*(pathCounts (i+1)).2*(pathCounts (j+1)).2*(pathCounts t).2)/2)%2=(pathCounts t).2%2 := by
  have hi:=path_parity i; have hj:=path_parity j
  have h1:=mul_four _ _ hi.1 hj.1
  have h2: ((pathCounts (i+1)).1*(pathCounts (j+1)).1*(pathCounts t).1)%4=0 := by
    rw [Nat.mul_mod, h1]; simp
  have h3: ((pathCounts (i+1)).2*(pathCounts (j+1)).2*(pathCounts t).2)%2=(pathCounts t).2%2 := by
    rw [Nat.mul_mod, Nat.mul_mod ((pathCounts (i+1)).2) _, hi.2,hj.2]; simp
  have h4:2*(pathCounts (i+1)).2*(pathCounts (j+1)).2*(pathCounts t).2 =
      2*((pathCounts (i+1)).2*(pathCounts (j+1)).2*(pathCounts t).2) := by
    simp [Nat.mul_assoc]
  rw [h4]; omega

def evenFour (a b c d : Fin 4) : Bool :=
  (List.finRange 4).all fun x => ([a,b,c,d].filter (· == x)).length % 2 == 0

def straight (a b c d : Fin 4) : Bool := a == b && c == d

def ordinary (a b c d : Fin 4) : Bool := a != b && ((a==c && b==d)||(a==d && b==c))

theorem local_tensor_identity : ∀ a b c d : Fin 4,
  (if ordinary a b c d then (1:Int) else 0) =
  (if evenFour a b c d then (1:Int) else 0) - (if straight a b c d then (1:Int) else 0) := by decide

#print axioms cyclic_tail_distinct
#print axioms cyclic_tail_same
#print axioms local_tensor_identity
end MarkedTransition43
