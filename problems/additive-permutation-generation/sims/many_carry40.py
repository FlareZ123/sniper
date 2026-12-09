"""Radix-17 many-carry lift: exact integer cycle rounding, coverage and recovery.
No external libraries. This diagnostic is not the analytic entropy proof.
"""
from itertools import permutations, product
from random import Random
from functools import lru_cache

R=8
OFF=((-7,1,6),(-6,-1,7),(-5,2,3),(-4,3,1),(4,-6,2),(2,-7,5),
     (3,4,-7),(1,-5,4),(-3,5,-2),(-2,6,-4),(-1,7,-6),(6,-3,-3),
     (5,-4,-1),(7,-2,-5))
ZERO=(0,0,0)
BASE=(1,0,-1)
TAIL0=((-R,0,R),(0,R,-R),(R,-R,0))
TAIL1=((-R+1,R,-1),(1,-R,R-1),(-R,0,R))
TAILS={ZERO:TAIL0}
for p in permutations(range(3)):
    TAILS[tuple(BASE[j] for j in p)]=tuple(tuple(a[j] for j in p) for a in TAIL1)
TEMPLATES={s:tuple(tuple(a[j]+s[j] for j in range(3)) for a in OFF)+tail
           for s,tail in TAILS.items()}

def interval(n):
    assert n>0 and n%2==1
    return tuple(range(-n//2+1,n//2+1))

def center(x,n): return (x+n//2)%n-n//2

def check(H,n,modular=False):
    assert len(H)==n
    assert all(sorted(row[j] for row in H)==list(interval(n)) for j in range(3))
    assert all(sum(row)%n==0 if modular else sum(row)==0 for row in H)

for s,T in TEMPLATES.items():
    check(T,17)
    assert all(T[i][j]==OFF[i][j]+s[j] for i in range(14) for j in range(3))
assert len(TEMPLATES)==7

@lru_cache(None)
def enumerate_matchings(n):
    xs=interval(n); T=[]; Z=[]
    for p in permutations(xs):
        q=tuple(center(-x-y,n) for x,y in zip(xs,p))
        if len(set(q))!=n: continue
        H=tuple(zip(xs,p,q)); T.append(H)
        if all(sum(row)==0 for row in H): Z.append(H)
    return tuple(T),tuple(Z)

def randomized_round(H,K,n,rng):
    # scaled fractional parts, with integral vertex demands
    labels=[(j,x) for j in range(3) for x in interval(n)]
    L=[(-x)//n for j,x in labels]
    v=[-x-n*l for (j,x),l in zip(labels,L)]
    locH={(j,x):i for i,row in enumerate(H) for j,x in enumerate(row)}
    locK={(j,x):i+n for i,row in enumerate(K) for j,x in enumerate(row)}
    endpoints=[(locH[z],locK[z]) for z in labels]
    adj=[[] for _ in range(2*n)]
    for e,(a,b) in enumerate(endpoints): adj[a].append(e); adj[b].append(e)
    original=[sum(v[e] for e in es) for es in adj]
    assert all(z%n==0 for z in original)
    steps=0
    while True:
        frac={e for e,z in enumerate(v) if 0<z<n}
        if not frac: break
        u=endpoints[min(frac)][0]; pos={}; path=[]; last=-1
        while u not in pos:
            pos[u]=len(path)
            nxt=next(e for e in adj[u] if e in frac and e!=last)
            path.append(nxt); a,b=endpoints[nxt]; u=a+b-u; last=nxt
        cyc=path[pos[u]:]
        assert len(cyc)>=2 and len(cyc)%2==0 and len(set(cyc))==len(cyc)
        plus,minus=cyc[::2],cyc[1::2]
        alpha=min([n-v[e] for e in plus]+[v[e] for e in minus])
        beta=min([v[e] for e in plus]+[n-v[e] for e in minus])
        assert alpha>0 and beta>0
        # probability beta/(alpha+beta) for +alpha, preserving exact expectation
        delta=alpha if rng.randrange(alpha+beta)<beta else -beta
        for e in plus: v[e]+=delta
        for e in minus: v[e]-=delta
        assert all(0<=z<=n for z in v)
        assert all(sum(v[e] for e in es)==z for es,z in zip(adj,original))
        assert any(v[e] in (0,n) for e in cyc)
        steps+=1
    f={z:l+x//n for z,l,x in zip(labels,L,v)}
    assert all(sum(f[j,x] for j,x in enumerate(a))==-sum(a)//n for a in H)
    assert all(sum(f[j,x] for j,x in enumerate(a))==0 for a in K)
    assert all(f[j,x] in ({0,-1} if x>0 else {0,1} if x<0 else {0}) for j,x in labels)
    return f,steps

def types(K,f):
    return {(j,x):tuple(f[k,y] for k,y in enumerate(row)) for row in K for j,x in enumerate(row)}

def mod_compatible(H,f,n):
    return all(sum(f[j,x] for j,x in enumerate(row))==-sum(row)//n for row in H)

def lit_compatible(K,f,sigma):
    return all(tuple(f[j,x] for j,x in enumerate(row)) in TEMPLATES and
               all(sigma[j,x]==tuple(f[k,y] for k,y in enumerate(row)) for j,x in enumerate(row)) for row in K)

def lift(Hs,Ks,f,sigma,n):
    assert len(Hs)==14 and len(Ks)==3
    D=lambda i,j,x:TEMPLATES[sigma[j,x]][i][j]
    out=[]
    for i,H in enumerate(Hs):
        assert mod_compatible(H,f,n)
        for row in H: out.append(tuple(x+n*(OFF[i][j]+f[j,x]) for j,x in enumerate(row)))
    for i,K in enumerate(Ks,14):
        assert lit_compatible(K,f,sigma)
        for row in K: out.append(tuple(x+n*D(i,j,x) for j,x in enumerate(row)))
    check(out,17*n)
    recovery=[[] for _ in range(17)]
    for row in out:
        x=tuple(center(v,n) for v in row)
        d=tuple((v-y)//n for v,y in zip(row,x))
        i=next(i for i in range(17) if D(i,0,x[0])==d[0])
        assert all(D(i,j,x[j])==d[j] for j in range(3))
        recovery[i].append(x)
    assert all(sorted(a)==sorted(b) for a,b in zip(recovery,Hs+Ks))
    return out

def trial():
    rng=Random(4017); stats=dict(lifts=0,cycle_steps=0,output_rows=0,nonliteral_slots=0,
                               distinct_modular_lifts=0,distinct_literal_lifts=0)
    for n in (1,3,5,7,9):
        T,Z=enumerate_matchings(n)
        print(n,len(T),len(Z),flush=True)
        pairs=product(T,Z) if n<=7 else ((rng.choice(T),rng.choice(Z)) for _ in range(500))
        for H,K in pairs:
            f,steps=randomized_round(H,K,n,rng); sigma=types(K,f)
            A=[h for h in T if mod_compatible(h,f,n)]
            B=[k for k in Z if lit_compatible(k,f,sigma)]
            Hs=[rng.choice(A) for _ in range(14)]; Ks=[rng.choice(B) for _ in range(3)]
            lift(Hs,Ks,f,sigma,n)
            stats['lifts']+=1; stats['cycle_steps']+=steps; stats['output_rows']+=17*n
            stats['nonliteral_slots']+=sum(any(sum(row)!=0 for row in h) for h in Hs)
            stats['distinct_modular_lifts']+=len(set(Hs))>1
            stats['distinct_literal_lifts']+=len(set(Ks))>1
    print(stats)

if __name__=='__main__': trial()
