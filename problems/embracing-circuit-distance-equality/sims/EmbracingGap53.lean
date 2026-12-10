import Std

namespace EmbracingGap53

abbrev V := Int × Int × Int

def det (p q r : V) : Int :=
  p.1 * (q.2.1 * r.2.2 - q.2.2 * r.2.1) -
  q.1 * (p.2.1 * r.2.2 - p.2.2 * r.2.1) +
  r.1 * (p.2.1 * q.2.2 - p.2.2 * q.2.1)

def e : V := (-1, 0, 0)
def a : V := (1, 1, 0)
def b : V := (1, -1, 0)
def c : V := (1, 0, 1)
def d : V := (1, 0, -1)
def u : V := (1, 1, 1)
def v : V := (1, 2, 1)

def add (p q : V) : V := (p.1 + q.1, p.2.1 + q.2.1, p.2.2 + q.2.2)
def smul (n : Int) (p : V) : V := (n*p.1, n*p.2.1, n*p.2.2)

theorem positive_relation_X : add (smul 2 e) (add a b) = (0,0,0) := by decide
theorem positive_relation_Y : add (smul 2 e) (add c d) = (0,0,0) := by decide
theorem path_determinants :
  det a b u = -2 ∧ det a b c = -2 ∧ det a c d = 2 ∧ det c d v = 4 := by decide

-- All nonnegative integral dependencies supported on {e,a,b,c,d} have
-- the indicated two nonnegative parameters. The manuscript proves the
-- identical coordinate calculation over R; this is its integer check.
theorem integral_cone (t x y z w : Int)
    (h : add (smul t e) (add (smul x a) (add (smul y b) (add (smul z c) (smul w d)))) = (0,0,0)) :
    x = y ∧ z = w ∧ t = 2*x + 2*z := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg (fun p : V => p.2.1) h
  have h3 := congrArg (fun p : V => p.2.2) h
  simp [add, smul, e, a, b, c, d] at h1 h2 h3
  omega

def B0 : List Nat := [1,2,5]
def B1 : List Nat := [1,2,3]
def B2 : List Nat := [1,3,4]
def B3 : List Nat := [3,4,6]
def diff (p q : List Nat) : Nat := (p.filter (fun x => !(q.contains x))).length

theorem exchange_counts : diff B0 B1 = 1 ∧ diff B1 B0 = 1 ∧
  diff B1 B2 = 1 ∧ diff B2 B1 = 1 ∧ diff B2 B3 = 1 ∧ diff B3 B2 = 1 ∧
  diff B0 B3 = 3 ∧ diff B3 B0 = 3 := by decide

end EmbracingGap53
#print axioms EmbracingGap53.positive_relation_X
#print axioms EmbracingGap53.positive_relation_Y
#print axioms EmbracingGap53.path_determinants
#print axioms EmbracingGap53.integral_cone
#print axioms EmbracingGap53.exchange_counts
