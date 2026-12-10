import Std
namespace BasisPullback27
abbrev F := Fin 5
abbrev I := Fin 4
abbrev V := I → F
abbrev Cubic := I → I → I → F
abbrev Mat := I → I → F

def s4 (f : I → F) : F := f 0 + f 1 + f 2 + f 3

def ev (T : Cubic) (x y z : V) : F :=
  s4 (fun i => x i * s4 (fun j => y j * s4 (fun k => z k * T i j k)))
def basis (i : I) : V := fun j => if i=j then 1 else 0
def image (H : Mat) (x : V) : V := fun i => s4 (fun j => H i j * x j)
def Z (T : Cubic) (H : Mat) (i j k : I) : F := ev T (basis i) (image H (basis j)) (image H (basis k))

private theorem cases4 : ∀ i : I, i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide
private theorem zadd : ∀ a : F, 0+a=a := by decide
private theorem addz : ∀ a : F, a+0=a := by decide
private theorem one_mul : ∀ a : F, 1*a=a := by decide
private theorem mul_one : ∀ a : F, a*1=a := by decide
private theorem zero_mul : ∀ a : F, 0*a=0 := by decide
private theorem mul_zero : ∀ a : F, a*0=0 := by decide
private theorem mul_add : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
private theorem add_mul : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
private theorem mul_assoc : ∀ a b c : F, (a*b)*c=a*(b*c) := by decide
private theorem add_assoc : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
private theorem add_comm : ∀ a b : F, a+b=b+a := by decide

theorem image_basis (H : Mat) (i : I) : image H (basis i) = fun j => H j i := by
  funext j
  rcases cases4 i with h|h|h|h <;> subst i <;> simp [image,s4,basis,mul_one,mul_zero,zadd,addz]

theorem ev_basis_left (T : Cubic) (i : I) (y z : V) :
  ev T (basis i) y z = s4 (fun j => y j * s4 (fun k => z k * T i j k)) := by
  rcases cases4 i with h|h|h|h <;> subst i <;> simp [ev,s4,basis,one_mul,zero_mul,zadd,addz]

theorem ev_basis_two (T : Cubic) (i j : I) (x : V) :
  ev T (basis i) (basis j) x = s4 (fun k => x k*T i j k) := by
  rw [ev_basis_left]
  rcases cases4 j with h|h|h|h <;> subst j <;> simp [s4,basis,one_mul,zero_mul,zadd,addz]

theorem ev_basis_three (T : Cubic) (i j k : I) : ev T (basis i) (basis j) (basis k)=T i j k := by
  rw [ev_basis_two]
  rcases cases4 k with h|h|h|h <;> subst k <;> simp [s4,basis,one_mul,zero_mul,zadd,addz]

-- The exact pullback equation used in the 16-variable extension, valid for
-- every H, including noninjective rank-three maps.
theorem pullback_coeff (T : Cubic) (H : Mat) (v w t : I) :
    ev T (image H (basis v)) (image H (basis w)) (image H (basis t)) =
      s4 (fun i => H i v * Z T H i w t) := by
  rw [image_basis H v]
  simp only [Z,ev_basis_left]
  rfl

-- G1 on the basis row fixes the distinct-index coefficients to one. The
-- remaining pair evaluation therefore has exactly two unknown coefficients.
theorem pair_eval (T : Cubic) (i j : I) (hij : i≠j) (x : V)
    (h : ∀ k, k≠i → k≠j → T i j k=1) :
    ev T (basis i) (basis j) x =
      s4 (fun k => x k * (if k=i then T i j i else if k=j then T i j j else 1)) := by
  rw [ev_basis_two]
  congr 1
  funext k
  by_cases hi : k=i
  · subst k; simp
  by_cases hj : k=j
  · subst k; simp [hij.symm]
  simp [hi,hj,h k hi hj]

-- The packed field-addition circuit, in scalar coordinates. Checking all 25
-- input pairs is sufficient because every Boolean operation is bitwise.
structure Bits where
  a : Bool
  b : Bool
  c : Bool
  deriving DecidableEq

def pack (x : F) : Bits := ⟨x.val%2=1,(x.val/2)%2=1,(x.val/4)%2=1⟩
def badd (x y : Bits) : Bits :=
  let s := xor x.a y.a; let t := x.a && y.a
  let u := xor x.b y.b; let v := x.b && y.b
  let w := xor u t; let k := v || (u && t)
  let j := xor x.c y.c; let l := xor j k
  let h := (x.c && y.c) || (j && k)
  let ge := h || (l && (w || s)); let bor := ge && !s
  ⟨xor s ge,xor w bor,xor (xor l ge) (bor && !w)⟩

theorem packed_add_correct : ∀ x y : F, badd (pack x) (pack y)=pack (x+y) := by decide +kernel
#print axioms pullback_coeff
#print axioms pair_eval
#print axioms packed_add_correct
end BasisPullback27
