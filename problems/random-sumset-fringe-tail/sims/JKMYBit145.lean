import Lean

/-! Supporting exact polynomial identities for the finite-moment review.
The algorithmic and graph arguments are analytic. -/
namespace JKMYBit145

structure Quad (u v : Int) where
  a : Int
  b : Int
  deriving DecidableEq

def mul {u v : Int} (x y : Quad u v) : Quad u v :=
  ⟨x.a*y.a+u*v*x.b*y.b, x.a*y.b+x.b*y.a+v*x.b*y.b⟩

def conj {u v : Int} (x : Quad u v) : Quad u v :=
  ⟨x.a+v*x.b, -x.b⟩

def norm {u v : Int} (x : Quad u v) : Int :=
  x.a*x.a+v*x.a*x.b-u*v*x.b*x.b

theorem conjugate_product {u v : Int} (x : Quad u v) :
    mul x (conj x) = ⟨norm x,0⟩ := by
  cases x
  simp [mul,conj,norm]
  constructor <;> grind

theorem multiplicative_norm {u v : Int} (x y : Quad u v) :
    norm (mul x y) = norm x * norm y := by
  cases x
  cases y
  simp [norm,mul]
  grind

theorem conjugate_norm {u v : Int} (x : Quad u v) :
    norm (conj x) = norm x := by
  cases x
  simp [norm,conj]
  grind

theorem norm_root {u v : Int} : norm (⟨0,1⟩ : Quad u v) = -u*v := by
  simp [norm]
  grind

theorem norm_one_minus_root {u v : Int} (w : Int) (hw : w=u+v) :
    norm (⟨w,-1⟩ : Quad u v) = u*u := by
  simp [norm,hw]
  grind

theorem norm_one_plus_root {u v : Int} (w : Int) (hw : w=u+v) :
    norm (⟨w,1⟩ : Quad u v) = w*w+v*v := by
  simp [norm,hw]
  grind

/-- Homogeneous geometric polynomial, without any division. -/
def H (x z : Int) : Nat → Int
  | 0 => 1
  | n+1 => x * H x z n + z^(n+1)

theorem geometric_cross (x z : Int) (n : Nat) :
    (x-z)*H x z n = x^(n+1)-z^(n+1) := by
  induction n with
  | zero => simp [H,Int.pow_one]
  | succ n ih =>
    simp only [H, Int.pow_succ]
    grind

theorem geometric_equal (x : Int) (n : Nat) :
    H x x n = (Int.ofNat n+1)*x^n := by
  induction n with
  | zero => simp [H]
  | succ n ih =>
    simp only [H, ih, Int.ofNat_eq_natCast, Int.natCast_succ, Int.pow_succ]
    grind

def G (r : Int) : Nat → Int
  | 0 => 0
  | n+1 => G r n+r^n

def T (r : Int) : Nat → Int
  | 0 => 0
  | n+1 => T r n+Int.ofNat n*r^n

theorem geometric_concat (r : Int) (a b : Nat) :
    G r (a+b)=G r a+r^a*G r b := by
  induction b with
  | zero => simp [G]
  | succ b ih =>
    simp only [G]
    grind

theorem weighted_concat (r : Int) (a b : Nat) :
    T r (a+b)=T r a+r^a*(T r b+Int.ofNat a*G r b) := by
  induction b with
  | zero => simp [T,G]
  | succ b ih =>
    simp only [T, G]
    grind

#print axioms conjugate_product
#print axioms multiplicative_norm
#print axioms conjugate_norm
#print axioms norm_root
#print axioms norm_one_minus_root
#print axioms norm_one_plus_root
#print axioms geometric_cross
#print axioms geometric_equal
#print axioms geometric_concat
#print axioms weighted_concat

end JKMYBit145
