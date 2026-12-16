from itertools import product, combinations
from random import Random

# A deterministic integer-valued order-type function. All inputs distinct.
def weight(j, values):
    order=sorted(range(len(values)), key=values.__getitem__)
    code=17+j
    for i in order: code=(code*43+i+1)%9973
    return code%23-11

def join(U,V,E): return U+tuple(x for e in E for x in e)+V

def coef(U,V,E):
    return sum(weight(j,join(U,V,E[:j]+(E[j][1:],)+E[j+1:]))
               -weight(j,join(U,V,E[:j]+(E[j][:-1],)+E[j+1:]))
               for j in range(len(E)))

def root(j,K): return tuple(range(-1-(j+1)*(K-1),-1-j*(K-1)))

def path(v,j,K):
    a=root(j,K)+v
    return [(a[i:i+K],1) for i in range(K-1)]

def z(e,j,K):
    return path(e[:-1],j,K)+[(e,1)]+[(x,-c) for x,c in path(e[1:],j,K)]

def multi(U,V,L):
    ans=0
    for terms in product(*L):
        E=tuple(e for e,c in terms); s=1
        for e,c in terms: s*=c
        ans+=s*coef(U,V,E)
    return ans

def psi(U,V,E,v,j,K):
    # E contains the other B-1 windows, in their positional order.
    return multi(U,V,[z(e,i,K) for i,e in enumerate(E[:j])]
                    +[path(v,j,K)]
                    +[[(e,1)] for e in E[j:]])

def starts(n,B,K):
    # Windows in between the two anchored contexts.
    for I in combinations(range(K,n-2*K+1),B):
        if all(y-x>=K for x,y in zip(I,I[1:])): yield I

def check(w,B,K):
    n=len(w)
    if n<2*K: return 0
    U,V=w[:K],w[-K:]
    a=0; ztests=0
    for I in starts(n,B,K):
        E=tuple(w[i:i+K] for i in I)
        a+=coef(U,V,E)
        assert multi(U,V,[z(e,j,K) for j,e in enumerate(E)])==0
        ztests+=1
    b=0
    for I in starts(n,B-1,K):
        E=tuple(w[i:i+K] for i in I)
        for j in range(B):
            L=K if j==0 else I[j-1]+K
            N=n-K if j==B-1 else I[j]
            if N-L<K-1: continue
            b+=psi(U,V,E,w[N-K+1:N],j,K)-psi(U,V,E,w[L:L+K-1],j,K)
    assert a==b,(w,B,K,a,b)
    return ztests

if __name__=='__main__':
    rng=Random(55); words=zt=0
    for B,K in [(1,2),(1,3),(2,2),(2,3),(3,2),(3,3)]:
        for n in range(2*K,(B+2)*K+5):
            ws=[tuple(range(n)),tuple(range(n-1,-1,-1))]
            for k in range(3):
                x=list(range(n)); rng.shuffle(x); ws.append(tuple(x))
            for w in ws:
                zt+=check(w,B,K);words+=1
    print('PASS',words,'whole-word boundary reductions;',zt,'zero contracted-cycle tensors')
