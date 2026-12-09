import itertools
from collections import Counter
from functools import lru_cache
D=4
V=[tuple(i//5**j%5 for j in range(4)) for i in range(625)]
def enc(v):return sum(x*5**i for i,x in enumerate(v))
def inv(A):
    n=len(A); a=[list(r)+[int(i==j) for j in range(n)] for i,r in enumerate(A)]
    for i in range(n):
        q=next((j for j in range(i,n) if a[j][i]),None)
        if q is None:return None
        a[i],a[q]=a[q],a[i]; t=pow(a[i][i],-1,5);a[i]=[(x*t)%5 for x in a[i]]
        for j in range(n):
            if i==j:continue
            t=a[j][i];a[j]=[(x-t*y)%5 for x,y in zip(a[j],a[i])]
    return [r[n:] for r in a]
@lru_cache(maxsize=200000)
def getinv(bs):
    return inv(list(zip(*(V[b] for b in bs))))
def can(E):
    best=None
    def run(bs,rem):
        nonlocal best
        if len(bs)==4:
            mat=getinv(tuple(bs)); assert mat
            a=tuple(sorted((enc([sum(x*y for x,y in zip(r,V[v]))%5 for r in mat]),k) for v,k in E))
            if best is None or a<best:best=a
            return
        S={0}
        for b in bs:
            S={enc([(x+t*y)%5 for x,y in zip(V[s],V[b])]) for s in S for t in range(5)}
        good=[(v,k) for v,k in rem if v not in S]
        if not good:return
        w=max(k for v,k in good)
        for v,k in good:
            if k==w:run(bs+[v],[(u,j) for u,j in rem if u!=v])
    run([],list(E));return best
C=set(); r3=[]
for line in open('fiber11_survivors.txt'):
    a,b=line.split(';'); t,r,s,*e=a.split(); E=tuple(tuple(map(int,x.split(':'))) for x in e)
    if r=='3':r3.append(E);continue
    c=can(E);assert c is not None;C.add(c)
print('canonical',len(C),'r3',len(r3))
with open('fiber11_canonical.txt','w') as f:
    for E in sorted(C):f.write('4 '+' '.join(f'{v}:{k}' for v,k in E)+'\n')
    for E in sorted(set(r3)):f.write('3 '+' '.join(f'{v}:{k}' for v,k in E)+'\n')
