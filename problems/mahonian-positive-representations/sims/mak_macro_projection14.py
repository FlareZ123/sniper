import sympy as sp
from mak_macro_bound_agent7 import build
N,As,bs,G,b=build();Q=[*As[:4],As[4]-As[3],G];B=[*bs[:4],bs[4]-bs[3],b]
ell=[297976,137435,1420662,-1088411,1968299,1000000]
P=sum((l*q for l,q in zip(ell,Q)),sp.zeros(32));c=sum((l*b for l,b in zip(ell,B)),sp.zeros(32,1))
L,T=P.LDLdecomposition(hermitian=False);assert P==L*T*L.T and all(T[i,i]>0 for i in range(32));Z=P.inv();h=Z*c;C=(c.T*h)[0]
R,pv=G.rref();assert len(pv)==15;R=R[:15,:];assert all(x.q==1 for x in R)
G15=G.extract(pv,pv);V=R*Z*R.T;assert V.det()>0;m=-R*h;W=V.inv()
# volume squared ratio versus q<=2184 (15-dimensional) = C^15 det(V) det(G15) / 2184^15
r=C**15*V.det()*G15.det()/2184**15
assert r*2500**2<1
print('PASS volume ratio <1/2500, displayed',float(r)**.5,'C normalized',float(C)/10**6)
print('G15 pivots',pv)
