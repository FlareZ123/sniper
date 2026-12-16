#!/usr/bin/env python3
"""Exact finite lower-bound and upper-spectrum certificates for S(10,3)."""
import itertools as I, math, collections, sys
from pathlib import Path
N=9
pairs=list(I.combinations(range(N),2))
trips=list(I.combinations(range(N),3))
quads=list(I.combinations(range(N),4))
pairbits={p:1<<(p[1]*(p[1]-1)//2+p[0]) for p in pairs}
tm=[sum(pairbits[p] for p in I.combinations(T,2)) for T in trips]
qi=[tuple(trips.index(T) for T in I.combinations(Q,3)) for Q in quads]

def max_clique(adj):
    best=0
    def dfs(P,k):
        nonlocal best
        if k>best:best=k
        order=[];bounds=[];c=0;R=P
        while R:
            c+=1;avail=R
            while avail:
                x=avail&-avail;i=x.bit_length()-1
                order.append(i);bounds.append(c);R^=x
                avail&=~(adj[i]|x)
        for i,c in zip(reversed(order),reversed(bounds)):
            if k+c<=best:return
            dfs(P&adj[i],k+1);P^=1<<i
    dfs((1<<len(adj))-1,0)
    return best

def data(L):
    ell=L.bit_count()
    good=[not (x&L) for x in tm]  # N-type triples
    Y=84-sum(good)
    if any(not L&v and not any(g and v&x for g,x in zip(good,tm)) for v in pairbits.values()):
        return None
    deg=[sum(bool(L&pairbits[tuple(sorted((i,j)))]) for j in range(N) if i!=j) for i in range(N)]
    od=sum(d%2 for d in deg)
    p=sorted(sum(good[i] for i in Q) for Q in qi)
    s=[0]+list(I.accumulate(p))
    qmask=[sum(1<<i for i in Q) for Q in qi if not any(good[i] for i in Q)]
    adj=[sum(1<<j for j,y in enumerate(qmask) if not x&y) for x in qmask]
    return ell,Y,od,s,max_clique(adj)

def feasible(m,a):
    b=m-a; E=7*a+b-210; F=a+4*b-120
    return min(E,F)>=0 and max(3*a-45,(3*a-3*F+1)//2)<=2*E

def check_lower(path):
    assert not any(feasible(m,a) for m in range(53) for a in range(m+1))
    poss={(m,a):set() for m in range(53,61) for a in range(m+1) if feasible(m,a)}
    graphs=list(map(int,Path(path).read_text().split()))
    assert len(set(graphs))==len(graphs)==6261
    assert all(0<=L<1<<36 and L.bit_count()<=11 for L in graphs)
    counts=collections.Counter(L.bit_count() for L in graphs)
    assert [counts[i] for i in range(12)]==[1,1,2,5,11,25,63,148,345,771,1637,3252]
    P=collections.Counter();tot=0
    for L in graphs:
        d=data(L)
        if d is None:continue
        ell,Y,od,s,pmax=d
        P[ell]=max(P[ell],pmax);tot+=1
        for m,a in poss:
            b=m-a;E=7*a+b-210;F=a+4*b-120
            for h in range(max(0,(36-ell+2)//3),min(b,(36-ell+F)//3)+1):
                f=ell+3*h-36;z=b-h;g=F-f
                if not (0<=6*ell+a+h-84<=E) or 2*f<od or not 0<=4*z-g<=Y or s[z]>g or pmax<z-g:continue
                poss[m,a].add((ell,f))
    assert tot==5655
    assert [P[i] for i in range(12)]==[0,0,1,3,6,6,7,8,10,10,12,13]
    for m,a in poss:
        b=m-a;E=7*a+b-210;F=a+4*b-120
        # Relax the graph constraints for unenumerated links with >=12 edges.
        for ell in range(12,37):
            for h in range(max(0,(36-ell+2)//3),min(b,(36-ell+F)//3)+1):
                f=ell+3*h-36;z=b-h;g=F-f
                if 0<=6*ell+a+h-84<=E and 0<=4*z-g<=84:poss[m,a].add((ell,f))
    expected54={30:{(9,0),(10,1),(10,4),(11,2),(11,5)},31:{(10,1),(11,2),(12,0),(12,3)},32:{(12,0)}}
    for a,v in expected54.items():assert poss[54,a]==v
    excluded=[]
    for (m,a),v in poss.items():
        b=m-a;F=a+4*b-120
        states={(0,0)}
        for _ in range(10):
            states={(s+ell,t+f) for s,t in states for ell,f in v if s+ell<=3*a and t+f<=3*F}
        if (3*a,3*F) not in states:excluded.append((m,a))
    assert excluded==[(53,30),(54,30),(54,31),(54,32),(55,32),(55,33),(56,34),(57,36)],excluded
    print("6261 link classes; 5655 nonedge-extendible; exact local/global exclusions:",excluded)

def check_witnesses():
    X=[sum(1<<x for x in t) for t in I.combinations(range(10),3)]
    Y=[sum(1<<x for x in t) for t in I.combinations(range(10),4)]
    sup=[sum(1<<i for i,q in enumerate(Y) if q&t==t) for t in X]
    allQ=(1<<210)-1
    actual=set()
    for line in Path(__file__).with_name('ten_witnesses_agent3.tsv').read_text().splitlines():
        m,s=line.split();m=int(m);a=int(s,16)
        assert m not in actual and 0<=a<1<<120
        shadow=0
        for i,ss in enumerate(sup):
            if a>>i&1:shadow|=ss
        b=allQ^shadow
        assert a==sum(1<<i for i,ss in enumerate(sup) if not b&ss)
        assert a.bit_count()+b.bit_count()==m
        if m==60:assert (a.bit_count(),b.bit_count())==(36,24)
        actual.add(m)
    expected=set(range(60,191))|{192,193,194,195,198,199,204,210}
    assert actual==expected
    upper=[{210},{204},{198,199},{192,193,194,195},{186,187,188,189,190,192}]
    for a in range(5):
        vals=set()
        for inds in ([()] if not a else ((0,)+s for s in I.combinations(range(1,120),a-1))):
            sh=0
            for i in inds:sh|=sup[i]
            vals.add(210+a-sh.bit_count())
        assert vals==upper[a]
    for a in range(5,121):
        z=a;s=0;i=7
        while z:
            c=i
            while math.comb(c+1,i)<=z:c+=1
            z-=math.comb(c,i);s+=math.comb(c,i-1);i-=1
        assert 210+a-s<=190
    print(len(actual),"exact witnesses; upper-tail classification PASS")

if __name__=='__main__':
    check_lower(sys.argv[1]);check_witnesses()
