"""One-exception cycles and single changed outsider, literal constructive diagnostics.
Run alongside strict_paving_star60.py. Standard library only.
"""
from collections import Counter, deque
from itertools import combinations
import random
from strict_paving_star60 import route

class Router:
    def __init__(self, rows, anchors):
        self.B = [set(b) for b in rows]
        self.H = anchors
        self.r = len(rows[0])
        self.hyper = list({frozenset(h) for h in anchors})
        assert all(len(h) >= self.r for h in self.hyper)
        assert all(len(h & j) <= self.r-3 for h,j in combinations(self.hyper,2))
        self.swaps = []
        assert all(self.valid(b) for b in self.B)
    def valid(self, b):
        return len(b)==self.r and all(not b<=h for h in self.hyper)
    def swap(self,i,j,x,y):
        assert i!=j and x in self.B[i]-self.B[j] and y in self.B[j]-self.B[i]
        self.B[i]=(self.B[i]-{x})|{y}; self.B[j]=(self.B[j]-{y})|{x}
        assert self.valid(self.B[i]) and self.valid(self.B[j])
        self.swaps.append((i,j,x,y))
    def check_cycle(self,R,A):
        assert len(R)==len(A)==len(set(R))==len(set(A))>=2
        for i,j in enumerate(R):
            assert A[i] in self.B[j] and A[i-1] not in self.B[j]
            assert self.valid((self.B[j]-{A[i]})|{A[i-1]})
    def is_core(self,R,A,i):
        b,h=self.B[R[i]],self.H[R[i]]
        return len(b&h)==self.r-1 and A[i] in h and A[i-1] in h
    def outsider(self,j):
        out=self.B[j]-self.H[j]; assert len(out)==1
        return next(iter(out))
    def safe(self,R,A,i):
        return self.is_core(R,A,i) and self.outsider(R[i]) not in A
    @staticmethod
    def rotate(R,A,i): return R[i:]+R[:i],A[i:]+A[:i]
    def star(self,R,A,i):
        R,A=self.rotate(R,A,i); b=self.B[R[0]]
        assert self.safe(R,A,0)
        p=[j for j,a in enumerate(A) if a in b]+[len(A)-1]
        for l,u in reversed(list(zip(p,p[1:]))):
            for j in range(l+1,u+1): self.swap(R[0],R[j],A[j-1],A[j])
    def cheap_leaf(self,R,A):
        self.check_cycle(R,A)
        if len(R)==2: self.swap(R[0],R[1],A[0],A[1]); return
        p=next(i for i in range(len(R)) if self.safe(R,A,i))
        self.star(R,A,p)
    def cut(self,R,A,i,j):
        R,A=self.rotate(R,A,i); assert 0<j<len(R)-1
        head=(R[:j+1],A[:j+1]); tail=([R[0]]+R[j+1:],A[j:])
        if A[j] in self.B[R[0]]:
            assert self.valid(self.B[R[0]]-{A[j]}|{A[-1]})
            self.cheap_leaf(*tail); self.cheap_leaf(*head)
        else:
            assert self.valid(self.B[R[0]]-{A[0]}|{A[j]})
            self.cheap_leaf(*head); self.cheap_leaf(*tail)
    def pure_one_o(self,R,A):
        n=len(R); B=self.B[R[0]]; H0=self.H[R[0]]; H1=self.H[R[1]]
        if len(B&H0)!=self.r-1 or A[0] in H0 or A[-1] in H0: return False
        for j in range(1,n-1):
            q=A[j]
            mid=(B-{q}|{A[-1]}) if q in B else (B-{A[0]}|{q})
            if self.valid(mid): self.cut(R,A,0,j); return True
        assert all(q in H0 and q not in B for q in A[1:-1])
        for j in range(2,n-1):
            if A[j] not in H1:
                R,A=self.rotate(R,A,1); d=j-1
                head=(R[:d+1],A[:d+1]); tail=([R[0]]+R[d+1:],A[d:])
                assert A[d] not in self.B[R[0]]
                self.cheap_leaf(*head); self.cut(*tail,0,len(tail[0])-2)
                return True
        assert H0!=H1 and set(A[1:-1])<=H0&H1 and n+1<=self.r
        return False
    def fallback(self,R,A):
        swaps,_=route([self.B[j] for j in R],A,self.hyper)
        for i,j,x,y in swaps: self.swap(R[i],R[j],x,y)
    def cycle(self,R,A,exception=False):
        """Returns a charged flag, not an assertion of minimum distance."""
        self.check_cycle(R,A); n=len(R); start=len(self.swaps)
        want={j:self.B[j]-{A[i]}|{A[i-1]} for i,j in enumerate(R)}
        C=list(range(1,n)) if exception else list(range(n))
        assert all(self.is_core(R,A,i) for i in C)
        charged=False
        if n==2: self.cheap_leaf(R,A)
        elif any(self.safe(R,A,i) for i in C):
            self.star(R,A,next(i for i in C if self.safe(R,A,i)))
        else:
            f={i:A.index(self.outsider(R[i])) for i in C}; S=set(f.values())
            assert all(f[i] not in (i,(i-1)%n) for i in C)
            q=next((i for i in C if i in S and f[i]!=(i+1)%n),None)
            if q is not None: self.cut(R,A,q,1)
            else:
                q=next((i for i in C if i in S and (i-1)%n in S and n>=4),None)
                if q is not None: self.cut(R,A,q,n-2)
                elif not exception and n>=4:
                    assert all(f[i]==(i+1)%n for i in C)
                    self.cut(R,A,0,2)
                else:
                    if exception:
                        assert S=={0,n-1} and f[1]==n-1 and f[n-1]==0
                    else:
                        assert n==3 and all(f[i]==(i+1)%n for i in C)
                    if not (exception and self.pure_one_o(R,A)):
                        charged=True; self.fallback(R,A)
        assert all(self.B[j]==want[j] for j in R)
        assert len(self.swaps)-start<=n-int(not charged)
        return charged


def path(edges,source,target):
    prev={source:None}; Q=deque([source])
    while Q:
        a=Q.popleft()
        if a==target: break
        for b,row in edges.get(a,[]):
            if b not in prev: prev[b]=(a,row); Q.append(b)
    if target not in prev: return None
    out=[]; b=target
    while prev[b] is not None:
        a,row=prev[b]; out.append((row,a,b)); b=a
    return out[::-1]


def plan(X,Y,H,o):
    W=[(x-y)&h for x,y,h in zip(X,Y,H)]; M=[(y-x)&h for x,y,h in zip(X,Y,H)]
    u=next(iter(X[o]-H[o])); w=next(iter(Y[o]-H[o])); assert u!=w
    def edges():
        d={}
        for i,(ws,ms) in enumerate(zip(W,M)):
            for a in sorted(ws):
                d.setdefault(a,[]).extend((b,i) for b in sorted(ms))
        return d
    def consume(arcs):
        assert len(set(i for i,_,_ in arcs))==len(arcs)
        for i,a,b in arcs: W[i].remove(a); M[i].remove(b)
    p=path(edges(),w,u); assert p is not None; consume(p)
    # Reverse arc order for incoming=previous outgoing. If exceptional row repeats,
    # the two child cycles are obtained by crossing the two incoming partners.
    pr=[o]+[i for i,a,b in p[::-1]]; pa=[u]+[a for i,a,b in p[::-1]]
    if o in pr[1:]:
        j=pr.index(o,1)
        mixed=[([o]+pr[j+1:],pa[j:]),(pr[:j],pa[:j])]
    else: mixed=[(pr,pa)]
    core=[]
    while any(W):
        d=edges(); shortest=None
        for a,es in d.items():
            for b,i in es:
                p=path(d,b,a)
                if p is not None:
                    c=[(i,a,b)]+p
                    if shortest is None or len(c)<len(shortest): shortest=c
        assert shortest is not None
        consume(shortest)
        c=shortest[::-1]; core.append(([i for i,a,b in c],[a for i,a,b in c]))
    assert not any(M)
    return mixed,core


def global_route(X,Y,H,o):
    Q=Router(X,H); r=Q.r; k=len(X)
    assert all(len(x&h)==len(y&h)==r-1 for x,y,h in zip(X,Y,H))
    assert Counter(a for x in X for a in x)==Counter(a for y in Y for a in y)
    OX=[next(iter(x-h)) for x,h in zip(X,H)]; OY=[next(iter(y-h)) for y,h in zip(Y,H)]
    assert [i for i in range(k) if OX[i]!=OY[i]]==[o]
    mixed,core=plan(X,Y,H,o)
    def hard(c,O):
        R,A=c; return len(R)==3 and all(O[j]==A[(i+1)%3] for i,j in enumerate(R))
    before=[]; after=[]; pure_charged=[]
    for c in core:
        if not hard(c,OX): before.append(c)
        elif not hard(c,OY): after.append(c)
        else: pure_charged.append(c)
    g=0; charges=[[] for _ in X]; mixed_charged=[]
    for R,A in before:
        assert not Q.cycle(R,A); g+=1
    for R,A in pure_charged:
        assert Q.cycle(R,A)
        for j,a in zip(R,A): charges[j].append(a)
    for R,A in mixed:
        if Q.cycle(R,A,True): mixed_charged.append((R,A))
        else: g+=1
    for R,A in after:
        assert not Q.cycle(R,A); g+=1
    assert Q.B==Y
    if mixed_charged:
        R,A=mixed_charged[0]; i=R[-1]; charges[i].append(A[-1])
    else: i=next(j for j in range(k) if j!=o)
    other=[OX[j] for j in range(k) if j!=o and j!=i]
    assert len(charges[i])==len(set(charges[i])) and all(a in other for a in charges[i])
    ci=len(X[i]&Y[i]&H[i]); T=sum(len(x&y) for x,y in zip(X,Y)); W=k*r-T
    assert r-1-ci<=g+len(charges[i]) and T+g>=r
    assert len(Q.swaps)<=W-g and len(Q.swaps)<=min(W,r*(k-1))
    return len(mixed),len(mixed_charged),len(pure_charged),T<r


def generate(rng,r,k,split=False):
    H=[set() for _ in range(k)]; X=[set() for _ in range(k)]; Y=[set() for _ in range(k)]; serial=0
    def fresh(n):
        nonlocal serial
        a=list(range(serial,serial+n)); serial+=n; return a
    o=0; rows=[0]+rng.sample(list(range(1,k)),rng.randrange(1,k))
    if split and len(rows)>=3: rows.insert(rng.randrange(2,len(rows)),0)
    a=fresh(len(rows)); u,w=a[0],a[-1]
    for j,i in enumerate(rows[1:],1): H[i].update((a[j],a[j-1])); X[i].add(a[j]); Y[i].add(a[j-1])
    assert not (H[o]&{u,w})
    for _ in range(10*r*k):
        avail=[i for i in range(k) if len(X[i])<r-1]
        if len(avail)<2: break
        R=rng.sample(avail,rng.randrange(2,len(avail)+1)); A=fresh(len(R)); trial=[h.copy() for h in H]
        for j,i in enumerate(R): trial[i].update((A[j],A[j-1]))
        if any(len(h&j)>r-3 for h,j in combinations(trial,2)): continue
        H=trial
        for j,i in enumerate(R): X[i].add(A[j]); Y[i].add(A[j-1])
    for i in range(k):
        same=set(fresh(r-1-len(X[i]))); H[i]|=same; X[i]|=same; Y[i]|=same
        H[i].update(fresh(max(0,r-len(H[i]))))
        if i==o: X[i].add(u); Y[i].add(w)
        else:
            choices=sorted(set(range(serial))-H[i]); z=rng.choice(choices) if choices and rng.random()<.9 else fresh(1)[0]
            X[i].add(z); Y[i].add(z)
    return X,Y,H,o


def forced(s):
    # Three distinct anchors with common intersection exactly s-2.
    # At rank s+1 this meets the strict bound with equality.
    r=s+1; A=list(range(s)); z=s
    groups=[set(A[1:-1]),set(A[:-1]),set(A[1:])]
    H=[]; X=[]; Y=[]
    for i in range(s):
        if i==0: g=0; b={0}
        else:
            g=1 if i==1 else 2; f=s-1 if g==1 else 0; b={i,f}
        h=groups[g]; private=set(range(z,z+r-len(b))); z+=len(private); h|=private; b|=private
        H.append(h); X.append(b); Y.append((b-{i})|{A[i-1]})
    Q=Router(X,H); charged=Q.cycle(list(range(s)),A,True)
    assert charged and len(Q.swaps)==s and Q.B==Y
    return X,Y,H,0

if __name__=='__main__':
    rng=random.Random(6001); hist=Counter()
    for _ in range(300):
        r=rng.randrange(5,13); k=rng.randrange(3,10)
        X,Y,H,o=generate(rng,r,k,split=rng.random()<.6)
        key=global_route(X,Y,H,o); hist['instances']+=1; hist['mixed-split']+=key[0]==2; hist['charged-mixed']+=key[1]; hist['charged-core']+=key[2]; hist['high-discrepancy']+=key[3]
    for s in range(3,11):
        X,Y,H,o=forced(s); key=global_route(X,Y,H,o); assert key[1]==1; hist['forced-mixed-charge']+=1
    print(dict(hist))
    assert hist['mixed-split']>0 and hist['high-discrepancy']>0
