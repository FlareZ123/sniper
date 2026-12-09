"""Finite exact checks for minimum-side endpoint reconstruction (Agent 7).
No random inputs or external dependencies; identities, not a proof.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations
from fractions import Fraction


def clean(c):
    return {k:v for k,v in c.items() if v}


def test(edges):
    adj=defaultdict(list)
    for x,y,w in edges:
        adj[x].append((y,w)); adj[y].append((x,w))
    leaves=sorted(x for x in adj if len(adj[x])==1)
    p=[adj[x][0][1] for x in leaves]; n=len(p); full=(1<<n)-1
    bit={x:1<<i for i,x in enumerate(leaves)}
    def side(x,parent):
        return bit.get(x,0)|sum(side(y,x) for y,_ in adj[x] if y!=parent)
    splits=[(side(x,y),w) for x,y,w in edges]
    internal=[(s,w) for s,w in splits if 1<s.bit_count()<n-1]
    a=min(min(s.bit_count(),n-s.bit_count()) for s,w in internal)
    minimum={b:w for s,w in internal for b in (s,full^s) if b.bit_count()==a}
    def ids(m): return [i for i in range(n) if m>>i&1]
    def ps(m): return sum(p[i] for i in ids(m))
    def hull(m): return sum(w for s,w in splits if (m&s) and (m&(full^s)))
    def U(m):
        r=Counter(); j=m
        while True:
            r[j.bit_count(),hull(j)]+=1
            if not j: return r
            j=(j-1)&m
    M=hull(full); E=defaultdict(Counter); observed=defaultdict(Counter); expected=defaultdict(Counter)
    mu=defaultdict(Counter); mu_direct=defaultdict(Counter); deck_direct=defaultdict(Counter)
    moments=defaultdict(Counter); direct_moments=defaultdict(Counter)
    # Direct graph-derived targets.
    for b,w in minimum.items():
        vals=[p[i] for i in ids(b)]; s=sum(vals); t=s+w
        for k in (1,2): mu_direct[t][k]+=w**k
        for r in range(1,a+1): direct_moments[t][r]+=w*sum(v**r for v in vals)
        for i in range(a):
            d=tuple(sorted(vals[:i]+vals[i+1:])); deck_direct[t][d]+=1; deck_direct[s][d]-=1
        for (j,h),count in U(full^b).items():
            expected[t][0,j,h]+=w*count
            if a>=3:
                for v in vals: expected[t][v,j,h]+=w*count
    for R in combinations(range(n),a):
        b=sum(1<<i for i in R); s=ps(b); t=M-hull(full^b); outside=U(full^b)
        # Average over one ordered omitted leaf. E[t-a*p1]=w or zero.
        first=[t-a*p[i] for i in R]
        mu[t][1]+=Fraction(sum(first),a)
        coeff=Fraction(sum(first),a)
        for (j,h),count in outside.items(): observed[t][0,j,h]+=coeff*count
        if a>=3:
            for i,k in permutations(R,2):
                f=Fraction(t-p[i]-(a-1)*p[k],a*(a-1))
                g=Fraction(t*t-2*t*a*p[i]+a*p[i]**2+a*(a-1)*p[i]*p[k],a*(a-1))
                mu[t][2]+=g
                for r in range(1,a+1): moments[t][r]+=a*f*p[i]**r
                for (j,h),count in outside.items(): observed[t][p[i],j,h]+=a*f*count
        for i in R:
            d=tuple(sorted(p[k] for k in R if k!=i)); E[t][d]+=1; E[s][d]-=1
    for t in set(E)|set(deck_direct): assert clean(E[t])==clean(deck_direct[t])
    for t in set(mu)|set(mu_direct):
        if a==2: mu_direct[t].pop(2,None)
        assert clean(mu[t])==clean(mu_direct[t])
        if a>=3: assert clean(moments[t])==clean(direct_moments[t])
        assert clean(observed[t])==clean(expected[t])
    top=max(t for t,x in mu_direct.items() if x[1]>0)
    assert all(v>=0 for v in E[top].values()); q=sum(E[top].values())//a
    assert q==sum(ps(b)+w==top for b,w in minimum.items())
    if a==2:
        # Signed-deck antisymmetry recovers a singleton incoming pair at any endpoint.
        for t in mu_direct:
            B=[b for b,w in minimum.items() if ps(b)+w==t]
            if len(B)!=1: continue
            incoming=[]
            for v in set(p):
                if 2*v==t: continue
                incoming += [v]*max(0,E[t][(v,)]-E[t][(t-v,)])
            if len(incoming)<2:
                assert t%2==0
                incoming += [t//2]*(2-len(incoming))
            assert sorted(incoming)==sorted(p[i] for i in ids(B[0]))
    return n,a,len(minimum),top,q


def build(branches, hubs=1, hub_pendants=(), link=3):
    e=[]; leaf=100
    if hubs==2: e.append((0,1,link))
    for index,(h,w,pendants) in enumerate(branches,2):
        e.append((h,index,w))
        for p in pendants: e.append((index,leaf,p));leaf+=1
    for h,p in hub_pendants: e.append((h,leaf,p));leaf+=1
    return e


if __name__=='__main__':
    fixtures=[
      build([(0,1,[1,1,1]),(1,2,[1,1,1])],2,[(0,2),(0,2),(1,2),(1,2)],2),
      build([(0,3,[1,1]),(0,1,[1,2]),(0,2,[2,3])],1,[(0,1),(0,3)]),
      build([(0,3,[1,1,2]),(0,2,[1,2,2]),(0,1,[2,2,2])]),
      build([(0,2,[1,1,3]),(0,2,[1,2,2]),(1,3,[1,1,2])],2,[(1,2),(1,2),(0,3)]),
      build([(0,2,[1,1,2,2]),(0,1,[1,1,2,3]),(0,3,[1,1,1,2])]),
      build([(0,2,[1,1]),(1,1,[2,2])],2,[(0,3),(1,3)],1),
    ]
    for e in fixtures: print('PASS n,a,sides,max endpoint,group size:',test(e))
