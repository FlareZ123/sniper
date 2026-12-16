"""Exact rational diagnostics for nonnegative full/pair/single classification.
Randomly generate real rank-two completions with selected observations >=0;
construct nonnegative completions for every tested matching pattern.
"""
from fractions import Fraction as Q
from itertools import combinations
import random


def construct(c,d,coef,obs):
    n=len(c);m=len(coef)
    a=[[c[i]*x+d[i]*y for x,y in coef] for i in range(n)]
    assert all(a[i][j]>=0 for j,S in enumerate(obs) for i in S)
    u=[abs(d[i]) if c[i]==0 else Q(0) for i in range(n)]
    out=[(Q(1),Q(0))]
    for j,S in enumerate(obs[1:],1):
        P=[i for i in S if c[i]>0];Z=[i for i in S if c[i]==0]
        if len(P)==2:
            i,k=P;v,w=a[i][j]/c[i],a[k][j]/c[k]
            if v>w:i,k=k,i;v,w=w,v
            u[i]=Q(0);u[k]=Q(int(v!=w));out.append((v,w-v))
        elif len(P)==1:
            i=P[0];out.append((a[i][j]/c[i],abs(coef[j][1]) if Z else Q(0)))
        else:out.append((Q(0),abs(coef[j][1]) if Z else Q(0)))
    D=[c[i]*u[i] if c[i]>0 else u[i] for i in range(n)]
    b=[[c[i]*x+D[i]*y for x,y in out] for i in range(n)]
    assert all(x>=0 for r in b for x in r)
    assert all(a[i][j]==b[i][j] for j,S in enumerate(obs) for i in S)


def check():
    rng=random.Random(20261204);cases=0;cells=0;zero_full=0;negative_missing=0
    for n in range(3,25):
        for trial in range(100):
            c=[Q(rng.randrange(4)) for i in range(n)]
            if not any(c):c[0]=Q(1)
            if not all(c):zero_full+=1
            d=[Q(rng.randrange(-4,5)) for i in range(n)]
            rows=list(range(n));rng.shuffle(rows)
            obs=[tuple(range(n))]+[tuple(rows[j:j+2]) for j in range(0,n-1,2) if rng.random()<0.8]
            obs += [(rng.randrange(n),) for _ in range(rng.randrange(0,2*n))]
            obs += [() for _ in range(rng.randrange(3))]
            coef=[(Q(1),Q(0))]
            for S in obs[1:]:
                opts=[(Q(x),Q(y)) for x in range(-4,5) for y in range(-4,5) if all(c[i]*x+d[i]*y>=0 for i in S)]
                coef.append(rng.choice(opts))
            construct(c,d,coef,obs)
            negative_missing+=any(c[i]*x+d[i]*y<0 for j,(x,y) in enumerate(coef) for i in range(n) if i not in obs[j])
            cells+=sum(map(len,obs));cases+=1
    # Verify the two obstruction templates have all observations >=0 and a negative missing entry.
    for n in range(3,25):
        for a,b,z in [(0,1,2),(n-1,0,n//2)]:
            c=[Q(0)]*n;d=c[:];c[a]=c[b]=1;d[b]=d[z]=1
            A=[[c[i],c[i]+d[i],d[i]-c[i],2*c[i]-d[i],d[i]] for i in range(n)]
            assert (A[a][1],A[b][1],A[b][2],A[z][2])==(1,2,0,1)
            assert (A[a][3],A[b][3],A[z][4])==(2,1,1)
            assert A[a][2]==-1 and A[z][3]==-1
    print('PASS',cases,'matching real rank-two instances;',cells,'observed cells;',zero_full,'nonpositive-full cases;',negative_missing,'negative-real-missing witnesses; 44 exact obstruction templates')
if __name__=='__main__':check()
