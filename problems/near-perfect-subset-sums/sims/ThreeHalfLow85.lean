import Std

namespace ThreeHalfLow85
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Coefficients in increasing order, first in a, then in q. -/
def nRows : List (List Int) := [
  [0, 0, 0, (-3), 3],
  [0, 0, (-16), (-13), (-4)],
  [0, 45, 3, (-7), (-11)],
  [(-18), (-65), 104, (-22)],
  [36, (-28), (-64), 67, (-11)],
  [(-18), 55, (-52), 11, 4],
  [0, (-3), 9, (-9), 3]
]

def eRows : List (List Int) := [
  [0, 0, 0, 0, (-4860), 9720, (-3645), (-2430), 1215],
  [0, 0, 0, 17064, (-17172), (-26136), 36315, (-8019), (-6507), 6075, (-1620)],
  [0, 0, (-25056), (-27216), 209043, (-152478), 147204, (-85680), 48393, (-14310), 2160],
  [0, (-2376), 203904, (-668328), 293097, (-440433), 471612, (-275154), 116055, (-23469), 4332],
  [4860, (-1080), (-330471), 2758086, (-3480925), 2832840, (-2279037), 1117226, (-384039), 85296, (-3616)],
  [(-43740), (-135864), (-186219), (-3698637), 8763757, (-8370233), 5992939, (-3294313), 1075787, (-203953), 22716],
  [241785, 677862, (-456354), 1778352, (-9216910), 12620172, (-8793696), 4376288, (-1567353), 348162, (-33904)],
  [(-834705), (-418095), 3921678, (-4123356), 6323830, (-11495208), 10657536, (-5547940), 1824441, (-313497), 16764],
  [1739880, (-2923344), (-3031848), 9385116, (-8279356), 6582980, (-6264991), 3939846, (-1475823), 384480, (-56256)],
  [(-2216160), 7394004, (-6926580), (-2154318), 7528444, (-5103306), 2473209, (-1542781), 622635, (-58383), (-16764)],
  [1766610, (-7844796), 13691178, (-11462736), 4305041, (-596082), 466092, (-352528), (-70953), 132078, (-33904)],
  [(-940410), 4591782, (-9455490), 11012340, (-8536133), 5140711, (-2670092), 1215110, (-481015), 145913, (-22716)],
  [403380, (-1947672), 3693951, (-3505554), 2063981, (-1523604), 1459497, (-849586), 218199, (-8976), (-3616)],
  [(-160380), 860220, (-1743345), 1413867, 171987, (-1054053), 531345, 104505, (-169227), 49413, (-4332)],
  [42525, (-278154), 739944, (-972000), 513810, 223380, (-482976), 266976, (-50535), (-5130), 2160],
  [(-3645), 27513, (-86076), 136728, (-92610), (-43470), 145152, (-132624), 63207, (-15795), 1620]
]

def pCoeffs : List Int := [34646943963311741952000, (-685824145739012809728000), 3604081501845530452431360, 32110403041014106458267648, (-665197200098337268884796416), 5576805536922979954180429824, (-30128643132545653635051122112), 117008499551294749985723206080, (-339855835850498047524253971552), 740005857650524964501347770096, (-1145557473174800961898544454582), 943082742888570085733914800372, 939368978754320416766999347296, (-5559437577063958639908492706569), 13026270908003775534409175555391, (-21561295525067926520047647862638), 27186089099699179142463033351178, (-24485713020021655185929902449522), 8500894794421678701710380061570, 22712122285575575677459046080176, (-65899044788928250841374661779064), 112203913967458906262737243232455, (-149535810964538788774052023511937), 167256876101383498734459148033782, (-160946074089867310647730619512162), 134361435855351350995647597090852, (-97263295189999760873427581253610), 60534029195076430180609846499820, (-31709186139852592752292790472840), 13259532172529722134974446300504, (-3698734197036200286992982022760), (-92585497402888609088503128224), 985211573280640136164791427504, (-819412878134023284684090624720), 468198723512045925382651920656, (-213630636259977413928486410528), 80755276485201675057826103936, (-25312271802186650689604061312), 6426640637806600278342321760, (-1240465299605629133826651008), 146408272363207843202035904, 5452240998527863829108480, (-7861606836170823541705856), 2168427544656861307238400, (-349119181150615472450304), 32158283272327444078592, (-894209013931915161600), (-118661036352536985600), 9391739324737536000]

/-- Integer Horner evaluation for ascending coefficients. -/
def evalPoly (cs : List Int) (x : Int) : Int :=
  cs.foldr (fun c y => c+x*y) 0

def evalBi (cs : List (List Int)) (a q : Int) : Int :=
  evalPoly (cs.map (fun row => evalPoly row q)) a

/-- Explicit denominator-cleared moment polynomials before factor removal. -/
def rawMoments (a q : Int) : Int × Int :=
  let s := a+1
  let t := a
  let h := (q-1)*a+q
  let H := (q-1)*(a*a+1)+a
  let kn := t*(q-1)
  let Dn := q*kn
  let Kn := s*h+(2*q-1)*kn
  let J := q*t
  let mp := q*a+1-q
  let M2p := q*a*a+1-q
  let Bn := 9*s*h*H-4*Dn*H-9*t*h*h
  let U := a*a*(q*q+q-2)+2*t*q*q+t-q*q+q
  let Nraw := -4*t*q*(q-1)*H*U-2*h*Bn*mp+3*h*h*H*(mp*mp+5*M2p)
  let bn := Bn-3*h*H*mp
  let vn := Bn+3*h*H*mp
  let An := bn-6*H*H
  let M2 := s*H-t*h
  let M3 := s*M2-t*H
  let M4 := s*M3-t*M2
  let Cn := bn*vn-24*h*Bn*M2+144*h*h*H*M3
  let F1n := 12*h*M2-vn
  let C2n := Bn+4*Dn*H
  let K2n := Kn*Kn+kn*kn-2*J*h*h
  let K3n := Kn^3+kn^3-3*J*Kn*h*h
  let B2n := 4*Bn*Bn-2*bn*vn
  let B3n := 8*Bn^3-6*Bn*bn*vn
  let F0n := 22680*h^3*H^2*M4+144*h*h*H*(10*Bn+8*Dn*H-45*C2n)*M3
        +18*h*(-5*B2n-48*H*H*(K2n-(a*a+1)*h*h)+20*C2n*C2n)*M2
        +5*B3n+576*H^3*(K3n-(a^3+1)*h^3)
  let Eraw := An*F0n+90*H*H*F1n*Cn
  (Nraw,Eraw)

def checkRaw (a q : Int) : Bool :=
  let (n,e) := rawMoments a q
  n == (q-1)*evalBi nRows a q && e == 2*(q-1)^2*evalBi eRows a q

/-- Sylvester matrix, padded to the two global degrees 6 and 15. -/
def sylvester (q : Int) : List (List Int) :=
  let n := (nRows.map (fun row => evalPoly row q)).reverse
  let e := (eRows.map (fun row => evalPoly row q)).reverse
  (List.range 15).map (fun i => List.replicate i 0 ++ n ++ List.replicate (14-i) 0) ++
  (List.range 6).map (fun i => List.replicate i 0 ++ e ++ List.replicate (5-i) 0)

/-- Move a nonzero first-column pivot to the first row, retaining the
relative order of all other rows. -/
def pick : List (List Int) → Option (Int × List Int × List (List Int))
  | [] => none
  | row :: rs =>
    if row.headD 0 != 0 then some (1,row,rs)
    else match pick rs with
      | none => none
      | some (sgn,p,tail) => some (-sgn,p,row::tail)

def rowStep (p b last : Int) : List Int → List Int → Option (List Int)
  | [], [] => some []
  | x::xs, y::ys =>
    let num := p*y-b*x
    if num % last != 0 then none else
      (rowStep p b last xs ys).map (fun zs => num/last :: zs)
  | _, _ => none

def matrixStep (p last : Int) (top : List Int) : List (List Int) → Option (List (List Int))
  | [] => some []
  | [] :: _ => none
  | (b::row) :: rs =>
    match rowStep p b last top row, matrixStep p last top rs with
    | some r, some t => some (r::t)
    | _, _ => none

/-- Fraction-free elimination on successively smaller trailing blocks. -/
def bareissAux : Nat → Int → Int → List (List Int) → Option Int
  | 0, _, _, _ => none
  | _+1, _, sign, [] => some sign
  | _+1, _, sign, [[x]] => some (sign*x)
  | fuel+1, last, sign, matrix =>
    match pick matrix with
    | none => some 0
    | some (sgn,p::top,rows) =>
      match matrixStep p last top rows with
      | none => none
      | some sub => bareissAux fuel p (sign*sgn) sub
    | _ => none

def bareiss (matrix : List (List Int)) : Option Int :=
  bareissAux (matrix.length+1) 1 1 matrix

def rhs (q : Int) : Int :=
  25271367137715290112*q^16*(q-1)^40*(2*q-1)^8*evalPoly pCoeffs q

def checkResultant (q : Int) : Bool := bareiss (sylvester q) == some (rhs q)

/-- All 16×13 bivariate interpolation points for the moment expansion. -/
theorem raw_points : (List.range 16).all (fun a => (List.range 13).all (fun q => checkRaw a q)) = true := by
  decide

/-- The extra row needed for the conservative degree bound 16 in a. -/
theorem raw_extra_16 : (List.range 13).all (fun q => checkRaw 16 q) = true := by decide

theorem certificate_degrees : nRows.length = 7 ∧ eRows.length = 16 ∧ pCoeffs.length = 49 ∧
    nRows.all (fun r => r.length ≤ 5) = true ∧ eRows.all (fun r => r.length ≤ 11) = true := by decide

/-- Exact integer Sylvester determinant checks, in blocks of eleven points. -/
def resultantBlock (i : Nat) : Bool :=
  (List.range 11).all (fun j => checkResultant (11*i+j : Nat))

theorem resultant_block_0 : resultantBlock 0 = true := by decide
theorem resultant_block_1 : resultantBlock 1 = true := by decide
theorem resultant_block_2 : resultantBlock 2 = true := by decide
theorem resultant_block_3 : resultantBlock 3 = true := by decide
theorem resultant_block_4 : resultantBlock 4 = true := by decide
theorem resultant_block_5 : resultantBlock 5 = true := by decide
theorem resultant_block_6 : resultantBlock 6 = true := by decide
theorem resultant_block_7 : resultantBlock 7 = true := by decide
theorem resultant_block_8 : resultantBlock 8 = true := by decide
theorem resultant_block_9 : resultantBlock 9 = true := by decide
theorem resultant_block_10 : resultantBlock 10 = true := by decide

#print axioms raw_points
#print axioms raw_extra_16
#print axioms certificate_degrees
#print axioms resultant_block_0
#print axioms resultant_block_1
#print axioms resultant_block_2
#print axioms resultant_block_3
#print axioms resultant_block_4
#print axioms resultant_block_5
#print axioms resultant_block_6
#print axioms resultant_block_7
#print axioms resultant_block_8
#print axioms resultant_block_9
#print axioms resultant_block_10
end ThreeHalfLow85

