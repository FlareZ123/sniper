"""Exact rational diagnostic for A144 finite transport and shrinking-orbit refinement.
Default: 2048 randomized transport hosts and 512 arbitrary quadratic-mask refinements.
No external dependencies. Every inequality uses exact Fraction arithmetic.
"""
from fractions import Fraction as F
import random
from itertools import combinations

RNG = random.Random(144_20261214)

def tournament(n):
    b = [[0]*n for _ in range(n)]
    for i,j in combinations(range(n),2):
        b[i][j] = RNG.randrange(2)
        b[j][i] = 1-b[i][j]
    return b

def discrepancy(b,p,blocks,flip):
    total=F(0)
    for i,j in combinations(range(len(blocks)),2):
        A,C=blocks[i],blocks[j]
        entries=[b[x][y]^flip(x,y) for x in A for y in C]
        one=F(sum(entries),len(entries))
        mass=sum(p[x] for x in A)*sum(p[y] for y in C)
        total+=4*mass*one*(1-one) # two ordered blocks, 2 variance each
    return total

def check_transport(case):
    n=RNG.randint(3,12)
    b=tournament(n)
    weights=[RNG.randint(1,30) for _ in range(n)]
    p=[F(x,sum(weights)) for x in weights]
    kind=case%2
    f=[1]*n if kind==0 else [RNG.randrange(2) for _ in range(n)]
    rem=p[:]
    ed=list(combinations(range(n),2)); RNG.shuffle(ed)
    alpha={}
    for x,y in ed:
        if kind and f[x]==f[y]: continue
        # Small nonzero allocations yield multiple incidences.
        if RNG.random()<0.45: continue
        a=min(rem[x],rem[y])*F(RNG.randint(1,5),RNG.randint(5,11))
        if a:
            alpha[(x,y)]=a; rem[x]-=a; rem[y]-=a
    if not alpha: return None
    D=sum(a*p[z]*(b[z][x]^b[z][y]^f[z])
          for (x,y),a in alpha.items() for z in range(n) if z not in (x,y))
    orig=[]; mass=[]; blocks=[]; pair_of={}; signs=[]; orig_edges={}
    for e,a in alpha.items():
        i=len(orig); x,y=e
        orig.extend(e); mass.extend((a,a)); signs.extend((0,1)); blocks.append([i,i+1]);
        pair_of[i]=i+1; pair_of[i+1]=i; orig_edges[i]=e; orig_edges[i+1]=e
    for x,a in enumerate(rem):
        if a:
            i=len(orig); orig.append(x);mass.append(a);signs.append(0);blocks.append([i])
    N=len(orig); B=[[0]*N for _ in range(N)]
    for i,j in combinations(range(N),2):
        if orig[i]!=orig[j]: B[i][j]=b[orig[i]][orig[j]];B[j][i]=1-B[i][j]
    same_cost=F(0); conflicts=0; shared_edges=0
    for i,j in combinations(range(N),2):
        if orig[i]!=orig[j]:continue
        shared_edges+=1
        def charge(t):
            v=F(0)
            if i in pair_of:
                v+=mass[i]*mass[j]*((1-t)^B[j][pair_of[i]]^f[orig[j]])
            if j in pair_of:
                v+=mass[j]*mass[i]*(t^B[i][pair_of[j]]^f[orig[i]])
            return v
        t=0 if charge(0)<=charge(1) else 1
        cc=charge(t); same_cost+=cc
        if cc:
            conflicts+=1
            assert i in pair_of and j in pair_of
            x=orig[i];y=orig[pair_of[i]];v=orig[pair_of[j]]
            assert (1^b[x][y]^b[x][v])==1
            assert (b[v][x]^b[v][y]^f[v]) or (b[y][x]^b[y][v]^f[y])
            assert cc==mass[i]*mass[j]
        B[i][j]=t;B[j][i]=1-t
    Dclone=F(0)
    for A in blocks:
        if len(A)==2:
            i,j=A
            Dclone+=sum(mass[i]*mass[z]*(B[z][i]^B[z][j]^f[orig[z]])
                        for z in range(N) if z not in A)
    assert sum(mass)==1
    assert all(sum(mass[i] for i in range(N) if orig[i]==x)==p[x] for x in range(n))
    assert Dclone==D+same_cost
    assert same_cost<=D and Dclone<=2*D
    flip=(lambda x,y: signs[x]^signs[y]) if kind==0 else (lambda x,y: f[orig[x]]*f[orig[y]])
    eps=discrepancy(B,mass,blocks,flip)
    assert eps<=2*Dclone<=4*D
    assert all(B[i][j]==b[orig[i]][orig[j]] for i,j in combinations(range(N),2) if orig[i]!=orig[j])
    return len(alpha),shared_edges,conflicts

def check_refinement():
    k=RNG.randint(1,6); n=RNG.randint(3,15)
    qmat=[[0]*k for _ in range(k)]
    for i in range(k):
        for j in range(i,k): qmat[i][j]=qmat[j][i]=RNG.randrange(2)
    blocks=[]; s=[]; q=[]; p=[]
    for i in range(n):
        sz=RNG.choice((1,2)); start=len(s);w=RNG.randint(1,15); v=[RNG.randrange(2) for _ in range(k)];g=RNG.randrange(k)
        blocks.append(list(range(start,start+sz)))
        for c in range(sz):
            s.append([c*(j==g) for j in range(k)]);q.append(v[:]);p.append(F(w))
    p=[x/sum(p) for x in p];b=tournament(len(s))
    dot=lambda a,b: sum(x*y for x,y in zip(a,b))%2
    mul=lambda v: [dot(row,v) for row in qmat]
    def mask(x,y,ss,qq):return dot(ss[x],qq[y])^dot(qq[x],ss[y])^dot(ss[x],mul(ss[y]))
    eps=discrepancy(b,p,blocks,lambda x,y:mask(x,y,s,q))
    s2=[v[:] for v in s];q2=[v[:] for v in q]; blocks2=[]
    for A in blocks:
        if len(A)==2 and RNG.randrange(2):
            for i in A:
                q2[i]=[a^c for a,c in zip(q[i],mul(s[i]))];s2[i]=[0]*k;blocks2.append([i])
        else:blocks2.append(A)
    eps2=discrepancy(b,p,blocks2,lambda x,y:mask(x,y,s2,q2))
    assert eps2<=eps

if __name__=='__main__':
    totals=[0,0,0];count=0
    for i in range(2048):
        x=check_transport(i)
        if x:
            count+=1
            totals=[a+b for a,b in zip(totals,x)]
    for _ in range(512):check_refinement()
    print('PASS',count,'nonempty transport hosts;',totals[0],'transport edges;',totals[1],'same-original clone edges;',totals[2],'charged conflicts; 512 mask refinements')
