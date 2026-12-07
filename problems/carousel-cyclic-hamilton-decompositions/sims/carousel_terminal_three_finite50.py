"""Finite certificates for remaining small prime-power bases."""
from collections import Counter,defaultdict
from itertools import combinations,permutations
from math import gcd,isqrt
from random import Random
from carousel_small_prime_lift50 import W,check,rep,lift
from carousel_terminal_three50 import terminal3,last_lift

def try5(b,q,seed):
    n=5*b;rng=Random(seed);mark=n%3
    cols=defaultdict(list)
    for d in range(1,(n+1)//2):cols[d%b].append(d)
    c=rng.choice([z for z in range(1,b) if gcd(z,b)==1 and not any(d%5==0 for d in cols[z*pow(2,-1,b)%b])]);P=W(b,c);counts=Counter(P);pool={}
    for y,k in counts.items():
        mandatory=[d for d in cols[y] if d%5==0];us=[d for d in cols[y] if d%5]
        if len(mandatory)>k or len(us)<k-len(mandatory):return
        pool[y]=mandatory+rng.sample(us,k-len(mandatory))
    B=[pool[y].pop() for y in P]
    if gcd(sum(B),n)!=b:return
    rem=set(range(1,(n+1)//2))-set(B);new=[B]
    if b==q:
        nu=[d for d in rem if d%q==0];us=[d for d in rem if d%q]
        if not nu:return new
        pats=[]
        for p in permutations(range(1,5)):
            v=(0,)+p;pats.append([(v[(i+1)%5]-v[i])%5 for i in range(5)])
        rng.shuffle(pats)
        for P in pats:
            counts=Counter(P);mandatory=Counter(d%5 for d in nu)
            if any(counts[y]<k for y,k in mandatory.items()):continue
            groups=defaultdict(list)
            for d in nu:groups[d%5].append(d)
            ok=True
            for y,k in counts.items():
                opts=[d for d in us if d%5==y]
                if len(opts)<k-len(groups[y]):ok=False;break
                groups[y]+=rng.sample(opts,k-len(groups[y]))
            if not ok:continue
            A=[groups[y].pop() for y in P]
            if gcd(sum(A),n)==5:
                new.append(A);return new
        return
    for y in range(1,5):
        L=[d for d in rem if d%5==y];nu=[d for d in L if d%q==0];us=[d for d in L if d%q];rng.shuffle(nu);rng.shuffle(us)
        while nu:
            N=min(4,len(nu));A=nu[:N];nu=nu[N:];l=5-N
            opts=[x for x in combinations(us,l) if sum(x)%q and any(d%3==mark for d in A+list(x))]
            if not opts:return
            X=rng.choice(opts);new.append(A+list(X))
            for d in X:us.remove(d)
    return new

def search5(b,q,maxseed=5000):
    n=5*b
    for seed in range(maxseed):
        B=try5(b,q,seed)
        if not B:continue
        try:
            check(n,B);T=terminal3(n,B);return seed,B,T
        except (ValueError,AssertionError,IndexError,StopIteration):pass
    return None

def primes(n):return [q for q in range(2,n) if all(q%p for p in range(2,isqrt(q)+1))]
SEEDS={7:(7,35),49:(7,0),11:(11,1),121:(11,0),13:(13,0),169:(13,0),17:(17,0),19:(19,1),23:(23,0),29:(29,0),31:(31,0),37:(37,1),41:(41,1),43:(43,0),47:(47,0),53:(53,0),59:(59,1),61:(61,0),67:(67,0),71:(71,0),73:(73,0),79:(79,0),83:(83,0),89:(89,1),97:(97,1),101:(101,0),103:(103,1),107:(107,0),109:(109,0),113:(113,0),127:(127,0),131:(131,1),137:(137,0),139:(139,0),149:(149,0),151:(151,0),157:(157,0),163:(163,0),167:(167,1),173:(173,0)}
SMALL={
11:[[13,27,21,8,29,35,15,14,1,28,7],[22,11,12,36,23,3,33]],
13:[[16,30,28,5,14,19,42,33,12,21,37,35,7],[26,13,4,40,17,1,39]],
17:[[22,36,42,50,28,13,14,27,56,41,20,21,6,35,43,49,7],[34,17,37,48,5,11,51]],
25:[[34,48,70,62,56,76,42,15,28,29,14,43,84,57,36,21,22,35,8,49,69,63,55,77,7],[50,60,26,85,30,10,5],[20,45,51,6,75,25,65],[1,4,61,64,23,80,40]]}
if __name__=='__main__':
    expected=set()
    for q in primes(175):
        if q<7:continue
        b=q
        while b<175:expected.add(b);b*=q
    assert set(SEEDS)==expected
    for b,(q,seed) in SEEDS.items():
        B=try5(b,q,seed);assert B;check(5*b,B);check(15*b,terminal3(5*b,B))
    for b,B in SMALL.items():
        check(7*b,B);check(21*b,terminal3(7*b,B))
    print("PASS",len(SEEDS),"simple-five bases and",len(SMALL),"small prime-start bases")
