from itertools import combinations
from collections import defaultdict
import sympy as sp
import sys

def matroids(n):
    mats=[]
    for r in range(n+1):
        c=list(combinations(range(1,n+1),r))
        for U in c:
            for L in c:
                if all(u<=l for u,l in zip(U,L)):
                    mats.append((U,L,sum(1<<(u-1) for u in U),sum(1<<(l-1) for l in L)))
    return mats

def all_intervals(n):
    mat=matroids(n); N=len(mat)
    rm=[0]*(n+1); pred=[0]*N; succ=[0]*N; bounds=[]
    groups=defaultdict(list)
    for i,(U,L,um,lm) in enumerate(mat):
        rm[len(U)]|=1<<i
        groups[len(U)].append(i)
    for top,(U,L,um,lm) in enumerate(mat):
        r=len(U)
        for rr in range(r+1):
            for bot in groups[rr]:
                Up,Lp,up,lp=mat[bot]
                if up&~um or lp&~lm:continue
                ji=[(j,u) for j,u in enumerate(U,1) if not up>>(u-1)&1]
                ii=[(i,l) for i,l in enumerate(L,1) if not lp>>(l-1)&1]
                if all(i<=j and u-j<=l-i for (j,u),(i,l) in zip(ji,ii)):
                    pred[top]|=1<<bot;succ[bot]|=1<<top;bounds.append((bot,top))
    seqs={}
    for b,t in bounds:
        a,r=len(mat[b][0]),len(mat[t][0]); common=pred[t]&succ[b];f=tuple((common&rm[i]).bit_count() for i in range(a,r+1))
        assert f[0]==f[-1]==1
        seqs.setdefault(f,(mat[b][:2],mat[t][:2]))
    return seqs,len(bounds)

def check(n):
    seqs,ic=all_intervals(n); ulc=[];nr=[];asym=[]
    x=sp.symbols('x')
    for f,ends in seqs.items():
        z=len(f)-1
        if f!=f[::-1]: asym.append((f,ends))
        if any(f[d]**2*d*(z-d)<f[d-1]*f[d+1]*(d+1)*(z-d+1) for d in range(1,z)): ulc.append((f,ends))
        if z>=2:
            intervals=sp.Poly.from_list(list(f[::-1]),x).intervals()
            if sum(m for _,m in intervals)!=z: nr.append((f,ends,intervals))
    print(n,ic,len(seqs),'ulc failures',len(ulc),'nonreal',len(nr),'asym',len(asym),flush=True)
    if ulc: print('ULC',ulc[:3],flush=True)
    if nr: print('NONREAL',nr[:3],flush=True)
    if asym:print('ASYMMETRIC',asym[:1],flush=True)
    return bool(ulc and nr)
def rank_oracle_witness():
    n=7
    bot=((2,),(6,)); top=((1,2,3,5,7),(1,3,5,6,7))
    def increments(U,L):
        r=len(U)
        bases=[sum(1<<(u-1) for u in B) for B in combinations(range(1,n+1),r) if all(u<=b<=l for u,b,l in zip(U,B,L))]
        rk=[max((s&b).bit_count() for b in bases) for s in range(1<<n)]
        return tuple(rk[s|1<<j]-rk[s] for s in range(1<<n) for j in range(n) if not s>>j&1)
    a,b=increments(*bot),increments(*top)
    assert all(x<=y for x,y in zip(a,b))
    f=[0]*5
    for U,L,*_ in matroids(n):
        c=increments(U,L)
        if all(x<=y<=z for x,y,z in zip(a,c,b)): f[len(U)-1]+=1
    assert f==[1,9,15,7,1]
    x=sp.symbols('x'); p=sp.Poly.from_list(f[::-1],x)
    assert sp.discriminant(p)==-491
    print('Independent rank-oracle witness:',f,'disc',sp.discriminant(p),flush=True)

def matroid_failure():
    # Source greedy matches, n=5. Masks are S union (complement T shifted by z).
    U=(1,2,3,4); L=(2,3,4,5); Up=(1,); Lp=(5,); z=3
    J=[(j,u) for j,u in enumerate(U,1) if u not in Up]
    I=[(i,l) for i,l in enumerate(L,1) if l not in Lp]
    f=set()
    for d in range(z+1):
        for s in combinations(range(z),d):
            for t in combinations(range(z),d):
                if not all(I[v][0]<=J[u][0] and J[u][1]-J[u][0]<=I[v][1]-I[v][0] for u,v in zip(s,t)):continue
                if not all(I[v][0]-v<=J[u][0]-u and J[u][1]-J[u][0]+u<=I[v][1]-I[v][0]+v for u,v in zip([i for i in range(z) if i not in s],[i for i in range(z) if i not in t])):continue
                f.add(sum(1<<u for u in s)+sum(1<<(z+v) for v in range(z) if v not in t))
    assert 41 in f and 26 in f and 11 not in f and 25 not in f
    print('Basis exchange obstruction verified:',sorted(f),flush=True)

if __name__=='__main__':
    rank_oracle_witness()
    matroid_failure()
    for n in range(1,int(sys.argv[1] if len(sys.argv)>1 else 8)+1):
        check(n)
