import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-! Independent exact kernel certificates for Agent53's rank-eight point.
The base-four digits are coefficients in F4, with zeta = 2 and zeta² = zeta+1.
A K element is the integer encoding of its nine coefficients in r.
Multiplication reduces modulo r^9+r^4+1. The extension-field bridge is analytic. -/
namespace RankEight17

def add4 (a b : Fin 4) : Fin 4 := Fin.ofNat 4 (a.val ^^^ b.val)
def mul4 (a b : Fin 4) : Fin 4 :=
  match a.val, b.val with
  | 0, _ => 0 | _, 0 => 0 | 1, _ => b | _, 1 => a
  | 2, 2 => 3 | 2, 3 => 1 | 3, 2 => 1 | 3, 3 => 2 | _, _ => 0

theorem add4_comm : ∀ a b, add4 a b = add4 b a := by decide
theorem add4_assoc : ∀ a b c, add4 (add4 a b) c = add4 a (add4 b c) := by decide
theorem add4_zero : ∀ a, add4 a 0 = a := by decide
theorem add4_self : ∀ a, add4 a a = 0 := by decide
theorem mul4_comm : ∀ a b, mul4 a b = mul4 b a := by decide
theorem mul4_assoc : ∀ a b c, mul4 (mul4 a b) c = mul4 a (mul4 b c) := by decide
theorem mul4_one : ∀ a, mul4 a 1 = a := by decide
theorem mul4_zero : ∀ a, mul4 a 0 = 0 := by decide
theorem mul4_distrib : ∀ a b c, mul4 a (add4 b c) = add4 (mul4 a b) (mul4 a c) := by decide
theorem mul4_inv : ∀ a, a ≠ 0 → ∃ b, mul4 a b = 1 := by decide

def pf (a b : Fin 4) : Fin 4 := add4 (add4 (mul4 a a) (mul4 a b)) (mul4 2 (mul4 b b))
theorem pf_nonzero : ∀ a b, (a ≠ 0 ∨ b ≠ 0) → pf a b ≠ 0 := by decide

def digit (x i : Nat) : Fin 4 := Fin.ofNat 4 (x >>> (2*i))
def scale (c : Fin 4) (x : Nat) : Nat :=
  (List.range 9).foldl (fun acc i => acc ||| ((mul4 c (digit x i)).val <<< (2*i))) 0

def shift (x : Nat) : Nat :=
  let h := x >>> 16
  ((x <<< 2) &&& 262143) ^^^ h ^^^ (h <<< 8)

def mul (a b : Nat) : Nat :=
  (List.range 9).reverse.foldl (fun acc i => shift acc ^^^ scale (digit b i) a) 0

def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)

def r : Nat := 4
def zeta : Nat := 2

theorem r_relation : pow r 9 = (pow r 4 ^^^ 1) := by decide
theorem zeta_relation : mul zeta zeta ^^^ zeta ^^^ 1 = 0 := by decide

def A : Nat := 1 ^^^ pow r 6 ^^^ scale 2 (pow r 12)
def B : Nat := scale 2 (pow r 2) ^^^ pow r 4 ^^^ scale 2 (pow r 10)
def a : Nat := 203655
def b : Nat := 209209
def c : Nat := 65536

theorem exact_parameters : A = 36993 ∧ A ≠ 0 ∧ B = 2344 ∧ c = pow r 8 ∧
    mul A b = mul B c ∧ a = (mul (pow r 6) b ^^^ mul (pow r 4) c) := by decide

abbrev V := Nat × Nat

def det (v w : V) : Nat := mul v.1 w.2 ^^^ mul v.2 w.1

def vadd (v w : V) : V := (v.1 ^^^ w.1, v.2 ^^^ w.2)
def smul (k : Fin 4) (v : V) : V := (scale k v.1, scale k v.2)
def cols : List V := [(1,0),(pow r 2,a),(pow r 4,b),(pow r 6,c),(0,1)]
def lin (co : List (Fin 4)) : V := (co.zip cols).foldl (fun v (k,w) => vadd v (smul k w)) (0,0)

theorem prescribed_relations :
  det (lin [1,0,0,0,0]) (lin [0,1,0,0,0]) =
    det (lin [0,0,1,0,0]) (lin [0,0,0,1,0]) ∧
  det (lin [1,0,0,0,0]) (lin [0,0,1,0,0]) ^^^
    scale 2 (det (lin [0,1,0,0,0]) (lin [0,0,0,1,0])) ^^^
    det (lin [0,0,1,0,0]) (lin [0,0,0,1,0]) = 0 := by decide

def u : V := lin [1,0,0,3,3]
def v : V := lin [0,3,3,1,0]
def w : V := lin [0,1,3,2,1]

theorem literal_vectors : u = (12289,196611) ∧ v = (4912,71017) ∧ w = (8976,211105) := by decide

theorem splitting_fails : det u v = 8254 ∧ det u w = 133263 ∧
    det u v ≠ 0 ∧ det u v = mul r (det u w) := by decide

end RankEight17

#print axioms RankEight17.pf_nonzero
#print axioms RankEight17.exact_parameters
#print axioms RankEight17.prescribed_relations
#print axioms RankEight17.literal_vectors
#print axioms RankEight17.splitting_fails
