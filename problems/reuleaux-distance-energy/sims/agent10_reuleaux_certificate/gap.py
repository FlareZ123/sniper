"""Independent Q3 root and Q1 cancellation-free energy certificates.
Requires independently checked Schur norm <=5/8 (schur.py).
"""
from independent import *
from bisect import bisect_right
from pathlib import Path
DLO=F('0.0007708517254161');DHI=F('0.0007708517254169')
WIDTH=DHI-DLO
assert DLO>F(1,37**2) and DHI<F(1,1000)
# For gap observations 0<=x<=DHI, direct K<=.376/y, others <=11.
# Integral K <= .376 log(1/DLO)+11<15; weighted row <50.
assert F(376,1000)*8+11<15 and 2*F(376,1000)*37+22<50
# Uniform strip: sqrt(x) K(x,y)<=.9/sqrt(y)+11<45.
assert F(9,10)*37+11<45

def show(a):return tuple(np.format_float_scientific(np.asarray(x).reshape(-1)[0],precision=20) for x in a)
def inside(a,l,u): return F(l)<exact(a[0])<=exact(a[1])<F(u)

def candidate(s,kind):
 p=CACHE/(kind+'_'+str(s.n)+'_'+str(float(s.d))+'.npz')
 if p.exists(): h=np.load(p,allow_pickle=False)['h'].astype(s.A.D)
 else:h=s.proposal()
 err,w,sup=s.verify(h)
 np.savez(p,h=h,err_num=str(err.numerator),err_den=str(err.denominator))
 return h,err,w,sup

def poly_from_nodes(L,h):
 z=[F(0)]*len(L)
 for p,v in zip(L,h):
  v=exact(v)
  for i,q in enumerate(p):z[i]+=q*v
 return z

def dyad_round(p,bits=100):
 q=2**bits
 return [F(round(v*q),q) for v in p]

def gap_values(s,w):
 A=s.A;n=s.n;td=F(1,16);tm=[F(2*i+1,16) for i in range(8)]
 t=[m+td*z for m in tm for z in s.nodes];ti=A.rats(t);x=A.rats([s.d*z for z in t]);raw=A.sub(A.pt(1),s.apply(x,w));p=A.posmul(s.K.H,x)
 W=A.posdiv(A.pt(1),A.pow3half(A.add(A.pt(1),A.posmul(p,p))))
 vals=A.mul(raw,W)
 # Lagrange product integration in source variable: candidate sup<2, row<15.
 ey=30*F(131072,7**n)
 # Complex |t-m|<=1/2, each source physical q>=H d; |B|>=B0/4,
 # numerator factor <=2, |K|<=32 K(real center,y). |1+p^2|^-3/2<2.
 # Thus |A^0(t)|<5000, Cauchy interpolation error (128/7)*5000/14^n.
 cg=F(128*5000,7*14**n)
 return vals,ey,cg,tm,td

def gap_function(s,w,err):
 A=s.A;vals,ey,cg,tm,td=gap_values(s,w)
 w1=[integ([F(0)]+p) for p in s.L]
 bw=[td*(m*v+td*z) for m in tm for v,z in zip(s.W,w1)]
 ans=A.sum(A.mul(vals,A.rats(bw)))
 ans=A.widen(ans,6*ey+cg/2+25*err)
 print('Phi bracket',s.d,show(ans),flush=True)
 return ans

def normalization(s,w,err,removed=F(0)):
 A=s.A;H=s.K.H;p=A.posmul(H,s.xi);q=s.K.refl(p);p2=A.posmul(p,p);q2=A.posmul(q,q)
 D=A.posdiv(A.posmul(A.pt(2),H),A.add(A.pt(1),p2));V=A.add(A.pt(2),A.posmul(A.pt(4),A.add(A.posdiv(p,A.sqrt(A.add(A.pt(1),p2))),A.posdiv(q,A.sqrt(A.add(A.pt(1),q2))))))
 B=A.widen(A.sum(A.mul(D,w)),F(64,7**s.n)+2*err+removed)
 V=A.widen(A.sum(A.mul(A.posmul(D,V),w)),F(1280,7**s.n)+12*err+6*removed)
 k=A.sub(A.pt(8),V);den=A.add(A.mul(A.pt(3),k),A.mul(A.pt(6),B));C=A.posdiv(A.pt(1),den);a=A.mul(C,k);E=A.add(a,A.mul(A.pt(8),C))
 print('normalization C',show(C),'atom',show(a),'energy',show(E),flush=True)
 return C,a,E

def edge(s,h,err,sup):
 p=poly_from_nodes(s.L,h[:s.n]);zeta=WIDTH/s.rad[0];v0=pe(p,F(-1));v1=pe([i*c for i,c in enumerate(p) if i],F(-1));v=v0+v1*zeta
 r=F((s.n-1)**4,2)*exact(sup[0])*zeta*zeta+37*err
 return LD.rats([min(v0,v)-r,max(v0,v)+r])[0][0], LD.rats([min(v0,v)-r,max(v0,v)+r])[1][1]

def arc_length(K):
 A=K.A;p=A.posmul(K.H,(A.rat(DLO)[0],A.rat(DHI)[1]));p2=A.posmul(p,p);p3=A.posmul(p,p2);p5=A.posmul(p3,p2);p7=A.posmul(p5,p2)
 z=A.add(A.sub(p,A.posdiv(p3,A.pt(3))),A.sub(A.posdiv(p5,A.pt(5)),A.posdiv(p7,A.pt(7))))
 return A.widen(A.posmul(A.pt(2),z),F(1,10**30))

def first_cell_bound(s,h,sup):
 A=LD;z=h[:s.n].astype(np.longdouble);di=A.sub(A.pt(z),A.pt(z[0]));dm=np.max(A.absmax(di));G=tuple(np.stack([v[k] for v in s.grid]) for k in (0,1));g=A.add(A.pt(z[0]),A.sum(A.mul(tuple(v[:,None] for v in di),G),axis=0));variation=A.up(A.up(A.up(12*dm)*(s.n-1)**2)/8192)
 return min(exact(sup[0]),exact(A.up(np.max(A.absmax(g))+variation)))

def certify_free(n=32):
 s0=Solver(n,DLO,LD);h0,e0,w0,sup0=candidate(s0,'free');lo=s0.positivity(h0,e0);p0=gap_function(s0,w0,e0);assert p0[1]<0
 s1=Solver(n,DHI,LD);h1,e1,w1,sup1=candidate(s1,'free');hi=s1.positivity(h1,e1);p1=gap_function(s1,w1,e1);assert p1[0]>0
 first=first_cell_bound(s0,h0,sup0);print('first cell sup',float(first),flush=True)
 assert WIDTH<s0.e[1]-DLO
 # Restriction: weighted difference <= (8/3) 45 sup|h_dlo| width.
 strip_true=first+37*e0
 change=F(8,3)*45*strip_true*WIDTH
 err=e0+change
 assert lo-37*change>0 and hi>0
 C,a,E=normalization(s0,w0,err,first*WIDTH)
 assert a[0]>0 and C[0]>0
 j=LD.mul(C,edge(s0,h0,err,sup0));ell=arc_length(s0.K)
 print('ell',show(ell),'jump',show(j),'root perturbation error',float(err),flush=True)
 assert inside(ell,'0.0004130981887441','0.0004130981887446')
 assert inside(j,'0.00046509814413','0.00046509814420')
 assert inside(E,'0.66752773643232','0.66752773643242')
 print('PASS independent Q3 root, strict positivity, normalization, ell and jump',flush=True)
 return s0,h0,e0,w0,sup0,first,err,C,a,E

if __name__=='__main__':certify_free()
