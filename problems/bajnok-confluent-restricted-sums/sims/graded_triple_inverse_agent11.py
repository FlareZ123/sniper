"""Finite exceptional primitive-rank cases for graded triple-sum inverse theorem."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, permutations
from math import gcd

def rank_minor_gcd(m,h,j):
    d=h*(m-h)
    W=tuple(combinations(range(m),h)); I={a:i for i,a in enumerate(W)}
    rank=[sum(a)-h*(h-1)//2 for a in W]
    L=[[] for a in W]
    for i,a in enumerate(W):
        for z in range(h):
            if a[z]+1<m and (z==h-1 or a[z]+1<a[z+1]):
                b=list(a);b[z]+=1;L[i].append(I[tuple(b)])
    R={}
    for i,a in enumerate(W):
        if a[-1]!=m-1 or m-j in a[:-1]:continue
        b=tuple(sorted(a[:-1]+(m-j,)))
        R[i]=I[b],(-1)**sum(x>m-j for x in a[:-1])
    @lru_cache(None)
    def powers(i):
        p=[{i:1}]
        for k in range(d):
            nxt=defaultdict(int)
            for z,c in p[-1].items():
                for b in L[z]:nxt[b]+=c
            p.append(dict(nxt))
        return p
    deg=d+1-j;entries=[]
    for i in range(len(W)):
        if rank[i]+deg>d:continue
        Q=powers(i)[deg];P=defaultdict(int)
        for k in range(d+1):
            for z,c in powers(i)[k].items():
                if z not in R:continue
                b,s=R[z]
                for y,e in powers(b)[d-k].items():P[y]+=s*c*e
        entries.extend((P[y],Q.get(y,0)) for y in set(P)|set(Q))
    g=0
    for a,b in combinations(entries,2):g=gcd(g,a[0]*b[1]-a[1]*b[0])
    assert g>0
    stripped=g
    for q in range(2,d+2):
        while stripped%q==0:stripped//=q
    return g,stripped

def split_polynomials_17():
    p=17;ans=[]
    for u in range(p):
        c=[1]
        for r in (1,3,5,7):
            z=r*r*u%p;new=[0]*(len(c)+2)
            for i,v in enumerate(c):new[i]=(new[i]+v)%p;new[i+2]=(new[i+2]-z*v)%p
            c=new
        for b in range(p):
            q=c[:-1]+[b];roots=[]
            for a in range(p):
                while len(q)>1:
                    out=[q[0]]
                    for x in q[1:-1]:out.append((x+a*out[-1])%p)
                    if (q[-1]+a*out[-1])%p:break
                    roots.append(a);q=out
            if len(q)==1:
                ap=any(sorted((2*i-7)*t%p for i in range(8))==roots for t in range(p))
                sq=any(sorted(t*i*i%p for i in range(1,9))==roots for t in range(1,p))
                assert ap or sq
                ans.append((u,b,'constant' if len(set(roots))==1 else 'AP' if ap else 'QR'))
    assert Counter(c for _,_,c in ans)=={'constant':1,'AP':8,'QR':2}
    return ans

def det(M):
    n=len(M);s=0
    for P in permutations(range(n)):
        v=(-1)**sum(P[i]>P[j] for i,j in combinations(range(n),2))
        for i,j in enumerate(P):v*=M[i][j]
        s+=v
    return s

def QR():
    A=[1,2,4,8,9,13,15,16]
    S={sum(t)%17 for t in combinations(A,3)}
    assert S==set(range(1,17))
    pairs=[((0,1,2),(0,3,6)),((0,1,2),(1,4,5)),((0,1,3),(2,3,7)),
           ((0,1,3),(2,4,6)),((0,1,4),(0,5,6)),((0,1,5),(1,6,7)),((0,1,7),(1,2,5))]
    M=[]
    for I,J in pairs:
        assert (sum(A[i] for i in I)-sum(A[i] for i in J))%17==0
        M.append([int(i in I)-int(i in J) for i in range(1,8)])
    assert det(M)==17
    assert det([r[:6] for r in M[:6]])==1
    assert max(len(set(A)&{(a+d)%17 for a in A}) for d in range(1,17))<7
    return M

if __name__=='__main__':
    for m,h,j in ((7,3,6),(8,3,8),(9,3,8),(8,4,6),(8,4,8)):
        g,s=rank_minor_gcd(m,h,j)
        print(m,h,j,'gcd',g,'large-prime residual',s)
        assert s==(17 if (m,h)==(8,3) else 1),s
    print('split cases',split_polynomials_17())
    print('QR determinant',det(QR()))
    print('PASS')
