from itertools import product,combinations
from collections import Counter,defaultdict
import sys
p=17;V=[(1,t) for t in range(p)]+[(0,1)]
def det(a,b):return (a[0]*b[1]-a[1]*b[0])%p

def homfit(X,Y,d):
    n=d+1;M=[[pow(x,d-j,p)*pow(y,j,p)%p for j in range(n)]+[v%p] for (x,y),v in zip(X,Y)]
    for j in range(n):
        i=next((i for i in range(j,len(M)) if M[i][j]),None)
        assert i is not None
        M[j],M[i]=M[i],M[j];u=pow(M[j][j],-1,p);M[j]=[a*u%p for a in M[j]]
        for i in range(len(M)):
            if i==j:continue
            u=M[i][j];M[i]=[(a-u*b)%p for a,b in zip(M[i],M[j])]
    return not any(row[-1] for row in M[n:])

raw=[tuple(map(int,l.split())) for l in open(sys.argv[1] if len(sys.argv)>1 else 'profile5raw.txt')];assert len(raw)==216
r={a[i:]+a[:i] for a in raw for i in range(p)};assert len(r)==952
Dct=defaultdict(list);index=Counter()
for a in r:
    assert len(a)==17 and sum(a)==17 and min(a)>=-5 and max(a)<=8
    assert all(sum(a[t]*pow(t,j,p) for t in range(p))%p==0 for j in range(9))
    m=tuple(sum(a[t]*pow(t,j,p) for t in range(p))%p for j in range(9,17));s=sum(x*x for x in a);k=sum(max(-x,0) for x in a);index[k,s,next(j+9 for j,x in enumerate(m) if x)]+=1
    if m[0] and not m[1]:Dct[m[0]].append((a,m,s,k))
assert index=={(5,85,9):544,(4,51,9):272,(5,85,10):136}
assert set(Dct)==set(range(1,17)) and all(len(v)==3 for v in Dct.values());print(index)
G=[]
for j in range(4):
    for lo in product(range(p),repeat=3-j):
        a,b,c,d=(*([0]*j),1,*lo)
        if (a*d-b*c)%p==0:continue
        G.append(tuple(p if (c*t+d)%p==0 else (a*t+b)*pow((c*t+d)%p,-1,p)%p for t in range(p))+(p if c==0 else a*pow(c,-1,p)%p,))
assert len(G)==4896
seen=set();masks=[]
for x in combinations(range(2,p),6):
    I=(0,1,*x,p)
    if I in seen:continue
    seen.update(tuple(sorted(g[i] for i in I)) for g in G);masks.append(I)
assert len(seen)==48620 and len(masks)==17
surv=Counter()
for I in masks:
    R=[t for t in range(18) if t not in I];X=[V[t] for t in R];D=[]
    for w in X:
        a=1
        for i in I:a=a*det(w,V[i])%p
        D.append(a)
    dom=[Dct[d] for d in D];K=Counter()
    for arr in product(*dom):
        if sum(a[2] for a in arr)!=9*p+17*(16+10):continue
        K['incidence']+=1
        if homfit(X,[a[1][2]*pow(d,-1,p)%p for a,d in zip(arr,D)],2):K['degree11']+=1
    print(I,dict(K));surv.update(K)
assert surv=={'incidence':34272}
print('PASS',surv,'zero degree11 survivors')
