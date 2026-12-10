import Std

namespace TwoBasis79
abbrev F := Fin 5
abbrev I := Fin 4
abbrev D := Fin 3

-- Each uint64_t bit plane implements this Boolean computation at every lane.
structure Planes where
  a : Bool
  b : Bool
  c : Bool
  deriving DecidableEq, Repr

def bits (x : F) : Planes := ⟨x.val.testBit 0,x.val.testBit 1,x.val.testBit 2⟩
def value (p : Planes) : Nat := p.a.toNat+2*p.b.toNat+4*p.c.toNat

def planeAdd (x y : Planes) : Planes :=
  let a := xor x.a y.a
  let k := x.a && y.a
  let b0 := xor x.b y.b
  let l := (x.b && y.b) || (k && b0)
  let c0 := xor x.c y.c
  let m := (x.c && y.c) || (l && c0)
  let b := xor b0 k
  let c := xor c0 l
  let sub := m || (c && (a || b))
  let p := sub && !a
  let q := p && !b
  ⟨xor a sub,xor b p,xor (xor c sub) q⟩

def planeScale (x : Planes) (k : F) : Planes :=
  if k=0 then ⟨false,false,false⟩
  else if k=1 then x
  else if k=2 then planeAdd x x
  else if k=3 then planeAdd (planeAdd x x) x
  else
    let s1 := x.a && !x.b
    let s2 := x.b && !x.a
    let s3 := x.a && x.b
    let s4 := x.c
    ⟨s2 || s4,s2 || s3,s1⟩

theorem plane_decode : ∀ x : F, value (bits x)=x.val := by decide
theorem plane_add_exact : ∀ x y : F, planeAdd (bits x) (bits y)=bits (x+y) := by decide
theorem plane_scale_exact : ∀ x y : F, planeScale (bits x) y=bits (x*y) := by decide

def addI (i j : I) : I := ⟨(i.val ^^^ j.val) % 4, Nat.mod_lt _ (by decide)⟩
def dir (d : D) : I := ⟨d.val+1,by omega⟩
def ell (d : D) (k : I) : Bool := k != 0 && k != dir d

def pair (d : D) (s : Bool) : I × I :=
  if d=0 then if s then (2,3) else (0,1)
  else if d=1 then if s then (1,3) else (0,2)
  else if s then (1,2) else (0,3)

theorem pair_xor : ∀ d : D, ∀ s : Bool,
    addI (pair d s).1 (pair d s).2=dir d := by decide

theorem dir_self : ∀ d : D, addI (dir d) (dir d)=0 := by decide

theorem pair_cover : ∀ i j : I, i≠j → ∃ d : D, ∃ s : Bool,
    (pair d s=(i,j) ∨ pair d s=(j,i)) := by decide

theorem opposite_pair_distinct : ∀ d : D, ∀ k : I,
    (pair d (!ell d k)).1 ≠ (pair d (!ell d k)).2 ∧
    (pair d (!ell d k)).1 ≠ k ∧ (pair d (!ell d k)).2 ≠ k := by decide

theorem shift_involutive : ∀ d : D, ∀ k : I, addI (addI k (dir d)) (dir d)=k := by decide

theorem permutation_affine : ∀ a b c d : I,
    a≠b → a≠c → a≠d → b≠c → b≠d → c≠d →
    ∀ i j : I,
      let p := fun k : I => if k=0 then a else if k=1 then b else if k=2 then c else d
      p (addI i j)=addI (addI (p i) (p j)) (p 0) := by decide

theorem one_add_eq_one : ∀ x : F, 1+x=1 → x=0 := by decide

-- Z k i j = T(C_k,e_i,e_j), when A=B=(e0,e1,e2,e3).
-- G2 and the C-singleton G4 imply that Z0 is the identity matrix.
theorem identity_contraction (Z : I → I → I → F)
    (sym : ∀ k i j, Z k i j=Z k j i)
    (good : ∀ i j, Z (addI i j) i j=1)
    (four : ∀ d : D, ∀ s : Bool,
      Z (dir d) (pair d (!s)).1 (pair d (!s)).2 +
      Z 0 (pair d s).1 (pair d s).2 = 1) :
    ∀ i j, Z 0 i j=if i=j then 1 else 0 := by
  intro i j
  by_cases h : i=j
  · subst j
    have hh : addI i i=0 := by
      have h' : ∀ k : I, addI k k=0 := by decide
      exact h' i
    simpa [hh] using good i i
  · obtain ⟨d,s,hp⟩ := pair_cover i j h
    have hg := good (pair d (!s)).1 (pair d (!s)).2
    rw [pair_xor] at hg
    have hz := four d s
    rw [hg] at hz
    have hzero := one_add_eq_one _ hz
    simp only [if_neg h]
    rcases hp with hp | hp
    · simpa [hp] using hzero
    · rw [sym 0 i j]
      simpa [hp] using hzero

-- This explicit sum is T(C0,Cd,e_k) by linearity in the A basis.
def matvec (Z : I → I → F) (v : I → F) (k : I) : F :=
  Z k 0*v 0 + Z k 1*v 1 + Z k 2*v 2 + Z k 3*v 3

theorem zero_mul5 : ∀ x : F, 0*x=0 := by decide
theorem one_mul5 : ∀ x : F, 1*x=x := by decide
theorem zero_add5 : ∀ x : F, 0+x=x := by decide
theorem add_zero5 : ∀ x : F, x+0=x := by decide

theorem identity_matvec (Z : I → I → F) (v : I → F)
    (h : ∀ i j, Z i j=if i=j then 1 else 0) : ∀ k, matvec Z v k=v k := by
  intro k
  have cases : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by
    have hh : ∀ k : I, k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by decide
    exact hh k
  rcases cases with rfl | rfl | rfl | rfl <;> simp [matvec,h,zero_mul5,one_mul5,zero_add5,add_zero5]

-- Literal A-singleton G4 in the special choice s = not ell_d(k),
-- together with G1, forces the entire C_d covector against C0 to vanish.
theorem identical_rows_impossible (Z : I → I → I → F) (A3 : I → I → I → F)
    (v : I → F) (d : D)
    (sym : ∀ k i j, Z k i j=Z k j i)
    (good : ∀ i j, Z (addI i j) i j=1)
    (fourC : ∀ e : D, ∀ s : Bool,
      Z (dir e) (pair e (!s)).1 (pair e (!s)).2 +
      Z 0 (pair e s).1 (pair e s).2 = 1)
    (one : ∀ i j k, i≠j → i≠k → j≠k → A3 i j k=1)
    (fourA : ∀ k : I,
      A3 (pair d (!ell d k)).1 (pair d (!ell d k)).2 k +
      matvec (Z 0) v (addI k (dir d))=1)
    (nonzero : ∃ k, v k≠0) : False := by
  have id := identity_contraction Z sym good fourC
  obtain ⟨k,hk⟩ := nonzero
  let j := addI k (dir d)
  have distinct := opposite_pair_distinct d j
  have h1 := one _ _ _ distinct.1 distinct.2.1 distinct.2.2
  have h4 := fourA j
  rw [h1,show addI j (dir d)=k from shift_involutive d k,identity_matvec (Z 0) v id] at h4
  exact hk (one_add_eq_one _ h4)

#print axioms plane_decode
#print axioms plane_add_exact
#print axioms plane_scale_exact
#print axioms pair_xor
#print axioms pair_cover
#print axioms permutation_affine
#print axioms identity_contraction
#print axioms identity_matvec
#print axioms identical_rows_impossible
end TwoBasis79
