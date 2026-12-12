from itertools import permutations
from fractions import Fraction as Q
from math import prod, factorial

def comps(n,d):
    if d==1:
        yield (n,);return
    for i in range(n+1):
        for p in comps(n-i,d-1):yield (i,*p)
E=[e for e in comps(3,7) if tuple(e[1:4])==tuple(sorted(e[1:4],reverse=True)) and tuple(e[4:])==tuple(sorted(e[4:],reverse=True)) and e[1:4]>=e[4:] and not (e[3] or e[6])]
assert len(E)==9
def mom(v):
    s,a,b,c,d=[Q(x)**2 for x in v];u=(a,b,0);w=(c,d,0)
    def av(x,e):return Q(sum(prod(y**k for y,k in zip(x,p)) for p in permutations(e)),6)
    return [s**e[0]*(av(u,e[1:4])*av(w,e[4:])+av(w,e[1:4])*av(u,e[4:]))/2 for e in E]
def mult(e):return factorial(2*sum(e))//prod(factorial(2*x) for x in e)
def q(f):
    nz=[i for i,x in enumerate(f) if x]
    if len(nz)==1:return Q(1,3) if nz[0]==0 else Q(1)
    if len(nz)==2 and ((nz[0]==0) or (nz[0]<=3 and nz[1]>3)):return Q(2)
    return Q(0)
def targ(e):
    ans=Q(0)
    for i in range(7):
        f=list(e);f[i]-=1
        if f[i]>=0:ans+=q(f)/mult(e)
    return ans
def res(e):
    def av(ex):
        vals=[]
        for p in permutations(ex):
            vals.append(Q(0) if p[2] else prod(Q(sum(a**(2*k) for a in range(1,8)),7) for k in p[:2]))
        return sum(vals)/6
    return Q(sum(a**(2*e[0]) for a in range(1,8)),7)*av(e[1:4])*av(e[4:])/Q(1000*7**6)
S=[(1,7,1,3,3),(1,7,1,4,4),(1,7,1,7,1),
   (1,7,7,7,7),(4,7,1,1,1),(5,7,1,1,1),
   (6,5,5,5,5),(6,7,1,6,1),(6,7,6,7,5)]
M=[mom(s) for s in S]
b=[targ(e)-res(e) for e in E]
assert all(all(x>0 for x in s[1:]) for s in S)
A=[[M[j][i] for j in range(len(S))]+[b[i]] for i in range(len(E))]
for j in range(len(S)):
    k=next(k for k in range(j,len(E)) if A[k][j])
    A[j],A[k]=A[k],A[j];z=A[j][j];A[j]=[x/z for x in A[j]]
    for k in range(len(E)):
        if k!=j:
            z=A[k][j];A[k]=[x-z*y for x,y in zip(A[k],A[j])]
w=[a[-1] for a in A]
assert all(x>0 for x in w)
assert all(res(e)+sum(w[j]*M[j][i] for j in range(len(S)))==targ(e) for i,e in enumerate(E))
assert sum(1 for e in comps(6,7) if not(all(e[i] for i in (1,2,3)) or all(e[i] for i in (4,5,6))))==757
print('PASS: 9 exact invariant moment identities, 9 positive residual weights, 757-dimensional smooth span')
for s,x in zip(S,w):print(s,x)
