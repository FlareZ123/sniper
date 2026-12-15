import Lean

namespace ThirdHalfChord27

theorem half_root_factors (r s t : Int) :
  let X := (r+s)*(r+t)
  X-(r*r-s*s) = (s+r)*(s+t) ∧
  X-(r*r-t*t) = (t+r)*(t+s) := by
  dsimp
  constructor <;> grind

theorem half_curve_and_tangent (r s t : Int) :
  let X := (r+s)*(r+t)
  let A := r*r-s*s
  let B := r*r-t*t
  let Y := -(r+s)*(r+t)*(s+t)
  Y*Y = X*(X-A)*(X-B) ∧
  3*X^2-2*(A+B)*X+A*B = -2*(r+s+t)*Y := by
  dsimp
  constructor <;> grind

theorem half_doubling (r s t : Int) :
  let X := (r+s)*(r+t)
  let A := r*r-s*s
  let B := r*r-t*t
  let Y := -(r+s)*(r+t)*(s+t)
  let m := -(r+s+t)
  m*m+A+B-2*X=r*r ∧ -Y+m*(X-r*r)= -r*s*t := by
  dsimp
  constructor <;> grind

theorem chord_root0 (a b c d e f L A B : Int)
  (ha : a*a-A=L*b*b) (hb : a*a-B=L*c*c)
  (hd : d*d-A=L*e*e) (hf : d*d-B=L*f*f) :
  (L*(a*b*c+d*e*f))^2-(L*(d*b*c+a*e*f))^2 =
  (a*a-d*d)^2*(a*a+d*d-A-B) := by
  have h1 : L*(b*b-e*e)=a*a-d*d := by grind
  have h2 : L*(c*c-f*f)=a*a-d*d := by grind
  calc
    _ = L*(a*a-d*d)*(L*(b*b-e*e)*c*c+L*(c*c-f*f)*e*e) := by grind
    _ = _ := by rw [h1,h2]; grind

theorem chord_rootA (a b c d e f L A B : Int)
  (ha : a*a-A=L*b*b) (hb : a*a-B=L*c*c)
  (hd : d*d-A=L*e*e) (hf : d*d-B=L*f*f) :
  (L*(a*b*c+d*e*f))^2-(L*(a*c*e+d*f*b))^2 =
  (a*a-d*d)^2*(a*a+d*d-B) := by
  have h1 : L*(b*b-e*e)=a*a-d*d := by grind
  have h2 : L*(c*c-f*f)=a*a-d*d := by grind
  calc
    _ = L*(b*b-e*e)*(L*(a*a-d*d)*c*c+L*(c*c-f*f)*d*d) := by grind
    _ = _ := by rw [h1,h2]; grind

theorem chord_rootB (a b c d e f L A B : Int)
  (ha : a*a-A=L*b*b) (hb : a*a-B=L*c*c)
  (hd : d*d-A=L*e*e) (hf : d*d-B=L*f*f) :
  (L*(a*b*c+d*e*f))^2-(L*(a*b*f+d*e*c))^2 =
  (a*a-d*d)^2*(a*a+d*d-A) := by
  have h1 : L*(b*b-e*e)=a*a-d*d := by grind
  have h2 : L*(c*c-f*f)=a*a-d*d := by grind
  calc
    _ = L*(c*c-f*f)*(L*(a*a-d*d)*b*b+L*(b*b-e*e)*d*d) := by grind
    _ = _ := by rw [h1,h2]; grind

theorem root_sums (a b c d e f : Int) :
  (d*b*c+a*e*f)+(a*c*e+d*f*b)=(c+f)*(d*b+a*e) ∧
  (d*b*c+a*e*f)+(a*b*f+d*e*c)=(b+e)*(d*c+a*f) ∧
  (a*c*e+d*f*b)+(a*b*f+d*e*c)=(a+d)*(c*e+b*f) := by
  repeat' constructor <;> grind

theorem pair_products (x y u v : Int) :
  (x*x+y*y)*(u*v)+(u*u+v*v)*(x*y)=(x*u+y*v)*(x*v+y*u) ∧
  (x*x-y*y)*(u*v)+(u*u-v*v)*(x*y)=(x*u-y*v)*(x*v+y*u) ∧
  (x*x+y*y)*(u*u-v*v)+(u*u+v*v)*(x*x-y*y)=2*(x*u-y*v)*(x*u+y*v) := by
  repeat' constructor <;> grind

theorem gaussian_factors (s t z k M : Int)
    (h1 : s*s+t*t=M) (h2 : z*z+k*k=M) :
  let w := s+z
  let u := t+k
  let Fnum := w*w+(t-k)*(t-k)
  let H1 := (4*s+5)*k+t*(4*z+5)
  let H2 := (4*M+5*s)*k+t*(4*M+5*z)
  let H3 := (4*M+5*s)*(4*z+5)+(4*M+5*z)*(4*s+5)
  w*H1=u*(2*Fnum+5*w) ∧
  2*w*H2=u*(5*Fnum+8*M*w) ∧
  Fnum*H3=(2*Fnum+5*w)*(5*Fnum+8*M*w) := by
  dsimp
  constructor
  · grind
  constructor <;> grind

theorem real_factors (U V p q L : Int)
    (h1 : U*U-2*p*p=L) (h2 : V*V-2*q*q=L) :
  let w := U+V
  let u := p+q
  let Fnum := w*w-2*(p-q)*(p-q)
  let Nc := (U+5)*q+(V+5)*p
  let Na := (L+5*U)*q+(L+5*V)*p
  let Nac := (L+5*U)*(V+5)+(L+5*V)*(U+5)
  2*w*Nc=u*(Fnum+10*w) ∧
  2*w*Na=u*(5*Fnum+2*L*w) ∧
  2*Fnum*Nac=(Fnum+10*w)*(5*Fnum+2*L*w) := by
  dsimp
  constructor
  · grind
  constructor <;> grind

theorem gaussian_square_product (w u F H1 H2 H3 a b : Int)
    (h1 : w*H1=u*a) (h2 : 2*w*H2=u*b) (h3 : F*H3=a*b) :
    2*w*w*F*H1*H2*H3=(u*a*b)^2 := by grind

theorem real_square_product (w u F Nc Na Nac a b : Int)
    (h1 : 2*w*Nc=u*a) (h2 : 2*w*Na=u*b) (h3 : 2*F*Nac=a*b) :
    8*w*w*F*Nc*Na*Nac=(u*a*b)^2 := by grind

def chi (a p : Nat) : Nat := if Nat.powMod a ((p-1)/2) p=1 then 0 else 1

def labels : List Nat := [2,1481,2213,9281,161033,20138329,977,4447,499063,29710255919]
def gp : List Nat := [1481,2213,9281,161033,20138329]
def rp : List Nat := [7,977,4447,499063,29710255919]
def cp : List Nat := [3,11,19,347,7254250153608223639]
def row (p mask : Nat) : Nat := ((labels.zipIdx).map (fun (q,j) => if mask.testBit j then (chi q p)*2^j else 0)).foldl (· + ·) 0
def rows : List Nat := gp.map (fun p => row p 960) ++ rp.map (fun q => row q 62) ++ cp.map (fun c => row c 1023)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem matrix_rows : rows = [0,960,0,768,192,24,36,36,20,20,607,47,595,961,994] := by decide

def parity10 (v : BitVec 10) : Bool :=
  v.getLsbD 0 ^^ v.getLsbD 1 ^^ v.getLsbD 2 ^^ v.getLsbD 3 ^^ v.getLsbD 4 ^^
  v.getLsbD 5 ^^ v.getLsbD 6 ^^ v.getLsbD 7 ^^ v.getLsbD 8 ^^ v.getLsbD 9

def ker (v : BitVec 10) : Bool :=
  !(parity10 (v &&& 960#10)) && !(parity10 (v &&& 768#10)) && !(parity10 (v &&& 192#10)) &&
  !(parity10 (v &&& 24#10)) && !(parity10 (v &&& 36#10)) && !(parity10 (v &&& 20#10)) &&
  !(parity10 (v &&& 607#10)) && !(parity10 (v &&& 47#10)) && !(parity10 (v &&& 595#10)) &&
  !(parity10 (v &&& 961#10)) && !(parity10 (v &&& 994#10))

theorem kernel_relations (v : BitVec 10) (h : ker v = true) :
  v.getLsbD 0=false ∧ v.getLsbD 2=v.getLsbD 1 ∧ v.getLsbD 3=v.getLsbD 1 ∧
  v.getLsbD 4=v.getLsbD 1 ∧ v.getLsbD 5=v.getLsbD 1 ∧
  v.getLsbD 7=v.getLsbD 6 ∧ v.getLsbD 8=v.getLsbD 6 ∧ v.getLsbD 9=v.getLsbD 6 := by
  simp [ker,parity10] at h
  grind (splits := 20)

theorem kernel_four : ker 0#10=true ∧ ker 62#10=true ∧ ker 960#10=true ∧ ker 1022#10=true := by decide

def B4 (a : Nat) := (a+1)*(a+2)*(a+3)*(a+4)/24

theorem level_and_factorizations :
  B4 662483 + B4 261351 = 8220312248283268796425 ∧
  B4 666458 < 8220312248283268796425 ∧ 8220312248283268796425 < B4 666459 ∧
  12*8220312248283268796425+1 = 1481*2213*9281*161033*20138329 ∧
  32*(12*8220312248283268796425+1)-25 = 7^2*977*4447*499063*29710255919 ∧
  32*(12*8220312248283268796425+1)-50 = 2*3*11*19*347*7254250153608223639 := by decide

theorem omitted_seven : chi 5 7 = 1 := by decide

def primeNodes : List (Nat × Nat × List (Nat × Nat)) := [
  (2, 1, []),
  (3, 2, [(2, 1)]),
  (5, 2, [(2, 2)]),
  (7, 3, [(2, 1), (3, 1)]),
  (11, 2, [(2, 1), (5, 1)]),
  (13, 2, [(2, 2), (3, 1)]),
  (17, 3, [(2, 4)]),
  (19, 2, [(2, 1), (3, 2)]),
  (29, 2, [(2, 2), (7, 1)]),
  (37, 2, [(2, 2), (3, 2)]),
  (43, 3, [(2, 1), (3, 1), (7, 1)]),
  (53, 2, [(2, 2), (13, 1)]),
  (61, 2, [(2, 2), (3, 1), (5, 1)]),
  (79, 3, [(2, 1), (3, 1), (13, 1)]),
  (131, 2, [(2, 1), (5, 1), (13, 1)]),
  (173, 2, [(2, 2), (43, 1)]),
  (263, 5, [(2, 1), (131, 1)]),
  (281, 3, [(2, 3), (5, 1), (7, 1)]),
  (347, 2, [(2, 1), (173, 1)]),
  (701, 2, [(2, 2), (5, 2), (7, 1)]),
  (811, 3, [(2, 1), (3, 4), (5, 1)]),
  (977, 3, [(2, 4), (61, 1)]),
  (1481, 3, [(2, 3), (5, 1), (37, 1)]),
  (1483, 2, [(2, 1), (3, 1), (13, 1), (19, 1)]),
  (2213, 2, [(2, 2), (7, 1), (79, 1)]),
  (4447, 3, [(2, 1), (3, 2), (13, 1), (19, 1)]),
  (5261, 2, [(2, 2), (5, 1), (263, 1)]),
  (6679, 7, [(2, 1), (3, 2), (7, 1), (53, 1)]),
  (8849, 3, [(2, 4), (7, 1), (79, 1)]),
  (9281, 3, [(2, 6), (5, 1), (29, 1)]),
  (19463, 5, [(2, 1), (37, 1), (263, 1)]),
  (20129, 3, [(2, 5), (17, 1), (37, 1)]),
  (83177, 3, [(2, 3), (37, 1), (281, 1)]),
  (161033, 3, [(2, 3), (20129, 1)]),
  (499063, 3, [(2, 1), (3, 1), (83177, 1)]),
  (20138329, 17, [(2, 3), (3, 3), (7, 1), (19, 1), (701, 1)]),
  (2122161137, 3, [(2, 4), (17, 1), (1483, 1), (5261, 1)]),
  (2127688957, 2, [(2, 2), (3, 2), (6679, 1), (8849, 1)]),
  (8510755829, 2, [(2, 2), (2127688957, 1)]),
  (29710255919, 7, [(2, 1), (7, 1), (2122161137, 1)]),
  (7254250153608223639, 3, [(2, 1), (3, 3), (811, 1), (19463, 1), (8510755829, 1)])
]
def checkNodes : List Nat → List (Nat × Nat × List (Nat × Nat)) → Bool
  | _, [] => true
  | prev, (p,w,fs)::rest =>
    (if p=2 then fs.isEmpty else
      fs.foldl (fun acc (q,e) => acc*q^e) 1 == p-1 &&
      fs.all (fun (q,_) => prev.contains q) && Nat.powMod w (p-1) p == 1 &&
      fs.all (fun (q,_) => Nat.gcd (Nat.powMod w ((p-1)/q) p - 1) p == 1)) &&
    checkNodes (p::prev) rest

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem lucas_certificate : checkNodes [] primeNodes = true := by decide
#print axioms half_root_factors
#print axioms half_curve_and_tangent
#print axioms half_doubling
#print axioms chord_root0
#print axioms chord_rootA
#print axioms chord_rootB
#print axioms root_sums
#print axioms pair_products
#print axioms gaussian_factors
#print axioms real_factors
#print axioms gaussian_square_product
#print axioms real_square_product
#print axioms matrix_rows
#print axioms kernel_relations
#print axioms kernel_four
#print axioms level_and_factorizations
#print axioms omitted_seven
#print axioms lucas_certificate
end ThirdHalfChord27
