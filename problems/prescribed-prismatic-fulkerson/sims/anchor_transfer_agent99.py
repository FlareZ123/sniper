"""Exact anchored transfer solver; Python 3, stdlib only. Run --test."""
from itertools import product, combinations
from random import Random
import sys


def good(C,S):
    p=[i for i,x in enumerate(C) if x in S]; n=len(C)
    return bool(p) and all((v-u)%2 for u,v in zip(p,p[1:]+[p[0]+n]))


def matching(C,S):
    """Cycle-edge incidence of the unique matching outside odd-gap S."""
    n=len(C); start=next(i for i,x in enumerate(C) if x in S); e=[0]*n; last=0
    for j in range(n):
        i=(start+j)%n
        if C[i] in S: assert last==0; e[i]=0
        else: e[i]=1-last
        last=e[i]
    assert last==0
    return e


class Transfer:
    def __init__(self,R,B,classes,a):
        self.C=(list(R),list(B)); self.A=set(classes[a]); self.W=set(R)-self.A
        self.X,self.Y=[set(S) for i,S in enumerate(classes) if i!=a]
        assert self.X|self.Y==self.W and not self.X&self.Y
        assert all(good(C,S) for C in self.C for S in (self.A,self.X,self.Y))
        self.n=len(R); self.pos=[{x:i for i,x in enumerate(C)} for C in self.C]
        self.e=[matching(C,self.X) for C in self.C]
        adj={x:[] for x in self.W}
        for C in self.C:
            p=[i for i,x in enumerate(C) if x in self.W]; m=len(p)
            gaps=[(p[(j+1)%m]-p[j])%self.n for j in range(m)]
            ph={j%2 for j,g in enumerate(gaps) if g%2==0}; assert len(ph)==1
            for j in range(next(iter(ph)),m,2):
                x,y=C[p[j]],C[p[(j+1)%m]]; adj[x].append(y);adj[y].append(x)
        self.comp={};self.k=0
        for x in sorted(self.W):
            if x in self.comp:continue
            stack=[x];self.comp[x]=self.k
            for u in stack:
                for v in adj[u]:
                    if v not in self.comp:self.comp[v]=self.k;stack.append(v)
            self.k+=1
        self.ac=[]
        for C in self.C:
            prev=next(x for x in reversed(C) if x in self.W); d={}
            for x in C:
                if x in self.W:prev=x
                else:d[x]=self.comp[prev]
            self.ac.append(d)
    def assignment(self,slots):
        """slots=(P,Q,U,V,Z) partition A; return (exact count, witness or None)."""
        P,Q,U,V,Z=map(set,slots)
        assert set.union(P,Q,U,V,Z)==self.A and sum(map(len,(P,Q,U,V,Z)))==len(self.A)
        if len(P)%2 or len(Q)%2 or not all(good(C,S) for C in self.C for S in (U,V,Z)):
            return 0,None
        req={}
        for l,C in enumerate(self.C):
            for t,S in enumerate((P,Q)):
                if not S:continue
                p=[x for x in C if x in S];m=len(p);pos=self.pos[l]
                # Non-paired gaps are precisely the phase containing even gaps.
                bad={j%2 for j in range(m) if (pos[p[(j+1)%m]]-pos[p[j]])%self.n%2==0}
                if len(bad)!=1:return 0,None
                for j in range(1-next(iter(bad)),m,2):
                    u,v=p[j],p[(j+1)%m];i=pos[u];gap=(pos[v]-i)%self.n
                    target=self.X if t==0 else self.Y
                    bit=1-(self.e[l][i] if t==0 else 1-self.e[l][i])
                    forced=[(self.ac[l][u],bit)]
                    for h in range(1,gap):
                        x=C[(i+h)%self.n]
                        if x in self.W:forced.append((self.comp[x],int(x in target)))
                    for k,b in forced:
                        if k in req and req[k]!=b:return 0,None
                        req[k]=b
        X={x for x in self.W if (x in self.X) != bool(req.get(self.comp[x],0))}
        Y=self.W-X;out=[X|P,Y|Q,U,V,Z]
        assert all(good(C,S) for C in self.C for S in out)
        return 1<<(self.k-len(req)),out

    def solve(self,count=False):
        A=sorted(self.A);ans=0;witness=None
        for s in product(range(5),repeat=len(A)):
            # Three new classes are unordered; enforce first occurrence order.
            if not all(i in s for i in (2,3,4)) or not s.index(2)<s.index(3)<s.index(4):continue
            slots=[{x for x,c in zip(A,s) if c==i} for i in range(5)]
            v,w=self.assignment(slots);ans+=v
            if v and witness is None:
                witness=w
                if not count:return ans,witness
        return ans,witness


def brute(T,slots):
    P,Q,U,V,Z=map(set,slots)
    if not all(good(C,S) for C in T.C for S in (U,V,Z)):return 0
    W=sorted(T.W);ans=0
    for mask in range(1<<len(W)):
        X={x for i,x in enumerate(W) if mask>>i&1};Y=T.W-X
        if all(good(C,S) for C in T.C for S in (X,Y,X|P,Y|Q)):ans+=1
    return ans


def random_word(n,rng):
    while True:
        e=[rng.randrange(3)]
        for _ in range(n-1):e.append(rng.choice([x for x in range(3) if x!=e[-1]]))
        if e[0]!=e[-1]:return [3-e[i-1]-e[i] for i in range(n)]


def random_instance(n,rng):
    a=random_word(n,rng);sz=tuple(a.count(i) for i in range(3));b=a
    for _ in range(200):
        b=random_word(n,rng)
        if tuple(b.count(i) for i in range(3))==sz:break
    else:b=a
    groups=[[i for i,x in enumerate(a) if x==j] for j in range(3)]
    for g in groups:rng.shuffle(g)
    B=[groups[c].pop() for c in b]
    return list(range(n)),B,[{i for i,x in enumerate(a) if x==j} for j in range(3)]


def verify_lift(q):
    """Infinite family (q coprime to 6, q>=5), checked for selected q."""
    R=list(range(11));B=[1,6,2,0,5,10,4,8,3,7,9]
    cls=[{3,4,7,8,9},{0,1,2,5,6},{10}]
    cov=[{10,4,7},{0,1,2,5,6},{3},{8},{9}]
    def lift(C,d):return [11*((j*d)%q)+x for j in range(q) for x in C]
    def sets(cs):return [{11*j+x for j in range(q) for x in S} for S in cs]
    R,B=lift(R,1),lift(B,2);cls,cov=sets(cls),sets(cov)
    assert all(good(C,S) for C in (R,B) for S in cls+cov)
    assert all(Transfer(R,B,cls,a).k==1 for a in range(3))
    for S in cls:
        def ed(C):
            L=[x for x in C if x in S];return {frozenset((x,y)) for x,y in zip(L,L[1:]+L[:1])}
        assert not ed(R)&ed(B)


def test():
    rng=Random(99);checks=0;valid=0
    for n in range(5,14,2):
        for _ in range(90):
            R,B,cs=random_instance(n,rng);a=rng.randrange(3);T=Transfer(R,B,cs,a);A=sorted(T.A)
            for j in range(14):
                if len(A)<3:continue
                s=[2,3,4]+[rng.randrange(5) for _ in range(len(A)-3)];rng.shuffle(s)
                slots=[{x for x,c in zip(A,s) if c==i} for i in range(5)]
                v,w=T.assignment(slots);assert v==brute(T,slots);checks+=1;valid+=v>0
    # Strict transfer example; one nontrivial flip is needed for the given anchor.
    R=list(range(11));B=[3,9,5,10,4,1,6,0,8,2,7];cs=[{1,2,5,8,9},{6},{0,3,4,7,10}]
    T=Transfer(R,B,cs,0)
    # The explicit strict witness instead transfers {1,9} into the singleton color.
    slots=({1,9},set(),{2},{5},{8})
    v,w=T.assignment(slots);assert v and w[0]=={1,4,9} and w[1]=={0,3,6,7,10}
    assert not all(good(C,cs[1]|{1,9}) for C in (R,B))
    # Exhaustive orbit under two-color flips, normalized modulo global permutations.
    def norm(parts):return tuple(sorted(tuple(sorted(S)) for S in parts))
    seen={norm(cs)};queue=[norm(cs)]
    for pp in queue:
        for a in range(3):
            S=Transfer(R,B,pp,a)
            for mask in range(1<<S.k):
                X={x for x in S.W if (x in S.X)!=bool((mask>>S.comp[x])&1)}
                z=norm((S.A,X,S.W-X))
                if z not in seen:seen.add(z);queue.append(z)
    assert len(queue)==3
    for pp in queue:
        for S in pp:
            if len(S)<=1:continue
            def ed(C):
                L=[x for x in C if x in S];return {frozenset((x,y)) for x,y in zip(L,L[1:]+L[:1])}
            assert not ed(R)&ed(B)
    # Exact count over all anchor assignments for this instance.
    ans,_=T.solve(count=True);literal=0;A=sorted(T.A)
    for s in product(range(5),repeat=len(A)):
        if not all(i in s for i in (2,3,4)) or not s.index(2)<s.index(3)<s.index(4):continue
        slots=[{x for x,c in zip(A,s) if c==i} for i in range(5)];literal+=brute(T,slots)
    assert ans==literal
    for q in (5,7,11,13,17,19,23,25,29):verify_lift(q)
    print('PASS',checks,'independent assignment counts,',valid,'positive; strict count',ans,'; 9 lift checks')

if __name__=='__main__':test()
