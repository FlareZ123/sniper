"""Exact local transfer and graph diagnostics; no third-party packages."""
from itertools import product
from collections import deque

ID = tuple(1 << i for i in range(8))

def matrix(a, flexible=False):
    return tuple(sum(1 << (4*y+u) for y in range(2) for u in range(4)
                     if u != r and any(u == (b+x+y)%4 for b in
                                       ((a,a+2) if flexible else (a,))))
                 for x in range(2) for r in range(4))

def mul(A,B):
    return tuple(__import__('functools').reduce(int.__or__,
                       (B[j] for j in range(8) if row>>j&1),0) for row in A)

def robust(W,n,p):
    return any(all((W[4*x+r]>>(4*y)&15)&~(1<<s)
                   for r in range(c,4,2) for s in range((c+n+1)%2,4,2))
               for c in range(2) for x in range(2)
               for y in [(x+1+n*c+(n+1)//2+p)%2])

def literal(word, flexible):
    n=len(word)
    opts=[(a,a+2) if flexible and a%2==0 else (a,) for a in word]
    for c,x in product(range(2),repeat=2):
        y=(x+1+n*c+(n+1)//2+sum(word))%2
        possible=[]
        for a in product(*opts):
            for middle in product(range(2),repeat=n-1):
                b=(x,)+middle+(y,)
                R=[(a[i]+b[i]+b[i+1])%4 for i in range(n)]
                if all(R[i]!=R[i+1] for i in range(n-1)):
                    possible.append((R[0],R[-1]))
        if all(any(v!=r and w!=s for v,w in possible)
               for r in range(c,4,2) for s in range((c+n+1)%2,4,2)):
            return True
    return False

def frozen_prediction(w):
    changes={i%2 for i in range(1,len(w)) if w[i]!=w[i-1]}
    return len(changes)==2

def flexible_prediction(w):
    e=[i for i,a in enumerate(w) if a%2==0]
    if not e:return frozen_prediction(w)
    if len(e)>=2:return True
    return 0<e[0]<len(w)-1 or len(set(a for a in w if a%2))>=2

def graph_example():
    T={(a,b) for a in range(4) for b in range(4,8)
       if (a,b) not in [(0,4),(1,4),(2,5)]}
    T.update([(2,8),(8,9),(5,9)])
    G=T|{(10,11),(11,12),(12,13),(0,11),(1,12)}
    for j,(v,w) in enumerate([(8,3),(9,6),(2,7)]):
        p,q=14+2*j,15+2*j
        G.update([(p,q),(v,p),(v,q),(w,p),(w,q)])
    d=[sum(v in e for e in G) for v in range(20)]
    H={e for e in G if d[e[0]]%2==d[e[1]]%2}
    assert H==T|{(10,11),(11,12),(12,13),(14,15),(16,17),(18,19)}
    one={4,5,6,7,8,11,13,14,16,18}
    assert len(one)%2==0 and all((v in one)!=(w in one) for v,w in H)
    assert sum(x//2 for x in d)%2==1
    assert sum(d[v]//2 for v in range(10))%2==1
    assert sum(d[v]//2 for v in range(10,14))%2==0
    assert all((d[v]//2+d[v+1]//2)%2==0 for v in [14,16,18])
    Z={(2,18),(2,19),(3,4),(3,14),(5,9),(6,16),(7,18),(8,14),(8,15),(9,16),(9,17),(12,13)}
    assert Z<=G
    W=[(d[v]+2*sum(v in e for e in Z))%8 for v in range(20)]
    assert all(W[u]!=W[v] for u,v in G)
    # The boundary assignment is roundable with independent 0/2 offsets at 8,9.
    exterior=G-H
    for v in [8,9]:
        assert (d[v]//2+sum(v in e for e in Z&exterior))%4==0
    for v in [8,9]:
        p=14+2*(v-8);C={e for e in exterior if p in e or p+1 in e}
        assert len(C)==4 and len(C&Z)==3 and sum(v in e for e in C)==2
    return len(G)

def main():
    count=0;direct=0
    for flexible in (False,True):
        M=[matrix(a,flexible and a%2==0) for a in range(4)]
        pred=flexible_prediction if flexible else frozen_prediction
        for n in range(1,9):
            for w in product(range(4),repeat=n):
                W=ID
                for a in w:W=mul(W,M[a])
                r=robust(W,n,sum(w))
                assert r==pred(w),(w,flexible,r)
                count+=1
                if n<=5:
                    assert r==literal(w,flexible),(w,flexible)
                    direct+=1
    for a in range(4):
        W=ID
        for _ in range(5):W=mul(W,matrix(a))
        assert W==matrix(a)
    print(f'PASS {count} transfer/classifier comparisons; {direct} literal path checks; 4 period identities; {graph_example()} example edge comparisons')

if __name__=='__main__':main()
