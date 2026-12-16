"""Independent numerical-semigroup check of the weighted transfer and first/last failure."""
from itertools import combinations
from math import gcd, prod
from functools import reduce, lru_cache


def denumerants(gs, B):
    ds = [1] + [0]*B
    for a in gs:
        for n in range(a, B+1):
            ds[n] += ds[n-a]
    return ds


def factors(gs,n):
    if not gs:
        if n == 0: yield ()
        return
    a,*tail=gs
    for k in range(n//a+1):
        for x in factors(tail,n-k*a): yield (k,)+x


def verify(gs):
    k=len(gs); A=sum(gs); a=gs[0]
    # Each pure coordinate of a uniquely factored vector has this bound.
    box=sum(g*(min(b//gcd(g,b) for b in gs if b!=g)-1) for g in gs)
    # The residue-graph conductor bound; also covers redundant lists.
    B=max(box,(a-1)*gs[-1])+A+1
    d=denumerants(gs,B)
    F=max((i for i in range(B+1) if not d[i]),default=-1)
    u=max(i for i in range(B+1) if d[i]==1)
    assert u<=box and F<=(a-1)*gs[-1] and u!=F
    subsets=[(m,sum(g for i,g in enumerate(gs) if (m>>i)&1),m.bit_count()) for m in range(1,1<<k)]
    fail=[]; literal=0
    for n in range(B+1):
        # Inclusion-exclusion over common-generator simplices.
        divisor=sum((-1)**s*s for _,w,s in subsets if w<=n and d[n-w])
        factor=sum((-1)**s for _,w,s in subsets if w<=n and d[n-w]==1)
        D=factor-divisor
        if D: fail.append((n,D))
        if d[n]<=9 and d[n] and n<=3*A:
            fs=list(factors(gs,n)); assert len(fs)==d[n]
            supp=[sum(1<<i for i,x in enumerate(z) if x) for z in fs]
            wgt=lambda m: (m*m-11*m+17)*(n+1)%101-50
            nerve=wgt(0)+sum((-1)**s*wgt(m) for m,w,s in subsets if w<=n and d[n-w])
            euler=wgt(0); aug=wgt(0); raw=0
            for J in range(1,1<<len(fs)):
                I=(1<<k)-1
                for i,sp in enumerate(supp):
                    if (J>>i)&1:I &=sp
                if not I:continue
                sign=(-1)**J.bit_count()
                wt=sum((-1)**(s+1)*wgt(m) for m,w,s in subsets if m&I==m)
                euler+=sign*wt
                aug+=sign*(wt+(I.bit_count()==1))
                raw+=sign*J.bit_count()
            assert nerve==euler and aug==nerve+divisor and raw==factor,(gs,n)
            literal+=1
    assert fail and fail[-1]==(A+max(u,F),(-1)**k*(1 if u>F else k)),(gs,F,u,fail[-1:])
    minimal=all(denumerants(gs[:i]+gs[i+1:],g)[g]==0 for i,g in enumerate(gs))
    if minimal: assert fail[0]==(gs[0]+gs[1],-1),(gs,fail[0])
    return literal, int(minimal),int(u<F),fail[-1][0]


def main():
    L=M=U=N=0; examples=[]
    for k in range(2,5):
        for gs in combinations(range(1,12),k):
            if reduce(gcd,gs)!=1:continue
            l,m,u,last=verify(gs);N+=1;L+=l;M+=m;U+=u
            if u and len(examples)<5: examples.append(gs)
    print(f'{N} lists, {M} minimal; {L} literal face-transfer comparisons; {U} lists with max unique < Frobenius; examples {examples}')

if __name__=='__main__':main()
