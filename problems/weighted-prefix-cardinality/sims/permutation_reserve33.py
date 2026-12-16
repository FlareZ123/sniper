"""Exact diagnostics for permutation first-return reserve. All arithmetic integral."""
from collections import Counter, defaultdict
from itertools import permutations, product
from random import Random
from first_return33 import ud


def travel(a,b,w):
    x=0
    for c in w:x=(a if c=='a' else b)[x]
    return x


def survived(a,b,j):
    d={0:1}
    for _ in range(j):
        e=defaultdict(int)
        for x,m in d.items():
            if a[x]:e[a[x]]+=2*m
            if b[x]:e[b[x]]+=m
        d=e
    return sum(d.values())


def one_b_cases():
    # Worst-case local maps for at most one surviving one-b word.
    # Coordinates are true signed a-orbit indices, hence no wraparound.
    count=0
    for j in range(4,11):
        for missing_u in range(-1,j):
            U=[u for u in range(j) if u!=missing_u]
            # Enumerate feasible injections with v(u)+u<=j-1 directly.
            def search(i,used,pairs):
                nonlocal count
                if i<len(U):
                    u=U[-1-i]
                    for v in range(j-u):
                        if v not in used:search(i+1,used|{v},pairs+[(u,v)])
                    return
                if missing_u<0:
                    assert all(u+v==j-1 for u,v in pairs)
                    assert j*(j-1)//2>=4
                    count+=1
                else:
                    v0,=set(range(j))-used
                    for h0 in range(j): # h0=0 means no exceptional collision
                        candidates=[(u,h) for u,v in pairs for h in range(1,v+1)]
                        bad=[(u,h) for u,v in pairs for h in range(1,v+1)
                             if h==h0 and u+v-h+2+v0<=j]
                        assert len(candidates)-len(bad)>=2
                        count+=1
            search(0,set(),[])
    return count


def check(a,b,code,K):
    assert ud(code) and all('a' in w and 'b' in w and travel(a,b,w)==0 for w in code)
    W=Counter()
    for w in code:W[len(w)]+=2**w.count('a')
    R=1;stock=[1];nchecks=0
    for j in range(1,K+1):
        R=3*R-W[j]
        if j>=4:assert R>=survived(a,b,j)>=2**(j+1)
        if j==3:assert R>=15
        stock=[(stock[i] if i<len(stock) else 0)+(stock[i-1] if i else 0) for i in range(j+1)]
        demand=W[j]
        if j==1:assert demand==0
        elif j==2:
            assert demand in (0,2,4)
            stock[1]-=demand//2
        else:
            assert min(stock)>=1
            for i in range(j-1,0,-1):
                x=min(stock[i]-1,demand//(2**i));stock[i]-=x;demand-=x*2**i
            assert demand==0
            assert min(stock)>=1
        assert stock[0]==stock[-1]==1
        assert sum(v*2**i for i,v in enumerate(stock))==R
        nchecks+=1
    return nchecks


def low_depth():
    # Exhaust all b permutations on a cycle of length 7 (>2*3).
    a=tuple(range(1,7))+(0,)
    words=[''.join(w) for k in (2,3) for w in product('ab',repeat=k) if len(set(w))==2]
    count=0
    for b in permutations(range(7)):
        C=[w for w in words if travel(a,b,w)==0]
        W2=sum(2**w.count('a') for w in C if len(w)==2)
        W3=sum(2**w.count('a') for w in C if len(w)==3)
        assert 27-3*W2-W3>=15
        if W2==4:assert W3==0
        count+=1
    return count


def example():
    m=41;a=tuple(range(1,m))+(0,);b=list(range(m))
    b[0],b[m-2]=b[m-2],b[0];b[1],b[m-3]=b[m-3],b[1]
    u='baa';v='abaaa';C=[u,u+v,v+v+u]
    assert not all(w.count('a')==2*w.count('b') for w in C)
    assert not all(not x.startswith(y) for x in C for y in C if x!=y)
    assert not all(not x.endswith(y) for x in C for y in C if x!=y)
    return check(a,b,C,max(map(len,C)))


def run():
    print('one-b injection checks:',one_b_cases(),flush=True)
    print('low-depth permutations:',low_depth(),flush=True)
    rng=Random(3317);survival=profiles=0
    for _ in range(500):
        K=rng.randint(4,15);m=2*K+rng.randint(1,12)
        a=tuple(range(1,m))+(0,);b=list(range(m));rng.shuffle(b)
        for j in range(4,K+1):
            S=survived(a,b,j)
            assert S>=2**(j+1)
            assert 48*j*S>=3**j
            survival+=1
        C=[]
        for trial in range(250):
            w=''.join(rng.choices('ab',k=rng.randint(2,K)))
            if len(set(w))==2 and travel(a,b,w)==0 and w not in C and ud(C+[w]):C.append(w)
        profiles+=check(a,b,C,K)
    profiles+=example()
    print('random survival checks:',survival,flush=True)
    print('profile depth checks:',profiles,flush=True)
    print('PASS')
if __name__=='__main__':run()
