from collections import Counter
from itertools import product
from math import comb, factorial, prod
from functools import lru_cache

@lru_cache(None)
def surj(n,k):
    return sum((-1)**i*comb(k,i)*(k-i)**n for i in range(k+1))

def palette_profiles(q):
    full=(1<<q)-1
    sub=lambda mask:[a for a in range(1,full+1) if a&mask==a]
    out=Counter()
    for a,b,c in product(range(q),repeat=3):
        if a in (1,2) or b in (2,a) or c==a: continue
        for A in sub(full&~((1<<0)|(1<<c))):
            for B in sub(full&~((1<<0)|A)):
                for C in sub(full&~((1<<b)|B)):
                    for D in sub(full&~((1<<1)|(1<<c)|C)):
                        out[tuple(z.bit_count() for z in (A,B,C,D))]+=1
    return out

def norm(q,sizes):
    return sum(mult*prod(surj(m,j) for m,j in zip(sizes,p)) for p,mult in palette_profiles(q).items())

def sun(q,p,s):
    v=0
    for a,b,c in product(range(1,q+1),repeat=3):
        d=q-a-b-c
        if d<0: continue
        v+=factorial(q)//prod(factorial(i) for i in (a,b,c,d))*prod(surj(n,i)*(i+d)**t for n,i,t in zip(p,(a,b,c),s))
    return v

def coeff(P,k):
    z=sum((-1)**i*comb(k,i)*P(k-i) for i in range(k+1))
    assert z%factorial(k)==0
    return z//factorial(k)

def hyper(q,t):
    total=0
    for core in product(range(q),repeat=5):
        b=sum(core.count(i)>=2 for i in range(q))
        total+=(q-b)**t
    return total

def generic(q,sizes,edges,order):
    if q < 4: return 0
    full=(1<<q)-1
    adj=[set() for _ in sizes]
    for i,j in edges: adj[i].add(j);adj[j].add(i)
    palette={}
    def go(t):
        if t==len(order): return 1
        v=order[t];mask=full
        for w in adj[v]: mask&=~palette.get(w,0)
        z=mask;out=0
        while z:
            count=surj(sizes[v],z.bit_count())
            if count:
                palette[v]=z;out+=count*go(t+1);del palette[v]
            z=(z-1)&mask
        return out
    return go(0)

def main():
    for q in (3,4,5):
        p=palette_profiles(q);print('PIN',q,len(p),sum(p.values()),sorted(p.items()))
    N=[norm(q,(15,15,16,16)) for q in (3,4,5)];print('68',N,[N[0],N[1]-N[0],(N[2]-2*N[1]+N[0])//2]);
    for p,s,K in [((29,)*3,(29,)*3,(5,6,7)),((20,)*3,(12,)*3,(4,5,6))]:
        v=[coeff(lambda q:sun(q,p,s),k) for k in K];print('SUN',p,s,v,v[0]*v[2]-v[1]**2)
    v=[coeff(lambda q:hyper(q,34),k) for k in (3,4,5)];print('HYPER',v,v[0]*v[2]-v[1]**2)
    E=[(0,4),(0,5),(0,6),(1,3),(1,5),(1,6),(2,3),(2,4),(2,6),(3,4),(3,5),(4,5),(4,6),(5,6)]
    P={q:generic(q,(1,9,12,16,14,12,1),E,(0,6,4,5,3,1,2)) for q in (4,5,6)}
    v=[coeff(lambda q:P.get(q,0),k) for k in (4,5,6)];print('65',v,v[0]*v[2]-v[1]**2)
    assert v==[2162687,2327049415158,2648489583996908851]
    with open('palettes.txt','w') as f:
        for q in (4,5):
            p=palette_profiles(q); print(len(p),file=f)
            for k,v in sorted(p.items()): print(*k,v,file=f)

if __name__=='__main__':main()
