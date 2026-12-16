import Std

theorem triple_comparison (H a alpha beta m t v : Int)
    (h : H*a*m*v = alpha*H^2*m*t + beta) :
    H*a*m*v-alpha*H^2*m*t=beta := by omega

theorem constant_comparison (H c g A B s t : Int)
    (h : (A*H^2+B)*s=H^2*t+c*g) :
    c*g=(A*s-t)*H^2+B*s := by grind

theorem inverse_remainder (H x y a b c : Int)
    (h : H*x^2+H^2*y+a*H^2*x+b*x+c=0) :
    b*x+c=H*(-x^2-H*y-a*H*x) := by grind

theorem square_remainder (H x y a b : Int)
    (h : x^2+H*y+a*H^2+b=0) :
    x^2+b=H*(-y-a*H) := by grind

theorem cofactor_recursion (c m l r0 r1 r2 s : Int)
    (h : s=c*r2+m*r1+l*l*r0) :
    c*r2=s-m*r1-l*l*r0 := by omega

#print axioms triple_comparison
#print axioms constant_comparison
#print axioms inverse_remainder
#print axioms square_remainder
#print axioms cofactor_recursion
