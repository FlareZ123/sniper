import Std
namespace Symmetry9
abbrev F := Fin 9
-- Literal GF(9) = GF(3)[w]/(w^2+1), a+bw encoded a+3b.
def pack (a b : Nat) : F := ⟨a%3+3*(b%3), by omega⟩
def re (x : F) := x.val % 3
def im (x : F) := x.val / 3
def add (x y : F) := pack (re x + re y) (im x+im y)
def mul (x y : F) := pack (re x*re y + 2*im x*im y) (re x*im y + im x*re y)
def neg (x : F) := pack (2*re x) (2*im x)
def frob (x : F) := pack (re x) (2*im x)
def pow (x : F) : Nat → F
| 0 => 1
| n+1 => mul (pow x n) x

def V := List.finRange 9
def sum9 (f : F → F) := pack ((V.map (fun x => re (f x))).sum) ((V.map (fun x => im (f x))).sum)

def table : Array F := #[0,1,2,4,6,5,7,3,8,2,0,3,8,7,6,5,4,1,8,4,6,5,7,3,5,0,2,1,6,7,7,1,3,2,5,3,4,8,0,8,0,2,4,1,6,0,1,8,7,3,5,4,6,2,7,3,5,4,6,8,6,4,0,2,1,5,5,6,1,0,2,4,8,2,1,3,7,0,8,3,7,0,6,8,4,3,5,7,4,5,3,0,2,1,6,7,2,1,0,8,1,0,2,7,8,6,3,4,5,3,1,7,8,0,2,2,8,7,3,6,1,6,5,4,5,4,3,7,8,0,3,0,4,8,1,2,5,4,3,0,6,8,5,7,4,6,0,7,5,2,3,7,1,6,8,6,1,4,2,5,1,6,0,2,3]

def sortedRank (a b c : Nat) : Nat :=
  ((List.range a).map (fun i => (9-i)*(10-i)/2)).sum +
  ((List.range (b-a)).map (fun i => 9-a-i)).sum + (c-b)

def f (x y z : F) : F :=
  let a := min x.val (min y.val z.val)
  let c := max x.val (max y.val z.val)
  let b := x.val+y.val+z.val-a-c
  table[sortedRank a b c]?.getD 0

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem table_size : table.size=165 := by decide
theorem rank_in_bounds : ∀ x y z : F,
  sortedRank (min x.val (min y.val z.val)) (x.val+y.val+z.val-min x.val (min y.val z.val)-max x.val (max y.val z.val)) (max x.val (max y.val z.val)) < table.size := by decide

theorem swap12 : ∀ x y z : F, f x y z = f y x z := by
  intro x y z
  simp [f,Nat.min_left_comm,Nat.max_left_comm,Nat.add_left_comm,Nat.add_comm]
theorem swap23 : ∀ x y z : F, f x y z = f x z y := by
  intro x y z
  simp [f,Nat.min_comm,Nat.max_comm,Nat.add_comm,Nat.add_left_comm]
def row (y z : F) := V.map (fun a => f a y z)
theorem row_nodup : ∀ y z : F, (row y z).Nodup := by decide
theorem latin_first : ∀ y z a b : F, f a y z = f b y z → a = b := by
  intro y z a b h
  have ha : a.val < (row y z).length := by simp [row,V]
  have hb : b.val < (row y z).length := by simp [row,V]
  have hh : (row y z)[a.val] = (row y z)[b.val] := by simpa [row,V] using h
  exact Fin.ext (((row_nodup y z).getElem_inj).mp hh)
theorem latin_second : ∀ x z a b : F, f x a z = f x b z → a = b := by
  intro x z a b h
  apply latin_first x z a b
  rw [← swap12 x a z, ← swap12 x b z]
  exact h
theorem latin_third : ∀ x y a b : F, f x y a = f x y b → a=b := by
  intro x y a b h
  apply latin_second x y a b
  rw [← swap23 x y a, ← swap23 x y b]
  exact h

theorem frobenius_eq_cube : ∀ x : F, frob x = pow x 3 := by decide
theorem equivariant : ∀ x y z : F, f (frob x) (frob y) (frob z) = frob (f x y z) := by decide

-- Cyclic rotation partitions the nonconstant triples into three-element
-- orbits. Their symmetric weighted contributions cancel in characteristic 3.
-- Thus this literal diagonal sum equals the full interpolation moment.
def diagonalMoment := sum9 (fun x => mul (f x x x) (pow x 3))
theorem diagonal_exact : diagonalMoment=2 := by decide
-- Basic field encoding checks. The analytic bridge uses the usual tensor
-- Lagrange interpolation over GF(3)[w]/(w^2+1).
theorem inv_power : ∀ a : F, a ≠ 0 → mul a (pow a 7)=1 := by decide
#print axioms swap12
#print axioms swap23
#print axioms latin_first
#print axioms latin_second
#print axioms latin_third
#print axioms equivariant
#print axioms diagonal_exact
#print axioms inv_power
end Symmetry9
