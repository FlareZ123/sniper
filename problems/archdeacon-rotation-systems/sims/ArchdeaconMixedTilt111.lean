import Std

theorem mixed_psd : (4*5:Nat)*17 >= 18*18 ∧ (17:Nat) <= 4*5 := by decide

theorem mixed_square (e o : Int) :
    20 * (20 * e * e + 36 * e * o + 17 * o * o) =
      (20 * e + 18 * o) * (20 * e + 18 * o) + 16 * o * o := by
  grind

def cuts : List Int := [-54,-220,-628,-1480,-3042,-5670,-9838,-16097,-25140,-37805,-55051,-78001]
def minima : List Int := [-120,-350,-900,-1890,-3600,-6500,-10720,-17000,-26100,-38500,-55200]
def strictCuts : Bool := (List.range 11).all fun i =>
  decide ((i+2 : Int) * cuts[i+1]! < minima[i]! + (i+6 : Int) * (cuts[i]!+1))
theorem cut_certificate : strictCuts = true := by decide

-- P,Z,K,H,N,F represent x,z,b,h,1,1/(n-4) with common denominator.
theorem scaled_transfer (P Z K H N F : Int)
    (hr : 10*H <= 10*N-10*P+5*Z+2*K)
    (hm : 65*595*P + 595*6*Z + 119*12*K <= 595*40*N+1500*N+595*40*F) :
    77*595*(N-P) >= (25*595-1500)*N+12*595*H-40*595*F := by omega

theorem ratio_certificate :
    (25684:Nat) * 27489 > 0 ∧
    (25684:Nat)*5117 > 4756*27489 ∧
    (25684:Nat)*3*77*119 = 27489*4*(59*119-600) := by decide

#print axioms mixed_psd
#print axioms mixed_square
#print axioms cut_certificate
#print axioms scaled_transfer
#print axioms ratio_certificate
