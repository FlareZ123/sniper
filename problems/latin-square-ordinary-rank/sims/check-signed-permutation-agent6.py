from math import factorial, isqrt
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product
from collections import Counter

def sign_dists(a,b,p):
    n=len(a)
    bc=tuple(Counter(b)[v] for v in range((p+1)//2))
    @lru_cache(None)
    def go(cs):
        i=n-sum(cs)
        if i==n: return ((1,)+(0,)*(p-1),(0,)*p)
        out=[[0]*p for _ in range(2)]
        for k,c in enumerate(cs):
            if not c: continue
            cc=list(cs); cc[k]-=1
            sub=go(tuple(cc)); t=a[i]*k%p
            for s in (0,1):
                for j,v in enumerate(sub[s]):
                    out[s][(j+t)%p]+=c*v
                    out[1-s][(j-t)%p]+=c*v
        return tuple(map(tuple,out))
    return go(bc)

def sieve(d,p,parity=False):
    N=2**d*factorial(d)
    ts=list(combinations_with_replacement(range((p+1)//2),d))
    a_data=[(a,*(sum(pow(x,k,p) for x in a)%p for k in (2,4,6))) for a in ts]
    m2=d*(N*N-1)//3
    m4=d*(d-1)*(N*N-1)*(3*N*N-7)//15
    if d==15: m6=d*(d-1)*(d-2)*(N*N-1)*(3*N**4-18*N*N+31)//21
    assert (m2%p,m4%p)==((3,4) if d==6 else (2,0))
    if d==15: assert m6%p==2
    t0=(N//p,)*p; t1=(N//(2*p),)*p
    checked=0;good=[0,0,0]
    for i,(a,a2,a4,a6) in enumerate(a_data):
        for b,b2,b4,b6 in a_data[i:]:
            if (a2*b2-m2)%p:continue
            if ((d-1)*a4*b4+3*(a2*a2-a4)*(b2*b2-b4)-m4)%p:continue
            if d==15 and ((d-1)*(d-2)*a6*b6+15*(d-2)*(a4*a2-a6)*(b4*b2-b6)+15*(a2**3-3*a2*a4+2*a6)*(b2**3-3*b2*b4+2*b6)-m6)%p:continue
            checked+=1
            pos,neg=sign_dists(a,b,p)
            assert sum(pos)==sum(neg)==N//2
            if tuple(x+y for x,y in zip(pos,neg))==t0:good[0]+=1
            if parity:
                if pos==t1:good[1]+=1
                if neg==t1:good[2]+=1
    print('sieve',d,p,len(ts),checked,good,flush=True)
    assert (len(ts),checked)==((28,6) if d==6 else (816,1206))
    assert good==[0,0,0]

def parity(perm):
    return sum(perm[i]>perm[j] for i in range(len(perm)) for j in range(i+1,len(perm)))%2

def reps(d,S,lo=0):
    if d==1:
        t=isqrt(S)
        if t*t==S and t>=lo:yield (t,)
        return
    for a in range(lo,isqrt(S//d)+1):
        for b in reps(d-1,S-a*a,a):yield (a,)+b

def finite3():
    Gs={"B3":{(0,0),(0,1),(1,0),(1,1)},"even-sign":{(0,0),(0,1)},"even-perm":{(0,0),(1,0)},"det+":{(0,0),(1,1)},"K":{(0,0)}}
    group=[(perm,sign, (sum(t==-1 for t in sign)%2,parity(perm))) for perm in permutations(range(3)) for sign in product((-1,1),repeat=3)]
    for label,G in Gs.items():
        N=len(G)*12
        P=4*(N*N-1)
        pairs=[]; sol=[]
        for U in range(1,isqrt(P)+1):
            if P%U:continue
            V=P//U
            for a in reps(3,U):
                for b in reps(3,V):
                    pairs.append((a,b))
                    want=set(range(-2*(N-1),2*N,4))
                    for coset in {(tuple(sorted((x^s,y^t) for x,y in G))) for s in (0,1) for t in (0,1)}:
                        vals=[sum(a[i]*sign[i]*b[perm[i]] for i in range(3)) for perm,sign,c in group if c in coset]
                        if set(vals)==want and len(vals)==N:sol.append((a,b,coset))
        print('finite3',label,N,'pairs',len(pairs),'sol',len(sol),flush=True)
        assert len(pairs)=={48:22,24:15,12:7}[N]
        assert len(sol)==(8 if label=="K" else 0)
    a=(0,2,3); b=(3,1,1)
    vals=[sum(a[i]*s[i]*b[pi[i]] for i in range(3)) for pi,s,c in group if c==(0,0)]
    assert sorted(vals)==list(range(-11,12,2))

def prime_sieve():
    primes=[p for p in range(3,50,2) if all(p%q for q in range(2,isqrt(p)+1))]
    survivors=[d for d in range(3,50) if all(d%p<(p-1)//2 for p in primes if p<=d)]
    print("prime sieve survivors",survivors,flush=True)
    assert survivors==[3,6,15]

if __name__=='__main__':
    prime_sieve()
    sieve(6,5,True)
    sieve(15,7)
    finite3()
    print("PASS")
