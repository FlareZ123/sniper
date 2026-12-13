import Std

namespace OrbitOrders144

inductive PTag where | A | B | C | D | E
  deriving DecidableEq, Repr
open PTag

def pValid (n r t : Nat) (x : PTag) : Prop :=
  r <= t ∧ t <= n ∧ match x with
  | A => r < t
  | B => 0 < r
  | C => t < n
  | D => 0 < r ∧ t < n
  | E => r < t

def pFit (r t : Nat) (x : PTag) (R T : Nat) (y : PTag) : Prop :=
  r <= R ∧ t <= T ∧ match x,y with
  | A,A | B,B | C,C | D,D | E,E => True
  | A,B | E,B | C,D | E,D => r < R
  | C,A | D,B | C,E | D,E => t < T
  | C,B => r < R ∧ t < T
  | _,_ => False

theorem p_refl (r t : Nat) (x : PTag) : pFit r t x r t x := by
  cases x <;> simp [pFit]

theorem p_antisymm {r t R T : Nat} {x y : PTag}
    (h : pFit r t x R T y) (g : pFit R T y r t x) : r = R ∧ t = T ∧ x = y := by
  cases x <;> cases y <;> simp [pFit] at * <;> omega

theorem p_trans {r t R T u v : Nat} {x y z : PTag}
    (h : pFit r t x R T y) (g : pFit R T y u v z) : pFit r t x u v z := by
  cases x <;> cases y <;> cases z <;> simp [pFit] at * <;> omega

inductive CTag where | I | zero | C | E
  deriving DecidableEq, Repr

def cEta (x : CTag) : Nat := match x with | .I => 0 | _ => 1

def cFit (r t : Nat) (x : CTag) (R T : Nat) (y : CTag) : Prop :=
  r <= R ∧ t <= T ∧ match x,y with
  | .I,_ | .zero,.zero | .C,.C | .E,.E => True
  | .C,.zero | .C,.E => t < T
  | .E,.zero | .E,.C => r < R
  | _,_ => False

theorem c_refl (r t : Nat) (x : CTag) : cFit r t x r t x := by
  cases x <;> simp [cFit]

theorem c_antisymm {r t R T : Nat} {x y : CTag}
    (h : cFit r t x R T y) (g : cFit R T y r t x) : r = R ∧ t = T ∧ x = y := by
  cases x <;> cases y <;> simp [cFit] at * <;> omega

theorem c_trans {r t R T u v : Nat} {x y z : CTag}
    (h : cFit r t x R T y) (g : cFit R T y u v z) : cFit r t x u v z := by
  cases x <;> cases y <;> cases z <;> simp [cFit] at * <;> omega

theorem c_rank {r t R T : Nat} {x y : CTag} (h : cFit r t x R T y) :
    r+t+cEta x <= R+T+cEta y := by
  cases x <;> cases y <;> simp [cFit,cEta] at * <;> omega

inductive QTag where | plus | minus | rad
  deriving DecidableEq, Repr

def qValid (r s : Nat) (x : QTag) : Prop := match x with
  | .plus => True
  | .minus => 0 < r
  | .rad => 0 < s

def qFit (r s : Nat) (x : QTag) (R S : Nat) (y : QTag) : Prop :=
  match x,y with
  | .rad,.rad => r + (s-S) <= R
  | .rad,_ => r + max 1 (s-S) <= R
  | _,.rad => r + (s+1-S) <= R
  | .plus,.plus | .minus,.minus => r+(s-S) <= R
  | _,_ => r+(s-S)+1 <= R

theorem q_refl (r s : Nat) (x : QTag) : qFit r s x r s x := by
  cases x <;> simp [qFit]

theorem q_antisymm {r s R S : Nat} {x y : QTag}
    (h : qFit r s x R S y) (g : qFit R S y r s x) : r = R ∧ s = S ∧ x = y := by
  cases x <;> cases y <;> simp [qFit] at * <;> omega

theorem q_trans {r s R S u v : Nat} {x y z : QTag}
    (hy : qValid R S y) (h : qFit r s x R S y) (g : qFit R S y u v z) : qFit r s x u v z := by
  cases x <;> cases y <;> cases z <;> simp [qFit,qValid] at * <;> omega

theorem q_rank {r s R S : Nat} {x y : QTag} (h : qFit r s x R S y) : 2*r+s <= 2*R+S := by
  cases x <;> cases y <;> simp [qFit] at * <;> omega

#print axioms p_refl
#print axioms p_antisymm
#print axioms p_trans
#print axioms c_refl
#print axioms c_antisymm
#print axioms c_trans
#print axioms c_rank
#print axioms q_refl
#print axioms q_antisymm
#print axioms q_trans
#print axioms q_rank
end OrbitOrders144
