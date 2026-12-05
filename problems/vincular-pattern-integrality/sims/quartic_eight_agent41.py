#!/usr/bin/env python3
"""Exact diagnostics for the two-anchor quartic length-eight obstruction.
All span arithmetic is doubled. No diagnostic is a premise of the proof.
"""
from itertools import product, permutations, combinations
from collections import Counter, deque
from functools import lru_cache
import random

# root 0, L=1, U=2, V=3, W=4. l0,l1,r0,r1,r2,r3 = 0,...,5.
ARCS = ((0,1),(1,0),(0,2),(2,3),(3,4),(4,0))

@lru_cache(None)
def path(a,b):
    q=deque([(a,())]); seen={a}
    while q:
        v,es=q.popleft()
        if v==b: return es
        for i,(u,z) in enumerate(ARCS):
            if u==v and z not in seen:
                seen.add(z); q.append((z,es+(i,)))
    raise AssertionError('not connected')

def feat(j,x):
    a,b=divmod(x,2)
    return (a,b,a^b)[j]

def twice_k(x,z,y):
    return sum(feat(j,t)!=y[j] for t in (x,z) for j in range(3))

def category(v,A,B):
    if v in (A,B): return -1
    return 0 if v<A else 1 if v<B else 2

def state(a,b,A,B):
    ca,cb=category(a,A,B),category(b,A,B)
    if min(ca,cb)<0: return 0
    return {(0,0):2,(1,1):1,(2,2):4,(0,2):3,(0,1):0,(1,2):0}[tuple(sorted((ca,cb)))]

def traverse(t,A,B):
    a,b,c=t; ca,cb,cc=(category(v,A,B) for v in t)
    out=[]
    for e in path(state(a,b,A,B),state(b,c,A,B)):
        z=0
        if e==0 and ca in (0,2) and cb==cc==1:
            z=2*(ca==2)+(b>c)
        elif e==1 and ca==cb==1 and cc in (0,2):
            z=2*(cc==2)+(a>b)
        elif e==2 and (ca,cb,cc)==(1,0,0): z=int(b>c)
        elif e==3 and (ca,cb,cc)==(0,0,2): z=int(a>b)
        elif e==4 and (ca,cb,cc)==(0,2,2): z=int(b>c)
        out.append((e,int(z)))
    return out

def direct(w):
    if len(w)<2 or w[0]>w[-1]: return 0
    A,B=w[0],w[-1]
    C=Counter((e,z) for i in range(len(w)-2) for e,z in traverse(w[i:i+3],A,B))
    t=[sum(C[e,z] for z in range(4 if e<2 else 2)) for e in range(6)]
    assert t[0]==t[1] and t[2]==t[3]==t[4]==t[5]
    out=sum(C[i,x]*C[j+2,y]*(feat(j,x)!=y)
            for i in range(2) for j in range(3) for x in range(4) for y in range(2))
    assert out%2==0
    return out

# Independent literal pattern expansion via all selected-slot unions.
# q, i, j and required adjacency positions specify a fixed pattern shape.
CONFIG={}
for q in range(2,9):
    CONFIG[q]=[]
    for i,j in product(range(q-2),repeat=2):
        if {0,q-1,*range(i,i+3),*range(j,j+3)}==set(range(q)):
            CONFIG[q].append((i,j,{i,i+1,j,j+1}))

def order_type(w):
    ranks={v:i for i,v in enumerate(sorted(w))}
    return tuple(ranks[v] for v in w)

@lru_cache(None)
def twice_coeff(p,i,j):
    if p[0]>p[-1]: return 0
    A,B=p[0],p[-1]
    return sum(feat(f-2,x)!=y
               for e,x in traverse(p[i:i+3],A,B) if e<2
               for f,y in traverse(p[j:j+3],A,B) if 2<=f<=4)

def literal(w):
    if len(w)<2: return 0
    n=len(w); out=0
    for q in range(2,min(8,n)+1):
        for mid in combinations(range(1,n-1),q-2):
            inds=(0,*mid,n-1)
            actual={i for i in range(q-1) if inds[i]+1==inds[i+1]}
            p=order_type([w[i] for i in inds])
            for i,j,required in CONFIG[q]:
                if required<=actual: out+=twice_coeff(p,i,j)
    return out

def left_period(H,x,z):
    p=[0,1]*H; a,b=0 if x<2 else 2,0 if z<2 else 2
    p.append(a); k=len(p); p.extend([1]*H)
    marks=[(k,x%2),(k+H-2,z%2)]
    p.extend([b,1]); p.extend([0,1]*H)
    return p,marks

def right_period(H,y):
    p=[0,1]*H; k=len(p); p.extend([0]*H)
    marks=[(k,y[0]),(k+H-2,y[1])]
    p.extend([2,0]*H); k=len(p); p.extend([2]*H)
    marks.append((k,y[2])); p.append(1); p.extend([0,1]*H)
    return p,marks

def assemble(parts):
    cats=[]; marks=[]
    for p,ms in parts:
        marks.extend((len(cats)+i,b) for i,b in ms); cats.extend(p)
    # Within each category order by position, except the isolated swaps.
    vals=[(2*c,i) for i,c in enumerate(cats)]
    for i,b in marks:
        assert cats[i]==cats[i+1]
        if b: vals[i],vals[i+1]=vals[i+1],vals[i]
    return cats,vals

def fixture(H,x,z,y,m,n):
    pad=([0,1]*H,[])
    L=left_period(H,x,z); R=right_period(H,y)
    cats,vals=assemble([pad]+[L]*m+[R]*n+[pad])
    return [(1,-1)]+vals+[(3,-1)],len(pad[0]),len(L[0]),len(R[0])

def test_windows(H,dmax):
    count=0
    for maker,domains in ((lambda a:left_period(H,*a),(range(4),range(4))),
                          (lambda a:right_period(H,a),(range(2),)*3)):
        choices=list(product(*domains)); data=[]
        for a in choices:
            p=maker(a); cats,vals=assemble([p,p,p]); N=len(p[0]); data.append((cats,vals,N))
        assert len({N for _,_,N in data})==1
        for d in range(1,dmax+1):
            for k in range(N,2*N):
                ts=[(tuple(c[k:k+d]),order_type(v[k:k+d])) for c,v,_ in data]
                ok=False
                for j in range(len(domains)):
                    tab={}; valid=True
                    for a,t in zip(choices,ts):
                        if a[j] in tab and tab[a[j]]!=t: valid=False; break
                        tab[a[j]]=t
                    if valid: ok=True; break
                assert ok,(d,k,choices,ts)
                count+=1
    return count

def main():
    # Finite obstruction: after zero assignments and one-bit flips, these
    # three equations on mismatch entries are necessary.
    assert not any(a+b==a+c==b+c==1 for a,b,c in product(range(2),repeat=3))
    assignments=0; fixtures=0; deletion=0
    H=9
    for x,z,*ys in product(range(4),range(4),range(2),range(2),range(2)):
        y=tuple(ys); K=twice_k(x,z,y); assert K%2==0; assignments+=1
        for m,n in ((0,0),(1,0),(0,1),(1,1),(2,1),(1,2),(2,2)):
            w,p,L,R=fixture(H,x,z,y,m,n)
            assert direct(w)==m*n*K
            fixtures+=1
            # Deletion of a whole side preserves all surviving comparisons.
            if m and n:
                onlyL=w[:1+p+m*L]+w[1+p+m*L+n*R:]
                onlyR=w[:1+p]+w[1+p+m*L:]
                assert order_type(onlyL)==order_type(fixture(H,x,z,y,m,0)[0])
                assert order_type(onlyR)==order_type(fixture(H,x,z,y,0,n)[0])
                deletion+=2
    rng=random.Random(4108); checks=positive=0
    for n in range(2,7):
        for w in permutations(range(n)):
            a=direct(w); assert a==literal(w); checks+=1; positive+=a>0
    for n in range(7,15):
        for _ in range(50):
            w=list(range(n)); rng.shuffle(w)
            a=direct(w); assert a==literal(w); checks+=1; positive+=a>0
    # Explicit positive four-block coefficient with all 8 slots: endpoints
    # 1<3; left transition (0,1,1), right (1,0,0).
    t=((1,-1),(0,0),(2,0),(2,1),(2,2),(0,2),(0,1),(3,-1))
    # Left label 00, right r0 bit 1. Required triple slots (1,2,3),(4,5,6).
    assert twice_coeff(order_type(t),1,4)>0
    print('PASS',assignments,'Boolean assignments;',fixtures,'fixture spans;',deletion,'deletions;')
    print(checks,'literal span comparisons (',positive,'positive );',test_windows(H,6),'local cyclic windows;')
    print(sum(map(len,CONFIG.values())),'union configurations; explicit positive length-eight four-block coefficient')

if __name__=='__main__': main()
