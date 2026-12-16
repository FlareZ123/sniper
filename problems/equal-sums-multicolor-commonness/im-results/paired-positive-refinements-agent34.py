"""Exact positive rational matrices for two paired-ratio refinements."""
from fractions import Fraction as Q

def schur(H):
    n=len(H)
    for i in range(n):
        p=H[i][i]
        assert p>0
        for j in range(i+1,n):
            for z in range(i+1,n):
                H[j][z]-=H[j][i]*H[i][z]/p

lam,L,R=Q(703,50),Q(993,250),Q(4)
c=(lam-2)/L**3;q=1-8/lam;k=(5*R-Q(1,2)-lam/4)/R**3
assert -10*L+Q(3,2)+3*lam/4<0
for n in (3,4):
    H=[[Q(0) for _ in range(n+1)] for _ in range(n+1)]
    for i in range(n-1):
        H[i][i]+=1;H[i+1][i+1]+=1;H[i][i+1]-=1;H[i+1][i]-=1
    for i,s in ((0,1),(n-1,-1)):
        H[i][i]+=q;H[i][-1]+=s*q/2;H[-1][i]+=s*q/2;H[-1][-1]+=q/4
    for i in range(n):H[i][i]-=c
    H[-1][-1]+=n*k
    schur(H)
print("Two exact continuum fiber matrices pass on [993/250,4]")

def check(diag,off):
    p=diag[0]
    assert p>0
    for a in diag[1:]:
        p=a-off*off/p
        assert p>0

for t,r,l,d0,d1 in [(13,0,837,27224,0),(14,0,781,24665,0),(14,1,767,23891,21613),(14,2,779,22898,20744)]:
    lam=Q(l,1000);q=1-8/(lam*t)-(lam/(2*t) if r>=2 else 0)
    a,b=Q(d0,10**6),Q(d1,10**6)
    assert q>0 and (r!=1 or lam<=1)
    for m,d in [(t,a)]+([(t+1,b)] if r else []):
        assert 0<d<=Q(8,m*m)
        diag=[2-d]*m;diag[0]=diag[-1]=1+q-d
        check(diag,Q(-1))
    mass=t*a if not r else (t-r)*b+r*a
    assert not r or a>=b
    diag=[1+mass]*t;diag[0]=diag[-1]=Q(1,2)+mass
    diag[t//2]-=15*lam/(15-lam)
    check(diag,Q(-1,2))
    print("Exact finite weighted matrices pass:",t,r)
