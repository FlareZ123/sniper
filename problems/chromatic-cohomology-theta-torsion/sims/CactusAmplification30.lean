import Lean

/-! Universal coefficient certificate for the m=4 cactus amplification
  X_3(2) at y, L_1(b) at z, root x capped by x^3.
  The map onto Y_3(2b)[2] is defined on all monomial generators.
  Non-scalar relations map to zero exactly, and b U relations map
  to multiples of 2b in the top grade only.  The section is -y w V;
  its 2b x^2 relation is checked by explicit relation-column identities.
  The ring/module interpretation is supplied by the accompanying proof. -/
namespace Agent30.CactusAmplification

set_option maxRecDepth 30000
set_option maxHeartbeats 0

structure Mon where
  x : Nat
  y : Nat
  z : Nat
  -- false/true respectively v/w and V/U, with births 0/1
  g : Bool
  h : Bool
  deriving DecidableEq, Repr

def box (q : Mon) : Bool := q.x < 3 && q.y < 4 && q.z < 4

def grade (q : Mon) : Nat := q.x + q.y + q.z + q.g.toNat + q.h.toNat

def shift (q : Mon) (x y z : Nat) : Mon := { q with x := q.x+x, y := q.y+y, z := q.z+z }

def coeffBase (g h : Bool) (y z : Nat) : Int :=
  match g,h,y,z with
  | false,false,1,1 => 2
  | false,false,2,0 => -2
  | true,false,1,0 => -1
  | false,false,2,1 => -2
  | false,false,3,0 => 2
  | true,false,2,0 => 1
  | false,false,1,3 => -2
  | false,false,2,2 => 2
  | false,true,1,2 => 2
  | false,true,2,1 => -2
  | _,_,_,_ => 0

def coeff (q : Mon) : Int :=
  if box q && grade q >= 2 && grade q <= 4 then coeffBase q.g q.h q.y q.z else 0

def edgeTerm (edge : Fin 3) (i : Nat) (g h : Bool) : Mon :=
  match edge.val with
  | 0 => ⟨i,3-i,0,g,h⟩
  | 1 => ⟨i,0,3-i,g,h⟩
  | _ => ⟨0,i,3-i,g,h⟩

def edgeEval (edge : Fin 3) (g h : Bool) (x y z : Nat) : Int :=
  coeff (shift (edgeTerm edge 0 g h) x y z) +
  coeff (shift (edgeTerm edge 1 g h) x y z) +
  coeff (shift (edgeTerm edge 2 g h) x y z) +
  coeff (shift (edgeTerm edge 3 g h) x y z)

-- All monomial edge relations, not merely the relation in minimal degree.
theorem edge_zero : ∀ (edge : Fin 3) (g h : Bool) (x : Fin 3) (y z : Fin 4),
    edgeEval edge g h x.val y.val z.val = 0 := by decide

-- y^3 v = 2 y^2 w and y^3 w = 0, and z U + z^2 V = 0.
theorem child_X_zero : ∀ (h : Bool) (x : Fin 3) (y z : Fin 4),
    coeff ⟨x.val,y.val+3,z.val,false,h⟩ -
      2 * coeff ⟨x.val,y.val+2,z.val,true,h⟩ = 0 := by decide

theorem child_X_cap_zero : ∀ (h : Bool) (x : Fin 3) (y z : Fin 4),
    coeff ⟨x.val,y.val+3,z.val,true,h⟩ = 0 := by decide

theorem child_L_zero : ∀ (g : Bool) (x : Fin 3) (y z : Fin 4),
    coeff ⟨x.val,y.val,z.val+1,g,true⟩ +
      coeff ⟨x.val,y.val,z.val+2,g,false⟩ = 0 := by decide

-- The only potentially nonzero images of U axes are +/-2 in grade 4.
theorem U_top_even : ∀ (g : Bool) (x : Fin 3) (y z : Fin 4),
    let q : Mon := ⟨x.val,y.val,z.val,g,true⟩
    coeff q = 0 ∨ (grade q = 4 ∧ (coeff q = 2 ∨ coeff q = -2)) := by decide

-- Arbitrary b: b U relations vanish in the free target grades, or are
-- an integral multiple of the top relation 2b.
theorem scalar_b_zero (b : Int) (g : Bool) (x : Fin 3) (y z : Fin 4) :
    let q : Mon := ⟨x.val,y.val,z.val,g,true⟩
    b * coeff q = 0 ∨ (grade q = 4 ∧ ∃ k : Int, b * coeff q = (2*b)*k) := by
  dsimp
  have h := U_top_even g x y z
  dsimp at h
  rcases h with h | ⟨d,h | h⟩
  · left; simp [h]
  · right; refine ⟨d, 1, ?_⟩; rw [h]; omega
  · right; refine ⟨d, -1, ?_⟩; rw [h]; omega

-- Multiplication by x is consistent with the grading and top cap.
theorem root_linear : ∀ (g h : Bool) (x : Fin 3) (y z : Fin 4),
    let q : Mon := ⟨x.val,y.val,z.val,g,h⟩
    coeff (shift q 1 0 0) = (if grade q < 4 then coeff q else 0) := by decide

-- The extra saturated triangle relation is in degree 5; every term and
-- every monomial multiple maps to zero. This also covers arbitrary
-- higher-degree relations in this local capped presentation.
theorem high_zero (q : Mon) (h : grade q > 4) : coeff q = 0 := by
  simp [coeff, show ¬ grade q <= 4 from by omega]

-- Explicit section on the three rooted powers.
theorem section_values : ∀ (x : Fin 3), coeff ⟨x.val,1,0,true,false⟩ = -1 := by decide

-- Literal relation-column identity for 2 x^2 y w V.
-- The z^2 V columns become b times legitimate relations using
-- z U+z^2 V and b U; no cancellation or division by b is assumed.
def basis (q row : Mon) : Int := if box q && q == row then 1 else 0

def edgeCol (edge : Fin 3) (g h : Bool) (x y z : Nat) (row : Mon) : Int :=
  basis (shift (edgeTerm edge 0 g h) x y z) row +
  basis (shift (edgeTerm edge 1 g h) x y z) row +
  basis (shift (edgeTerm edge 2 g h) x y z) row +
  basis (shift (edgeTerm edge 3 g h) x y z) row

def Xcol (h : Bool) (x y z : Nat) (row : Mon) : Int :=
  basis ⟨x,y+3,z,false,h⟩ row - 2 * basis ⟨x,y+2,z,true,h⟩ row

def Lcol (g : Bool) (x y z : Nat) (row : Mon) : Int :=
  basis ⟨x,y,z+1,g,true⟩ row + basis ⟨x,y,z+2,g,false⟩ row

def Z2col (g : Bool) (x y z : Nat) (row : Mon) : Int := basis ⟨x,y,z+2,g,false⟩ row

def Ucol (g : Bool) (x y z : Nat) (row : Mon) : Int := basis ⟨x,y,z,g,true⟩ row

def coreCol (row : Mon) : Int :=
  2 * (edgeCol 0 true false 0 0 0 row - edgeCol 2 true false 0 0 0 row) +
  edgeCol 0 false false 0 0 1 row - edgeCol 1 false false 0 1 0 row -
  edgeCol 2 false false 1 0 0 row + Xcol false 1 0 0 row - Xcol false 0 0 1 row

def tailCol (row : Mon) : Int :=
  2 * Z2col false 1 1 0 row + Z2col false 0 1 1 row +
  Z2col false 1 0 1 row + 2 * Z2col true 0 1 0 row + 2 * Z2col true 0 0 1 row

theorem double_section_column : ∀ (g h : Bool) (x : Fin 3) (y z : Fin 4),
    let row : Mon := ⟨x.val,y.val,z.val,g,h⟩
    2 * basis ⟨2,1,0,true,false⟩ row = coreCol row + tailCol row := by decide

-- The formal replacement of each tail column, universally in b.
theorem z2_replace (b : Int) (g : Bool) (x y z : Nat) (row : Mon) :
    b * Z2col g x y z row = b * Lcol g x y z row - b * Ucol g x y (z+1) row := by
  simp only [Z2col,Lcol,Ucol,Int.mul_add]
  omega

-- A fully expanded certificate in actual relation columns, for every b.
def trueTail (b : Int) (row : Mon) : Int :=
  2 * (b * Lcol false 1 1 0 row - b * Ucol false 1 1 1 row) +
  (b * Lcol false 0 1 1 row - b * Ucol false 0 1 2 row) +
  (b * Lcol false 1 0 1 row - b * Ucol false 1 0 2 row) +
  2 * (b * Lcol true 0 1 0 row - b * Ucol true 0 1 1 row) +
  2 * (b * Lcol true 0 0 1 row - b * Ucol true 0 0 2 row)

theorem section_relation (b : Int) (g h : Bool) (x : Fin 3) (y z : Fin 4) :
    let row : Mon := ⟨x.val,y.val,z.val,g,h⟩
    (2*b) * basis ⟨2,1,0,true,false⟩ row = b * coreCol row + trueTail b row := by
  dsimp
  have hc := double_section_column g h x y z
  dsimp at hc
  have hh := congrArg (fun z : Int => b*z) hc
  simp only [Int.mul_add] at hh
  have htail : b * tailCol ⟨x.val,y.val,z.val,g,h⟩ = trueTail b ⟨x.val,y.val,z.val,g,h⟩ := by
    simp only [tailCol,trueTail,Int.mul_add]
    simp only [show ∀ z : Int, b * (2*z) = 2*(b*z) from by intro z; ac_rfl]
    simp only [z2_replace]
  calc
    (2*b) * basis ⟨2,1,0,true,false⟩ ⟨x.val,y.val,z.val,g,h⟩ =
        b * (2 * basis ⟨2,1,0,true,false⟩ ⟨x.val,y.val,z.val,g,h⟩) := by ac_rfl
    _ = b * coreCol ⟨x.val,y.val,z.val,g,h⟩ + b * tailCol ⟨x.val,y.val,z.val,g,h⟩ := hh
    _ = _ := by rw [htail]

-- Independent seed extraction from a capped triangle, with integral
-- retraction to X_3(2)[1]. Target axes are v_i,w_i, i=0,1,2;
-- x^3 v = 2 w_2 and x^3 w = 0.
namespace Seed

def vterm (k : Nat) (g : Bool) (i : Fin 3) : Int :=
  if !g && k == i.val then 1 else if g && k == 3 && i.val == 2 then 2 else 0

def wterm (k : Nat) (g : Bool) (i : Fin 3) : Int :=
  if g && k == i.val then 1 else 0

def seedEval (x y z : Nat) (g : Bool) (i : Fin 3) : Int :=
  if x < 4 && y < 3 && z < 3 then
    match y,z with
    | 1,0 => vterm x g i
    | 2,0 => -vterm (x+1) g i
    | 1,1 => -wterm x g i
    | 2,1 => wterm (x+1) g i
    | 1,2 => -wterm (x+1) g i
    | _,_ => 0
  else 0

def seTerm (e : Fin 3) (k : Nat) (x y z : Nat) (g : Bool) (i : Fin 3) : Int :=
  let q := edgeTerm e k false false
  seedEval (x+q.x) (y+q.y) (z+q.z) g i

theorem seed_edges_zero : ∀ (e : Fin 3) (x : Fin 4) (y z : Fin 3) (g : Bool) (i : Fin 3),
    seTerm e 0 x.val y.val z.val g i + seTerm e 1 x.val y.val z.val g i +
    seTerm e 2 x.val y.val z.val g i + seTerm e 3 x.val y.val z.val g i = 0 := by decide

theorem seed_section : ∀ (x : Fin 4) (g : Bool) (i : Fin 3),
    seedEval x.val 1 0 g i + seedEval x.val 0 1 g i = vterm x.val g i ∧
    -seedEval x.val 1 1 g i = wterm x.val g i := by decide

def sbasis (x y z : Nat) (rx : Fin 4) (ry rz : Fin 3) : Int :=
  if x == rx.val && y == ry.val && z == rz.val then 1 else 0

def scTerm (e : Fin 3) (k : Nat) (x y z : Nat) (rx : Fin 4) (ry rz : Fin 3) : Int :=
  let q := edgeTerm e k false false
  sbasis (x+q.x) (y+q.y) (z+q.z) rx ry rz

def sc (e : Fin 3) (x y z : Nat) (rx : Fin 4) (ry rz : Fin 3) : Int :=
  scTerm e 0 x y z rx ry rz + scTerm e 1 x y z rx ry rz +
  scTerm e 2 x y z rx ry rz + scTerm e 3 x y z rx ry rz

-- x^3(y+z) = -2 x^2 yz, x^3 yz = 0, and the extra
-- saturated triangle relation x^3(y^2+yz+z^2)=0 is redundant.
theorem seed_seam : ∀ (x : Fin 4) (y z : Fin 3),
    sbasis 3 1 0 x y z + sbasis 3 0 1 x y z + 2 * sbasis 2 1 1 x y z =
    sc 0 0 0 1 x y z + sc 1 0 1 0 x y z - sc 2 1 0 0 x y z := by decide

theorem seed_kill : ∀ (x : Fin 4) (y z : Fin 3),
    sbasis 3 1 1 x y z =
    sc 1 0 1 1 x y z - sc 0 0 0 2 x y z + sc 1 0 0 2 x y z + sc 2 1 0 1 x y z := by decide

theorem seed_sat_redundant : ∀ (x : Fin 4) (y z : Fin 3),
    sbasis 3 2 0 x y z + sbasis 3 1 1 x y z + sbasis 3 0 2 x y z =
    sc 0 0 2 0 x y z + sc 1 0 1 1 x y z - sc 0 0 0 2 x y z +
    2 * sc 1 0 0 2 x y z + sc 2 1 0 1 x y z := by decide

#print axioms seed_edges_zero
#print axioms seed_section
#print axioms seed_seam
#print axioms seed_kill
#print axioms seed_sat_redundant
end Seed

-- The affine graph size, root shift, and exact exponent recurrences.
def vertexCount (k : Nat) : Nat := 9 + 11*k
def triangleVertexCount (k : Nat) : Nat := 9 + 12*k
def birthShift (k : Nat) : Nat := 8 + 10*k
def order (k : Nat) : Nat := 2^(k+1)

theorem recurrence (k : Nat) :
    vertexCount (k+1) = vertexCount k + 11 ∧
    triangleVertexCount (k+1) = triangleVertexCount k + 12 ∧
    birthShift (k+1) = birthShift k + 10 ∧ order (k+1) = 2*order k := by
  simp [vertexCount,triangleVertexCount,birthShift,order,Nat.pow_succ]
  omega

theorem inflated_order (k : Nat) : 4 * order k = 2^(k+3) := by
  calc
    4 * order k = 2^2 * 2^(k+1) := rfl
    _ = 2^(2+(k+1)) := (Nat.pow_add 2 2 (k+1)).symm
    _ = 2^(k+3) := by congr 1; omega

#print axioms inflated_order
#print axioms edge_zero
#print axioms child_X_zero
#print axioms child_X_cap_zero
#print axioms child_L_zero
#print axioms U_top_even
#print axioms scalar_b_zero
#print axioms root_linear
#print axioms high_zero
#print axioms section_values
#print axioms double_section_column
#print axioms z2_replace
#print axioms section_relation
#print axioms recurrence
end Agent30.CactusAmplification
