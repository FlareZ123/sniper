import sympy as sp
from math import lcm
z=sp.Symbol('z')
def rs(L):
    n=(L+1)//2
    def go(a):
        if len(a)==n:
            yield a+(a[-2::-1] if L%2 else a[::-1]);return
        for x in range(1,2*a[-1]+1):
            if a[-1]<=2*x:yield from go(a+[x])
    if n==1:yield [1,1]
    else:yield from go([1,1])
def gaps(r,N):
    B=[]; L=len(r); K=0
    for j in range(N):
        if j<L:K+=r[j]-1
        B.append(K-sum(r[i]*B[j-i] for i in range(1,min(j+1,L))))
    return B
cyc={tuple(int(c) for c in sp.Poly(sp.cyclotomic_poly(n,z),z).all_coeffs()):n for n in range(2,401) if sp.totient(n)<=20}
for L in range(2,16):
    total=periodic=complete=0;good=[]
    for r in rs(L):
        total+=1
        if min(gaps(r,2*L-1))<0:continue
        factors=sp.factor_list(sp.Poly.from_list(r[::-1],z))[1]
        ds=[]; goodflag=True
        for f,e in factors:
            d=cyc.get(tuple(int(c) for c in f.all_coeffs()))
            if not d or e>1+int(L%d==0): goodflag=False;break
            if e>int(L%d==0):ds.append(d)
        if not goodflag: continue
        periodic+=1;P=lcm(*ds) if ds else 1
        b=gaps(r,2*P)
        assert b[:P]==b[P:]
        if min(b)>=0:complete+=1;good.append((r,P))
    print(L,total,periodic,complete,'good:',good[:10],flush=True)
