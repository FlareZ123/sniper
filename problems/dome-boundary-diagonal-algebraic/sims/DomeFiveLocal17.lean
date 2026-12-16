import Lean
open Lean.Grind
namespace DomeFiveLocal17
set_option maxHeartbeats 8000000
variable {F : Type} [CommRing F]
theorem bezout0 [IsCharP F 7] (x : F) :
  (2 + 2* x^1 + 2* x^2 + 2* x^4 + 2* x^5 + 3* x^6 + 1* x^7 + 2* x^8 + 5* x^9 + 4* x^10 + 6* x^11 + 6* x^12 + 5* x^13 + 3* x^15) * (4 + 4* x^2 + 6* x^3 + 6* x^4 + 5* x^5 + 3* x^6 + 4* x^7 + 1* x^8 + 4* x^9 + 6* x^10 + 2* x^11 + 1* x^12 + 4* x^13 + 3* x^14 + 1* x^15) + (1* x^1 + 3* x^2 + 6* x^3 + 2* x^4 + 2* x^5 + 1* x^6 + 3* x^7 + 6* x^8 + 6* x^10 + 1* x^12 + 4* x^13 + 1* x^14) * (6 + 1* x^1 + 4* x^2 + 4* x^4 + 1* x^5 + 3* x^6 + 5* x^8 + 2* x^9 + 6* x^10 + 1* x^12 + 2* x^14 + 3* x^15 + 4* x^16) = 1 := by grind
#print axioms bezout0
theorem bezout1 [IsCharP F 7] (x : F) :
  (2 + 2* x^1 + 2* x^2 + 2* x^4 + 2* x^5 + 3* x^6 + 1* x^7 + 2* x^8 + 5* x^9 + 4* x^10 + 6* x^11 + 6* x^12 + 5* x^13 + 3* x^15) * (4 + 4* x^2 + 6* x^3 + 6* x^4 + 5* x^5 + 3* x^6 + 4* x^7 + 1* x^8 + 4* x^9 + 6* x^10 + 2* x^11 + 1* x^12 + 4* x^13 + 3* x^14 + 1* x^15) + (1* x^1 + 3* x^2 + 6* x^3 + 2* x^4 + 2* x^5 + 1* x^6 + 3* x^7 + 6* x^8 + 6* x^10 + 1* x^12 + 4* x^13 + 1* x^14) * (6 + 1* x^1 + 4* x^2 + 4* x^4 + 1* x^5 + 3* x^6 + 5* x^8 + 2* x^9 + 6* x^10 + 1* x^12 + 2* x^14 + 3* x^15 + 4* x^16) = 1 := by grind
#print axioms bezout1
theorem bezout2 [IsCharP F 7] (x : F) :
  (2 + 6* x^1 + 5* x^2 + 1* x^3 + 5* x^4 + 1* x^5 + 6* x^6 + 3* x^7 + 2* x^8 + 1* x^9 + 2* x^10 + 1* x^11 + 1* x^12 + 4* x^13) * (6 + 4* x^1 + 6* x^4 + 3* x^5 + 1* x^6 + 2* x^8 + 2* x^10 + 4* x^11 + 2* x^12 + 1* x^13 + 3* x^14 + 4* x^15 + 3* x^16) + (5 + 4* x^1 + 2* x^3 + 3* x^4 + 4* x^5 + 1* x^6 + 2* x^8 + 2* x^9 + 3* x^10 + 1* x^11 + 2* x^12 + 4* x^13 + 5* x^14 + 5* x^15) * (2 + 5* x^1 + 2* x^2 + 5* x^3 + 6* x^4 + 1* x^6 + 4* x^7 + 1* x^9 + 5* x^10 + 4* x^12 + 6* x^14) = 1 := by grind
#print axioms bezout2
theorem bezout3 [IsCharP F 7] (x : F) :
  (4 + 4* x^1 + 1* x^2 + 6* x^3 + 3* x^4 + 5* x^5 + 2* x^6 + 3* x^7 + 5* x^8 + 3* x^9 + 3* x^10 + 4* x^11 + 3* x^12 + 3* x^13 + 5* x^14 + 3* x^15) * (4 + 5* x^2 + 2* x^3 + 2* x^4 + 6* x^5 + 5* x^7 + 4* x^8 + 1* x^10 + 3* x^11 + 3* x^15 + 2* x^16) + (3 + 1* x^1 + 3* x^2 + 3* x^3 + 6* x^4 + 3* x^5 + 6* x^6 + 2* x^7 + 4* x^8 + 2* x^10 + 2* x^11 + 2* x^12 + 6* x^13 + 5* x^14 + 4* x^15) * (2 + 1* x^1 + 6* x^2 + 1* x^3 + 1* x^4 + 5* x^5 + 1* x^6 + 2* x^7 + 1* x^8 + 3* x^9 + 4* x^10 + 3* x^11 + 6* x^12 + 5* x^13 + 3* x^14 + 5* x^15 + 2* x^16) = 1 := by grind
#print axioms bezout3
theorem obstruction [IsCharP F 11] (i a b : F) (hi : i*i = -1)
    (ha : 6*a = 3+9*i) (hb : 10*b=6+4*i) (hc : 9*(a+b)=2) : False := by grind
theorem rank0 [IsCharP F 11] (i a b c d : F) (hi : i*i = -1)
    (h0 : i*a+(3+5*i)*b=0) (h2 : (8+5*i)*c+i*d=0)
    (h5 : 6*b=0) (h6 : 10*c=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by grind
theorem rank1 [IsCharP F 11] (i a b c d : F) (hi : i*i = -1)
    (h0 : 8*i*b+c=0) (h2 : 8*i*a+d=0)
    (h5 : 8*c=0) (h6 : 8*d=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by grind
#print axioms obstruction
#print axioms rank0
#print axioms rank1
end DomeFiveLocal17
