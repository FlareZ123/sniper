import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SmoothZeroCube15

def residues : List Int := (List.range 5).map Int.ofNat

-- x0=0, w=(1,1,1,2,2,3). L determines x5 since 3^(-1)=2.
def zeros : List (List Int) := Id.run do
  let mut out := []
  for x in residues do
    for y in residues do
      for z in residues do
        for t in residues do
          let u := (-2*(x+y+2*z+2*t)) % 5
          let v := [x,y,z,t,u]
          if (v.find? (fun a => a != 0)) == some 1 &&
             (x*x+y*y+2*z*z+2*t*t+3*u*u)%5 == 0 &&
             (x^3+y^3+2*z^3+2*t^3+3*u^3)%5 == 0 then
            out := v :: out
  return out

theorem five_nodes : zeros.length = 5 := by decide

theorem only_binary : zeros.all (fun v => v.all (fun x => x == 0 || x == 1)) = true := by decide

theorem subset_relation (a b c d e f : Int) (h : a+b+c+d+e+f=0) :
  2*((d+f)+(e+f))-((a+d+e)+(b+d+e)+(c+d+e))=5*f := by omega

theorem actual_forbidden (a b c d e f : Int) (h : a+b+c+d+e+f=0)
    (hf : Not (f % 5 = 0))
    (h1 : (d+f)%25=0) (h2 : (e+f)%25=0)
    (h3 : (a+d+e)%25=0) (h4 : (b+d+e)%25=0) (h5 : (c+d+e)%25=0) : False := by
  have hr := subset_relation a b c d e f h
  omega

theorem example_excludes_v2 :
  (66:Int)^3 + 71^3 + 93^3 - 17^3 - 78^3 - 99^3 = 0 ∧
  [93^3 - 78^3, (-17)^3 - 78^3, 66^3 + 71^3 - 78^3, 66^3+93^3-17^3, 66^3-78^3-99^3].all (fun n : Int => n%5==0 && n%25!=0) = true := by decide

theorem example_universal :
  (48:Int)^3 + 82^3 + 93^3 - 24^3 - 54^3 - 109^3 = 0 ∧
  ((82:Int)^3 + 93^3) % 25 = 0 := by decide

#print axioms five_nodes
#print axioms only_binary
#print axioms subset_relation
#print axioms actual_forbidden
#print axioms example_excludes_v2
#print axioms example_universal
end SmoothZeroCube15
