import Std
namespace PaletteBridgeForest74

def bits : List Int := [0,1]
def responses (delta : Int) : List Int :=
  (bits.flatMap fun x => bits.flatMap fun y => bits.filterMap fun z =>
    let r := (delta+x+y+z)%4
    if (r-x)%4 != 2*x && (r-y)%4 != 1 && (r-z)%4 != 1 then some r else none)

theorem minus_response : responses (-1) = [3,1,0] := by rfl
theorem plus_response : responses 1 = [3,2,0] := by rfl

theorem rigid_offset (d t : Int) (hd : d%2=1) (ht : t%2=1) :
  d/2+(d-t)/2=d-(t+1)/2 := by omega

theorem leaf_internal_equal (d1 d3 a : Int) (h1 : (d1-1)%4=(a+1)%4)
    (h3 : (d3-2)%4=a%4) : d1%4=d3%4 := by omega

theorem bridge_parity (d b p : Nat) (hd : d%2=1) (h : d=b+2*p) : b%2=1 := by omega

#print axioms minus_response
#print axioms plus_response
#print axioms rigid_offset
#print axioms leaf_internal_equal
#print axioms bridge_parity
end PaletteBridgeForest74
