import Std
namespace BinaryGridReviewAgent11
def hS (n : Rat) (a c : Nat) : Rat :=
  2*a*(2*(a:Rat)-1)+2*c*(2*(c:Rat)-1)+8*a*c*(2/n-1)
def hZ (b : Nat) : Rat := 2*b*(2*(b:Rat)-1)
def cubature (a c b : Nat) : Rat :=
  (8192/621:Rat)*(1^a*0^c*(69/64:Rat)^b+0^a*1^c*(69/64:Rat)^b)+
  (9472/621:Rat)*(1^a*0^c*0^b+0^a*1^c*0^b)+
  (112/9:Rat)*((1/2:Rat)^a*(1/2:Rat)^c*0^b)+(13/48:Rat)*(0^a*0^c*1^b)
theorem moment_S3 : hS 9 3 0+(10/9:Rat)*hZ 0=30 := by decide +kernel
theorem moment_S2T : hS 9 2 1+(10/9:Rat)*hZ 0=14/9 := by decide +kernel
theorem moment_S2Z : hS 9 2 0+(10/9:Rat)*hZ 1=128/9 := by decide +kernel
theorem moment_ST2 : hS 9 1 2+(10/9:Rat)*hZ 0=14/9 := by decide +kernel
theorem moment_STZ : hS 9 1 1+(10/9:Rat)*hZ 1=0 := by decide +kernel
theorem moment_SZ2 : hS 9 1 0+(10/9:Rat)*hZ 2=46/3 := by decide +kernel
theorem moment_T3 : hS 9 0 3+(10/9:Rat)*hZ 0=30 := by decide +kernel
theorem moment_T2Z : hS 9 0 2+(10/9:Rat)*hZ 1=128/9 := by decide +kernel
theorem moment_TZ2 : hS 9 0 1+(10/9:Rat)*hZ 2=46/3 := by decide +kernel
theorem moment_Z3 : hS 9 0 0+(10/9:Rat)*hZ 3=100/3 := by decide +kernel
theorem cubature_weights_positive :
 (0:Rat)<8192/621 ∧ (0:Rat)<9472/621 ∧ (0:Rat)<112/9 ∧ (0:Rat)<13/48 := by decide +kernel
theorem cubature_table_matches_S3 : cubature 3 0 0=30 := by decide +kernel
theorem cubature_table_matches_S2T : cubature 2 1 0=14/9 := by decide +kernel
theorem cubature_table_matches_S2Z : cubature 2 0 1=128/9 := by decide +kernel
theorem cubature_table_matches_ST2 : cubature 1 2 0=14/9 := by decide +kernel
theorem cubature_table_matches_STZ : cubature 1 1 1=0 := by decide +kernel
theorem cubature_table_matches_SZ2 : cubature 1 0 2=46/3 := by decide +kernel
theorem cubature_table_matches_T3 : cubature 0 3 0=30 := by decide +kernel
theorem cubature_table_matches_T2Z : cubature 0 2 1=128/9 := by decide +kernel
theorem cubature_table_matches_TZ2 : cubature 0 1 2=46/3 := by decide +kernel
theorem cubature_table_matches_Z3 : cubature 0 0 3=100/3 := by decide +kernel
theorem F_s_j1 : 2*(-4+(35/4:Rat)*6)=97 := by decide +kernel
theorem F_s_j_other : 2*(4-19/2:Rat)=-11 := by decide +kernel
theorem F_y_j12 : 2*(24+19:Rat)=86 := by decide +kernel
theorem F_y_j_other : 2*(8+19:Rat)=54 := by decide +kernel
theorem G_y_j12 : (0:Rat)=0 := by decide +kernel
theorem G_y_j_other : 2*(-1:Rat)=-2 := by decide +kernel
theorem R3_z_second : 2*(27+9*4:Rat)=126 := by decide +kernel
theorem R3_s_j1 : 2*(27*2+9*16:Rat)=396 := by decide +kernel
theorem R3_s_jother : 2*(27*2+9*4:Rat)=180 := by decide +kernel
theorem R3_y_j12 : 2*(27*2+9*4:Rat)=180 := by decide +kernel
theorem R3_y_jother : 2*(27*2:Rat)=108 := by decide +kernel
theorem F_s_average_numerator (n:Int) : 97+(n-1)*(-11)=108-11*n := by omega
theorem F_z_second_derivative : 30-48+35/2=(-1/2:Rat) := by decide +kernel
def hsR3Num (n:Int) : Int := 396+(n-1)*180
theorem hsR3Num_closed (n:Int) : hsR3Num n=180*n+216 := by simp [hsR3Num]; omega
theorem hsR3Num_bound (n:Int) (hn:1≤n) : hsR3Num n≤396*n := by simp [hsR3Num]; omega
def hyFNum (n:Int) : Int := 2*86+(n-2)*54
theorem hyFNum_closed (n:Int) : hyFNum n=54*n+64 := by simp [hyFNum]; omega
def hyR3Num (n:Int) : Int := 2*180+(n-2)*108
theorem hyR3Num_closed (n:Int) : hyR3Num n=108*n+144 := by simp [hyR3Num]; omega
theorem F_s_negative_bound (n:Int) (hn:10≤n) : 5*(108-11*n)≤-n := by omega
theorem combined_s_negative (n:Int) (hn:10≤n) :
  4000*(108-11*n)+(180*n+216)<0 := by omega
theorem combined_z_negative : (-1/2:Rat)+126/4000<0 := by decide +kernel
theorem combined_s_margin : (-1/5:Rat)+396/4000<0 := by decide +kernel
def aNum (n:Int) : Int := 4000*(108-11*n)+(180*n+216)
def gNum (n:Int) : Int := 4000*(54*n+64)+(108*n+144)
def cNum (n:Int) : Int := gNum n-aNum n
theorem alpha_adjustment (n:Int) : 2*aNum n-gNum n+cNum n=aNum n := by simp [cNum]; omega
theorem gamma_adjustment (n:Int) : gNum n-cNum n=aNum n := by simp [cNum]; omega
#print axioms moment_S3
#print axioms moment_S2T
#print axioms moment_S2Z
#print axioms moment_ST2
#print axioms moment_STZ
#print axioms moment_SZ2
#print axioms moment_T3
#print axioms moment_T2Z
#print axioms moment_TZ2
#print axioms moment_Z3
#print axioms cubature_weights_positive
#print axioms combined_s_negative
#print axioms combined_z_negative
#print axioms combined_s_margin
#print axioms alpha_adjustment
#print axioms gamma_adjustment
end BinaryGridReviewAgent11

namespace BinaryGridReviewJetsAgent11
structure Jet where
 c0 : Rat
 c1 : Rat
 c2 : Rat
 deriving DecidableEq, Repr
def jadd (x y:Jet):Jet := ⟨x.c0+y.c0,x.c1+y.c1,x.c2+y.c2⟩
def jsub (x y:Jet):Jet := ⟨x.c0-y.c0,x.c1-y.c1,x.c2-y.c2⟩
def jscale (a:Rat) (x:Jet):Jet := ⟨a*x.c0,a*x.c1,a*x.c2⟩
def jmul (x y:Jet):Jet :=
 ⟨x.c0*y.c0,x.c0*y.c1+x.c1*y.c0,x.c0*y.c2+x.c1*y.c1+x.c2*y.c0⟩
def jpow (x:Jet):Nat→Jet
 | 0 => ⟨1,0,0⟩
 | n+1 => jmul (jpow x n) x
def jF (s z v:Jet):Jet :=
 let S:=jpow s 2
 let Z:=jpow z 2
 jadd (jmul Z (jpow (jsub Z (jscale 2 v)) 2))
  (jscale (19/4:Rat) (jmul (jmul S Z) (jsub (jscale 2 v) S)))
def jR3 (s z v:Jet):Jet := jpow (jadd (jadd (jpow s 2) (jpow z 2)) v) 3
def jG (s e3:Jet):Jet := jmul (jpow s 3) e3
def one:Jet := ⟨1,0,0⟩
def sPath:Jet := ⟨1,1,0⟩
def zPath:Jet := ⟨1,1,0⟩
def vSOne:Jet := ⟨1,2,1⟩
def vSOther:Jet := ⟨1,0,1⟩
def vY12:Jet := ⟨1,2,2⟩
def vYOther:Jet := ⟨1,0,2⟩
theorem F_s_j1_coeff : (jF sPath one vSOne).c2=97/2 := by decide +kernel
theorem F_s_other_coeff : (jF sPath one vSOther).c2=-11/2 := by decide +kernel
theorem F_z_coeff : (jF one zPath one).c2=-1/4 := by decide +kernel
theorem F_y12_coeff : (jF one one vY12).c2=43 := by decide +kernel
theorem F_yother_coeff : (jF one one vYOther).c2=27 := by decide +kernel
theorem R3_s_j1_coeff : (jR3 sPath one vSOne).c2=198 := by decide +kernel
theorem R3_s_other_coeff : (jR3 sPath one vSOther).c2=90 := by decide +kernel
theorem R3_z_coeff : (jR3 one zPath one).c2=63 := by decide +kernel
theorem R3_y12_coeff : (jR3 one one vY12).c2=90 := by decide +kernel
theorem R3_yother_coeff : (jR3 one one vYOther).c2=54 := by decide +kernel
theorem G_y12_coeff : (jG one ⟨0,0,0⟩).c2=0 := by decide +kernel
theorem G_yother_coeff : (jG one ⟨0,0,-1⟩).c2=-1 := by decide +kernel
#print axioms F_s_j1_coeff
#print axioms F_s_other_coeff
#print axioms F_z_coeff
#print axioms F_y12_coeff
#print axioms F_yother_coeff
#print axioms R3_s_j1_coeff
#print axioms R3_s_other_coeff
#print axioms R3_z_coeff
#print axioms R3_y12_coeff
#print axioms R3_yother_coeff
#print axioms G_y12_coeff
#print axioms G_yother_coeff
end BinaryGridReviewJetsAgent11
