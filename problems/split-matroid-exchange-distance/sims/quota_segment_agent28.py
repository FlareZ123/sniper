"""Literal exchange certificates for the reverse-segment cycle lemma.
Python 3, no dependencies. Deterministic stress tests, not exhaustive proof.
"""
from collections import Counter, defaultdict
import random


def route(B, rows, a, colour, caps):
    """Modify list of sets B by a simple cycle, preserving literal labels."""
    s=len(a); r=len(B[rows[0]])
    assert len(set(rows))==len(set(a))==s and s>=2
    def valid(S):
        return len(S)==r and all(n<=caps[c] for c,n in Counter(colour[x] for x in S).items())
    initial=[x.copy() for x in B]
    goal=[x.copy() for x in B]
    for i, j in enumerate(rows):
        assert a[i] in B[j] and a[i-1] not in B[j]
        goal[j].remove(a[i]); goal[j].add(a[i-1]); assert valid(goal[j])
    if len(set(colour[x] for x in a))>1:
        q=next(i for i in range(s) if colour[a[i]]!=colour[a[i-1]])
        rows=rows[q:]+rows[:q]; a=a[q:]+a[:q]
    pivot=rows[0]; moves=[]; mode='cheap'
    def swap(j,x,y):
        assert pivot!=j and x in B[pivot] and y in B[j]
        assert y not in B[pivot] and x not in B[j]
        B[pivot].remove(x); B[pivot].add(y); B[j].remove(y); B[j].add(x)
        assert valid(B[pivot]) and valid(B[j])
        moves.append((pivot,j,x,y))
    def star(lo,hi):
        for i in range(lo+1,hi+1): swap(rows[i],a[i-1],a[i])
    P=[i for i in range(s-1) if a[i] in B[pivot]]
    assert P[0]==0 and a[-1] not in B[pivot]
    bounds=P+[s-1]
    def blocker(Q, lo, hi):
        cnt=Counter(colour[x] for x in Q-{a[lo]})
        tight=[c for c,n in cnt.items() if n==caps[c]]
        assert len(tight)<=1
        if tight and any(colour[a[i]]==tight[0] for i in range(lo+1,hi)):
            assert colour[a[lo]]!=tight[0] and colour[a[hi]]!=tight[0]
            return tight[0]
        return None
    # Predict all reverse-segment blockers from their exact pivot sets.
    blocked=[]
    Q=B[pivot].copy()
    for lo,hi in reversed(list(zip(bounds,bounds[1:]))):
        c=blocker(Q,lo,hi)
        if c is not None: blocked.append((lo,hi,c))
        Q=Q-{a[lo]}|{a[hi]}; assert valid(Q)
    uniform_paving=all(u==r-1 for u in caps)
    if uniform_paving and len(blocked)>1:
        assert r==3 and len(blocked)==2 and len(P)==3
        b,c=P[1:]; e=s-1; C=colour[a[e]]; D=colour[a[0]]
        assert C!=D and colour[a[b]]==D and colour[a[c]]==C
        h=next(i for i in range(1,b) if colour[a[i]]==C)
        t=next(i for i in range(c+1,e) if colour[a[i]]==D)
        # Every stage moves just one particle. Each donor is used once.
        star(0,h); star(c,t); star(b,c); star(h,b); star(t,e)
        mode='double'
    else:
        for lo,hi in reversed(list(zip(bounds,bounds[1:]))):
            c=blocker(B[pivot],lo,hi)
            if c is None:
                star(lo,hi)
                continue
            mode='buffer'
            j=max(i for i in range(lo+1,hi) if colour[a[i]]==c)
            buf=next(x for x in B[pivot] if colour[x]==c and x not in B[rows[j+1]])
            assert buf not in a[lo:hi+1]
            swap(rows[j+1],buf,a[j+1]); star(j+1,hi)
            star(lo,j); swap(rows[j+1],a[j],buf)
    assert B==goal
    assert all(valid(S) for S in B)
    if uniform_paving:
        assert len(moves)<=s
    if not blocked:
        assert len(moves)==s-1
    return len(moves),mode,len(P)


def cycle(B,Y,colour):
    """Extract a simple allowed difference cycle by colour-matched pairing."""
    out={}; inc=defaultdict(list); dest=defaultdict(list)
    for i,(X,T) in enumerate(zip(B,Y)):
        O=set(X-T); I=set(T-X)
        # Same-colour pair first; leftovers have disjoint colour support.
        for z in sorted(I):
            a=next((a for a in sorted(O) if colour[a]==colour[z]),None)
            if a is not None:
                out[(i,z)]=a; O.remove(a)
        rest=sorted(z for z in I if (i,z) not in out)
        assert len(O)==len(rest)
        for z,a in zip(rest,sorted(O)): out[(i,z)]=a
        for z in T-X: dest[z].append(i)
        for a in X-T: inc[a].append(i)
    if not out: return None
    successor={}
    for a,L in inc.items():
        assert len(L)==len(dest[a])
        for i,j in zip(sorted(L),sorted(dest[a])): successor[(i,a)]=j
    start=min(successor); seq=[]; p=start
    while True:
        seq.append(p); j=successor[p]; p=(j,out[(j,p[1])])
        if p==start: break
    # Split the closed walk. If row repeats, at least one of the two
    # newly closed walks has a legal crossing. If it is a label, both do.
    def legal(Q):
        for i,(j,a) in enumerate(Q):
            z=Q[i-1][1]
            if a not in B[j] or z in B[j] or len({colour[x] for x in B[j]-{a}|{z}})==1:
                return False
        return True
    assert legal(seq)
    while True:
        found=False
        for axis in (1,0):
            seen={}
            for i,p in enumerate(seq):
                x=p[axis]
                if x in seen:
                    j=seen[x]
                    if axis==0:
                        cand=[seq[j:i],seq[i:]+seq[:j]]
                    else:
                        cand=[seq[j+1:i+1],seq[i+1:]+seq[:j+1]]
                    seq=next(q for q in cand if len(q)>=2 and legal(q))
                    found=True; break
                seen[x]=i
            if found: break
        if not found: break
    assert legal(seq)
    return [p[0] for p in seq],[p[1] for p in seq]


def fixtures():
    rng=random.Random(2806412)
    stats=Counter(); multi=0; worst=0
    # Force the double-block rank-three case with every label present at
    # pivot in indices 0,2,3, colour sequence D,C,D,C,D,C.
    colour=[0,1,0,1,0,1,2,3,2,3,2,3,2,3,2,3]
    B=[{0,2,3}]+[{i,6+2*(i-1),7+2*(i-1)} for i in range(1,6)]
    n,mode,p=route(B,list(range(6)),list(range(6)),colour,[2]*4)
    assert (n,mode,p)==(5,'double',3); stats['forced_double']+=1
    # Hard triangle, no length-two route: any two swaps implementing a
    # three-cycle must share the pivot and keep its two other labels.
    colour=[0,1,2,1,1,2,2,0,0]
    B=[{0,3,4},{1,5,6},{2,7,8}]
    # For outgoing at i and incoming i-1, blockers must be third colour.
    # At pivot 0, incoming colour2, blocker1, and analogous cyclically.
    initial=[s.copy() for s in B]
    n,mode,p=route(B,[0,1,2],[0,1,2],colour,[2]*3)
    assert n==3 and mode=='buffer'
    def neighbors(X):
        for i in range(3):
            for j in range(i+1,3):
                for x in X[i]-X[j]:
                    for y in X[j]-X[i]:
                        P=X[i]-{x}|{y}; Q=X[j]-{y}|{x}
                        if len({colour[t] for t in P})>1 and len({colour[t] for t in Q})>1:
                            Z=[s.copy() for s in X]; Z[i]=P; Z[j]=Q
                            yield Z
    assert not any(Z==B for X in neighbors(initial) for Z in neighbors(X))
    stats['hard_triangle']+=1
    for _ in range(24000):
        r=rng.randint(3,10); s=rng.randint(2,15); nc=rng.randint(2,6)
        # Dense moving-label membership and actual repetition across rows.
        N=s+rng.randint(r,2*r+3)
        colour=[rng.randrange(nc) for _ in range(N)]
        B=[]
        for i in range(s):
            candidates=[x for x in range(N) if x not in (i,(i-1)%s)]
            for attempt in range(200):
                Q={i,*rng.sample(candidates,r-1)}
                if len({colour[x] for x in Q})>1 and len({colour[x] for x in Q-{i}|{(i-1)%s}})>1:
                    B.append(Q); break
            else: break
        if len(B)!=s: continue
        n,m,p=route(B,list(range(s)),list(range(s)),colour,[r-1]*nc)
        stats[m]+=1; multi+=p>1; worst=max(worst,n-s)
    # Compatible targets by random legal exchanges. Includes many actual
    # repeated labels; independently extract each cycle and verify endpoint.
    globalstats=Counter()
    for _ in range(4000):
        r=rng.randint(3,8); k=rng.randint(2,9); nc=rng.randint(2,6)
        N=rng.randint(r+2,3*r+3); colour=[rng.randrange(nc) for _ in range(N)]
        if len(set(colour))<2: continue
        B=[]
        for i in range(k):
            for attempt in range(200):
                Q=set(rng.sample(range(N),r))
                if len({colour[x] for x in Q})>1: B.append(Q); break
            else: break
        if len(B)!=k: continue
        Y=[s.copy() for s in B]
        for step in range(6*k*r):
            i,j=rng.sample(range(k),2)
            a=Y[i]-Y[j]; b=Y[j]-Y[i]
            if not a: continue
            x=rng.choice(sorted(a)); y=rng.choice(sorted(b))
            P=Y[i]-{x}|{y}; Q=Y[j]-{y}|{x}
            if len({colour[t] for t in P})>1 and len({colour[t] for t in Q})>1:
                Y[i],Y[j]=P,Q
        W=sum(len(X-T) for X,T in zip(B,Y)); A=r*k-W; cost=0
        while B!=Y:
            old=sum(len(X-T) for X,T in zip(B,Y))
            rows,a=cycle(B,Y,colour)
            n,m,p=route(B,rows,a,colour,[r-1]*nc)
            cost+=n; assert sum(len(X-T) for X,T in zip(B,Y))==old-len(a)
            globalstats[m]+=1
        assert cost<=W
        if A>=r: assert cost<=r*(k-1)
        globalstats['instances']+=1
        if cost>r*(k-1): globalstats['above_sharp_routing']+=1
    print('local',dict(stats),'multiple present labels',multi,'max(cost-s)',worst)
    print('global',dict(globalstats))

if __name__=='__main__': fixtures()
