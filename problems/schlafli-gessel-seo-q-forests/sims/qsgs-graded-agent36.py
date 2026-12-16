from itertools import combinations, permutations
from sympy.polys.rings import ring
from sympy import ZZ

R,x,y,a,b,r=ring('x,y,a,b,r',ZZ)
q=1+r

def prod(xs):
    z=R.one
    for u in xs: z*=u
    return z

def moments(N,A,B):
    return [R.one]+[x*prod(q**i*x+y+sum((q**j for j in range(i)),R.zero)*A+sum((q**j for j in range(i,n)),R.zero)*B for i in range(1,n)) for n in range(1,N+1)]

def positive(f): return all(c>=0 for c in f.values())

def det(M):
    n=len(M); ans=R.zero
    for p in permutations(range(n)):
        s=(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
        ans+=s*prod(M[i][p[i]] for i in range(n))
    return ans

P=moments(7,a,b)
count=0
for u in range(6):
    for s in range(1,8-u):
        for t in range(s,8-u-s):
            v=max(s,t); h=min(s,t)
            L=P[u]*P[u+s+t]; T=P[u+s]*P[u+t]
            rhs=R.zero
            for k in sorted({m[1] for m in T}):
                E=sum(max(0,v-h+2*j+1-k) for j in range(h))
                rhs+=R.from_dict({m:c for m,c in T.items() if m[1]==k})*q**E
            assert positive(L-rhs),(u,s,t)
            count+=1
print('graded arbitrary gaps',count,flush=True)
for name,A,B in [('b=0 arbitrary y',a,R.zero),('a=r*y',r*y,b)]:
    P=moments(6,A,B); count=0
    for d in (1,2,3):
        for I in combinations(range(4),d):
            for J in combinations(range(4),d):
                assert positive(det([[P[i+j] for j in J] for i in I])),(name,I,J)
                count+=1
    print(name,count,'minors',flush=True)
