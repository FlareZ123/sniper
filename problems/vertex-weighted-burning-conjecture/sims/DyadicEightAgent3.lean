import Std.Tactic

theorem eight_x_bounds (k x : Int) (hk0 : 0<=k) (hk1 : k<=8)
    (hl : -k<=x) (hu : x<=3*k) (hu' : x<=13-k) : -8<=x ∧ x<=9 := by omega

theorem eight_start_bounds (b x a : Int) (hb : -8<=b ∧ b<=2)
    (hx : -8<=x ∧ x<=9) (ha : a=b+x) : -16<=a ∧ a<=11 := by omega

theorem eight_query_bounds (a b h d e A B C : Int)
    (ha : -16<=a ∧ a<=11) (hb : -2<=b ∧ b<=1)
    (hh : 0<=h ∧ h<=1) (hd : 0<=d ∧ d<=1) (he : 0<=e ∧ e<=1)
    (hA : A=a+1+h+b) (hB : B=A-d) (hC : C=B-e+b) :
    (-22<=a ∧ a<=22) ∧ (-22<=a+1 ∧ a+1<=22) ∧
    (-22<=A ∧ A<=22) ∧ (-22<=B-1 ∧ B-1<=22) ∧
    (-22<=C ∧ C<=22) := by omega

theorem affine_separation (q M N c d : Int) (hq : 46<=q) (hMN : M<N)
    (hc : -22<=c ∧ c<=22) (hd : -22<=d ∧ d<=22) :
    M*q+c+2<=N*q+d := by
  have h := Int.mul_le_mul_of_nonneg_right (show M+1<=N by omega) (show 0<=q by omega)
  rw [Int.add_mul,Int.one_mul] at h
  omega

theorem packed_bands (a q : Int) (ha : 2<=a) (hq : a<=q ∧ q<=2*a-2) :
    (a<=q ∧ q<=2*a-2) ∧
    (2*a-1<=2*q-1 ∧ 2*q<=4*a-4) ∧
    (4*a-3<=4*q-3 ∧ 4*q<=8*a-8) ∧
    (8*a-6<=8*q-6 ∧ 8*q+1<=16*a-15) := by omega

theorem packed_disjoint (a : Int) (ha : 2<=a) :
    a-1<a ∧ 2*a-2<2*a-1 ∧ 4*a-4<4*a-3 ∧ 8*a-8<8*a-7 ∧ 8*a-7<8*a-6 := by omega

theorem fifteen_count (H a t : Int) (h : H+14=16*a+t) : H-a=15*(a-1)+1+t := by omega

theorem fifteen_loss (H a t : Int) (h : H+14=16*a+t) :
    15*(4*(a-1)+2*(1+t))=4*(H-a)+26*(1+t) := by omega

theorem fifteen_contract (H a t : Int) (h : H+14=16*a+t) (ht : 0<=t) : 16*(a-1)<=H-1 := by omega

#print axioms eight_x_bounds
#print axioms eight_start_bounds
#print axioms eight_query_bounds
#print axioms affine_separation
#print axioms packed_bands
#print axioms packed_disjoint
#print axioms fifteen_count
#print axioms fifteen_loss
#print axioms fifteen_contract
