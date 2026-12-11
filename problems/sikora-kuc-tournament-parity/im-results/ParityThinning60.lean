import Std

namespace ParityThinning60

/-- Number of unordered pairs in an n-point sample. -/
def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n+n

theorem pairs_add (r l : Nat) : pairs (r+l)=pairs r+pairs l+r*l := by
  induction l with
  | zero => simp [pairs]
  | succ l ih =>
    rw [Nat.add_succ, pairs, ih, pairs, Nat.mul_succ]
    omega

theorem pairs_mod4 (n : Nat) : pairs n % 2 = n % 4 / 2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [pairs]
    have h : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
    rcases h with h | h | h | h <;> omega

/-- The internal required parity sum after the residual equations have been
    imposed is feasible iff the entire tournament's parity sum is feasible. -/
theorem internal_iff_global (r l p s : Nat)
    (hs : s%2 = (l*p+pairs l)%2) :
    pairs r % 2 = (r*p+r*l+s)%2 ↔
    pairs (r+l)%2 = ((r+l)*p)%2 := by
  rw [pairs_add, Nat.add_mul]
  omega

/-- Fixing the parity of the total sample leaves exactly one feasible mod-4
    class for a prescribed common indegree parity. -/
theorem feasible_residue (n m p : Nat) (hp : p<2)
    (hpar : n%2=m%2) (hm : pairs m%2=(m*p)%2) :
    pairs n%2=(n*p)%2 ↔ n%4=m%4 := by
  rw [pairs_mod4] at hm ⊢
  have hh : p=0 ∨ p=1 := by omega
  rcases hh with rfl | rfl <;> simp_all <;> omega

/-- Weight parity and its second binary digit, expressed as Boolean
    polynomials on the actual retention bits. -/
def wt : List Bool → Nat
  | [] => 0
  | b::bs => b.toNat + wt bs

def par : List Bool → Bool
  | [] => false
  | b::bs => b ^^ par bs

def quad : List Bool → Bool
  | [] => false
  | b::bs => quad bs ^^ (b && par bs)

theorem par_weight (xs : List Bool) : (par xs).toNat = wt xs % 2 := by
  induction xs with
  | nil => decide
  | cons b bs ih =>
    cases b <;> cases h : par bs <;> simp [par,wt,h] at ih ⊢ <;> omega

theorem quad_weight (xs : List Bool) : (quad xs).toNat = pairs (wt xs)%2 := by
  induction xs with
  | nil => decide
  | cons b bs ih =>
    have hp := par_weight bs
    cases b <;> cases h : quad bs <;> cases g : par bs <;>
      simp [quad,wt,h,g, Nat.succ_add,pairs] at ih hp ⊢ <;> omega

abbrev Triple := Bool × Bool × Bool

def base (xs : List Triple) : Bool := par (xs.map (fun z => z.1))
def dirB (xs : List Triple) : Bool := par (xs.map (fun z => z.2.1))
def dirC (xs : List Triple) : Bool := par (xs.map (fun z => z.2.2))

def corner (s t : Bool) (xs : List Triple) : List Bool :=
  xs.map (fun z => z.1 ^^ (s && z.2.1) ^^ (t && z.2.2))

def xor4 (a b c d : Bool) : Bool := a ^^ b ^^ c ^^ d

theorem par_corner (s t : Bool) (xs : List Triple) :
    par (corner s t xs) = (base xs ^^ (s && dirB xs) ^^ (t && dirC xs)) := by
  induction xs with
  | nil => cases s <;> cases t <;> decide
  | cons x xs ih =>
    rcases x with ⟨a,b,c⟩
    simp only [corner,List.map_cons,par]
    change ((a ^^ (s && b) ^^ (t && c)) ^^ par (corner s t xs)) = _
    rw [ih]
    change _ = ((a ^^ base xs) ^^ (s && (b ^^ dirB xs)) ^^ (t && (c ^^ dirC xs)))
    generalize base xs = x
    generalize dirB xs = y
    generalize dirC xs = z
    cases a <;> cases b <;> cases c <;> cases s <;> cases t <;>
      cases x <;> cases y <;> cases z <;> decide

theorem xor4_distrib (a b c d e f g h : Bool) :
    xor4 (a^^e) (b^^f) (c^^g) (d^^h) = (xor4 a b c d ^^ xor4 e f g h) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    cases g <;> cases h <;> decide

/-- Mixed derivative of the weight-mod-4 quadratic form. It only depends
    on the two directions, never on the affine origin. -/
def bilinear : List Triple → Bool
  | [] => false
  | (_,b,c)::xs => bilinear xs ^^ (b && dirC xs) ^^ (c && dirB xs)

theorem quad_corner_derivative (xs : List Triple) :
    xor4 (quad (corner false false xs)) (quad (corner false true xs))
      (quad (corner true false xs)) (quad (corner true true xs)) = bilinear xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    rcases x with ⟨a,b,c⟩
    simp only [corner,List.map_cons,quad]
    change xor4
      (quad (corner false false xs) ^^ ((a ^^ (false && b) ^^ (false && c)) && par (corner false false xs)))
      (quad (corner false true xs) ^^ ((a ^^ (false && b) ^^ (true && c)) && par (corner false true xs)))
      (quad (corner true false xs) ^^ ((a ^^ (true && b) ^^ (false && c)) && par (corner true false xs)))
      (quad (corner true true xs) ^^ ((a ^^ (true && b) ^^ (true && c)) && par (corner true true xs))) = _
    rw [xor4_distrib,ih]
    simp only [par_corner,bilinear]
    generalize base xs = x
    generalize dirB xs = y
    generalize dirC xs = z
    generalize bilinear xs = v
    cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> cases z <;>
      cases v <;> decide

theorem xor4_both (a b c d : Bool) (h : xor4 a b c d=true) :
    (a=true ∨ b=true ∨ c=true ∨ d=true) ∧
    (a=false ∨ b=false ∨ c=false ∨ d=false) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [xor4]

/-- Every four-point coset of a two-dimensional direction with nonzero
    mixed derivative has at least one point of each quadratic value. -/
theorem quad_four_both (xs : List Triple) (h : bilinear xs=true) :
    (quad (corner false false xs)=true ∨ quad (corner false true xs)=true ∨
     quad (corner true false xs)=true ∨ quad (corner true true xs)=true) ∧
    (quad (corner false false xs)=false ∨ quad (corner false true xs)=false ∨
     quad (corner true false xs)=false ∨ quad (corner true true xs)=false) := by
  apply xor4_both
  rw [quad_corner_derivative,h]

#print axioms pairs_add
#print axioms pairs_mod4
#print axioms internal_iff_global
#print axioms feasible_residue
#print axioms par_weight
#print axioms quad_weight
#print axioms par_corner
#print axioms quad_corner_derivative
#print axioms quad_four_both

end ParityThinning60
