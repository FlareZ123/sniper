"""Unpadded constructive criteria, restricted simultaneous cycles, odd cosets.
Requires diagonal_two_cycles1.py in same directory. Pure Python 3.
"""
from diagonal_two_cycles1 import cycles, types, diag, mul, crossing, improving
from collections import Counter, defaultdict
from itertools import permutations
from random import Random

def inv(p):
    z=[0]*len(p)
    for i,j in enumerate(p):z[j]=i
    return z

def labels(p):
    cs=cycles(p); ix=[-1]*len(p)
    for k,c in enumerate(cs):
        for i in c:ix[i]=k
    return cs,ix

def ctype(p):return sorted(map(len,cycles(p)))
def parity(p):return (len(p)-len(cycles(p)))%2

def min_cycles(x):
    """Every even coset min 2; odd crossing rank>0 min 1; odd rank0 min 3."""
    m=len(x)//2; p=list(x); h=list(range(m)); count=0
    target=2 if not parity(x) else (1 if crossing(x) else 3)
    def swap(i,j):
        nonlocal count
        p[2*i],p[2*j]=p[2*j],p[2*i]
        p[2*i+1],p[2*j+1]=p[2*j+1],p[2*i+1]
        h[i],h[j]=h[j],h[i];count+=1
    while True:
        cs,ts=types(p); c=len(cs)
        if c==target:break
        assert c>=target+2
        pair=improving(ts)
        if pair is None:
            nonloops=[(i,a,b) for i,(a,b) in enumerate(ts) if a!=b]
            if not nonloops:
                i=0;j=next(j for j,t in enumerate(ts) if t!=ts[i])
                swap(i,j)
            else:
                firsts={a for _,a,b in nonloops};seconds={b for _,a,b in nonloops}
                assert len(firsts)==1 or len(seconds)==1
                f=0 if len(firsts)==1 else 1
                e=1-f
                center=nonloops[0][1+f]
                leaves=defaultdict(list)
                for i,a,b in nonloops:leaves[(a,b)[e]].append(i)
                assert len(leaves)>=2
                L=list(leaves.values());
                if len(leaves)>=3:
                    swap(L[0][0],L[1][0])
                else:
                    # Critical three-cycle star. Both leaves are pure e;
                    # crossing rank positive guarantees a full base in center.
                    assert c==3 and target==1
                    u=next(i for i,t in enumerate(ts) if t==(center,center))
                    # Try the simplest neutral leaf switch which gives a
                    # reduction. The proof shows either one exists, or
                    # all full fibers straddle every such cut; in the latter
                    # case the special full/leaf switch succeeds.
                    done=False
                    for i in L[0]:
                        for j in L[1]:
                            # test without mutating h or counted switches
                            pp=list(p);pp[2*i],pp[2*j]=pp[2*j],pp[2*i];pp[2*i+1],pp[2*j+1]=pp[2*j+1],pp[2*i+1]
                            if improving(types(pp)[1]) is not None:
                                swap(i,j);done=True;break
                        if done:break
                    if not done:
                        cc=cs[center];k=cc.index(2*u+f);cc=cc[k:]+cc[:k];k=cc.index(2*u+e)
                        arc={v//2 for v in cc[1:k] if v%2==f}
                        i=next(i for i in L[0]+L[1] if i in arc)
                        swap(u,i)
            cs2,ts2=types(p)
            assert len(cs2)==c
            pair=improving(ts2);assert pair is not None,(x,p,cs2,ts2)
        swap(*pair)
        assert len(cycles(p))==c-2
    assert mul(x,diag(h))==p
    assert count<=len(cycles(x))-target
    return h,p,count

def cross_rank(p,A):return sum(i in A and j not in A for i,j in enumerate(p))

def direct_pair(G,R,S):
    for k,i in enumerate(G):
        for j in G[:k]:
            if R[i]!=R[j] and S[i]!=S[j]:return i,j
    return None

def distinct_run_pair(G,cs,other_label):
    # all of G lie in the same cycle; this cycle has >=2 G-runs.
    G=set(G);c=next(c for c in cs if c[0] in G or any(i in G for i in c))
    assert G<=set(c)
    t=next(i for i,v in enumerate(c) if v not in G)
    c=c[t:]+c[:t];run={};r=0
    for v in c:
        if v not in G:r+=1
        else:run[v]=r
    assert len(set(run.values()))>=2
    return next((i,j) for i in G for j in G if other_label[i]!=other_label[j] and run[i]!=run[j])

def simultaneous_hamilton(R,S,A=None):
    """Return h with both R h, S h full cycles.
    A=None: unrestricted, same permutation sign. Otherwise both crossings
    positive, at least one >=2, and same sign.
    """
    n=len(R); p=list(R);q=list(S);h=list(range(n)); count=0
    assert parity(R)==parity(S)
    if A is None:groups=[list(range(n))];ranks=None
    else:
        A=set(A);groups=[sorted(A),sorted(set(range(n))-A)]
        ranks=[cross_rank(p,A),cross_rank(q,A)]
        assert min(ranks)>=1 and max(ranks)>=2
    def swap(i,j):
        nonlocal count
        p[i],p[j]=p[j],p[i];q[i],q[j]=q[j],q[i];h[i],h[j]=h[j],h[i];count+=1
    def data():
        return [labels(p),labels(q)]
    def direct(D):
        for G in groups:
            z=direct_pair(G,D[0][1],D[1][1])
            if z:return z
    def one_cycle_case(D):
        # Do <=4 switches reducing total cycle count by 2.
        single=0 if len(D[0][0])==1 else 1
        other=1-single
        assert len(D[single][0])==1 and len(D[other][0])>=3
        # Any group meeting >=3 other cycles gives neutral+reducing.
        for G in groups:
            by={D[other][1][i]:i for i in G}
            if len(by)>=3:
                i,j=list(by.values())[:2];swap(i,j)
                D=data();z=direct(D);assert z;swap(*z);return
        assert A is not None and len(D[other][0])==3
        # Exactly one mixed cycle and one pure cycle per group.
        G=groups[0]
        if ranks[single]>=2:
            i,j=distinct_run_pair(G,D[single][0],D[other][1]);swap(i,j)
            D=data();z=direct(D);assert z;swap(*z);return
        # rank(single)=1: create a pure cycle in A in single, and
        # merge the other mixed cycle with its pure A cycle.
        by={D[other][1][i]:i for i in G};assert len(by)==2
        i,j=by.values();swap(i,j)
        D=data();assert len(D[single][0])==len(D[other][0])==2
        # The other mixed cycle spans all A and has >=2 A-runs.
        i,j=distinct_run_pair(G,D[other][0],D[single][1]);swap(i,j)
        D=data();assert len(D[single][0])==1 and len(D[other][0])==3
        # Both new other cycles meet B, and its pure B is untouched.
        G=groups[1];by={D[other][1][i]:i for i in G};assert len(by)==3
        i,j=list(by.values())[:2];swap(i,j)
        D=data();z=direct(D);assert z;swap(*z)
    while True:
        D=data();c0,c1=(len(d[0]) for d in D);tot=c0+c1
        if tot==2:break
        z=direct(D)
        if z:swap(*z)
        elif min(c0,c1)==1:one_cycle_case(D)
        else:
            assert A is not None
            # No direct switch => one coordinate constant in each group.
            # Both perms cross and have >1 cycle, so assignments opposite.
            choice=None
            for G in groups:
                for s in range(2):
                    if len({D[s][1][i] for i in G})==1 and ranks[s]>=2:
                        choice=(G,s);break
                if choice:break
            assert choice is not None
            G,s=choice;other=1-s
            i,j=distinct_run_pair(G,D[s][0],D[other][1]);swap(i,j)
            D=data();z=direct(D)
            if z:swap(*z)
            else:one_cycle_case(D)
        assert len(cycles(p))+len(cycles(q))==tot-2
    assert mul(R,h)==p and mul(S,h)==q
    return h

def odd_factor(pi,t):
    """Odd pi moving t: a and a*pi have cycle types [n] and [1,n-1],
    with t fixed by a*pi. Returns a.
    """
    n=len(pi);assert parity(pi)==1 and pi[t]!=t
    keep=[i for i in range(n) if i!=t];mp={v:i for i,v in enumerate(keep)}
    u=pi[t]
    small=[mp[u if pi[i]==t else pi[i]] for i in keep]
    assert parity(small)==0
    aa=simultaneous_hamilton(list(range(n-1)),small)
    a=[-1]*n
    for i in keep:a[i]=keep[aa[mp[i]]]
    a[t]=a[u];a[u]=t
    assert ctype(a)==[n] and ctype(mul(a,pi))==[1,n-1] and mul(a,pi)[t]==t
    return a

def remove_cross(p,A):
    n=len(p);i=next(i for i in A if p[i] not in A);j=next(j for j in range(n) if j not in A and p[j] in A)
    q=list(p);q[i],q[j]=q[j],q[i]
    assert cross_rank(q,A)==0
    return q,(i,j)

def restricted_pair(R,S,A):
    """Same parity, both positive crossing ranks: return block preserving h
    such that hR,hS have identical cycle types. All-order, no search.
    """
    A=set(A);n=len(R);r=cross_rank(R,A);s=cross_rank(S,A)
    assert parity(R)==parity(S) and min(r,s)>0
    if max(r,s)>=2:
        h=simultaneous_hamilton(R,S,A)
    else:
        R0,rm=remove_cross(R,A);S0,sm=remove_cross(S,A)
        groups=[sorted(A),sorted(set(range(n))-A)]
        h=[-1]*n;rel=[]
        for G in groups:
            mp={v:i for i,v in enumerate(G)}
            a=[mp[R0[i]] for i in G];b=[mp[S0[i]] for i in G]
            pi=mul(inv(a),b);rel.append(parity(pi))
        assert rel[0]==rel[1]
        for k,G in enumerate(groups):
            mp={v:i for i,v in enumerate(G)}
            a=[mp[R0[i]] for i in G];b=[mp[S0[i]] for i in G]
            if rel[k]==0:z=simultaneous_hamilton(a,b)
            else:
                # In A make R full, S has pure singleton; in B reverse.
                if k==1:a,b=b,a
                pi=mul(inv(a),b)
                forbidden=mp[(sm if k==0 else rm)[k]]
                t=next(i for i in range(len(G)) if pi[i]!=i and i!=forbidden)
                z=mul(odd_factor(pi,t),inv(a))
            for i,v in enumerate(G):h[v]=G[z[i]]
    assert set(h[i] for i in A)==A
    assert ctype(mul(h,R))==ctype(mul(h,S)),(R,S,A,h)
    return h

def alternating_components(x):
    """Pair input partner and pullback of output partner. The two
    alternating edge colors of each bipartite port component.
    """
    ix=inv(x);seen=set();out=[]
    for i in range(len(x)):
        if i in seen:continue
        red=[];blue=[];j=i
        while j not in seen:
            k=j^1
            assert k not in seen
            seen.update([j,k]);red.append(j);blue.append(k)
            j=ix[x[k]^1]
        assert j==i
        out.append((red,blue))
    return out

def find_transversal(x):
    """Return a balanced red matching with both colors crossing, or None.
    Exact DP over red crossing counts in both directions.
    """
    r=crossing(x);D={(0,0):[]}
    for red,blue in alternating_components(x):
        E={}
        for opt in (red,blue):
            a=sum(i%2==0 and x[i]%2==1 for i in opt)
            b=sum(i%2==1 and x[i]%2==0 for i in opt)
            for (u,v),old in D.items():E[u+a,v+b]=old+opt
        D=E
    return next((D[u,u] for u in range(1,r) if (u,u) in D),None)

def transversal_witness(x):
    """Given suitable red matching, return actual unpadded diagonal g."""
    red=find_transversal(x)
    if red is None:return None
    n=len(x)//2;ri=[-1]*n;ro=[-1]*n
    for i in red:ri[i//2]=i%2;ro[x[i]//2]=x[i]%2
    assert Counter(ri)==Counter(ro)
    g=[-1]*n
    for e in (0,1):
        for j,i in zip([j for j in range(n) if ro[j]==e],[i for i in range(n) if ri[i]==e]):g[j]=i
    p=mul(diag(g),x)
    R=[p[2*i+ri[i]]//2 for i in range(n)]
    S=[p[2*i+1-ri[i]]//2 for i in range(n)]
    A={i for i in range(n) if ri[i]==0}
    h=restricted_pair(R,S,A);g=mul(h,g)
    assert all(v%2==0 for v in Counter(ctype(mul(diag(g),x))).values())
    return g

def check():
    from diagonal_port1 import paired
    rng=Random(13981);odd=0;count=0;matched=0
    for n in range(1,5):
        for x in permutations(range(2*n)):
            h,p,swaps=min_cycles(x);count+=1;odd+=parity(x)
            if not parity(x):
                g=transversal_witness(x)
                if g is not None:assert paired(mul(diag(g),x),2);matched+=1
    print('all small permutations',count,'odd',odd,'transversal positives',matched,flush=True)
    cases=0;equal_rank_one=0
    for n in range(2,7):
        # Use R representatives, and exhaust S at n<=4, random R/S otherwise.
        ps=list(permutations(range(n)))
        for a in range(1,n):
            A=set(range(a))
            if n<=4:pairs=((R,S) for R in ps for S in ps)
            else:pairs=((rng.choice(ps),rng.choice(ps)) for _ in range(1000))
            for R,S in pairs:
                r,s=cross_rank(R,A),cross_rank(S,A)
                if min(r,s)==0 or parity(R)!=parity(S):continue
                h=restricted_pair(R,S,A);cases+=1;equal_rank_one+=r==s==1
    print('restricted pairs',cases,'both rank one',equal_rank_one,flush=True)
    for n in [5,6,7,8,9,10,20,50,100]:
        for _ in range(100):
            x=list(range(2*n));rng.shuffle(x)
            h,p,swaps=min_cycles(x);count+=1;odd+=parity(x)
            if not parity(x):
                g=transversal_witness(x)
                if g is not None:assert paired(mul(diag(g),x),2);matched+=1
            a=rng.randrange(1,n);A=set(range(a));R=list(range(n));S=list(range(n));rng.shuffle(R);rng.shuffle(S)
            if parity(R)!=parity(S):S[0],S[1]=S[1],S[0]
            if min(cross_rank(R,A),cross_rank(S,A))>0:
                h=restricted_pair(R,S,A);cases+=1;equal_rank_one+=cross_rank(R,A)==cross_rank(S,A)==1
    print('total permutations',count,'odd',odd,'transversal positives',matched,'restricted pairs',cases,'both rank one',equal_rank_one,flush=True)
if __name__=='__main__':check()
