#!/usr/bin/env python3
"""Exhaustive central C2 extension census, no external group library needed."""
from collections import Counter, defaultdict
from itertools import product
import sys, time

def rank_insert(v,piv):
    while v:
        i=v.bit_length()-1
        if i not in piv:
            piv[i]=v
            return True
        v^=piv[i]
    return False

def kernel_basis(rows,m):
    p={}
    for row in rows:rank_insert(row,p)
    out=[]
    for i in range(m):
        if i in p:continue
        x=1<<i
        for j in sorted(p):
            if (p[j]&x).bit_count()&1:x^=1<<j
        out.append(x)
    return out

def elements(mask):
    while mask:
        b=mask&-mask;yield b.bit_length()-1;mask^=b

def extensions(G,orbit_reduce=True):
    Q=G.T;n=len(Q);m=(n-1)**2
    def bit(i,j):return (1<<((i-1)*(n-1)+j-1)) if i and j else 0
    rows=[]
    for a,b,c in product(range(1,n),range(1,n),[g for g,*_ in G.chain]):
        rows.append(bit(a,b)^bit(Q[a][b],c)^bit(b,c)^bit(a,Q[b][c]))
    z=kernel_basis(rows,m)
    boundaries=[]
    for k in range(1,n):
        cob=0
        for a,b in product(range(1,n),repeat=2):
            if ((a==k)^(b==k)^(Q[a][b]==k)):cob|=bit(a,b)
        boundaries.append(cob)
    piv={}
    for cob in boundaries:rank_insert(cob,piv)
    h=[]
    for v in z:
        if rank_insert(v,piv):h.append(v)
    assert len(z)==len(piv)
    if orbit_reduce and len(h)>=3:
        tagged={}
        def ins(v,label):
            while v:
                i=v.bit_length()-1
                if i not in tagged:tagged[i]=(v,label);return
                w,k=tagged[i];v^=w;label^=k
            assert not label
        for cob in boundaries:ins(cob,0)
        for i,v in enumerate(h):ins(v,1<<i)
        def coords(v):
            z=0
            while v:
                w,k=tagged[v.bit_length()-1];v^=w;z^=k
            return z
        ops=[]
        for a in G.aut_generators():
            perm=[bit(a[i],a[j]) for i,j in product(range(1,n),repeat=2)]
            action=[]
            for v in h:
                u=0
                for i,w in enumerate(perm):
                    if v&w:u|=1<<i
                action.append(coords(u))
            if action==[1<<i for i in range(len(h))]:continue
            A=[0]
            for v in action:A += [u^v for u in A]
            ops.append(A)
        seen=bytearray(1<<len(h));reps=[]
        for x in range(len(seen)):
            if seen[x]:continue
            reps.append(x);seen[x]=1;queue=[x]
            for y in queue:
                for A in ops:
                    z=A[y]
                    if not seen[z]:seen[z]=1;queue.append(z)
        all_cocycles=[]
        for x in reps:
            c=0
            for i in elements(x):c^=h[i]
            all_cocycles.append(c)
    else:
        all_cocycles=[0]
        for v in h:all_cocycles += [c^v for c in all_cocycles]
    for c in all_cocycles:
        f=[[int(bool(c&bit(a,b))) for b in range(n)] for a in range(n)]
        yield tuple(tuple(2*Q[a//2][b//2]+((a^b^f[a//2][b//2])&1) for b in range(2*n)) for a in range(2*n))

class Group:
    def __init__(self,T):
        self.T=T;self.n=n=len(T)
        self.inv=tuple(T[a].index(0) for a in range(n))
        o=[]
        for a in range(n):
            x=a;k=1
            while x:x=T[x][a];k+=1
            o.append(k)
        self.orders=tuple(o)
        initial=tuple((o[a],sum(T[a][b]==T[b][a] for b in range(n))) for a in range(n))
        palette=sorted(set(initial));colors=tuple(palette.index(c) for c in initial)
        sig=[tuple(sorted(Counter(initial).items()))]
        for _ in range(3):
            v=tuple((colors[a],tuple(sorted(Counter((colors[b],colors[T[a][b]],colors[T[b][a]]) for b in range(n)).items()))) for a in range(n))
            sig.append(tuple(sorted(Counter(v).items())))
            palette=sorted(set(v));new=tuple(palette.index(c) for c in v)
            if len(set(new))==len(set(colors)):colors=new;break
            colors=new
        self.colors=colors;self.sig=tuple(sig)
        gs=[];S=1;self.chain=[]
        while S!=(1<<n)-1:
            g=min((a for a in range(1,n) if not(S>>a&1)),key=lambda a:(-o[a],self.colors[a],a))
            gs.append(g);queue=[0];words=[(-1,-1)];seen={0:0}
            for i,a in enumerate(queue):
                for j,b in enumerate(gs):
                    c=T[a][b]
                    if c not in seen:
                        seen[c]=len(queue);queue.append(c);words.append((i,j))
            edges=[tuple(seen[T[a][b]] for b in gs) for a in queue]
            self.chain.append((g,tuple(queue),tuple(words),tuple(edges)))
            S=sum(1<<a for a in queue)
        F=1
        for a in range(n):
            F=self.adjoin(F,T[a][a])
            for b in range(a):
                F=self.adjoin(F,T[T[self.inv[a]][self.inv[b]]][T[a][b]])
        self.frattini=F
        self.sig+=(('phi',F.bit_count()),)
    def adjoin(self,H,a):
        if H>>a&1:return H
        T=self.T
        hs=list(elements(H));seen=H;queue=hs[:]
        for v in queue:
            x=T[v][a]
            if not(seen>>x&1):
                for b in hs:
                    y=T[x][b]
                    assert not(seen>>y&1)
                    seen|=1<<y;queue.append(y)
        return seen
    def find_iso(self,B,fixed=None):
        if self.sig!=B.sig:return None
        fixed=fixed or {}
        T=B.T;bc=B.colors;sc=self.colors;n=self.n
        candidates={c:tuple(a for a in range(n) if bc[a]==c) for c in set(sc)}
        gs=[]
        def rec(k,used,oldmap):
            if k==len(self.chain):return oldmap
            g,queue,words,edges=self.chain[k]
            ts=(fixed[k],) if k in fixed else candidates[sc[g]]
            for t in ts:
                if used>>t&1 or bc[t]!=sc[g]:continue
                gs.append(t);imgs=[0];S=1;ok=True
                for idx,(i,j) in enumerate(words[1:],1):
                    x=T[imgs[i]][gs[j]]
                    if S>>x&1 or bc[x]!=sc[queue[idx]]:
                        ok=False;break
                    imgs.append(x);S|=1<<x
                if ok:
                    for i,adj in enumerate(edges):
                        if any(T[imgs[i]][gs[j]]!=imgs[v] for j,v in enumerate(adj)):
                            ok=False;break
                if ok:
                    out=rec(k+1,S,dict(zip(queue,imgs)))
                    if out is not None:return out
                gs.pop()
            return None
        x=rec(0,1,{0:0})
        return None if x is None else tuple(x[i] for i in range(n))
    def isomorphic(self,B):return self.find_iso(B) is not None
    def aut_generators(self):
        fixed={}
        for k,(g,*_) in enumerate(self.chain):
            for t in range(1,self.n):
                if t==g or self.colors[t]!=self.colors[g]:continue
                a=self.find_iso(self,{**fixed,k:t})
                if a is not None:yield a
            fixed[k]=g
    def subgroups(self):
        seen={1};queue=[1]
        for H in queue:
            for a in range(1,self.n):
                if H>>a&1:continue
                K=self.adjoin(H,a)
                if K not in seen:seen.add(K);queue.append(K)
        return queue
    def profiles(self):
        """Eligible masks with log2 order, min generator rank, log2 exponent."""
        T=self.T;n=self.n;iv=self.inv
        comm=[[T[T[iv[a]][iv[b]]][T[a][b]] for b in range(n)] for a in range(n)]
        cent=[sum(1<<b for b in range(n) if T[a][b]==T[b][a]) for a in range(n)]
        out={}
        for H in self.subgroups():
            hs=list(elements(H))
            if any(H&~cent[comm[a][b]] for a in hs for b in hs if b<a):continue
            F=1
            for a in hs:
                F=self.adjoin(F,T[a][a])
                for b in hs:
                    if b>=a:break
                    F=self.adjoin(F,comm[a][b])
            m=H.bit_count().bit_length()-1
            r=m-(F.bit_count().bit_length()-1)
            e=max(self.orders[a] for a in hs).bit_length()-1
            out[H]=m,r,e
        return out

def enumerate_groups(maxlog=6,orbit_reduce=True):
    groups=[Group(((0,),))]
    yield groups,1
    for k in range(1,maxlog+1):
        new=[];buckets=defaultdict(list);raw=0;t=time.monotonic()
        for qi,Q in enumerate(groups):
            for T in extensions(Q,orbit_reduce):
                raw+=1;G=Group(T);b=buckets[G.sig]
                if any(G.isomorphic(B) for B in b):continue
                b.append(G);new.append(G)
            if k>=6:
                print(f"quotient {qi+1}/{len(groups)} raw {raw} unique {len(new)}",file=sys.stderr,flush=True)
        print(f"order {1<<k}: {len(new)} groups, {raw} extensions; {time.monotonic()-t:.3f}s",file=sys.stderr,flush=True)
        groups=new
        yield groups,raw

def poly(C,L):
    out=[0]*(L+1)
    for (m,r),v in C.items():
        p=[1]
        for i in range(r):
            q=[0]*(len(p)+1)
            for j,c in enumerate(p):q[j]-=(1<<i)*c;q[j+1]+=c
            p=q
        for j,c in enumerate(p):out[m-r+j]+=v*c
    return tuple(out)

def v2(n):
    assert n>0
    return (n&-n).bit_length()-1

def evalp(p,d):return sum(c<<(i*d) for i,c in enumerate(p))

def law(p):
    i=next(i for i,c in enumerate(p) if c)
    return i,v2(abs(p[i]))

def check_polynomials(gs,k):
    result=[Counter() for _ in range(6)]
    for G in gs:
        H=G.profiles()
        P=[poly(Counter((m,r) for m,r,b in H.values() if b<=e),k) for e in range(1,7)]
        C=Counter()
        for a in range(G.n):
            F=G.adjoin(1,a)
            for b in range(G.n):
                K=G.adjoin(F,b)
                if K in H:C[H[K][2]]+=1
        for e,p in enumerate(P,1):
            assert evalp(p,1)==sum(x<=1<<e for x in G.orders)
            assert evalp(p,2)==sum(v for b,v in C.items() if b<=e)
            result[e-1][p]+=1
    return result

def certify(allP):
    # For any d>max lead valuation b, every polynomial has exact law ad+b.
    # For d<=b, evaluate exactly. Thus symbolic checks cover the entire infinite d range.
    if len(allP)<7:return
    assert [len(P) for P in allP[6]]==[40,14,10,8,7,6]
    def hist(k,e):
        c=Counter()
        for p,n in allP[k][e-1].items():c[law(p)]+=n
        return c
    assert hist(5,2)=={(2,0):4,(3,0):14,(3,1):1,(4,0):9,(5,0):23}
    assert hist(6,2)=={(2,0):4,(3,0):18,(3,1):9,(3,2):2,(4,0):102,(4,1):3,(5,0):39,(6,0):90}
    for e,base,expected in [(1,1,[4,5,6,6]),(2,3,[5,6,None]),(3,2,[4,5,6])]:
        all_laws=[set(law(p) for p in P[e-1]) for P in allP]
        maxb=max(b for L in all_laws for a,b in L)
        # When d>j, a>base cannot contribute; a<base can contribute only
        # while d<=maxb. Test every small d, then the eventual law.
        for j,k0 in enumerate(expected,1):
            for d in range(j+1,max(maxb,j)+2):
                k=next((k for k,P in enumerate(allP)
                        if any(v2(evalp(p,d))==base*d+j for p in P[e-1])),None)
                assert k==k0,(e,j,d,k,k0)
            k=next((k for k,L in enumerate(all_laws) if (base,j) in L),None)
            assert k==k0
    print("ALL ORDER-64 POLYNOMIAL AND SYMBOLIC LOW-WINDOW CHECKS PASS")

if __name__=="__main__":
    maxlog=int(sys.argv[1]) if len(sys.argv)>1 else 6
    orbit_reduce="--unpruned" not in sys.argv
    allP=[]
    for k,(gs,raw) in enumerate(enumerate_groups(maxlog,orbit_reduce)):
        assert len(gs)==[1,1,2,5,14,51,267][k]
        if orbit_reduce:assert raw==[1,1,2,6,23,96,650][k]
        elif k<=5:assert raw==[1,1,2,10,86,1278][k]
        P=check_polynomials(gs,k);allP.append(P)
        for e,counts in enumerate(P,1):
            print("order",1<<k,"e",e,"polynomials",len(counts))
            for p,n in sorted(counts.items()):
                print(n,p,law(p))
        sys.stdout.flush()
    certify(allP)
