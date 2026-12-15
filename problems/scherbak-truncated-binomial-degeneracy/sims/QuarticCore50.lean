import Lean

/- Scalar algebra underlying the maximal quartic multiplicity classification. -/
theorem centered_quartic (j H p q Z : Int)
    (hZ : Z=2*q*j-2*H*p-3*q) :
    16*(q^4*j*(j-1)*(j-2)*(j-3)-4*H*p*q^3*j*(j-1)*(j-2)+
      6*H*(H-1)*p^2*q^2*j*(j-1)-4*H*(H-1)*(H-2)*p^3*q*j+
      H*(H-1)*(H-2)*(H-3)*p^4) =
    Z^4-(24*H*p*(p+q)+10*q^2)*Z^2-32*H*p*(p+q)*(2*p+q)*Z+
    48*H^2*p^2*(p+q)^2-96*H*p^2*(p+q)^2+24*H*p*(p+q)*q^2+9*q^4 := by grind

theorem pair_sum_quartic (Y a b c : Int) :
    (Y-a-b-c)*(Y-a+b+c)*(Y+a-b+c)*(Y+a+b-c)=
    Y^4-2*(a^2+b^2+c^2)*Y^2-8*a*b*c*Y+
    (a^2+b^2+c^2)^2-4*(a^2*b^2+a^2*c^2+b^2*c^2) := by grind

theorem least_pair_sum_equation (U V W H l q D : Int)
    (hs : (U^2+V^2+W^2-20)*q^2=12*H*D)
    (hx : U*V*W*q^3=8*H*D*l)
    (ht : (U^2*V^2+U^2*W^2+V^2*W^2)*q^4=
      24*H^2*D^2+24*H*D*l^2+72*H*D*q^2+64*q^4) :
    (64*l^2-24*U^2*q^2)*H^2*D^2+
      4*U^2*q^2*(3*U^2*q^2-6*l^2-18*q^2)*H*D-
      U^2*q^6*(U^2-4)*(U^2-16)=0 := by
  have h1 : U^2*q^2*((U^2*V^2+U^2*W^2+V^2*W^2)*q^4) =
      U^4*q^4*((U^2+V^2+W^2-20)*q^2+(20-U^2)*q^2)+(U*V*W*q^3)^2 := by grind
  rw [hs,hx,ht] at h1
  grind

theorem central_quartic_markov (a b c h x : Int)
    (h1 : a^2+b^2+c^2=24*h+77)
    (h2 : a*b*c=24*h+72) (hx : x=a*b*c)
    (h3 : (a^2+b^2+c^2)^2-4*(a^2*b^2+a^2*c^2+b^2*c^2)=192*h^2+816*h+729) :
    a^2+b^2+c^2-x=5 ∧
    6*(a^2*b^2+a^2*c^2+b^2*c^2)=x^2+36*x+24 := by grind

theorem central_quintic_markov (a b c h x : Int)
    (h1 : a^2+b^2+c^2=40*h+165)
    (h2 : a*b*c=40*h+160) (hx : x=a*b*c)
    (h3 : (a^2+b^2+c^2)^2-4*(a^2*b^2+a^2*c^2+b^2*c^2)=960*h^2+6480*h+10569) :
    a^2+b^2+c^2-x=5 ∧
    10*(a^2*b^2+a^2*c^2+b^2*c^2)=x^2+100*x+40 := by grind

theorem central_quintic_factor (j h Y : Int) (hy : Y=2*j-2*h-13) :
    16*(j*(j-1)*(j-2)*(j-3)*(j-4)-5*(h+4)*j*(j-1)*(j-2)*(j-3)+
      10*(h+4)*(h+3)*j*(j-1)*(j-2)-10*(h+4)*(h+3)*(h+2)*j*(j-1)+
      5*(h+4)*(h+3)*(h+2)*(h+1)*j-(h+4)*(h+3)*(h+2)*(h+1)*h) =
    (j-h-4)*(Y^4-(80*h+330)*Y^2-(320*h+1280)*Y+960*h^2+6480*h+10569) := by grind

#print axioms centered_quartic
#print axioms pair_sum_quartic
#print axioms least_pair_sum_equation
#print axioms central_quartic_markov
#print axioms central_quintic_markov
#print axioms central_quintic_factor
