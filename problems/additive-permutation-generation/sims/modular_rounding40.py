"""Exact finite test for carry rounding and independent fillers. Standard library only."""
from itertools import permutations, product
from collections import deque
from random import Random

def interval(n):
    assert n > 0 and n%2
    return tuple(range(-(n//2), n//2+1))

def center(x,n): return (x+n//2)%n-n//2

def check(H,n,modular=False):
    assert len(H)==n
    assert all(sorted(row[j] for row in H)==list(interval(n)) for j in range(3))
    assert all(sum(row)%n==0 if modular else sum(row)==0 for row in H)

def enumerate_matchings(n):
    xs=interval(n); T=[]; Z=[]
    for p in permutations(xs):
        q=tuple(center(-x-y,n) for x,y in zip(xs,p))
        if len(set(q))!=n: continue
        H=tuple(zip(xs,p,q)); T.append(H)
        if all(sum(row)==0 for row in H): Z.append(H)
    return T,Z

def round_carries(H,K,n):
    check(H,n,True); check(K,n)
    # f = floor(-x/n)+u, u in {0,1}, except x=0 implies u=0.
    labels=[(j,x) for j in range(3) for x in interval(n)]
    L={label:(-label[1])//n for label in labels}
    U={label: int(label[1]!=0) for label in labels}
    locH={(j,x):i for i,row in enumerate(H) for j,x in enumerate(row)}
    locK={(j,x):i for i,row in enumerate(K) for j,x in enumerate(row)}
    demandsH=[-sum(row)//n-sum(L[j,x] for j,x in enumerate(row)) for row in H]
    demandsK=[-sum(L[j,x] for j,x in enumerate(row)) for row in K]
    # Integral max flow, keeping individual parallel edges distinct.
    N=2*n+2; src=2*n; sink=src+1; g=[[] for _ in range(N)]
    def add(a,b,c):
        assert c>=0
        pos=len(g[a]); g[a].append([b,len(g[b]),c]); g[b].append([a,pos,0]); return a,pos
    for i,d in enumerate(demandsH): add(src,i,d)
    for i,d in enumerate(demandsK): add(n+i,sink,d)
    refs={label:add(locH[label],n+locK[label],U[label]) for label in labels}
    total=0
    while True:
        prev=[None]*N; prev[src]=(-1,-1); queue=deque([src])
        while queue and prev[sink] is None:
            a=queue.popleft()
            for i,(b,rev,c) in enumerate(g[a]):
                if c and prev[b] is None:
                    prev[b]=(a,i); queue.append(b)
        if prev[sink] is None: break
        b=sink; amt=10**9
        while b!=src:
            a,i=prev[b]; amt=min(amt,g[a][i][2]); b=a
        b=sink
        while b!=src:
            a,i=prev[b]; rev=g[a][i][1]; g[a][i][2]-=amt; g[b][rev][2]+=amt; b=a
        total+=amt
    assert total==sum(demandsH)==sum(demandsK)
    f={label:L[label]+U[label]-g[a][i][2] for label,(a,i) in refs.items()}
    assert all(sum(f[j,x] for j,x in enumerate(row))==-sum(row)//n for row in H)
    assert all(sum(f[j,x] for j,x in enumerate(row))==0 for row in K)
    assert all(f[j,x] in ({0,-1} if x>0 else {0,1} if x<0 else {0}) for j,x in labels)
    return f

zero=(0,0,0)
zero_template=[zero,(1,2,-3),(2,-3,1),(-3,1,2),(-1,-2,3),(-2,3,-1),(3,-1,-2)]
perm_template=[(-3,1,2),(-2,2,0),(-1,-2,3),(0,3,-3),(1,0,-1),(2,-3,1),(3,-1,-2)]
base=(1,0,-1)
TEMPLATES={zero:tuple(sorted(set(zero_template)-{zero}))}
for p in permutations(range(3)):
    s=tuple(base[j] for j in p)
    M=tuple(tuple(row[j] for j in p) for row in perm_template)
    check(M,7); TEMPLATES[s]=tuple(sorted(set(M)-{s}))
check(zero_template,7)
assert len(TEMPLATES)==7

def types(K,f):
    return {(j,x):tuple(f[k,y] for k,y in enumerate(row)) for row in K for j,x in enumerate(row)}

def compatible(K,f,sigma):
    return all(tuple(f[j,x] for j,x in enumerate(row)) in TEMPLATES and all(sigma[j,x]==tuple(f[k,y] for k,y in enumerate(row)) for j,x in enumerate(row)) for row in K)

def lift(H,Ks,f,sigma,n):
    assert len(Ks)==6
    out=[]
    for row in H:
        out.append(tuple(x+n*f[j,x] for j,x in enumerate(row)))
    for i,K in enumerate(Ks):
        assert compatible(K,f,sigma)
        for row in K:
            s=tuple(f[j,x] for j,x in enumerate(row)); q=TEMPLATES[s][i]
            out.append(tuple(x+n*q[j] for j,x in enumerate(row)))
    check(out,7*n)
    recover=[[] for _ in range(7)]
    for row in out:
        x=tuple(center(v,n) for v in row); a=tuple((v-y)//n for v,y in zip(row,x)); j=0
        if a[j]==f[j,x[j]]: idx=0
        else: idx=1+next(i for i,q in enumerate(TEMPLATES[sigma[j,x[j]]]) if q[j]==a[j])
        recover[idx].append(x)
    assert sorted(recover[0])==sorted(H)
    assert all(sorted(recover[i+1])==sorted(K) for i,K in enumerate(Ks))
    return out

def trial():
    rng=Random(40); checks=0; lifts=0; nonliteral=0; distinct=0; rows=0
    for n in (1,3,5,7,9):
        T,Z=enumerate_matchings(n)
        print(n,len(T),len(Z),flush=True)
        pairs=list(product(T,Z)) if n<=7 else [(rng.choice(T),rng.choice(Z)) for _ in range(500)]
        for H,K in pairs:
            f=round_carries(H,K,n); sigma=types(K,f); checks+=1
            B=[B for B in Z if compatible(B,f,sigma)]
            Ks=[rng.choice(B) for _ in range(6)]
            lift(H,Ks,f,sigma,n); lifts+=1; rows+=7*n
            nonliteral+=any(sum(row)!=0 for row in H)
            distinct+=len(set(Ks))>1
    print(dict(rounding_checks=checks,lifts=lifts,nonliteral_inputs=nonliteral,distinct_filler_lifts=distinct,output_rows=rows))

if __name__=='__main__': trial()
