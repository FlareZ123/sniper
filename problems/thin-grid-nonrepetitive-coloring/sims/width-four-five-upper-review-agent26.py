"""Independent exact reconstruction of Agent34's 24-column shift certificate."""
from collections import Counter
from itertools import product
B=('000121110200021200010201','000121011121000201110121','000212220102000201022201')
L=24
S=tuple(int(c) for b in B for c in b)
N=len(S)
def steps(x):
    a,u=divmod(x,L)
    if u:
        yield x-1,0
    else:
        for b in range(3):
            if b!=a:yield L*b+L-1,-1
    if u+1<L:
        yield x+1,0
    else:
        for b in range(3):
            if b!=a:yield L*b,1
V=[(x,y) for x in range(N) for y in range(x%2,N,2)]
G={}
for x,y in V:
    G[x,y]=[((u,v),a,b) for (u,a),(v,b) in product(steps(x),steps(y)) if (S[x]-S[y]-S[u]+S[v])%3==0]
P={}; comps=[]
for z in V:
    if z in P:continue
    P[z]=(0,0);q=[z]
    for x in q:
        a,b=P[x]
        for y,i,j in G[x]:
            if y not in P:P[y]=(a+i,b+j);q.append(y)
    comps.append(q)
assert len(V)==2592 and len(comps)==979
E=[]
for C in comps:
    errors={(P[y][0]-P[x][0]-i,P[y][1]-P[x][1]-j) for x in C for y,i,j in G[x]}
    if errors<={(0,0)}:
        for k in (0,1):assert max(P[x][k] for x in C)-min(P[x][k] for x in C)<=1
    else:
        E.append(C);assert all(i==j for i,j in errors)
assert len(E)==1; E=set(E[0]);assert len(E)==542
assert all((S[x]-S[y])%3==0 for x,y in E)
D={z:P[z][1]-P[z][0] for z in E};norm=D[0,0];D={z:a-norm for z,a in D.items()}
assert Counter(D.values())=={-1:94,0:354,1:94}
assert all((x,x) in E and D[x,x]==0 for x in range(N))
assert all(D[y,x]==-D[x,y] for x,y in E)
assert all(D[z]!=-1 or z[1]%L!=0 for z in E)
assert all(D[y]-D[x]==j-i for x in E for y,i,j in G[x])
Z={z for z in E if D[z] or z[0]%L!=z[1]%L}; p={}; nc=0
for z in Z:
    if z in p:continue
    nc+=1;p[z]=0;q=[z]
    for x in q:
        for y,i,j in G[x]:
            if y not in Z:continue
            v=p[x]+i
            if y in p:assert p[y]==v
            else:p[y]=v;q.append(y)
    assert max(p[x] for x in q)-min(p[x] for x in q)<=1
assert nc==76
def words(n, threshold):
    def go(w):
        if len(w)==n:yield w;return
        for a in range(3):
            v=w+(a,);ok=True
            for d in range(1,len(v)+1):
                k=d+(d if threshold==2 else 3*d//4+1)
                if k<=len(v) and v[-k:-d]==v[-(k-d):]:ok=False;break
            if ok:yield from go(v)
    yield from go(())
barriers=0
for A,Q in product(words(3,2),words(5,2)):
    if A[1]==Q[2]:continue
    allowed=set()
    for i in (-1,0,1):
        for z in E:
            x,y=z
            if x//L!=A[i+1] or y//L!=Q[i+D[z]+2]:continue
            if i==-1 and x%L!=L-1:continue
            if i==1 and x%L!=0:continue
            allowed.add((i,z))
    q=[(i,z) for i,z in allowed if i==-1];seen=set(q)
    for i,z in q:
        assert i!=1
        for y,a,b in G[z]:
            t=(i+a,y)
            if t in allowed and t not in seen:seen.add(t);q.append(t)
    barriers+=1
assert barriers==240
def concrete(w):
    s=tuple(int(c) for a in w for c in B[a]);n=len(s);seen=set();count=0
    for a in range(n):
        for b in range(a+2,n,2):
            z=(a,b)
            if z in seen:continue
            h=(s[a]-s[b])%3;seen.add(z);q=[z];xmax=a;ymin=b
            for x,y in q:
                xmax=max(xmax,x);ymin=min(ymin,y)
                for u,v in product((x-1,x+1),(y-1,y+1)):
                    if 0<=u<v<n and (s[u]-s[v])%3==h and (u,v) not in seen:
                        seen.add((u,v));q.append((u,v))
            assert xmax+1<ymin,(w,z,xmax,ymin)
            count+=1
    return count
jobs=0;total=0
for w in words(4,1.75):
    total+=concrete(w);jobs+=1
for d in range(2,9):
    for R in range(d-1,3*d//4+2):
        a=[w for w in words(R+d+2,1.75) if all(w[t]==w[t+d] for t in range(1,R))]
        print('d,R,factors',d,R,len(a),flush=True)
        for w in a:total+=concrete(w);jobs+=1
assert jobs==132 and total==577749
print('PASS',len(V),len(comps),len(E),nc,barriers,jobs,total)
