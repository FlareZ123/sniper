import Lean
namespace ScherbakAOne94
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def b (B : Int) := B+3
def d (B H : Int) := B+H+6
def D (B H : Int) := d B H * (H+4)
def N (B H : Int) := b B * (d B H-1)
def E (B H : Int) := (d B H-1)*N B H-D B H
def C (B : Int) := (b B+1)*(b B+2)*(b B+3)

-- den_positive 9 positive monomials; minimum coefficient 1
def den_positive_pospoly (B H : Int) : Int :=
  1*B^3 + 2*B^2*H + 13*B^2 + 1*B*H^2 + 15*B*H + 51*B + 2*H^2 + 20*H + 51

theorem den_positive_expansion (B H : Int) :
  E B H = den_positive_pospoly B H := by
  simp only [den_positive_pospoly, E, N, D, b, d]
  grind

theorem den_positive (B H : Int) (hB : 0 ≤ B) (hH : 0 ≤ H) :
  0 < E B H := by
  rw [den_positive_expansion]
  unfold den_positive_pospoly
  have h0 : 0 ≤ 1*B^3 := (Int.mul_nonneg (by decide : 0 ≤ (1:Int)) (Int.pow_nonneg hB))
  have h1 : 0 ≤ 2*B^2*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (2:Int)) (Int.pow_nonneg hB)) hH)
  have h2 : 0 ≤ 13*B^2 := (Int.mul_nonneg (by decide : 0 ≤ (13:Int)) (Int.pow_nonneg hB))
  have h3 : 0 ≤ 1*B*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1:Int)) hB) (Int.pow_nonneg hH))
  have h4 : 0 ≤ 15*B*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (15:Int)) hB) hH)
  have h5 : 0 ≤ 51*B := (Int.mul_nonneg (by decide : 0 ≤ (51:Int)) hB)
  have h6 : 0 ≤ 2*H^2 := (Int.mul_nonneg (by decide : 0 ≤ (2:Int)) (Int.pow_nonneg hH))
  have h7 : 0 ≤ 20*H := (Int.mul_nonneg (by decide : 0 ≤ (20:Int)) hH)
  omega

#print axioms den_positive_expansion
#print axioms den_positive

-- first_bound 12 positive monomials; minimum coefficient 1
def first_bound_pospoly (B H : Int) : Int :=
  1*B^4 + 2*B^3*H + 17*B^3 + 1*B^2*H^2 + 22*B^2*H + 101*B^2 + 5*B*H^2 + 70*B*H + 239*B + 5*H^2 + 59*H + 174

theorem first_bound_expansion (B H : Int) :
  (b B + 1) * E B H - (H + 2) * N B H = first_bound_pospoly B H := by
  simp only [first_bound_pospoly, E, N, D, b, d]
  grind

theorem first_bound (B H : Int) (hB : 0 ≤ B) (hH : 0 ≤ H) :
  0 < (b B + 1) * E B H - (H + 2) * N B H := by
  rw [first_bound_expansion]
  unfold first_bound_pospoly
  have h0 : 0 ≤ 1*B^4 := (Int.mul_nonneg (by decide : 0 ≤ (1:Int)) (Int.pow_nonneg hB))
  have h1 : 0 ≤ 2*B^3*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (2:Int)) (Int.pow_nonneg hB)) hH)
  have h2 : 0 ≤ 17*B^3 := (Int.mul_nonneg (by decide : 0 ≤ (17:Int)) (Int.pow_nonneg hB))
  have h3 : 0 ≤ 1*B^2*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h4 : 0 ≤ 22*B^2*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (22:Int)) (Int.pow_nonneg hB)) hH)
  have h5 : 0 ≤ 101*B^2 := (Int.mul_nonneg (by decide : 0 ≤ (101:Int)) (Int.pow_nonneg hB))
  have h6 : 0 ≤ 5*B*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (5:Int)) hB) (Int.pow_nonneg hH))
  have h7 : 0 ≤ 70*B*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (70:Int)) hB) hH)
  have h8 : 0 ≤ 239*B := (Int.mul_nonneg (by decide : 0 ≤ (239:Int)) hB)
  have h9 : 0 ≤ 5*H^2 := (Int.mul_nonneg (by decide : 0 ≤ (5:Int)) (Int.pow_nonneg hH))
  have h10 : 0 ≤ 59*H := (Int.mul_nonneg (by decide : 0 ≤ (59:Int)) hH)
  omega

#print axioms first_bound_expansion
#print axioms first_bound

-- later_bound 20 positive monomials; minimum coefficient 1
def later_bound_pospoly (B H : Int) : Int :=
  3*B^5 + 12*B^4*H + 75*B^4 + 16*B^3*H^2 + 222*B^3*H + 722*B^3 + 8*B^2*H^3 + 198*B^2*H^2 + 1454*B^2*H + 3298*B^2 + 1*B*H^4 + 52*B*H^3 + 727*B*H^2 + 3850*B*H + 6939*B + 1*H^4 + 56*H^3 + 685*H^2 + 3150*H + 4995

theorem later_bound_expansion (B H : Int) :
  (b B + 2) * D B H * E B H - (H + 1) * N B H * (D B H + E B H) = later_bound_pospoly B H := by
  simp only [later_bound_pospoly, E, N, D, b, d]
  grind

theorem later_bound (B H : Int) (hB : 0 ≤ B) (hH : 0 ≤ H) :
  0 < (b B + 2) * D B H * E B H - (H + 1) * N B H * (D B H + E B H) := by
  rw [later_bound_expansion]
  unfold later_bound_pospoly
  have h0 : 0 ≤ 3*B^5 := (Int.mul_nonneg (by decide : 0 ≤ (3:Int)) (Int.pow_nonneg hB))
  have h1 : 0 ≤ 12*B^4*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (12:Int)) (Int.pow_nonneg hB)) hH)
  have h2 : 0 ≤ 75*B^4 := (Int.mul_nonneg (by decide : 0 ≤ (75:Int)) (Int.pow_nonneg hB))
  have h3 : 0 ≤ 16*B^3*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (16:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h4 : 0 ≤ 222*B^3*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (222:Int)) (Int.pow_nonneg hB)) hH)
  have h5 : 0 ≤ 722*B^3 := (Int.mul_nonneg (by decide : 0 ≤ (722:Int)) (Int.pow_nonneg hB))
  have h6 : 0 ≤ 8*B^2*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (8:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h7 : 0 ≤ 198*B^2*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (198:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h8 : 0 ≤ 1454*B^2*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1454:Int)) (Int.pow_nonneg hB)) hH)
  have h9 : 0 ≤ 3298*B^2 := (Int.mul_nonneg (by decide : 0 ≤ (3298:Int)) (Int.pow_nonneg hB))
  have h10 : 0 ≤ 1*B*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1:Int)) hB) (Int.pow_nonneg hH))
  have h11 : 0 ≤ 52*B*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (52:Int)) hB) (Int.pow_nonneg hH))
  have h12 : 0 ≤ 727*B*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (727:Int)) hB) (Int.pow_nonneg hH))
  have h13 : 0 ≤ 3850*B*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (3850:Int)) hB) hH)
  have h14 : 0 ≤ 6939*B := (Int.mul_nonneg (by decide : 0 ≤ (6939:Int)) hB)
  have h15 : 0 ≤ 1*H^4 := (Int.mul_nonneg (by decide : 0 ≤ (1:Int)) (Int.pow_nonneg hH))
  have h16 : 0 ≤ 56*H^3 := (Int.mul_nonneg (by decide : 0 ≤ (56:Int)) (Int.pow_nonneg hH))
  have h17 : 0 ≤ 685*H^2 := (Int.mul_nonneg (by decide : 0 ≤ (685:Int)) (Int.pow_nonneg hH))
  have h18 : 0 ≤ 3150*H := (Int.mul_nonneg (by decide : 0 ≤ (3150:Int)) hH)
  omega

#print axioms later_bound_expansion
#print axioms later_bound

-- quartic_bound 90 positive monomials; minimum coefficient 1
def quartic_bound_pospoly (B H : Int) : Int :=
  2*B^13 + 16*B^12*H + 124*B^12 + 55*B^11*H^2 + 894*B^11*H + 3498*B^11 + 106*B^10*H^3 + 2741*B^10*H^2 + 22526*B^10*H + 59360*B^10 + 125*B^9*H^4 + 4649*B^9*H^3 + 60928*B^9*H^2 + 337810*B^9*H + 674868*B^9 + 92*B^8*H^5 + 4740*B^8*H^4 + 89712*B^8*H^3 + 795462*B^8*H^2 + 3350478*B^8*H + 5416624*B^8 + 41*B^7*H^6 + 2944*B^7*H^5 + 77731*B^7*H^4 + 1000000*B^7*H^3 + 6758164*B^7*H^2 + 23091022*B^7*H + 31494988*B^7 + 10*B^6*H^7 + 1069*B^6*H^6 + 39842*B^6*H^5 + 720713*B^6*H^4 + 7104652*B^6*H^3 + 39097622*B^6*H^2 + 113023182*B^6*H + 133912088*B^6 + 1*B^5*H^8 + 201*B^5*H^7 + 11442*B^5*H^6 + 296343*B^5*H^5 + 4144612*B^5*H^4 + 33473207*B^5*H^3 + 156535610*B^5*H^2 + 394372126*B^5*H + 414849570*B^5 + 14*B^4*H^8 + 1592*B^4*H^7 + 64751*B^4*H^6 + 1317458*B^4*H^5 + 15250771*B^4*H^4 + 105402212*B^4*H^3 + 431743240*B^4*H^2 + 969356886*B^4*H + 920973396*B^4 + 73*B^3*H^8 + 6307*B^3*H^7 + 207847*B^3*H^6 + 3563929*B^3*H^5 + 35714352*B^3*H^4 + 217914836*B^3*H^3 + 799992677*B^3*H^2 + 1629142716*B^3*H + 1417665834*B^3 + 174*B^2*H^8 + 13090*B^2*H^7 + 376552*B^2*H^6 + 5702886*B^2*H^5 + 51097546*B^2*H^4 + 281830288*B^2*H^3 + 944170581*B^2*H^2 + 1769070204*B^2*H + 1426485384*B^2 + 187*B*H^8 + 13480*B*H^7 + 356436*B*H^6 + 4931164*B*H^5 + 40463617*B*H^4 + 205425516*B*H^3 + 637024950*B*H^2 + 1110930120*B*H + 838108296*B + 69*H^8 + 5352*H^7 + 136098*H^6 + 1766670*H^5 + 13525935*H^4 + 64098630*H^3 + 186044850*H^2 + 304762500*H + 216794880

theorem quartic_bound_expansion (B H : Int) :
  -C B * (E B H)^4 + N B H * (d B H - 1) * C B * (E B H)^3 - (H+2)*(N B H)^2*(d B H-1)*(b B+2)*(b B+3)*(E B H)^2 + (H+2)*(H+1)*d B H*(b B+2)*(N B H)^3*E B H - (H+2)*(H+1)*H*(d B H-1)*(N B H)^4 = quartic_bound_pospoly B H := by
  simp only [quartic_bound_pospoly, C, E, N, D, b, d]
  grind

theorem quartic_bound (B H : Int) (hB : 0 ≤ B) (hH : 0 ≤ H) :
  0 < -C B * (E B H)^4 + N B H * (d B H - 1) * C B * (E B H)^3 - (H+2)*(N B H)^2*(d B H-1)*(b B+2)*(b B+3)*(E B H)^2 + (H+2)*(H+1)*d B H*(b B+2)*(N B H)^3*E B H - (H+2)*(H+1)*H*(d B H-1)*(N B H)^4 := by
  rw [quartic_bound_expansion]
  unfold quartic_bound_pospoly
  have h0 : 0 ≤ 2*B^13 := (Int.mul_nonneg (by decide : 0 ≤ (2:Int)) (Int.pow_nonneg hB))
  have h1 : 0 ≤ 16*B^12*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (16:Int)) (Int.pow_nonneg hB)) hH)
  have h2 : 0 ≤ 124*B^12 := (Int.mul_nonneg (by decide : 0 ≤ (124:Int)) (Int.pow_nonneg hB))
  have h3 : 0 ≤ 55*B^11*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (55:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h4 : 0 ≤ 894*B^11*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (894:Int)) (Int.pow_nonneg hB)) hH)
  have h5 : 0 ≤ 3498*B^11 := (Int.mul_nonneg (by decide : 0 ≤ (3498:Int)) (Int.pow_nonneg hB))
  have h6 : 0 ≤ 106*B^10*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (106:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h7 : 0 ≤ 2741*B^10*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (2741:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h8 : 0 ≤ 22526*B^10*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (22526:Int)) (Int.pow_nonneg hB)) hH)
  have h9 : 0 ≤ 59360*B^10 := (Int.mul_nonneg (by decide : 0 ≤ (59360:Int)) (Int.pow_nonneg hB))
  have h10 : 0 ≤ 125*B^9*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (125:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h11 : 0 ≤ 4649*B^9*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (4649:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h12 : 0 ≤ 60928*B^9*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (60928:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h13 : 0 ≤ 337810*B^9*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (337810:Int)) (Int.pow_nonneg hB)) hH)
  have h14 : 0 ≤ 674868*B^9 := (Int.mul_nonneg (by decide : 0 ≤ (674868:Int)) (Int.pow_nonneg hB))
  have h15 : 0 ≤ 92*B^8*H^5 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (92:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h16 : 0 ≤ 4740*B^8*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (4740:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h17 : 0 ≤ 89712*B^8*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (89712:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h18 : 0 ≤ 795462*B^8*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (795462:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h19 : 0 ≤ 3350478*B^8*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (3350478:Int)) (Int.pow_nonneg hB)) hH)
  have h20 : 0 ≤ 5416624*B^8 := (Int.mul_nonneg (by decide : 0 ≤ (5416624:Int)) (Int.pow_nonneg hB))
  have h21 : 0 ≤ 41*B^7*H^6 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (41:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h22 : 0 ≤ 2944*B^7*H^5 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (2944:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h23 : 0 ≤ 77731*B^7*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (77731:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h24 : 0 ≤ 1000000*B^7*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1000000:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h25 : 0 ≤ 6758164*B^7*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (6758164:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h26 : 0 ≤ 23091022*B^7*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (23091022:Int)) (Int.pow_nonneg hB)) hH)
  have h27 : 0 ≤ 31494988*B^7 := (Int.mul_nonneg (by decide : 0 ≤ (31494988:Int)) (Int.pow_nonneg hB))
  have h28 : 0 ≤ 10*B^6*H^7 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (10:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h29 : 0 ≤ 1069*B^6*H^6 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1069:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h30 : 0 ≤ 39842*B^6*H^5 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (39842:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h31 : 0 ≤ 720713*B^6*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (720713:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h32 : 0 ≤ 7104652*B^6*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (7104652:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h33 : 0 ≤ 39097622*B^6*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (39097622:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h34 : 0 ≤ 113023182*B^6*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (113023182:Int)) (Int.pow_nonneg hB)) hH)
  have h35 : 0 ≤ 133912088*B^6 := (Int.mul_nonneg (by decide : 0 ≤ (133912088:Int)) (Int.pow_nonneg hB))
  have h36 : 0 ≤ 1*B^5*H^8 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h37 : 0 ≤ 201*B^5*H^7 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (201:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h38 : 0 ≤ 11442*B^5*H^6 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (11442:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h39 : 0 ≤ 296343*B^5*H^5 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (296343:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h40 : 0 ≤ 4144612*B^5*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (4144612:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h41 : 0 ≤ 33473207*B^5*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (33473207:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h42 : 0 ≤ 156535610*B^5*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (156535610:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h43 : 0 ≤ 394372126*B^5*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (394372126:Int)) (Int.pow_nonneg hB)) hH)
  have h44 : 0 ≤ 414849570*B^5 := (Int.mul_nonneg (by decide : 0 ≤ (414849570:Int)) (Int.pow_nonneg hB))
  have h45 : 0 ≤ 14*B^4*H^8 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (14:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h46 : 0 ≤ 1592*B^4*H^7 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1592:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h47 : 0 ≤ 64751*B^4*H^6 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (64751:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h48 : 0 ≤ 1317458*B^4*H^5 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1317458:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h49 : 0 ≤ 15250771*B^4*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (15250771:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h50 : 0 ≤ 105402212*B^4*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (105402212:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h51 : 0 ≤ 431743240*B^4*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (431743240:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h52 : 0 ≤ 969356886*B^4*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (969356886:Int)) (Int.pow_nonneg hB)) hH)
  have h53 : 0 ≤ 920973396*B^4 := (Int.mul_nonneg (by decide : 0 ≤ (920973396:Int)) (Int.pow_nonneg hB))
  have h54 : 0 ≤ 73*B^3*H^8 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (73:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h55 : 0 ≤ 6307*B^3*H^7 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (6307:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h56 : 0 ≤ 207847*B^3*H^6 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (207847:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h57 : 0 ≤ 3563929*B^3*H^5 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (3563929:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h58 : 0 ≤ 35714352*B^3*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (35714352:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h59 : 0 ≤ 217914836*B^3*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (217914836:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h60 : 0 ≤ 799992677*B^3*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (799992677:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h61 : 0 ≤ 1629142716*B^3*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1629142716:Int)) (Int.pow_nonneg hB)) hH)
  have h62 : 0 ≤ 1417665834*B^3 := (Int.mul_nonneg (by decide : 0 ≤ (1417665834:Int)) (Int.pow_nonneg hB))
  have h63 : 0 ≤ 174*B^2*H^8 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (174:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h64 : 0 ≤ 13090*B^2*H^7 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (13090:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h65 : 0 ≤ 376552*B^2*H^6 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (376552:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h66 : 0 ≤ 5702886*B^2*H^5 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (5702886:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h67 : 0 ≤ 51097546*B^2*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (51097546:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h68 : 0 ≤ 281830288*B^2*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (281830288:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h69 : 0 ≤ 944170581*B^2*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (944170581:Int)) (Int.pow_nonneg hB)) (Int.pow_nonneg hH))
  have h70 : 0 ≤ 1769070204*B^2*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1769070204:Int)) (Int.pow_nonneg hB)) hH)
  have h71 : 0 ≤ 1426485384*B^2 := (Int.mul_nonneg (by decide : 0 ≤ (1426485384:Int)) (Int.pow_nonneg hB))
  have h72 : 0 ≤ 187*B*H^8 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (187:Int)) hB) (Int.pow_nonneg hH))
  have h73 : 0 ≤ 13480*B*H^7 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (13480:Int)) hB) (Int.pow_nonneg hH))
  have h74 : 0 ≤ 356436*B*H^6 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (356436:Int)) hB) (Int.pow_nonneg hH))
  have h75 : 0 ≤ 4931164*B*H^5 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (4931164:Int)) hB) (Int.pow_nonneg hH))
  have h76 : 0 ≤ 40463617*B*H^4 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (40463617:Int)) hB) (Int.pow_nonneg hH))
  have h77 : 0 ≤ 205425516*B*H^3 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (205425516:Int)) hB) (Int.pow_nonneg hH))
  have h78 : 0 ≤ 637024950*B*H^2 := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (637024950:Int)) hB) (Int.pow_nonneg hH))
  have h79 : 0 ≤ 1110930120*B*H := (Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (1110930120:Int)) hB) hH)
  have h80 : 0 ≤ 838108296*B := (Int.mul_nonneg (by decide : 0 ≤ (838108296:Int)) hB)
  have h81 : 0 ≤ 69*H^8 := (Int.mul_nonneg (by decide : 0 ≤ (69:Int)) (Int.pow_nonneg hH))
  have h82 : 0 ≤ 5352*H^7 := (Int.mul_nonneg (by decide : 0 ≤ (5352:Int)) (Int.pow_nonneg hH))
  have h83 : 0 ≤ 136098*H^6 := (Int.mul_nonneg (by decide : 0 ≤ (136098:Int)) (Int.pow_nonneg hH))
  have h84 : 0 ≤ 1766670*H^5 := (Int.mul_nonneg (by decide : 0 ≤ (1766670:Int)) (Int.pow_nonneg hH))
  have h85 : 0 ≤ 13525935*H^4 := (Int.mul_nonneg (by decide : 0 ≤ (13525935:Int)) (Int.pow_nonneg hH))
  have h86 : 0 ≤ 64098630*H^3 := (Int.mul_nonneg (by decide : 0 ≤ (64098630:Int)) (Int.pow_nonneg hH))
  have h87 : 0 ≤ 186044850*H^2 := (Int.mul_nonneg (by decide : 0 ≤ (186044850:Int)) (Int.pow_nonneg hH))
  have h88 : 0 ≤ 304762500*H := (Int.mul_nonneg (by decide : 0 ≤ (304762500:Int)) hH)
  omega

#print axioms quartic_bound_expansion
#print axioms quartic_bound

end ScherbakAOne94
