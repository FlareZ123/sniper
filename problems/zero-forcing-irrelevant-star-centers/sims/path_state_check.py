"""Exact core/lock-profile theorem checks; standard library only."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from random import Random

def neighbors(n, edges):
    N=[0]*n
    for u,v in edges:
        N[u]|=1<<v; N[v]|=1<<u
    return N

def add_paths(N, paths):
    M=N[:]; ids=[]
    for u,v,L in paths:
        p=[u]+list(range(len(M),len(M)+L-1))+[v]
        M += [0]*(L-1)
        for a,b in zip(p,p[1:]):
            M[a]|=1<<b; M[b]|=1<<a
        ids.append(p)
    return M,ids

def brute(N):
    """Independent direct subset fort test, increasing numeric mask order."""
    ans=[]
    for S in range(1,1<<len(N)):
        if any((N[v]&S).bit_count()==1 for v in range(len(N)) if not S>>v&1):
            continue
        if not any(F&S==F for F in ans):
            ans.append(S)
    return set(ans)

@lru_cache(None)
def words(L,a,b):
    # all active internally minimal path strings, grouped by endpoint locks
    out={}
    for mid in product((0,1), repeat=L-1):
        x=(a,)+mid+(b,)
        if any(not (x[i] or x[i+1]) for i in range(L)):continue
        if any(x[i-1] and x[i] and x[i+1] for i in range(1,L)):continue
        lock=(int(a and not mid[0]),int(b and not mid[-1]))
        mask=sum(t<<i for i,t in enumerate(mid))
        out.setdefault(lock,[]).append(mask)
    return out

def profiles(N,paths):
    """Enumerate all minimal forts using only core membership/activity/locks.
    Materialize path words only after core minimality. Return actual masks."""
    h=len(N);m=len(paths)
    _,ids=add_paths(N,paths)
    end=[(1<<u)|(1<<v) for u,v,L in paths]
    feasible=[]
    for W in range(1<<h):
        for A in range(1<<m):
            if not (W or A):continue
            if any(not A>>e&1 and W&end[e] for e in range(m)):continue
            d=[(N[v]&W).bit_count() for v in range(h)]
            for e,(u,v,L) in enumerate(paths):
                if A>>e&1:d[u]+=1;d[v]+=1
            if any(d[v]==1 for v in range(h) if not W>>v&1):continue
            feasible.append((W,A))
    result=set();count=0
    for W,A in feasible:
        choices=[]
        for e,(u,v,L) in enumerate(paths):
            if not A>>e&1:choices.append([(0,[0])]);continue
            opts=words(L,W>>u&1,W>>v&1)
            choices.append([((a<<u)|(b<<v),vv) for (a,b),vv in opts.items()])
        for choice in product(*choices):
            lock=[l for l,_ in choice]
            if any((U,B)!=(W,A) and U&W==U and B&A==B and
                   all(not B>>e&1 or lock[e]&U==lock[e] for e in range(m))
                   for U,B in feasible):continue
            count+=1
            for vv in product(*(v for _,v in choice)):
                F=W
                for p,mask in zip(ids,vv):
                    F |= mask<<p[1]
                assert F not in result,('duplicate',N,paths,F)
                result.add(F)
    return result,count

def active_core(N,u,v):
    Q=(1<<u)|(1<<v)
    passive=[F for F in brute(N) if not F&Q]
    out=set()
    for W in range(1<<len(N)):
        if any(F&W==F for F in passive):continue
        if all((W>>i&1) or ((N[i]&W)!=0 if i in (u,v) else (N[i]&W).bit_count()!=1) for i in range(len(N))):
            out.add((W>>u&1,W>>v&1))
    return out

def predicted_relevance(S,L):
    if L==2:return (any(a==0 or b==0 for a,b in S),)
    if L==3:return (any(a==0 or b==1 for a,b in S),any(b==0 or a==1 for a,b in S))
    if L==4:return (bool(S),any(a or b for a,b in S),bool(S))
    return (bool(S),)*(L-1)

def relevance(F,n):
    R=0
    for f in F:R|=f
    return tuple(bool(R>>i&1) for i in range(n))

def check(N,paths):
    M,_=add_paths(N,paths)
    direct=brute(M);got,cnt=profiles(N,paths)
    assert direct==got,(N,paths,direct-got,got-direct)
    return direct,len(M),cnt

def transfer_check():
    for L in range(2,15):
        for a,b in product((0,1),repeat=2):
            for (p,q),vv in words(L,a,b).items():
                s=(a,0 if p else 1);t=(0 if q else 1,b)
                C={s:Counter({0:1})}
                for _ in range(L-1):
                    D={}
                    for (x,y),P in C.items():
                        for z in (0,1):
                            if not(y or z) or (x and y and z):continue
                            Q=D.setdefault((y,z),Counter())
                            for k,c in P.items():Q[k+y]+=c
                    C=D
                assert C.get(t,Counter())==Counter(v.bit_count() for v in vv)

def connected(N):
    S=1
    while 1:
        T=S
        for i in range(len(N)):
            if S>>i&1:T|=N[i]
        if T==S:return S==(1<<len(N))-1
        S=T

def main():
    transfer_check()
    totals=Counter();Ssets=Counter()
    for h in range(2,5):
        edges=list(combinations(range(h),2))
        for code in range(1<<len(edges)):
            N=neighbors(h,[e for i,e in enumerate(edges) if code>>i&1])
            for u,v in edges:
                S=active_core(N,u,v);Ssets[frozenset(S)]+=1
                for L in range(2,9):
                    F,n,cnt=check(N,[(u,v,L)])
                    assert relevance(F,n)[h:]==predicted_relevance(S,L)
                    totals['single_path']+=1;totals['single_forts']+=len(F)
    rng=Random(138738)
    for _ in range(1100):
        h=rng.randint(2,7);edges=list(combinations(range(h),2))
        N=neighbors(h,[e for e in edges if rng.random()<.4])
        paths=[(*rng.choice(edges),rng.randint(2,5)) for _ in range(rng.randint(1,3))]
        if h+sum(L-1 for _,_,L in paths)>13:continue
        F,n,cnt=check(N,paths)
        totals['general_multi']+=1;totals['general_forts']+=len(F)
    # Fully subdivided connected base graphs with no direct edges: every
    # original vertex and every internal vertex of a path of length >=3
    # is relevant; all cycle-edge short midpoints are relevant as well.
    for _ in range(1500):
        h=rng.randint(2,5);E=[e for e in combinations(range(h),2) if rng.random()<.5]
        if not connected(neighbors(h,E)):continue
        P=[(*e,rng.randint(2,5)) for e in E]
        if h+sum(L-1 for _,_,L in P)>14:continue
        F,n,cnt=check([0]*h,P);R=relevance(F,n);assert all(R[:h])
        _,ids=add_paths([0]*h,P)
        for e,((u,v,L),p) in enumerate(zip(P,ids)):
            cyc=connected(neighbors(h,E[:e]+E[e+1:]))
            if L>=3 or cyc:assert all(R[i] for i in p[1:-1]),(P,p,R)
        totals['full_subdivision']+=1;totals['subdivision_forts']+=len(F)
    print(dict(totals));print('single core profile types',len(Ssets),'empty',Ssets[frozenset()]);print('transfer checks all L=2..14 PASS')

if __name__=='__main__':main()
