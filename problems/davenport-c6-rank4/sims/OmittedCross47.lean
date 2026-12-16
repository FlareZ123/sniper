import Lean
open Lean.Grind
set_option linter.unusedVariables false
namespace OmittedCross47

-- At l = 0, two active cross factors force the third mean to be a sign triple.
-- The named hypotheses are equations (1)--(7) and the two factors in
-- absent-basis-cross-agent3.md, specialized at l = 0.
theorem twoActive {K : Type} [Field K]
    (a b c m n al be k d j B i p r : K)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hm : m ≠ 0) (hn : n ≠ 0) (hk : k ≠ 0)
    (hp : p ≠ 0) (hr : r ≠ 0)
    (h0 : al + be = k)
    (h1 : m*al+n*d=0)
    (h2 : a*al+b*B=c*m*p)
    (h3 : n*be+m*i=0)
    (h4 : b*be+a*j=c*n*r)
    (h5 : (1-m*m)*B+(1-n*n)*j=0)
    (h6 : (1-a*a)*d+(1-b*b)*i=0)
    (h7 : a*n*r+b*m*p=k+c*(B+j))
    (hP : (1-b*b+(c*c-1)*m*m)*p=0)
    (hR : (1-a*a+(c*c-1)*n*n)*r=0) :
    c=a*b ∧ a*a=1 ∧ b*b=1 ∧ c*c=1 := by
  have hP' : b*b=1+(c*c-1)*m*m := by grind
  have hR' : a*a=1+(c*c-1)*n*n := by grind
  have hcancel : (a*b-c)*k=0 := by grind
  have hab : c=a*b := by grind
  have hmoment : (1-a*a)*m*m*al+(1-b*b)*n*n*be=0 := by
    clear h2 h4 h5 h7 hP hR hP' hR' hcancel hab h0 ha hb hc hp hr hk hm hn
    grind
  have hz : (c*c-1)*m*m*n*n*k=0 := by
    clear h1 h2 h3 h4 h5 h6 h7 hP hR hcancel hab ha hb hc hp hr hk hm hn
    grind
  have hC : c*c=1 := by grind
  have hA : a*a=1 := by grind
  have hB : b*b=1 := by grind
  exact ⟨hab,hA,hB,hC⟩

-- One active entry, after swapping nonmissing modes if necessary.
-- This forces a multiplicative relation among the three nonzero mean coefficients.
theorem oneActive {K : Type} [Field K]
    (a b c m n al be k d j B i p : K)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hm : m ≠ 0) (hn : n ≠ 0) (hk : k ≠ 0) (hp : p ≠ 0)
    (h0 : al + be = k)
    (h1 : m*al+n*d=0)
    (h2 : a*al+b*B=c*m*p)
    (h3 : n*be+m*i=0)
    (h4 : b*be+a*j=0)
    (h5 : (1-m*m)*B+(1-n*n)*j=0)
    (h6 : (1-a*a)*d+(1-b*b)*i=0)
    (h7 : b*m*p=k+c*(B+j))
    (hP : (1-b*b+(c*c-1)*m*m)*p=0) :
    a*c=b := by
  have hP' : b*b=1+(c*c-1)*m*m := by
    clear h0 h1 h2 h3 h4 h5 h6 h7 ha hb hc hm hn hk
    grind
  have hcross : (a*b-c)*k=(1-a*a+(c*c-1)*n*n)*j := by
    clear h1 h3 h6 hP ha hb hc hm hn hk hp
    grind
  have hmoment : (1-a*a)*m*m*al+(1-b*b)*n*n*be=0 := by
    clear h0 h2 h4 h5 h7 hP hP' hcross ha hb hc hm hn hk hp
    grind
  have hmom' : (1-a*a)*al=(c*c-1)*n*n*be := by
    clear h0 h1 h2 h3 h4 h5 h6 h7 hP hcross ha hb hc hn hk hp
    have hh : m*m*((1-a*a)*al-(c*c-1)*n*n*be)=0 := by grind
    grind
  have hfac : (1-a*a+(c*c-1)*n*n)*be=(1-a*a)*k := by
    clear h1 h2 h3 h4 h5 h6 h7 hP hP' hcross hmoment ha hb hc hm hn hk hp
    grind
  have hf : (b-a*c)*k=0 := by
    clear h0 h1 h2 h3 h5 h6 h7 hP hP' hmoment hmom' ha hb hc hm hn hk hp
    grind
  clear h0 h1 h2 h3 h4 h5 h6 h7 hP hP' hcross hmoment hmom' hfac ha hb hc hm hn hp
  grind

-- Radical branch u = 0.  In B coordinates the symmetric mean slice
-- has only diagonal entries x,z on B1,B3.  C1 first coordinate is 0,
-- C2,C3 third coordinates are 0.  Their first coordinates are P/x,q/x.
-- D_C(3)(A0)=0 gives q(bP+cq)=0; the cross mean is m(bP+cq)=k.
theorem zeroUFirst {K : Type} [Field K]
    (q b p c m k : K) (hk : k ≠ 0)
    (hD : q*(b*p+c*q)=0) (hmean : m*(b*p+c*q)=k) : q=0 := by
  have h : b*p+c*q ≠ 0 := by grind
  grind

-- C3 is a nonzero multiple of B2.  For the A2 slice H, H(B2,C3)=0;
-- B0=m B1+n B2 is radical; D_B(1)(A2)=0.  Thus two rows vanish.
theorem zeroURows {K : Type} [Field K]
    (m n lam h11 h12 h13 h22 h23 : K)
    (hm : m ≠ 0) (hlam : lam ≠ 0)
    (hC3 : lam*h22=0)
    (h1 : m*h11+n*h12=0) (h2 : m*h12+n*h22=0)
    (h3 : m*h13+n*h23=0)
    (hD : m*h11+n*h12=h23) :
    h11=0 ∧ h12=0 ∧ h13=0 ∧ h22=0 ∧ h23=0 := by grind

-- For v=0, the C1 radical of H0 and C3 radical of H2, with D_C1(A2),
-- give w^2=b P (b P+c q).  The cross identities then simplify this.
theorem zeroVSquare {K : Type} [Field K]
    (a b c m p q w : K) (ha : a ≠ 0)
    (hb : b=a*c) (hq : a*q= -m*m*p)
    (hF : b*b=1+(c*c-1)*m*m)
    (hD : w*w=b*p*(b*p+c*q)) : w*w=p*p*(1-m*m) := by grind

-- Rank-two mean quotient: r=M*z/x, t=n*w/P, invD=1/det(H0^{-1}).
-- The scaled D_B3 and Q equalities imply two factors, one excluded
-- by the nonzero cross mean.  Here M=m^2, N=n^2, A=a^2, p2=P^2.
theorem zeroVQuotient {K : Type} [Field K]
    (M N A p2 t r invD : K)
    (hM : M ≠ 0) (hA : A ≠ 0) (hp : p2 ≠ 0) (ht : t ≠ 0)
    (hmean : A-M+t ≠ 0)
    (hr : r=M+1-A-t)
    (h13 : A*invD=p2*M*(M-1-t))
    (h23 : p2*(1-M)*M*(r-A)+A*(r-M)*invD=0)
    (htsq : t*t=N*(1-M)) : t=N ∧ M+N=1 := by
  have hf : p2*M*(A-M+t)*(M+t-1)=0 := by
    clear hM hA hp ht hmean htsq
    grind
  have ht' : t=1-M := by grind
  have hN : t*(t-N)=0 := by grind
  grind

-- The two cross moment identities, after t=N, leave only a special
-- square-normalized branch if alpha != C*beta.
theorem zeroVCrossSpecial {K : Type} [Field K]
    (M N A C al be : K) (hN : N ≠ 0)
    (hs : M+N=1) (hF : A*C=1+(C-1)*M)
    (hm : (1-A)*al=(C-1)*N*be)
    (hcmp : (M-N)*(al-C*be)=0) (hne : al ≠ C*be) :
    C=1 ∧ A=1 ∧ 2*M=1 ∧ 2*N=1 := by
  have hC : (C-1)*N*(al-C*be)=0 := by
    clear hN hcmp hne
    grind
  have hc : C=1 := by grind
  have hA : A=1 := by grind
  have hMN : M=N := by grind
  grind

-- H2 quotient: x=H2(C1,C1) != 0, z=H2(C2,C2).  The exact
-- zero transport and two Q sums are incompatible when alpha=C*beta.
theorem zeroVAlignedImpossible {K : Type} [Field K]
    (M N A C al be x z k : K)
    (hC : C ≠ 0) (hx : x ≠ 0) (hk : k ≠ 0)
    (h0 : al+be=k) (hs : M+N=1)
    (hF : A*C=1+(C-1)*M) (hal : al=C*be)
    (hD : M*al*z+N*be*x=0)
    (hQ : be*(M*al+C*N*be)-C*be*be=x*((A*C-1)*z-A*x)) : False := by
  have hb : be ≠ 0 := by grind
  have hq : (A*C-1)*z=A*x := by
    clear hD hF h0 hk hC hb
    have hh : x*((A*C-1)*z-A*x)=0 := by grind
    grind
  have hd : M*C*z+N*x=0 := by grind
  have hh : C*x=0 := by
    clear h0 hal hD hQ hb hk hC hx
    grind
  grind

-- Special branch A=C=1, M=N=1/2.  All equations below are
-- denominator-cleared H2 Gram/transport identities.
theorem zeroVSpecialImpossible {K : Type} [Field K]
    (al be x z d s2 k : K) (h2 : (2:K) ≠ 0)
    (hx : x ≠ 0) (hk : k ≠ 0)
    (h0 : al+be=k) (hD : al*z+be*x=0)
    (h1 : 2*x*x=be*(be-al))
    (h2q : 2*x*z= -be*(3*al+be))
    (hd : d=x*z-x*x)
    (hs : 2*s2=k*k)
    (h3 : d*(-al*be-x*x)=s2*x*x) : False := by
  have hb : be ≠ 0 := by
    clear h0 hD h2q hd hs h3 hk
    grind
  have ha : al ≠ 0 := by
    clear h0 h1 h2q hd hs h3 h2 hk
    grind
  have hnew : 2*x*x=al*(3*al+be) := by
    clear h0 h1 hd hs h3 h2 hx hk ha
    have hh : be*(2*x*x-al*(3*al+be))=0 := by grind
    grind
  have hfac : (be-3*al)*k=0 := by
    clear hD h2q hd hs h3 hx hb ha h2 hk
    grind
  have hb3 : be=3*al := by grind
  have hxs : x*x=3*al*al := by
    clear h0 hD h2q hd hs h3 hx hb ha hk hfac h1
    grind
  have hz : z= -3*x := by
    clear h0 h1 h2q hd hs h3 hnew hfac hxs hx hk hb h2
    grind
  have hd' : d= -4*x*x := by
    clear h0 hD h1 h2q hs h3 hnew hfac hxs hb3 hx hk hb ha h2
    grind
  have hs' : s2= -2*d := by
    clear h0 hD h1 h2q hd hs hnew hfac hz hd' hb ha hk h2
    have hh : x*x*(s2+2*d)=0 := by grind
    grind
  have hc : 32*al*al=0 := by
    clear hD h1 h2q hd h3 hnew hfac hz hb ha hk hx h2
    grind
  clear h0 hD h1 h2q hd hs h3 hnew hfac hxs hb3 hz hd' hs' hx hk hb
  have cancel {u v : K} (hv : v ≠ 0) (hh : u*v=0) : u=0 := by
    have hi := Field.mul_inv_cancel hv
    grind
  have mulnz {u v : K} (hu : u ≠ 0) (hv : v ≠ 0) : u*v ≠ 0 := by
    intro h
    exact hu (cancel hv h)
  have hprod : (((2:K)*2)*((2:K)*2))*2*al*al=0 := by grind
  exact (mulnz (mulnz (mulnz (mulnz (mulnz h2 h2) (mulnz h2 h2)) h2) ha) ha) hprod

#print axioms twoActive
#print axioms oneActive
#print axioms zeroUFirst
#print axioms zeroURows
#print axioms zeroVSquare
#print axioms zeroVQuotient
#print axioms zeroVCrossSpecial
#print axioms zeroVAlignedImpossible
#print axioms zeroVSpecialImpossible
end OmittedCross47
