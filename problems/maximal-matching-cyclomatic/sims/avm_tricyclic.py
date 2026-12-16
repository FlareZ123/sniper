from collections import defaultdict, Counter
from fractions import Fraction
from itertools import combinations
import time

def canonical(a):
    n=len(a)
    def refine(colors):
        while True:
            signatures=[]
            for i,adj in enumerate(a):
                ns=[]
                while adj:
                    b=adj&-adj; adj^=b; ns.append(colors[b.bit_length()-1])
                signatures.append((colors[i],tuple(sorted(ns))))
            uniq={k:i for i,k in enumerate(sorted(set(signatures)))}
            new=tuple(uniq[x] for x in signatures)
            if new==colors: return new
            colors=new
    def ir(colors):
        colors=refine(colors)
        cls=defaultdict(list)
        for i,k in enumerate(colors):cls[k].append(i)
        if len(cls)==n:
            order=sorted(range(n),key=colors.__getitem__)
            out=0
            for i in range(n):
                for j in range(i):out=(out<<1)|((a[order[i]]>>order[j])&1)
            return out
        C=min((vs for vs in cls.values() if len(vs)>1),key=lambda vs:(len(vs),colors[vs[0]]))
        best=None; done=[]
        for v in C:
            if any((a[v]&~(1<<w))==(a[w]&~(1<<v)) for w in done):continue
            done.append(v); new=list(colors);new[v]=len(cls)
            out=ir(tuple(new))
            if best is None or out<best:best=out
        return best
    d=tuple(x.bit_count() for x in a);u={k:i for i,k in enumerate(sorted(set(d)))}
    return ir(tuple(u[x] for x in d))

def add(a,S):
    n=len(a); b=list(a)
    for i in S:b[i]|=1<<n
    return tuple(b+[sum(1<<i for i in S)])

def counts(a):
    n=len(a); out=Counter()
    def rec(U,Z,k):
        if not U:out[k]+=1;return
        x=(U&-U).bit_length()-1; W=U^(1<<x)
        if not a[x]&Z:rec(W,Z|(1<<x),k)
        C=a[x]&W
        while C:
            b=C&-C;C^=b;rec(W^b,Z,k+1)
    rec((1<<n)-1,0,0)
    return out

def graph6(a):
    n=len(a);bits=[(a[j]>>i)&1 for j in range(1,n) for i in range(j)];bits += [0]*((-len(bits))%6)
    return chr(n+63)+''.join(chr(63+sum(bits[i+j]<<(5-j) for j in range(6))) for i in range(0,len(bits),6))

def generate(N=10,C=3):
    old=[{0:(0,)}]+[{} for _ in range(C)]
    for n in range(2,N+1):
        start=time.monotonic();new=[{} for _ in range(C+1)]
        for c0,graphs in enumerate(old):
            for a in graphs.values():
                for d in range(1,min(n-1,C-c0+1)+1):
                    for S in combinations(range(n-1),d):
                        b=add(a,S); key=canonical(b)
                        new[c0+d-1].setdefault(key,b)
        old=new
        print(n,[len(x) for x in new],round(time.monotonic()-start,3),flush=True)
        if new[C]:
            best=None;ext=[]
            for a in new[C].values():
                k=counts(a);avg=Fraction(sum(i*j for i,j in k.items()),sum(k.values()))
                if best is None or avg>best:best=avg;ext=[]
                if avg==best:ext.append((graph6(a),dict(k)))
            print('max',n,C,best,len(ext),ext,flush=True)
    return old
if __name__=='__main__':generate()
