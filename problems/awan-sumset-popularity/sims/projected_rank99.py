"""Exact rank formula for complete reduced moments and omission criterion."""
from projected_moment99 import *
from functools import cmp_to_key

def predicted(F,i,a,b):
    n=len(next(iter(F.values())))
    C=[j for j in range(n) if F[a][j]>0 and F[b][j]>0]
    P=[j for j in range(n) if F[a][j]>0>F[b][j]]
    S=[j for j in range(n) if F[a][j]<0<F[b][j]]
    R=sorted(F,key=cmp_to_key(lambda p,q:-1 if det(p,q)>0 else 1 if det(p,q)<0 else 0))
    assert R[0]==a and R[-1]==b
    blocks={}
    for j in P:
        for k in S:
            if any(d[j]>0 and d[k]>0 for d in F.values()):K=[[0,1],[-1,0]]
            elif any(d[j]<0 and d[k]<0 for d in F.values()):K=[[0,0],[0,0]]
            else:
                p=next(p for p in reversed(R) if F[p][j]>0);q=next(q for q in R if F[q][k]>0)
                K=[[p[s]*q[t] for t in range(2)] for s in range(2)]
            blocks[j,k]=[[K[s][t]-(a[s]*b[t] if C else 0) for t in range(2)] for s in range(2)]
    B=[[blocks[j,k][s][t] for k in S for t in range(2)] for j in P for s in range(2)]
    return 2*rank(B)+2*bool(C)

def check():
    rng=Random(99);stats=Counter()
    for _ in range(90000):
        h=rng.randrange(20,181);v=sample(5,h,rng)
        if v is None:continue
        z,P=v;stats['profiles']+=1
        for i in range(5):
            F=minimum_fan(P,i)
            if len(F)<3:continue
            T,a,b=reduced(F,i,h);_,_,Q=moments(T);rr=rank(Q)
            assert predicted(F,i,a,b)==rr
            stats['rank',rr]+=1
            A=[(s,f,w) for s,f,w in T if w<=h];B=[(s,f,w) for s,f,w in T if w>h]
            _,S1,S2=moments(A);d=rank([f for s,f,w in B]);bound=rr-d+bool(any(S1))
            assert rank([S1]+S2)>=bound
            if len(B)>2 and bound>=3:stats['extra_covered']+=1
        if stats['profiles']>=600:break
    print(dict(stats))
if __name__=='__main__':check()
