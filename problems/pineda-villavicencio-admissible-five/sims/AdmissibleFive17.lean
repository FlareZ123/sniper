import Std

/- Literal homogeneous integer certificate for the rational five-polytope
   x_i >= 0, sum x_i = 3, x_i+x_j <= 2,
   2*(x_2+2*x_3+100*x_4+101*x_5+102*x_6) >= 103.
   Indices 0,...,5. The first entry of each vector is its positive denominator.
   The accompanying mathematical proof supplies the vertex-list completeness,
   the geometric interpretation of the face masks and the support-rigidity lemma.
   No floating-point arithmetic, native_decide, or extra axiom is used. -/
namespace AdmissibleFive17
abbrev Row := List Int

def inds : List Nat := List.range 6
def choices (n k : Nat) : List (List Nat) :=
  match n with
  | 0 => if k == 0 then [[]] else []
  | n+1 => if k == 0 then [[]] else
      choices n k ++ (choices n (k-1)).map (fun s => s ++ [n])

def u (T : List Nat) : Row := 1 :: inds.map (fun i => if T.contains i then 1 else 0)
def v (i : Nat) (J : List Nat) : Row :=
  let r : Int := Int.ofNat J.length
  (r-1) :: inds.map (fun j => if i == j then 2*r-3 else if J.contains j then 1 else 0)
def oldVerts : List Row :=
  (choices 6 3).map u ++ inds.flatMap (fun i => [3,4,5].flatMap (fun r =>
    ((choices 6 r).filter (fun J => !(J.contains i))).map (v i)))
def center : Row := u [0,1,2]
def neighbors : List Row := [0,1,2].flatMap (fun i => [3,4,5].map (fun j =>
  v i (([0,1,2].filter (· != i)) ++ [j])))
def lin (x : Row) : Int := (List.zipWith (· * ·) [0,0,1,2,100,101,102] x).sum
def cut (x : Row) : Int := 2*lin x - 103*x.headD 0

def newVertex (w : Row) : Row :=
  let a := lin w
  (2*(a-6)) :: List.zipWith (fun b c => 2*(a-103)*b + 97*c) center.tail w.tail

def verts : List Row := oldVerts.filter (fun x => cut x >= 0) ++
  (neighbors.filter (fun x => cut x > 0)).map newVertex

def dot (a x : Row) : Int := (List.zipWith (· * ·) a x).sum

def sumForm : Row := [-3,1,1,1,1,1,1]
def coordForm (i : Nat) : Row := 0 :: inds.map (fun j => if i == j then 1 else 0)
def pairForm (i j : Nat) : Row := 2 :: inds.map (fun k => if i == k || j == k then -1 else 0)
def cutForm : Row := [-103,0,2,4,200,202,204]
def forms : List Row := inds.map coordForm ++
  (choices 6 2).map (fun s => pairForm (s.getD 0 0) (s.getD 1 0)) ++ [cutForm]
def feasible (x : Row) : Bool := x.length == 7 && x.headD 0 > 0 && dot sumForm x == 0 &&
  forms.all (fun a => dot a x >= 0)

def samePt (x y : Row) : Bool :=
  (List.zipWith (fun a b => a*y.headD 0 == b*x.headD 0) x.tail y.tail).all id

def distinct : List Row → Bool
  | [] => true
  | x::xs => !(xs.any (samePt x)) && distinct xs


set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedVariables false
def literalVerts : List Row := [[1, 1, 1, 0, 1, 0, 0], [1, 1, 0, 1, 1, 0, 0], [1, 0, 1, 1, 1, 0, 0], [1, 1, 1, 0, 0, 1, 0], [1, 1, 0, 1, 0, 1, 0], [1, 0, 1, 1, 0, 1, 0], [1, 1, 0, 0, 1, 1, 0], [1, 0, 1, 0, 1, 1, 0], [1, 0, 0, 1, 1, 1, 0], [1, 1, 1, 0, 0, 0, 1], [1, 1, 0, 1, 0, 0, 1], [1, 0, 1, 1, 0, 0, 1], [1, 1, 0, 0, 1, 0, 1], [1, 0, 1, 0, 1, 0, 1], [1, 0, 0, 1, 1, 0, 1], [1, 1, 0, 0, 0, 1, 1], [1, 0, 1, 0, 0, 1, 1], [1, 0, 0, 1, 0, 1, 1], [1, 0, 0, 0, 1, 1, 1], [2, 3, 1, 1, 1, 0, 0], [2, 3, 1, 1, 0, 1, 0], [2, 3, 1, 0, 1, 1, 0], [2, 3, 0, 1, 1, 1, 0], [2, 3, 1, 1, 0, 0, 1], [2, 3, 1, 0, 1, 0, 1], [2, 3, 0, 1, 1, 0, 1], [2, 3, 1, 0, 0, 1, 1], [2, 3, 0, 1, 0, 1, 1], [2, 3, 0, 0, 1, 1, 1], [3, 5, 1, 1, 1, 1, 0], [3, 5, 1, 1, 1, 0, 1], [3, 5, 1, 1, 0, 1, 1], [3, 5, 1, 0, 1, 1, 1], [3, 5, 0, 1, 1, 1, 1], [4, 7, 1, 1, 1, 1, 1], [2, 1, 3, 1, 1, 0, 0], [2, 1, 3, 1, 0, 1, 0], [2, 1, 3, 0, 1, 1, 0], [2, 0, 3, 1, 1, 1, 0], [2, 1, 3, 1, 0, 0, 1], [2, 1, 3, 0, 1, 0, 1], [2, 0, 3, 1, 1, 0, 1], [2, 1, 3, 0, 0, 1, 1], [2, 0, 3, 1, 0, 1, 1], [2, 0, 3, 0, 1, 1, 1], [3, 1, 5, 1, 1, 1, 0], [3, 1, 5, 1, 1, 0, 1], [3, 1, 5, 1, 0, 1, 1], [3, 1, 5, 0, 1, 1, 1], [3, 0, 5, 1, 1, 1, 1], [4, 1, 7, 1, 1, 1, 1], [2, 1, 1, 3, 1, 0, 0], [2, 1, 1, 3, 0, 1, 0], [2, 1, 0, 3, 1, 1, 0], [2, 0, 1, 3, 1, 1, 0], [2, 1, 1, 3, 0, 0, 1], [2, 1, 0, 3, 1, 0, 1], [2, 0, 1, 3, 1, 0, 1], [2, 1, 0, 3, 0, 1, 1], [2, 0, 1, 3, 0, 1, 1], [2, 0, 0, 3, 1, 1, 1], [3, 1, 1, 5, 1, 1, 0], [3, 1, 1, 5, 1, 0, 1], [3, 1, 1, 5, 0, 1, 1], [3, 1, 0, 5, 1, 1, 1], [3, 0, 1, 5, 1, 1, 1], [4, 1, 1, 7, 1, 1, 1], [2, 1, 1, 1, 3, 0, 0], [2, 1, 1, 0, 3, 1, 0], [2, 1, 0, 1, 3, 1, 0], [2, 0, 1, 1, 3, 1, 0], [2, 1, 1, 0, 3, 0, 1], [2, 1, 0, 1, 3, 0, 1], [2, 0, 1, 1, 3, 0, 1], [2, 1, 0, 0, 3, 1, 1], [2, 0, 1, 0, 3, 1, 1], [2, 0, 0, 1, 3, 1, 1], [3, 1, 1, 1, 5, 1, 0], [3, 1, 1, 1, 5, 0, 1], [3, 1, 1, 0, 5, 1, 1], [3, 1, 0, 1, 5, 1, 1], [3, 0, 1, 1, 5, 1, 1], [4, 1, 1, 1, 7, 1, 1], [2, 1, 1, 1, 0, 3, 0], [2, 1, 1, 0, 1, 3, 0], [2, 1, 0, 1, 1, 3, 0], [2, 0, 1, 1, 1, 3, 0], [2, 1, 1, 0, 0, 3, 1], [2, 1, 0, 1, 0, 3, 1], [2, 0, 1, 1, 0, 3, 1], [2, 1, 0, 0, 1, 3, 1], [2, 0, 1, 0, 1, 3, 1], [2, 0, 0, 1, 1, 3, 1], [3, 1, 1, 1, 1, 5, 0], [3, 1, 1, 1, 0, 5, 1], [3, 1, 1, 0, 1, 5, 1], [3, 1, 0, 1, 1, 5, 1], [3, 0, 1, 1, 1, 5, 1], [4, 1, 1, 1, 1, 7, 1], [2, 1, 1, 1, 0, 0, 3], [2, 1, 1, 0, 1, 0, 3], [2, 1, 0, 1, 1, 0, 3], [2, 0, 1, 1, 1, 0, 3], [2, 1, 1, 0, 0, 1, 3], [2, 1, 0, 1, 0, 1, 3], [2, 0, 1, 1, 0, 1, 3], [2, 1, 0, 0, 1, 1, 3], [2, 0, 1, 0, 1, 1, 3], [2, 0, 0, 1, 1, 1, 3], [3, 1, 1, 1, 1, 0, 5], [3, 1, 1, 1, 0, 1, 5], [3, 1, 1, 0, 1, 1, 5], [3, 1, 0, 1, 1, 1, 5], [3, 0, 1, 1, 1, 1, 5], [4, 1, 1, 1, 1, 1, 7], [196, 293, 99, 99, 0, 97, 0], [198, 295, 101, 101, 0, 0, 97], [198, 101, 295, 101, 97, 0, 0], [200, 103, 297, 103, 0, 97, 0], [202, 105, 299, 105, 0, 0, 97], [202, 105, 105, 299, 97, 0, 0], [204, 107, 107, 301, 0, 97, 0], [206, 109, 109, 303, 0, 0, 97]]
theorem literal_vertices : verts = literalVerts := by decide
theorem count_vertices : verts.length = 123 := by rw [literal_vertices]; decide
theorem old_size : oldVerts.length = 116 := by decide
theorem removed_unique : oldVerts.filter (fun x => cut x < 0) = [center] := by decide
theorem boundary_unique : oldVerts.filter (fun x => cut x == 0) = [v 0 [1,2,3]] := by decide
theorem neighbors_size : neighbors.length = 9 := by decide
theorem distinct_vertices : distinct verts = true := by rw [literal_vertices]; decide +kernel
theorem all_feasible : verts.all feasible = true := by rw [literal_vertices]; decide
def vertexMask (vs : List Row) (a : Row) : Nat := vs.zipIdx.foldl (fun s (x,i) => if dot a x == 0 then s + (1 <<< i) else s) 0
def literalMasks : List Nat := [10917173552013900489669238703221156, 5620848528754021687014559588996434, 2850989702563768575835379450884809, 9098273813526474186680206043345292856, 7560642770513846504492240133289442823, 4527682870691114436391786879762563583, 1287689620916637251877223068295758345, 9429211095099247082198082162521539602, 10467670466806212626722167705103763492, 7129445223559889185935427, 8362573173496408642166917, 9007608787321307122385158, 467235322171218800507066810456, 548049595360819709058658402472, 590313642157250528884815954224, 612925071489731492695626744256, 30620734073812995307853648091977216, 35916978281566537749522905955379712, 38686794843065364221657920217172992, 40168044578949834691449804397244416, 40879820323197236660451699763675136, 10592285591411048362202212511609520128]
def actualMasks : List Nat := forms.map (vertexMask verts)
theorem literal_incidence : actualMasks = literalMasks := by rw [actualMasks, literal_vertices]; decide

/- All facets of a face are inclusion-maximal nonempty proper intersections
   with the global facets. This is an incidence-only check, independent
   of numerical rank and of any choice of rational coordinate basis. -/
def facetsOf (ms : List Nat) (m : Nat) : List Nat :=
  let xs := ((ms.map (fun k => m.land k)).filter (fun k => k != 0 && k != m)).eraseDups
  xs.filter (fun a => !(xs.any (fun b => a != b && a.land b == a)))
def count (m : Nat) : Nat := (List.range 123).foldl (fun s i => if m.testBit i then s+1 else s) 0
def check3 (ms : List Nat) (m : Nat) : Bool := count m >= (facetsOf ms m).length + 1
theorem validFacet0 : (facetsOf literalMasks 10917173552013900489669238703221156).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet1 : (facetsOf literalMasks 5620848528754021687014559588996434).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet2 : (facetsOf literalMasks 2850989702563768575835379450884809).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet3 : (facetsOf literalMasks 9098273813526474186680206043345292856).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet4 : (facetsOf literalMasks 7560642770513846504492240133289442823).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet5 : (facetsOf literalMasks 4527682870691114436391786879762563583).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet6 : (facetsOf literalMasks 1287689620916637251877223068295758345).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet7 : (facetsOf literalMasks 9429211095099247082198082162521539602).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet8 : (facetsOf literalMasks 10467670466806212626722167705103763492).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet9 : (facetsOf literalMasks 7129445223559889185935427).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet10 : (facetsOf literalMasks 8362573173496408642166917).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet11 : (facetsOf literalMasks 9007608787321307122385158).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet12 : (facetsOf literalMasks 467235322171218800507066810456).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet13 : (facetsOf literalMasks 548049595360819709058658402472).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet14 : (facetsOf literalMasks 590313642157250528884815954224).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet15 : (facetsOf literalMasks 612925071489731492695626744256).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet16 : (facetsOf literalMasks 30620734073812995307853648091977216).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet17 : (facetsOf literalMasks 35916978281566537749522905955379712).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet18 : (facetsOf literalMasks 38686794843065364221657920217172992).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet19 : (facetsOf literalMasks 40168044578949834691449804397244416).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet20 : (facetsOf literalMasks 40879820323197236660451699763675136).all (check3 literalMasks) = true := by decide +kernel
theorem validFacet21 : (facetsOf literalMasks 10592285591411048362202212511609520128).all (check3 literalMasks) = true := by decide +kernel

theorem all_three_face_euler_cert : actualMasks.all (fun m => (facetsOf actualMasks m).all (check3 actualMasks)) = true := by
  rw [literal_incidence]
  change ([10917173552013900489669238703221156, 5620848528754021687014559588996434, 2850989702563768575835379450884809, 9098273813526474186680206043345292856, 7560642770513846504492240133289442823, 4527682870691114436391786879762563583, 1287689620916637251877223068295758345, 9429211095099247082198082162521539602, 10467670466806212626722167705103763492, 7129445223559889185935427, 8362573173496408642166917, 9007608787321307122385158, 467235322171218800507066810456, 548049595360819709058658402472, 590313642157250528884815954224, 612925071489731492695626744256, 30620734073812995307853648091977216, 35916978281566537749522905955379712, 38686794843065364221657920217172992, 40168044578949834691449804397244416, 40879820323197236660451699763675136, 10592285591411048362202212511609520128] : List Nat).all (fun m => (facetsOf literalMasks m).all (check3 literalMasks)) = true
  simp only [List.all_cons, List.all_nil, Bool.true_and, validFacet0, validFacet1, validFacet2, validFacet3, validFacet4, validFacet5, validFacet6, validFacet7, validFacet8, validFacet9, validFacet10, validFacet11, validFacet12, validFacet13, validFacet14, validFacet15, validFacet16, validFacet17, validFacet18, validFacet19, validFacet20, validFacet21]

-- A particular literal triangular face on a cap ridge.
theorem cap_ridge : (facetsOf actualMasks 10592285591411048362202212511609520128).contains 9096904096153018005185429568793608192 = true := by rw [literal_incidence]; decide +kernel
theorem triangle_face : (facetsOf actualMasks 9096904096153018005185429568793608192).contains 6064602730768678670123619712529072128 = true := by rw [literal_incidence]; decide +kernel
theorem triangle_card : count 6064602730768678670123619712529072128 = 3 := by decide +kernel

-- Independent exact linear-arithmetic checks for the rigidity argument.
theorem K5_triangle_rigidity (z01 z02 z03 z04 z12 z13 z14 z23 z24 z34 : Rat)
  (h012 : z01 + z02 + z12 = 0)
  (h013 : z01 + z03 + z13 = 0)
  (h014 : z01 + z04 + z14 = 0)
  (h023 : z02 + z03 + z23 = 0)
  (h024 : z02 + z04 + z24 = 0)
  (h034 : z03 + z04 + z34 = 0)
  (h123 : z12 + z13 + z23 = 0)
  (h124 : z12 + z14 + z24 = 0)
  (h134 : z13 + z14 + z34 = 0)
  (h234 : z23 + z24 + z34 = 0)
  : z01 = 0 ∧ z02 = 0 ∧ z03 = 0 ∧ z04 = 0 ∧ z12 = 0 ∧ z13 = 0 ∧ z14 = 0 ∧ z23 = 0 ∧ z24 = 0 ∧ z34 = 0 := by grind
theorem K6_one_missing_triangle (z01 z02 z03 z04 z05 z12 z13 z14 z15 z23 z24 z25 z34 z35 z45 : Rat)
  (h013 : z01 + z03 + z13 = 0)
  (h014 : z01 + z04 + z14 = 0)
  (h015 : z01 + z05 + z15 = 0)
  (h023 : z02 + z03 + z23 = 0)
  (h024 : z02 + z04 + z24 = 0)
  (h025 : z02 + z05 + z25 = 0)
  (h034 : z03 + z04 + z34 = 0)
  (h035 : z03 + z05 + z35 = 0)
  (h045 : z04 + z05 + z45 = 0)
  (h123 : z12 + z13 + z23 = 0)
  (h124 : z12 + z14 + z24 = 0)
  (h125 : z12 + z15 + z25 = 0)
  (h134 : z13 + z14 + z34 = 0)
  (h135 : z13 + z15 + z35 = 0)
  (h145 : z14 + z15 + z45 = 0)
  (h234 : z23 + z24 + z34 = 0)
  (h235 : z23 + z25 + z35 = 0)
  (h245 : z24 + z25 + z45 = 0)
  (h345 : z34 + z35 + z45 = 0)
  : z01 = 0 ∧ z02 = 0 ∧ z03 = 0 ∧ z04 = 0 ∧ z05 = 0 ∧ z12 = 0 ∧ z13 = 0 ∧ z14 = 0 ∧ z15 = 0 ∧ z23 = 0 ∧ z24 = 0 ∧ z25 = 0 ∧ z34 = 0 ∧ z35 = 0 ∧ z45 = 0 := by
    repeat' constructor <;> grind

-- The combinatorial support-space estimate and retained-face arithmetic.
theorem quadrilateral_excess (v e f : Nat) (eu : v+f=e+2) (inc : 2*e=4*f) : v=f+2 := by omega
theorem retained_three_face (v f m eps : Nat) (h : v=f+2) (hm : 3<=m) (he : eps<=1) :
    v-1+m-eps >= (f+1)+1 := by omega

def ridges (ms : List Nat) : List Nat := (ms.flatMap (facetsOf ms)).eraseDups
def twoFaces (ms : List Nat) : List Nat := ((ridges ms).flatMap (facetsOf ms)).eraseDups
#eval (actualMasks.length, (ridges actualMasks).length, (twoFaces actualMasks).length)
#eval ((twoFaces actualMasks).filter (fun m => count m == 3)).length
#print axioms literal_vertices
#print axioms old_size
#print axioms count_vertices
#print axioms removed_unique
#print axioms boundary_unique
#print axioms distinct_vertices
#print axioms all_feasible
#print axioms literal_incidence
#print axioms all_three_face_euler_cert
#print axioms cap_ridge
#print axioms triangle_face
#print axioms triangle_card
#print axioms K5_triangle_rigidity
#print axioms K6_one_missing_triangle
#print axioms quadrilateral_excess
#print axioms retained_three_face
end AdmissibleFive17
