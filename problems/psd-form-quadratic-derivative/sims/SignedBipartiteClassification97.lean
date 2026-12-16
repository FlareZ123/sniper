import Std

namespace SignedBipartiteClassification97

-- The rational moment identity is cleared by 2208 = 69*32.
-- In its first row rescale the energies by 32 and divide its mass by 32^3.
def moments (x y : Int) (k l : Nat) (w : Int) : List Int :=
  let a := if k == 2 then x*x else 0
  let b := if l == 2 then y*y else 0
  [w*x^3,w*x*x*y,w*x*y*y,w*y^3,w*x*a,w*y*a,w*x*b,w*y*b]

def rows : List (Int × Int × Nat × Nat × Int) :=
  [(69,32,1,2,1),(0,1,0,2,37888),(1,0,1,0,2691),(0,1,0,1,15456)]

theorem exceptionalPositive : rows.all (fun (_,_,_,_,w) => w > 0) = true := by decide

theorem exceptionalIdentity :
  (rows.map (fun (x,y,k,l,w) => moments x y k l w)).foldl
    (List.zipWith (·+·)) (List.replicate 8 0) =
    ([150,69,32,39,0,0,32,32] : List Int).map (2208*·) := by decide

-- D,P,P2,S denote the cleared values of 1,p,p^2,s respectively.
def cx (m D P P2 S : Int) : Int :=
  (3*m+12)*P2-2*P*(2*m+4)+(D+S)*m+(D-P2)*4*(m-1)-2*(D-P)*4*(m-1)
def cy (n D P S : Int) : Int := -2*P*n+(D+S)*(2*n+4)-S*4*(n-1)

theorem parametersA : 12*600 = 5*1440 ∧ 144*250 = 25*1440 := by decide
theorem parametersB : 20*180 = 9*400 ∧ 400*81 = 81*400 ∧ 20*540 = 27*400 := by decide

theorem separatorAX (m : Int) : cx m 1440 600 250 2089 = 160-81*m := by
  unfold cx
  omega

theorem separatorAY (n : Int) : cy n 1440 600 2089 = 22472-2498*n := by
  unfold cy
  omega

theorem separatorBX : cx 1 400 180 81 540 = -5 := by decide

theorem separatorBY (n : Int) : cy n 400 180 540 = 5920-640*n := by
  unfold cy
  omega

theorem strictX (m : Int) (hm : m ≥ 2) : 160 - 81*m < 0 := by omega

theorem strictY (n : Int) (hn : n ≥ 9) : 22472 - 2498*n < 0 := by omega

theorem strictY1 (n : Int) (hn : n ≥ 10) : 5920 - 640*n < 0 := by omega

end SignedBipartiteClassification97

#print axioms SignedBipartiteClassification97.exceptionalPositive
#print axioms SignedBipartiteClassification97.exceptionalIdentity
#print axioms SignedBipartiteClassification97.parametersA
#print axioms SignedBipartiteClassification97.parametersB
#print axioms SignedBipartiteClassification97.separatorAX
#print axioms SignedBipartiteClassification97.separatorAY
#print axioms SignedBipartiteClassification97.separatorBX
#print axioms SignedBipartiteClassification97.separatorBY
#print axioms SignedBipartiteClassification97.strictX
#print axioms SignedBipartiteClassification97.strictY
#print axioms SignedBipartiteClassification97.strictY1
