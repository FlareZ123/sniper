import Lean
set_option warningAsError true
set_option maxHeartbeats 0
namespace BalancedTrades43

abbrev Vec (A : Type) := A → Int

def zero {A : Type} : Vec A := fun _ => 0
def add {A : Type} (x y : Vec A) : Vec A := fun i => x i + y i
def sub {A : Type} (x y : Vec A) : Vec A := fun i => x i - y i

/-- The neutral table pairs hits exactly at its assigned layer. -/
theorem neutral_layer_pair (a d s t h j : Int) :
    a-t+j*(d+s) = a-t-j*h+j*(d+s+h) := by
  simp only [Int.mul_add]
  omega

/-- A fixed neutral row determines the base step and neutral offset
    once its subset and increment sums are known. -/
theorem neutral_preimage (a d a0 a0' d0 d0' s t : Int)
    (hd : d = d0+s) (hd' : d = d0'+s)
    (ha : a = a0-t) (ha' : a = a0'-t) : d0=d0' ∧ a0=a0' := by
  constructor <;> omega

/-- Opposite neutral parity is exchanged without altering the point difference. -/
theorem paired_point_difference {A : Type} (pE pO nE nO : Vec A)
    (hn : nE=nO) : sub (add pE nO) (add pO nE) = sub pE pO := by
  subst nO
  funext i
  simp only [sub, add]
  omega

/-- Each state's modulus vector is the same sum of both cube parities. -/
theorem paired_modulus_equality {A : Type} (pE pO nE nO : Vec A)
    (he : pE=nE) (ho : pO=nO) : add pE nO = add pO nE := by
  subst nE
  subst nO
  funext i
  simp [add, Int.add_comm]

/-- Recursive point absorption cancels all unmatched child targets. -/
theorem absorb_child_targets {A : Type} (pE pO E O x baseE baseO : Vec A)
    (h : sub pE pO = add x (sub E O)) :
    sub (add (add pE baseE) (add baseO O))
        (add (add pO (add baseE E)) baseO) = x := by
  funext i
  have hi := congrFun h i
  simp only [sub,add] at hi ⊢
  omega

/-- The two states of a modulus absorber cover the same points:
    each child plus state adds exactly the corresponding row point. -/
theorem modulus_absorber_points {A : Type} (plus minus row : Vec A)
    (h : sub plus minus=row) : add minus row=plus := by
  funext i
  have hi := congrFun h i
  simp only [sub,add] at hi ⊢
  omega

/-- The same children preserve their modulus vector, so adding the row
    inserts exactly the one missing modulus. -/
theorem modulus_absorber_moduli {A : Type} (plus minus d : Vec A)
    (h : plus=minus) : sub (add minus d) plus=d := by
  subst plus
  funext i
  simp only [sub,add]
  omega

/-- Abstract joint right inverse from a modulus-balanced point inverse
    and a right inverse to the modulus marginal. -/
theorem joint_inverse {P M R : Type}
    (V : Vec R → Vec P) (D : Vec R → Vec M)
    (B : Vec P → Vec R) (Q : Vec M → Vec R)
    (vadd : ∀ a b, V (add a b)=add (V a) (V b))
    (dadd : ∀ a b, D (add a b)=add (D a) (D b))
    (vb : ∀ g, V (B g)=g) (db : ∀ g, D (B g)=zero)
    (dq : ∀ h, D (Q h)=h)
    (g : Vec P) (h : Vec M) :
    let z := add (Q h) (B (sub g (V (Q h))))
    V z=g ∧ D z=h := by
  dsimp only
  rw [vadd, dadd, vb, db, dq]
  constructor <;> funext i <;> simp only [add,sub,zero] <;> omega

end BalancedTrades43
#print axioms BalancedTrades43.neutral_layer_pair
#print axioms BalancedTrades43.neutral_preimage
#print axioms BalancedTrades43.paired_point_difference
#print axioms BalancedTrades43.paired_modulus_equality
#print axioms BalancedTrades43.absorb_child_targets
#print axioms BalancedTrades43.modulus_absorber_points
#print axioms BalancedTrades43.modulus_absorber_moduli
#print axioms BalancedTrades43.joint_inverse
