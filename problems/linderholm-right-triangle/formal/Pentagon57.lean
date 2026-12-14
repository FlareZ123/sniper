import Std.Tactic

set_option warningAsError true

namespace Pentagon57

abbrev Point := Int × Int
abbrev Row := Nat × Int × Int × Nat × Nat × Nat × Int

def vertices : List Point := [(0,0),(40,0),(42,32),(26,34),(-3,32)]
def rotate : Point → Point := fun (x,y) => (y,-x)
def vertex (j i : Nat) : Point := (Nat.repeat rotate j (vertices[i % 5]!))
def cross (p q r : Point) : Int := (q.1-p.1)*(r.2-p.2)-(q.2-p.2)*(r.1-p.1)
def twiceArea : Int := (List.range 5).foldl (fun s i =>
  let p := vertex 0 i; let q := vertex 0 (i+1); s+p.1*q.2-p.2*q.1) 0

def cert : List Row := [
 (0,-256,3,4,0,2,0), (0,3,26,4,1,2,0),
 (0,26,140,0,1,2,0), (0,140,256,0,1,2,29),
 (1,-256,-188,0,1,3,10), (1,-188,-143,0,1,3,17),
 (1,-143,-29,0,1,3,30), (1,-29,-13,0,1,4,0),
 (1,-13,48,0,2,4,0), (1,48,256,1,2,3,27),
 (2,-256,-23,1,2,0,0), (2,-23,-15,1,3,0,0),
 (2,-15,18,2,3,0,0), (2,18,205,2,4,0,0),
 (2,205,256,2,4,0,7), (3,-256,-77,2,4,0,25),
 (3,-77,19,3,4,1,0), (3,19,60,4,4,1,0),
 (3,60,256,4,0,0,31)]

-- t = z/256. W is represented by coordinates with denominator 32.
-- q(z) is scaled by 400*(32*256)^2; T = 403*1405/400.
def good (row : Row) : Bool :=
  let (j,l,r,ai,bi,i,k) := row
  let A := vertex j ai; let B := vertex j bi
  let U := vertex j i; let V := vertex j (i+1)
  let wx := (32-k)*U.1+k*V.1; let wy := (32-k)*U.2+k*V.2
  let x0 := 256*(wx-32*A.1); let x1 := wy-32*A.2
  let y0 := 256*(wy-32*B.2); let y1 := 32*B.1-wx
  let T := 403*1405*32*32
  let a := 400*x1*y1-T
  let b := 400*(x0*y1+x1*y0)
  let c := 400*x0*y0-T*256*256
  decide (j<4 ∧ ai<5 ∧ bi<5 ∧ i<5 ∧ 0≤k ∧ k≤32 ∧ -256≤l ∧ l<r ∧ r≤256 ∧
    0≤x0+x1*l ∧ 0≤x0+x1*r ∧ 0≤y0+y1*l ∧ 0≤y0+y1*r ∧
    0<a*l*l+b*l+c ∧ 0<a*r*r+b*r+c ∧
    (a≤0 ∨ -b≤2*a*l ∨ 2*a*r≤-b ∨ b*b<4*a*c))

def coverage (j : Nat) : Bool := Id.run do
  let mut cursor : Int := -256
  for (jj,l,r,_,_,_,_) in cert do
    if jj == j then
      if cursor != l then return false
      cursor := r
  return cursor == 256

theorem area_check : twiceArea = 2810 := by decide

theorem convex_check : (List.range 5).all (fun i => (List.range 5).all (fun k =>
  if k == i || k == (i+1)%5 then true else decide (0 < cross (vertex 0 i) (vertex 0 (i+1)) (vertex 0 k)))) = true := by decide

theorem intervals_check : cert.all good = true := by decide
theorem coverage_check : (List.range 4).all coverage = true := by decide

end Pentagon57

#print axioms Pentagon57.area_check
#print axioms Pentagon57.convex_check
#print axioms Pentagon57.intervals_check
#print axioms Pentagon57.coverage_check
