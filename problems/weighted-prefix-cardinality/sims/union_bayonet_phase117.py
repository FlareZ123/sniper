from fractions import Fraction
from itertools import combinations_with_replacement, combinations
from collections import Counter
from math import comb, gcd
from functools import lru_cache

# All exact integer screens, no floating point or solver.
BIASES=tuple((a,d) for d in (4,5,7,10,16,32,64,128) for a in range(1,d) if gcd(a,d)==1)
FAST=((1,2),(1,3),(3,4),(4,5),(9,10),(19,20),(31,32),(63,64),(127,128),(2,5),(3,5),(7,10),(3,10),(1,10),(15,16),(5,6))

def low_profiles(k,n):
    for I in combinations_with_replacement(range(2,k+1),n):
        m=[0]*(k+1)
        for j in I:m[j]+=1
        if all(m[j]<=j for j in range(2,k+1)):yield m

@lru_cache(None)
def tables(k,g):
    K=max(k,g)
    W=[0,0]+[2**(j-1)*3**(k-j) for j in range(2,k+1)]
    V=[]; maxes=[]; mins=[]; fixed=[]
    for a,d in FAST:
        b=d-a
        v=[0,0]+[a**(j-1)*b*d**(K-j) for j in range(2,k+1)]
        V.append(v)
        maxes.append(d**K-b**g*d**(K-g))
        fixed.append(([a**h*d**(K-h) for h in range(k+1)], [0]+[a*b**(j-1)*d**(K-j) for j in range(1,k+1)]))
        mins.append([0,0,2]+[3 if 3*a>=2*d else j for j in range(3,k+1)])
    return W,V,maxes,mins,fixed

def profiles(k,g,L,R,stats):
    W,V,maxes,mins,fixed=tables(k,g)
    c=[0]*(k+1)
    for h in range(k+1):
        if L<int(h==1):continue
        for m in low_profiles(k,L-int(h==1)):
            if m[2]>2:continue
            cap=h-m[2]-int(g==1) if h else k*(k+1)//2
            if cap<0:continue
            t=3**k-R-(3**(k-g) if g<=k else 0)-(2**h*3**(k-h) if h else 0)-sum(2*m[j]*3**(k-j) for j in range(2,k+1))
            if t<0 or t%4:continue
            budgets=tuple(maxes[i]-(fixed[i][0][h] if h else 0)-sum(m[j]*fixed[i][1][j] for j in range(2,k+1)) for i in range(len(FAST)))
            if min(budgets)<0:continue
            stats['fixed']+=1
            def dfs(j,t,budgets,cap):
                stats['nodes']+=1
                if j<3:
                    if t==0:yield h,m,c[:]
                    return
                if t<0 or cap<0:return
                total=t*3**(k-j)
                for i,B in enumerate(budgets):
                    l=mins[i][j]
                    if B*W[l]<total*V[i][l]:return
                v=2**(j-1)
                top=min(j,t//v,cap)
                for i,B in enumerate(budgets):top=min(top,B//V[i][j])
                for n in range((t*pow(v,-1,3))%3,top+1,3):
                    c[j]=n
                    yield from dfs(j-1,(t-v*n)//3,tuple(B-n*V[i][j] for i,B in enumerate(budgets)),cap-n)
                c[j]=0
            yield from dfs(k,t,budgets,cap)

def all_bias_screen(k,g,h,m,c):
    K=max(k,g)
    for a,d in BIASES:
        b=d-a
        mass=(a**h*d**(K-h) if h else 0)+b**g*d**(K-g)
        mass+=sum((m[j]*a*b**(j-1)+c[j]*a**(j-1)*b)*d**(K-j) for j in range(2,k+1))
        if mass>d**K:return False
    return True

def ud(C):
    C=tuple(C)
    U={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)}
    seen=set()
    while U:
        if '' in U:return False
        U-=seen
        if not U: return True
        seen|=U
        U={v[len(w):] for v in U for w in C if v.startswith(w)} | {w[len(v):] for v in U for w in C if w.startswith(v)}
    return True

def literal(k,g,h,m,c,stats):
    C=['b'*g]+(['a'*h] if h else [])
    groups=[]
    for j in range(2,k+1):
        if m[j]:groups.append((m[j],["b"*i+"a"+"b"*(j-1-i) for i in range(j)]))
        if c[j]:groups.append((c[j],["a"*i+"b"+"a"*(j-1-i) for i in range(j)]))
    groups.sort(key=lambda t:(comb(len(t[1]),t[0]),len(t[1])))
    def dfs(i,C):
        if i==len(groups):return C
        n,pool=groups[i]
        for W in combinations(pool,n):
            stats['SP']+=1
            CC=C+list(W)
            if ud(CC):
                w=dfs(i+1,CC)
                if w:return w
        return None
    return dfs(0,C)

EXPECTED={6:(50,21115,186778,110,76,1838),7:(64,48813,363728,707,244,7469)}
def run(G):
    for g in G:
        stats=Counter()
        for k in range(2, 2*g+4):
            for L in range(max(0,min(g,k)-1)):
                U=min(g,k)-L;u0=int(k<g)
                for T in range(U%2,U,2):
                    R=u0+2*T
                    if not R:continue
                    if k>=g and T==0:continue
                    if k>=g:
                        lower=Fraction(g*(g-L),81*(3**g-1)**2)
                        if g in (2,3,5,7,11,13,17,19,23,29,31):lower=max(lower,Fraction(1,162*(3**g-1)))
                        if L==0:lower=max(lower,Fraction(1,2916))
                        elif L*L<g:lower=max(lower,Fraction(1,6*3**(L*L+8)))
                        if lower*3**k>R:continue
                    stats['events']+=1
                    for h,m,c in profiles(k,g,L,R,stats):
                        stats['fast_survivors']+=1
                        if not all_bias_screen(k,g,h,m,c):continue
                        stats['scalar_survivors']+=1
                        w=literal(k,g,h,m,c,stats)
                        if w: print('COUNTER',g,k,L,T,h,m,c,w,flush=True);return False
        actual=tuple(stats[s] for s in ('events','fixed','nodes','fast_survivors','scalar_survivors','SP'))
        print('DONE',g,actual,flush=True)
        assert actual==EXPECTED[g],(g,actual)
    return True
if __name__=='__main__':
    import sys
    assert run(list(map(int,sys.argv[1:])) or (6,7))
