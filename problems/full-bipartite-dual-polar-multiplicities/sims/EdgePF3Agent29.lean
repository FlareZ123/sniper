import Std
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace Agent29PF3

def H (q v a : Int) : Int :=
  let g := 1+q*v
  let f2 := a*a*q+(a+1)*(q-1)
  let K := (q+1)*(q*q+q+1)
  K*(a*a*g*g-2*g+v)-2*f2*g*v*(q*q+q+1)+(q*f2+(a+1)*(q*q-1))*v*(v-1)
def C (q v : Int) : Int := (q ^ 2 * v + q + 1) * (q ^ 3 * v + q ^ 2 + q + 1)
def Cq (q v : Int) : Int := 5 * q ^ 4 * v ^ 2 + 8 * q ^ 3 * v + 6 * q ^ 2 * v + 3 * q ^ 2 + 2 * q * v + 4 * q + 2
def Cv (q v : Int) : Int := 2 * q ^ 5 * v + 2 * q ^ 4 + 2 * q ^ 3 + q ^ 2
def B (q v : Int) : Int := v * (q - 1) * (2 * q ^ 3 * v + 2 * q ^ 2 * v + 2 * q ^ 2 + 4 * q - v + 3)
def Bq (q v : Int) : Int := 8 * q ^ 3 * v ^ 2 + 6 * q ^ 2 * v - 4 * q * v ^ 2 + 4 * q * v - v ^ 2 - v
def Bv (q v : Int) : Int := 4 * q ^ 4 * v + 2 * q ^ 3 - 4 * q ^ 2 * v + 2 * q ^ 2 - 2 * q * v - q + 2 * v - 3
def A (q v : Int) : Int := 2 * q ^ 4 * v ^ 2 + 2 * q ^ 4 * v + 5 * q ^ 3 * v + 2 * q ^ 3 - 2 * q ^ 2 * v ^ 2 + 4 * q ^ 2 * v + 4 * q ^ 2 - q * v ^ 2 - q * v + 4 * q + v ^ 2 - 4 * v + 2
def Aq (q v : Int) : Int := 8 * q ^ 3 * v ^ 2 + 8 * q ^ 3 * v + 15 * q ^ 2 * v + 6 * q ^ 2 - 4 * q * v ^ 2 + 8 * q * v + 8 * q - v ^ 2 - v + 4
def Av (q v : Int) : Int := 4 * q ^ 4 * v + 2 * q ^ 4 + 5 * q ^ 3 - 4 * q ^ 2 * v + 4 * q ^ 2 - 2 * q * v - q + 2 * v - 4
theorem split (q v a : Int) : H q v a = C q v*a^2-B q v*a-A q v := by
  unfold H C B A; grind

def Nq (q v a : Int) : Int := a*(B q v*Cq q v-Bq q v*C q v)+(A q v*Cq q v-Aq q v*C q v)
def Nv (q v a : Int) : Int := a*(B q v*Cv q v-Bv q v*C q v)+(A q v*Cv q v-Av q v*C q v)
def Ha (q v a : Int) : Int := 2*C q v*a-B q v

theorem b_pos (u w : Int) (hu : 0 ≤ u) (hw : 0 ≤ w) : 0 < B (u+2) (w+1) := by
  have heq : B (u+2) (w+1) = 2 * u ^ 4 * w ^ 2 + 4 * u ^ 4 * w + 2 * u ^ 4 + 16 * u ^ 3 * w ^ 2 + 34 * u ^ 3 * w + 18 * u ^ 3 + 46 * u ^ 2 * w ^ 2 + 106 * u ^ 2 * w + 60 * u ^ 2 + 55 * u * w ^ 2 + 141 * u * w + 86 * u + 23 * w ^ 2 + 65 * w + 42 := by
    unfold B; grind
  rw [heq]
  apply Int.add_pos_of_nonneg_of_pos
  · repeat' first | apply Int.add_nonneg | apply Int.mul_nonneg | apply Int.pow_nonneg | assumption | decide
  · decide

theorem a_pos (u w : Int) (hu : 0 ≤ u) (hw : 0 ≤ w) : 0 < A (u+2) (w+1) := by
  have heq : A (u+2) (w+1) = 2 * u ^ 4 * w ^ 2 + 6 * u ^ 4 * w + 4 * u ^ 4 + 16 * u ^ 3 * w ^ 2 + 53 * u ^ 3 * w + 39 * u ^ 3 + 46 * u ^ 2 * w ^ 2 + 174 * u ^ 2 * w + 144 * u ^ 2 + 55 * u * w ^ 2 + 249 * u * w + 238 * u + 23 * w ^ 2 + 128 * w + 147 := by
    unfold A; grind
  rw [heq]
  apply Int.add_pos_of_nonneg_of_pos
  · repeat' first | apply Int.add_nonneg | apply Int.mul_nonneg | apply Int.pow_nonneg | assumption | decide
  · decide

theorem ha_pos (u w x : Int) (hu : 0 ≤ u) (hw : 0 ≤ w) (hx : 0 ≤ x) : 0 < Ha (u+2) (w+1) (x+1) := by
  have heq : Ha (u+2) (w+1) (x+1) = 2 * u ^ 5 * w ^ 2 * x + 2 * u ^ 5 * w ^ 2 + 4 * u ^ 5 * w * x + 4 * u ^ 5 * w + 2 * u ^ 5 * x + 2 * u ^ 5 + 20 * u ^ 4 * w ^ 2 * x + 18 * u ^ 4 * w ^ 2 + 44 * u ^ 4 * w * x + 40 * u ^ 4 * w + 24 * u ^ 4 * x + 22 * u ^ 4 + 80 * u ^ 3 * w ^ 2 * x + 64 * u ^ 3 * w ^ 2 + 196 * u ^ 3 * w * x + 162 * u ^ 3 * w + 118 * u ^ 3 * x + 100 * u ^ 3 + 160 * u ^ 2 * w ^ 2 * x + 114 * u ^ 2 * w ^ 2 + 442 * u ^ 2 * w * x + 336 * u ^ 2 * w + 298 * u ^ 2 * x + 238 * u ^ 2 + 160 * u * w ^ 2 * x + 105 * u * w ^ 2 + 504 * u * w * x + 363 * u * w + 388 * u * x + 302 * u + 64 * w ^ 2 * x + 41 * w ^ 2 + 232 * w * x + 167 * w + 210 * x + 168 := by
    unfold Ha C B; grind
  rw [heq]
  apply Int.add_pos_of_nonneg_of_pos
  · repeat' first | apply Int.add_nonneg | apply Int.mul_nonneg | apply Int.pow_nonneg | assumption | decide
  · decide

theorem Nq1 (u w : Int) (hu : 0 ≤ u) (hw : 0 ≤ w) : 0 < Nq (u+2) ((u+2)^2+(u+2)+1+w) 1 := by
  have heq : Nq (u+2) ((u+2)^2+(u+2)+1+w) 1 = 4 * u ^ 16 + 144 * u ^ 15 + 16 * u ^ 14 * w + 2430 * u ^ 14 + 496 * u ^ 13 * w + 25508 * u ^ 13 + 24 * u ^ 12 * w ^ 2 + 7126 * u ^ 12 * w + 186366 * u ^ 12 + 624 * u ^ 11 * w ^ 2 + 62854 * u ^ 11 * w + 1004524 * u ^ 11 + 16 * u ^ 10 * w ^ 3 + 7398 * u ^ 10 * w ^ 2 + 380000 * u ^ 10 * w + 4129933 * u ^ 10 + 336 * u ^ 9 * w ^ 3 + 52824 * u ^ 9 * w ^ 2 + 1664414 * u ^ 9 * w + 13202451 * u ^ 9 + 4 * u ^ 8 * w ^ 4 + 3138 * u ^ 8 * w ^ 3 + 252642 * u ^ 8 * w ^ 2 + 5440615 * u ^ 8 * w + 33134699 * u ^ 8 + 64 * u ^ 7 * w ^ 4 + 17118 * u ^ 7 * w ^ 3 + 851044 * u ^ 7 * w ^ 2 + 13462016 * u ^ 7 * w + 65418629 * u ^ 7 + 436 * u ^ 6 * w ^ 4 + 60198 * u ^ 6 * w ^ 3 + 2064911 * u ^ 6 * w ^ 2 + 25280617 * u ^ 6 * w + 101072135 * u ^ 6 + 1640 * u ^ 5 * w ^ 4 + 141912 * u ^ 5 * w ^ 3 + 3621587 * u ^ 5 * w ^ 2 + 35735168 * u ^ 5 * w + 120566887 * u ^ 5 + 3690 * u ^ 4 * w ^ 4 + 225417 * u ^ 4 * w ^ 3 + 4528142 * u ^ 4 * w ^ 2 + 37228885 * u ^ 4 * w + 108367224 * u ^ 4 + 5008 * u ^ 3 * w ^ 4 + 235184 * u ^ 3 * w ^ 3 + 3894278 * u ^ 3 * w ^ 2 + 27473104 * u ^ 3 * w + 70421114 * u ^ 3 + 3888 * u ^ 2 * w ^ 4 + 150514 * u ^ 2 * w ^ 3 + 2143548 * u ^ 2 * w ^ 2 + 13357392 * u ^ 2 * w + 30792204 * u ^ 2 + 1472 * u * w ^ 4 + 50476 * u * w ^ 3 + 649414 * u * w ^ 2 + 3703512 * u * w + 7883434 * u + 160 * w ^ 4 + 5632 * w ^ 3 + 72338 * w ^ 2 + 404576 * w + 835086 := by
    unfold Nq C B A Cq Bq Aq; grind
  rw [heq]
  apply Int.add_pos_of_nonneg_of_pos
  · repeat' first | apply Int.add_nonneg | apply Int.mul_nonneg | apply Int.pow_nonneg | assumption | decide
  · decide

theorem Nq2 (u w : Int) (hu : 0 ≤ u) (hw : 0 ≤ w) : 0 < Nq (u+2) ((u+2)^2+(u+2)+1+w) 2 := by
  have heq : Nq (u+2) ((u+2)^2+(u+2)+1+w) 2 = 6 * u ^ 16 + 216 * u ^ 15 + 24 * u ^ 14 * w + 3644 * u ^ 14 + 744 * u ^ 13 * w + 38228 * u ^ 13 + 36 * u ^ 12 * w ^ 2 + 10686 * u ^ 12 * w + 279011 * u ^ 12 + 936 * u ^ 11 * w ^ 2 + 94194 * u ^ 11 * w + 1501534 * u ^ 11 + 24 * u ^ 10 * w ^ 3 + 11094 * u ^ 10 * w ^ 2 + 568842 * u ^ 10 * w + 6159558 * u ^ 10 + 504 * u ^ 9 * w ^ 3 + 79164 * u ^ 9 * w ^ 2 + 2487266 * u ^ 9 * w + 19630238 * u ^ 9 + 6 * u ^ 8 * w ^ 4 + 4706 * u ^ 8 * w ^ 3 + 378186 * u ^ 8 * w ^ 2 + 8109834 * u ^ 8 * w + 49061817 * u ^ 8 + 96 * u ^ 7 * w ^ 4 + 25658 * u ^ 7 * w ^ 3 + 1271602 * u ^ 7 * w ^ 2 + 19994326 * u ^ 7 * w + 96321699 * u ^ 7 + 654 * u ^ 6 * w ^ 4 + 90140 * u ^ 6 * w ^ 3 + 3076582 * u ^ 6 * w ^ 2 + 37356553 * u ^ 6 * w + 147693779 * u ^ 6 + 2460 * u ^ 5 * w ^ 4 + 212132 * u ^ 5 * w ^ 3 + 5372804 * u ^ 5 * w ^ 2 + 52423110 * u ^ 5 * w + 174364095 * u ^ 5 + 5535 * u ^ 4 * w ^ 4 + 335988 * u ^ 4 * w ^ 3 + 6673856 * u ^ 4 * w ^ 2 + 54042381 * u ^ 4 * w + 154459626 * u ^ 4 + 7512 * u ^ 3 * w ^ 4 + 348844 * u ^ 3 * w ^ 3 + 5680553 * u ^ 3 * w ^ 2 + 39251022 * u ^ 3 * w + 98261732 * u ^ 3 + 5832 * u ^ 2 * w ^ 4 + 221303 * u ^ 2 * w ^ 3 + 3072229 * u ^ 2 * w ^ 2 + 18595736 * u ^ 2 * w + 41553848 * u ^ 2 + 2208 * u * w ^ 4 + 72850 * u * w ^ 3 + 898942 * u * w ^ 2 + 4912304 * u * w + 10024087 * u + 240 * w ^ 4 + 7656 * w ^ 3 + 90809 * w ^ 2 + 475169 * w + 926310 := by
    unfold Nq C B A Cq Bq Aq; grind
  rw [heq]
  apply Int.add_pos_of_nonneg_of_pos
  · repeat' first | apply Int.add_nonneg | apply Int.mul_nonneg | apply Int.pow_nonneg | assumption | decide
  · decide

theorem Nv1 (u w : Int) (hu : 0 ≤ u) (hw : 0 ≤ w) : 0 < Nv (u+2) ((u+2)^2+(u+2)+1+w) 1 := by
  have heq : Nv (u+2) ((u+2)^2+(u+2)+1+w) 1 = 2 * u ^ 13 + 55 * u ^ 12 + 4 * u ^ 11 * w + 698 * u ^ 11 + 90 * u ^ 10 * w + 5415 * u ^ 10 + 2 * u ^ 9 * w ^ 2 + 918 * u ^ 9 * w + 28667 * u ^ 9 + 35 * u ^ 8 * w ^ 2 + 5606 * u ^ 8 * w + 109445 * u ^ 8 + 270 * u ^ 7 * w ^ 2 + 22794 * u ^ 7 * w + 310317 * u ^ 7 + 1206 * u ^ 6 * w ^ 2 + 64890 * u ^ 6 * w + 662489 * u ^ 6 + 3445 * u ^ 5 * w ^ 2 + 132282 * u ^ 5 * w + 1066785 * u ^ 5 + 6558 * u ^ 4 * w ^ 2 + 193768 * u ^ 4 * w + 1282718 * u ^ 4 + 8390 * u ^ 3 * w ^ 2 + 200860 * u ^ 3 * w + 1123082 * u ^ 3 + 7042 * u ^ 2 * w ^ 2 + 141292 * u ^ 2 * w + 681080 * u ^ 2 + 3568 * u * w ^ 2 + 61244 * u * w + 258016 * u + 840 * w ^ 2 + 12516 * w + 46515 := by
    unfold Nv C B A Cv Bv Av; grind
  rw [heq]
  apply Int.add_pos_of_nonneg_of_pos
  · repeat' first | apply Int.add_nonneg | apply Int.mul_nonneg | apply Int.pow_nonneg | assumption | decide
  · decide

theorem Nv2 (u w : Int) (hu : 0 ≤ u) (hw : 0 ≤ w) : 0 < Nv (u+2) ((u+2)^2+(u+2)+1+w) 2 := by
  have heq : Nv (u+2) ((u+2)^2+(u+2)+1+w) 2 = 2 * u ^ 13 + 53 * u ^ 12 + 4 * u ^ 11 * w + 644 * u ^ 11 + 86 * u ^ 10 * w + 4746 * u ^ 10 + 2 * u ^ 9 * w ^ 2 + 830 * u ^ 9 * w + 23638 * u ^ 9 + 33 * u ^ 8 * w ^ 2 + 4736 * u ^ 8 * w + 83896 * u ^ 8 + 236 * u ^ 7 * w ^ 2 + 17706 * u ^ 7 * w + 217897 * u ^ 7 + 955 * u ^ 6 * w ^ 2 + 45406 * u ^ 6 * w + 418387 * u ^ 6 + 2396 * u ^ 5 * w ^ 2 + 81262 * u ^ 5 * w + 592465 * u ^ 5 + 3850 * u ^ 4 * w ^ 2 + 101318 * u ^ 4 * w + 609840 * u ^ 4 + 3981 * u ^ 3 * w ^ 2 + 86514 * u ^ 3 * w + 443682 * u ^ 3 + 2635 * u ^ 2 * w ^ 2 + 49058 * u ^ 2 * w + 217981 * u ^ 2 + 1104 * u * w ^ 2 + 17546 * u * w + 66967 * u + 252 * w ^ 2 + 3318 * w + 10542 := by
    unfold Nv C B A Cv Bv Av; grind
  rw [heq]
  apply Int.add_pos_of_nonneg_of_pos
  · repeat' first | apply Int.add_nonneg | apply Int.mul_nonneg | apply Int.pow_nonneg | assumption | decide
  · decide

#print axioms split
#print axioms b_pos
#print axioms a_pos
#print axioms ha_pos
#print axioms Nq1
#print axioms Nq2
#print axioms Nv1
#print axioms Nv2
end Agent29PF3
