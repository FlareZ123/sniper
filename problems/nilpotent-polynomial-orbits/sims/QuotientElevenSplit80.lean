import Std
namespace QuotientElevenSplit80

def R9 (a : Int) := 1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8
def R10 (a : Int) := R9 a+a^9
def R11 (a : Int) := R10 a+a^10
def B (a k : Int) := 1+a*(a-1)*k
def d (a k : Int) := k*(a*k-1)
def L (a k c : Int) := 1+(a-1)*(k-1+c*B a k)
def G1 (a k : Int) := 11*k+1+2*a+3*a^2+4*a^3+5*a^4+6*a^5+7*a^6+8*a^7+9*a^8+10*a^9

theorem terminal (a k c : Int) :
  a^11-(1+(a-1)*B a k+(k-1)*B a k*(B a k-1)+c*B a k*(B a k-1)*(B a k-a))
    = a*(a-1)*(R10 a-d a k*L a k c) := by
  simp [R9,R10,B,d,L]
  grind

theorem B_linear (a k : Int) : a*(a-1)*G1 a k-11*B a k = (10*a-11)*R11 a := by
  simp [G1,B,R11,R10,R9]
  grind

theorem split_adjacent (a k : Int) : a*(k+R9 a)-(a*k-1)=R10 a := by
  simp [R9,R10]
  grind

theorem B_adjacent (a k : Int) : B a k-(a-1)*(a*k-1)=a := by
  simp [B]
  grind

theorem q_congruence (a k c : Int) (h : R10 a=d a k*L a k c) : (a-1) ∣ k*k-k-10 := by
  have hR : R10 a-10=(a-1)*(9+8*a+7*a^2+6*a^3+5*a^4+4*a^5+3*a^6+2*a^7+a^8) := by
    simp [R10,R9];grind
  have hD : d a k*L a k c-(k*k-k)=(a-1)*(k*k+d a k*(k-1+c*B a k)) := by
    simp [d,L];grind
  refine ⟨9+8*a+7*a^2+6*a^3+5*a^4+4*a^5+3*a^6+2*a^7+a^8-(k*k+d a k*(k-1+c*B a k)),?_⟩
  grind

theorem five_overlap (z : Int) : (25:Int) ∣ R10 (1+5*z)-10 := by
  refine ⟨9*z+120*z^2+1050*z^3+6300*z^4+26250*z^5+75000*z^6+140625*z^7+156250*z^8+78125*z^9,?_⟩
  simp [R10,R9]
  grind

#print axioms terminal
#print axioms B_linear
#print axioms split_adjacent
#print axioms B_adjacent
#print axioms q_congruence
#print axioms five_overlap
end QuotientElevenSplit80
