import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace QuaternionWitness3
-- Quaternionic entries in the ordered basis 1,i,j,k.
abbrev Q := Int × Int × Int × Int

def N : Array (Array Q) := #[
  #[(-1,0,0,0),(0,0,-1,-1),(-1,0,-1,-1)],
  #[(0,0,1,1),(-1,0,0,0),(-1,1,1,0)],
  #[(-1,0,1,1),(-1,-1,-1,0),(-1,0,0,0)]
]

def conj (a : Q) : Q := (a.1,-a.2.1,-a.2.2.1,-a.2.2.2)

def subtractI (a : Q) : Q := (a.1,a.2.1-1,a.2.2.1,a.2.2.2)

def mulBlock (a : Q) : Array (Array Int) :=
  let (r,x,y,z) := a
  #[#[r,-x,-y,-z],#[x,r,-z,y],#[y,z,r,-x],#[z,-y,x,r]]

-- Realification of N-iI (transpose=false) or N^t-iI (true).
def realify (transpose : Bool) (i j : Nat) : Int :=
  let a := if transpose then N[j/4]![i/4]! else N[i/4]![j/4]!
  let a := if i/4=j/4 then subtractI a else a
  (mulBlock a)[i%4]![j%4]!

def v : Array Int := #[1,0,0,0,0,0,1,0,0,0,0,0]

def sum12 (f : Nat → Int) : Int := (List.range 12).foldl (fun a i => a+f i) 0

def inv4 : Array (Array Int) := #[
  #[0, (-2), 1, (-2), (-3), 2, 0, 0, 0, 0, 0, (-2)],
  #[2, 0, (-2), (-1), (-2), (-3), 0, 0, 0, 0, (-2), 0],
  #[(-1), 2, 0, (-2), 0, 0, (-3), 2, 0, 2, 0, 0],
  #[2, 1, 2, 0, 0, 0, (-2), (-3), 2, 0, 0, 0],
  #[1, 0, 0, 0, 0, (-2), (-1), 0, 0, 2, 0, 0],
  #[0, 1, 0, 0, 2, 0, 0, 1, (-2), 0, 0, 0],
  #[0, 0, 1, 0, 1, 0, 0, (-2), 0, 0, 0, 2],
  #[0, 0, 0, 1, 0, (-1), 2, 0, 0, 0, (-2), 0],
  #[(-2), 2, 0, 0, 0, 0, (-2), 2, 0, 0, 0, 0],
  #[(-2), (-2), 0, 0, 0, 0, 2, 2, 0, 0, 0, 0],
  #[0, 0, (-2), 2, 2, (-2), 0, 0, 0, 0, 0, 0],
  #[0, 0, (-2), (-2), (-2), (-2), 0, 0, 0, 0, 0, 0]
]

theorem hermitian : ∀ i j : Fin 3, N[i.val]![j.val]! = conj N[j.val]![i.val]! := by decide

theorem eigenvector : ∀ i : Fin 12, sum12 (fun j => realify false i.val j * v[j]!) = 0 := by decide

theorem nonzero : v[0]! = 1 := by decide

-- A scaled inverse identity for the TRANSPOSE, tested at the same i.
-- Over R it proves nonsingularity because 4 is nonzero.
theorem inverse_certificate : ∀ i j : Fin 12,
  sum12 (fun k => inv4[i.val]![k]! * realify true k j.val) = if i=j then 4 else 0 := by decide

#print axioms hermitian
#print axioms eigenvector
#print axioms nonzero
#print axioms inverse_certificate
end QuaternionWitness3
