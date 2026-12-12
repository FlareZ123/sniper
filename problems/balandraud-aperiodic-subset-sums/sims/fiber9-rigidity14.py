"""Exact residual rigidity checks for fiber9-cert14.cpp."""
import itertools
from collections import Counter
F=lambda m:1+(m+1)**2//4
primes=[p for p in range(5,126,2) if all(p%d for d in range(3,int(p**.5)+1,2))]
assert primes[-1]==113
def rank(rows,p):
    rows=[list(r) for r in rows]; k=0
    for i in range(4):
        j=next((j for j in range(k,len(rows)) if rows[j][i]%p),None)
        if j is None:continue
        rows[k],rows[j]=rows[j],rows[k];r=rows[k];a=pow(r[i]%p,-1,p);r[:]=[x*a%p for x in r]
        for s in rows[k+1:]:
            a=s[i]%p
            if a:s[:]=[(x-a*y)%p for x,y in zip(s,r)]
        k+=1
    return k
for elem in (0,1):
    def add(a,b):return ((a//3+b//3)%3)*3+(a%3+b%3)%3 if elem else (a+b)%9
    neg={i:next(j for j in range(9) if add(i,j)==0) for i in range(9)}
    reps=[i for i in range(1,9) if i<neg[i]]
    vectors={i:tuple(1 if i==v else -1 if i==neg[v] else 0 for v in reps) for i in range(1,9)}
    def energies(n,vs):
        e=[0]+[10000]*8
        for v in vs:
            w=n[v]**2//4; z=[10000]*9;j=0
            for k in range(n[v]+1):
                for i,x in enumerate(e):z[add(i,j)]=min(z[add(i,j)],x+w-k*(n[v]-k))
                j=add(j,v)
            e=z
        return e
    cnt=Counter(); ranks=0
    for e in reps:
        D=[v for v in range(1,9) if v!=e]
        forms=[set() for _ in range(9)]
        for mask in range(1<<7):
            j=0;z=[0]*4
            for i,v in enumerate(D):
                if mask>>i&1:j=add(j,v);z=[a+b for a,b in zip(z,vectors[v])]
            forms[j].add(tuple(z))
        assert all(forms)
        rows=[[tuple(x-y for x,y in zip(v,next(iter(f)))) for v in f] for f in forms]
        for i,j in itertools.combinations(range(9),2):
            for p in primes:
                assert rank(rows[i]+rows[j],p)==4
                ranks+=1
        for t in (3,5,7):
            for eps in (-1,1):
                n=[t-1]+[t]*8;n[e]+=eps;m=sum(n);H=F(n[0])+sum(x*x//4 for x in n[1:])
                assert F(m)==9*H+8
                for p in primes:
                    M=9*p
                    if not (F(m-1)<M and 2*F(m)>M+1 and H<p):continue
                    for x in n[1:]:
                        k=x//2;L=k*(x-k)+1
                        assert p>3*(L-1) and k*(L-1)<p-(L-1)
                    best=-1
                    for mask in range(1,255):
                        A=[v for v in range(1,9) if mask>>(v-1)&1];B=[v for v in range(1,9) if v not in A]
                        if sum(n[v]%2 for v in A)<2 or sum(n[v]%2 for v in B)<2:continue
                        ea,eb=energies(n,A),energies(n,B)
                        assert ea.count(0)>=2 and eb.count(0)>=2
                        for ori in (0,1):
                            HA=1+sum(n[v]**2//4 for v in A)+(F(n[0])-1)*ori;HB=H+1-HA
                            if min(HA,HB)<2 or max(HA,HB)>p-2:continue
                            LA=sum(max(0,HA-x) for x in ea);LB=sum(max(0,HB-x) for x in eb)
                            best=max(best,LA+LB-1)
                    assert best>=F(m)-(2 if elem else 1)
                    cnt[t]+=1
    assert cnt=={3:44,5:104,7:12}
    print('Q type',elem,'rank tests',ranks,'partitions',dict(cnt))
    p=5;allrows=0;periodic=0
    for e in reps:
        for z in itertools.product(range(p),repeat=4):
            S=[(x,v) for x,v in zip(z,reps)]+[((-x)%p,neg[v]) for x,v in zip(z,reps)]
            for u in range(p):
                if u==z[reps.index(e)]:continue
                T=S+[(u,e)];R={(0,0)}
                for x,v in T:R|={((x+y)%p,add(v,w)) for y,w in R}
                allrows+=1
                if len(R)>=F(9):continue
                assert any({((x+y)%p,add(v,w)) for y,w in R}==R for x in range(p) for v in range(9) if x or v)
                periodic+=1
    assert allrows==10000 and periodic==16
    print('Q type',elem,'small rows',allrows,'subthreshold periodic',periodic)
