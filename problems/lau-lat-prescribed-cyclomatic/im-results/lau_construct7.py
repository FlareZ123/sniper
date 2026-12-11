"""Exact constructor/checker for Lau's disconnected LAT conjecture.
Base labels are explicit; the growth phase can be checked in compressed form.
No external dependencies. Python >= 3.9.
"""
from collections import Counter
from dataclasses import dataclass
from math import ceil

@dataclass
class Base:
    t: int
    c: int
    mu: int
    hub_labels: list
    rows: list   # tuples (hub, low edge label) per peripheral
    end: int
    cut: int    # first q hubs share a weight


def build_base(t, c, mu):
    assert t >= 2 and c >= 1 and mu >= 0
    k = t - 1
    q = 2*c
    H = q+k-1
    # Each component contains a pair of hubs; extra cycle rank in component 0.
    # If mu>=c, give every component at least one cycle.
    mus = [mu]+[0]*(c-1) if mu<c else [mu-c+1]+[1]*(c-1)
    core = [(2*i, 2*i+1) for i in range(c) for _ in range(mus[i]+1)]
    core += [(0, i) for i in range(q, H)]
    D = len(core)
    assert D == mu+H-c
    B = H+D
    z = B
    rows = []
    merges = []
    for j,(u,v) in enumerate(core, 1):
        y = B-j
        rows.append(((u,z),(v,y)))
        z += y
        merges.append(z)
    assert merges == sorted(set(merges)) and min(merges) > B
    hub_labels = list(range(1,H))+[z]
    K = ((z+2*q-1)//(2*q))*2*q if k==1 else z
    weight = hub_labels.copy()
    def add(i,l):
        rows.append(((i,l),))
        weight[i]+=l
    for row in rows:
        for i,l in row:
            weight[i]+=l
    skip = set(merges)
    for l in range(B+1,K+1):
        if l not in skip:
            add(0 if k==1 else H-1,l)
    if k>1:
        residue = (-sum(weight[:q]))%q
        selected = next(l for l in range(K+1,K+q+1) if l%q==residue)
        for l in range(K+1,K+q+1):
            add(0 if l==selected else H-1,l)
        K+=q
    S=sum(weight[:q]); assert S%q==0
    avg=S//q
    diff=[w-avg for w in weight[:q]]
    # Opposite-end pairs in each consecutive 2q-block, with unit transfers.
    while any(diff):
        donor=next(i for i,d in enumerate(diff) if d>0)
        recip=next(i for i,d in enumerate(diff) if d<0)
        order=[recip,donor]+[i for i in range(q) if i not in (donor,recip)]
        for j,i in enumerate(order):
            lower=K+1+j
            if j<2: lower=K+2-j
            add(i,lower)
            add(i,K+2*q-j)
        diff[donor]-=1; diff[recip]+=1
        K+=2*q
    assert len(set(weight[:q]))==1
    base=Base(t,c,mu,hub_labels,rows,K,q)
    check_literal(base)
    return base


def check_literal(base):
    H=len(base.hub_labels); M=base.end; q=base.cut
    D=sum(len(row)==2 for row in base.rows); B=H+D
    P=len(base.rows); N=H+P+sum(map(len,base.rows))
    assert M==P+B and N==2*M-B
    assert all(1<=x<=M for x in base.hub_labels)
    flat=base.hub_labels+[l for row in base.rows for i,l in row]
    assert sorted(flat)==list(range(1,M+1))
    zs=[sum(l for i,l in row) for row in base.rows]
    assert sorted(zs)==list(range(B+1,M+1))
    high=[2*M+1-z for z in zs]
    assert sorted(flat+high)==list(range(1,N+1))
    parent=list(range(H))
    def root(i):
        while parent[i]!=i: i=parent[i]
        return i
    weights=base.hub_labels.copy(); degrees=[0]*H
    for row,z,h in zip(base.rows,zs,high):
        assert len(row) in (1,2)
        assert len(set(i for i,l in row))==len(row)
        assert h+z==2*M+1
        for i,l in row:
            assert 0<=i<H
            weights[i]+=l; degrees[i]+=1
        if len(row)==2:
            u,v=(i for i,l in row); parent[root(u)]=root(v)
    assert len(set(root(i) for i in range(H)))==base.c
    assert sum(map(len,base.rows))-(H+P)+base.c==base.mu
    assert len(set(weights[:q]))==1
    return degrees,weights


def compressed(base,n):
    """Returns exact degrees, weights and counts; no large graph materialization."""
    k=base.t-1; q=base.cut; H=len(base.hub_labels)
    d,w=check_literal(base); M=base.end
    A=3**(k-1)
    exps=[A-3**(k-1-j) for j in range(1,k)]+[A] if k>1 else [1]
    # First group gets n**a1 blocks, each hub two labels of a common sum.
    m=n**exps[0]
    extra=m*(2*M+2*q+1)+2*q*m*(m-1)
    for i in range(q):
        d[i]+=2*m; w[i]+=extra
    M+=2*q*m
    for j,i in enumerate(range(q,H),1):
        m=n**exps[j]
        d[i]+=m; w[i]+=m*(2*M+m+1)//2
        M+=m
    D=sum(len(row)==2 for row in base.rows); B=H+D
    P=M-B; N=2*M-B; W=2*M+1
    assert N==H+2*P+D and D-H+base.c==base.mu
    assert sum(w)==M*(M+1)//2
    assert len(set(w[:q]))==1
    reps=[0]+list(range(q,H))
    bounds=[((d[i]+1)*(d[i]+2)//2,(d[i]+1)*N) for i in reps]
    separated=(min((x+1)*(x+2)//2 for x in d)>2*N and
               all(bounds[j][1]<bounds[j+1][0] for j in range(len(bounds)-1)))
    if separated:
        assert len(set(w+[W]))==base.t and all(x>W for x in w)
    return dict(M=M,N=N,vertices=H+P,edges=P+D,weights=w,degrees=d,
                separated=separated,exponents=exps)


def threshold(base):
    k=base.t-1; q=base.cut
    d,_=check_literal(base)
    C=2*(base.end+2*q+k-1)
    U=max(x+3 for x in d)
    return 2*C*max(U,2)+1


def literal_growth(base,n):
    H=len(base.hub_labels); q=base.cut; k=base.t-1
    A=3**(k-1)
    exps=[A-3**(k-1-j) for j in range(1,k)]+[A] if k>1 else [1]
    M=base.end; rows=list(base.rows)
    for _ in range(n**exps[0]):
        for i in range(q):
            rows.extend([((i,M+1+i),),((i,M+2*q-i),)])
        M+=2*q
    for j,i in enumerate(range(q,H),1):
        m=n**exps[j]
        rows.extend(((i,l),) for l in range(M+1,M+m+1)); M+=m
    b=Base(base.t,base.c,base.mu,base.hub_labels,rows,M,q)
    d,w=check_literal(b)
    calc=compressed(base,n)
    assert calc['M']==M and calc['weights']==w and calc['degrees']==d


if __name__=='__main__':
    cases=0; lit=0
    for t in range(2,7):
        for c in range(1,5):
            for mu in range(0,8):
                b=build_base(t,c,mu)
                n=threshold(b)
                r=compressed(b,n)
                assert r['separated'],(t,c,mu,n,r)
                # Test smaller literal graphs, independently of lower-bound threshold.
                literal_growth(b,1);lit+=1
                if t<=3: literal_growth(b,2);lit+=1
                cases+=1
    print(f'{cases} full parameter triples at explicit separation threshold; {lit} literal label permutations PASS')
    for args in [(2,2,2),(3,2,3),(4,2,2),(5,1,0)]:
        b=build_base(*args); n=threshold(b); r=compressed(b,n)
        print(args,'base',b.end,'n',n,'N digits',len(str(r['N'])),'exps',r['exponents'])
