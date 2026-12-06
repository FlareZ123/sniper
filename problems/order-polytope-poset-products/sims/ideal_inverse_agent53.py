from collections import defaultdict, Counter
from itertools import combinations
from fractions import Fraction
from math import comb

def ideals(n, rel):
    pred = [sum(1<<a for a,b in rel if b==v) for v in range(n)]
    return sorted((s for s in range(1<<n) if all(not(s>>v&1) or pred[v]&s==pred[v] for v in range(n))),key=lambda s:(s.bit_count(),s))

def covers(n, rel):
    return [(a,b) for a,b in rel if not any((a,c) in rel and (c,b) in rel for c in range(n))]

def comp(s, edges):
    adj=defaultdict(int)
    for a,b in edges:
        if s>>a&1 and s>>b&1: adj[a]|=1<<b; adj[b]|=1<<a
    c=0
    while s:
        c+=1; q=s&-s; s^=q
        while q:
            x=q&-q; q^=x; nxt=adj[x.bit_length()-1]&s; s^=nxt; q|=nxt
    return c

def add_shift(dst,src,k,sign):
    for j,x in enumerate(src):
        if x: dst[j+k]+=sign*x

def inverse(n, rel, entrywise=True):
    js=ideals(n,rel); cov=covers(n,rel)
    nxt={a:[(b,comp(b^a,cov)) for b in js if a!=b and a&b==a] for a in js}
    v={}; total=[0]*(n+1)
    for a in reversed(js):
        p=[1]+[0]*n
        for b,c in nxt[a]: add_shift(p,v[b][:n+1-c],c,(-1)**(c+1))
        v[a]=p
        for j,x in enumerate(p): total[j]+=x
    if n==0: hp=[1]
    else:
        chains={a:[0]*(n+1) for a in js}; chains[0][0]=1
        for a in js:
            for b,_ in nxt[a]: add_shift(chains[b],chains[a][:-1],1,1)
        hp=[0]*n
        for l,e in enumerate(chains[(1<<n)-1]):
            if l:
                for j in range(n-l+1): hp[l-1+j]+=e*(-1)**j*comb(n-l,j)
        hp=hp+[0]
    if not entrywise: return total,hp
    inv={}
    for a in reversed(js):
        row={a:[1]+[0]*n}
        for b,c in nxt[a]:
            for d,src in inv[b].items():
                p=row.setdefault(d,[0]*(n+1));add_shift(p,src[:n+1-c],c,(-1)**(c+1))
        inv[a]=row
    assert all(x>=0 for row in inv.values() for p in row.values() for x in p)
    return total,hp,inv

def rank(mat,n):
    basis={}
    for r in mat:
        r=list(map(Fraction,r))
        for j in sorted(basis):
            if r[j]:
                q=r[j];r=[x-q*y for x,y in zip(r,basis[j])]
        if any(r):
            j=next(j for j,x in enumerate(r) if x);q=r[j];basis[j]=[x/q for x in r]
            if len(basis)==n: break
    return len(basis)

def census(n,rel):
    js=ideals(n,rel);m=len(js);allv=(1<<m)-1;full=(1<<n)-1
    zero=[sum(1<<i for i,a in enumerate(js) if a>>v&1) for v in range(n)]
    facets=[zero[v] for v in range(n) if not any(b==v for a,b in rel)]
    facets += [allv^zero[v] for v in range(n) if not any(a==v for a,b in rel)]
    facets += [allv^(zero[a]&~zero[b]) for a,b in covers(n,rel)]
    faces={allv}
    for h in facets: faces|={f&h for f in faces if f&h}
    bins=defaultdict(lambda:[0]*(n+1));total=[0]*(n+1)
    for f in faces:
        low=sum(1<<v for v in range(n) if f&zero[v]==f)
        high=sum(1<<v for v in range(n) if f&zero[v]==0);up=full^high
        ids=[i for i in range(m) if f>>i&1];base=js[ids[0]]
        d=rank(([int(bool(js[i]>>v&1))-int(bool(base>>v&1)) for v in range(n)] for i in ids[1:]),n)
        total[d]+=1;bins[low,up][d]+=1
    return total,bins

def descents(n,rel):
    pred=[sum(1<<a for a,b in rel if b==v) for v in range(n)];out=[0]*(n+1)
    def go(s,last,d):
        if s==(1<<n)-1: out[d]+=1;return
        for v in range(n):
            if not s>>v&1 and pred[v]&s==pred[v]: go(s|1<<v,v,d+(last>v))
    go(0,-1,0);return out

def posets(n):
    pairs=list(combinations(range(n),2))
    for s in range(1<<len(pairs)):
        rel={e for j,e in enumerate(pairs) if s>>j&1}
        if all((a,c) in rel for a,b in rel for b2,c in rel if b==b2):yield rel

def prod(p,r,q,s):
    return {(a*q+b,c*q+d) for a in range(p) for c in range(p) for b in range(q) for d in range(q) if (a==c or (a,c) in r) and (b==d or (b,d) in s) and (a,b)!=(c,d)}

def replay():
    counts=Counter();faces=0;entries=0
    for p in range(5):
        for r in posets(p):
            families=[('base',p,r),('C2',2*p,prod(p,r,2,{(0,1)}))]
            if p<=3:families.append(('V',3*p,prod(p,r,3,{(0,2),(1,2)})))
            for name,n,rel in families:
                f,h,inv=inverse(n,rel);f2,bins=census(n,rel)
                assert f==f2,(name,p,r,f,f2)
                for a,row in inv.items():
                    for b,poly in row.items():assert poly==bins[a,b],(name,p,r,a,b,poly,bins[a,b]);entries+=1
                assert h==descents(n,rel),(name,p,r,h,descents(n,rel))
                counts[name]+=1;faces+=sum(f)
    print('PASS',dict(counts),'nonempty faces',faces,'interval polynomials',entries)
    for q,s in [(2,{(0,1)}),(3,{(0,2),(1,2)})]:
        for r in [{(0,2),(1,2)},{(0,1),(0,2)}]:
            print('product',q,r,inverse(3*q,prod(3,r,q,s),False))
    groups={}
    for n in range(1,6):
        for rel in posets(n):
            f,h=inverse(n,rel,False);key=(n,tuple(f),tuple(h));m=len(ideals(2*n,prod(n,rel,2,{(0,1)})))
            if key in groups and groups[key][1]!=m:
                print('C2 collision',key,groups[key],(sorted(rel),m));return
            groups.setdefault(key,(sorted(rel),m))
    print('no C2 vertex collision through size 5')
if __name__=='__main__':replay()
