"""Exact finite diagnostics; the proof does not depend on these tests."""
import itertools, random
facets=[(1,2,3),(1,2,4),(1,3,5),(1,4,6),(1,5,6),(2,3,6),(2,4,5),(2,5,6),(3,4,5),(3,4,6)]
V=sorted({tuple(x) for f in facets for r in range(1,4) for x in itertools.combinations(f,r)}, key=lambda f:(len(f),f))
n=len(V)
G=[(i,j) for i in range(n) for j in range(i+1,n) if set(V[i])<set(V[j])]
m=len(G)
A=[set() for _ in V]
for i,j in G: A[i].add(j); A[j].add(i)
T=[(i,j,k) for i,j in G for k in A[i]&A[j] if j<k]
odd={(2,5),(2,6),(3,4),(3,6),(4,5)}
def origsign(i,j):return int(tuple(sorted((i,j))) in odd)
sgn={}
for i,j in G:
    a,b=V[i],V[j]
    sgn[i,j]=sgn[j,i]=origsign(a[0],b[0]) if a[0]!=b[0] else 0
assert (n,m,len(T))==(31,90,60)
assert all(sgn[i,j]^sgn[j,k]^sgn[k,i]==0 for i,j,k in T)
def cycle_counts(k):
    out=[0,0]
    def walk(path,s):
        u=path[-1]
        if len(path)==k:
            if path[0] in A[u] and path[1]<u:
                out[s^sgn[u,path[0]]]+=1
            return
        for v in A[u]:
            if v<=path[0] or v in path:continue
            walk(path+[v],s^sgn[u,v])
    for v in range(n):walk([v],0)
    return out
counts=[cycle_counts(k) for k in range(3,7)]
assert counts==[[60,0],[105,0],[240,0],[680,315]]
print(n,m,len(T),counts)
def inv(p):
    z=[0]*len(p)
    for i,j in enumerate(p):z[j]=i
    return tuple(z)
def mul(*p):
    v=tuple(range(len(p[0])))
    for t in reversed(p):v=tuple(t[i] for i in v)
    return v
def dist(p,q):return sum(i!=j for i,j in zip(p,q))
ix={f:i for i,f in enumerate(V)}
def get(P,i,j):return P[i,j] if i<j else inv(P[j,i])
def sigma(P,i,j):
    vi,vj,e=ix[(i,)],ix[(j,)],ix[tuple(sorted((i,j)))]
    return mul(get(P,e,vj),get(P,vi,e))
def Dtri(P,q):
    I=tuple(range(q))
    return sum(dist(mul(get(P,k,i),get(P,j,k),get(P,i,j)),I) for i,j,k in T)
def normalize(P,q):
    I=tuple(range(q))
    gauges={v:I for v in range(n)}
    for i in range(2,7): gauges[ix[(i,)]]=inv(sigma(P,1,i))
    return {(i,j):mul(gauges[j],P[i,j],inv(gauges[i])) for i,j in G}
def repair(P,q):
    I=tuple(range(q))
    P=normalize(P,q)
    D=Dtri(P,q)
    t=sigma(P,2,5)
    h=tuple(t[i] if t[t[i]]==i else i for i in range(q))
    assert mul(h,h)==I
    R={}
    for i,j in G:
        a,b=V[i],V[j]
        if len(a)==1:
            if a[0]==b[0]:
                R[i,j]=P[i,j]
            else:
                R[i,j]=mul(P[ix[(b[0],)],j], h if origsign(a[0],b[0]) else I)
        else:
            c=ix[(a[0],)]
            R[i,j]=mul(R[c,j],inv(R[c,i]))
    assert Dtri(R,q)==0
    H=sum(dist(P[e],R[e]) for e in G)
    assert H<=540*D,(q,H,D)
    assert all(sigma(R,i,j)==(h if origsign(i,j) else I) for i in range(1,7) for j in range(i+1,7))
    return P,R,D,H
def compatible(P,F,q):
    adj=[[] for _ in V]
    for i,j in F:adj[i].append(j);adj[j].append(i)
    seen=set();result=1
    for v in range(n):
        if v in seen:continue
        queue=[v];seen.add(v)
        for u in queue:
            for w in adj[u]:
                if w not in seen:seen.add(w);queue.append(w)
        count=0
        for c in range(q):
            col={v:c};todo=[v];ok=True
            for u in todo:
                for w in adj[u]:
                    a=get(P,u,w)[col[u]]
                    if w not in col:col[w]=a;todo.append(w)
                    elif col[w]!=a:ok=False;break
                if not ok:break
            count+=ok
        result*=count
    return result
def sign_components(F):
    adj=[[] for _ in V]
    for i,j in F:adj[i].append(j);adj[j].append(i)
    col={};b=u=0
    for v in range(n):
        if v in col:continue
        col[v]=0;todo=[v];bad=False
        for w in todo:
            for x in adj[w]:
                a=col[w]^sgn[w,x]
                if x not in col:col[x]=a;todo.append(x)
                elif col[x]!=a:bad=True
        b+=not bad;u+=bad
    return b,u
rng=random.Random(371204)
checks=0; lips=0; comps=0; maxratio=0
for q in range(2,13):
    I=tuple(range(q))
    h=tuple(i^1 if (i^1)<q else i for i in range(q))
    for rep in range(30):
        if rep%3==0:
            P={e:tuple(rng.sample(range(q),q)) for e in G}
        else:
            P={e:(h if sgn[e] else I) for e in G}
            for e in rng.sample(G,rep%10):
                p=list(P[e]);a,b=rng.sample(range(q),2);p[a],p[b]=p[b],p[a];P[e]=tuple(p)
            ga=[tuple(rng.sample(range(q),q)) for _ in V]
            P={e:mul(ga[e[1]],P[e],inv(ga[e[0]])) for e in G}
        P,R,D,H=repair(P,q); checks+=1
        if D:maxratio=max(maxratio,H/D)
        for i in range(4):
            F=rng.sample(G,rng.randrange(m+1))
            p=compatible(P,F,q);r=compatible(R,F,q)
            b,u=sign_components(F)
            f=q-dist(sigma(R,2,5),I)
            assert r==q**b*f**u
            comps+=1
            assert abs(p-r)<=sum(dist(P[e],R[e]) for e in F)*q**(b+u-1)
            lips+=1
assert (checks,lips,comps)==(330,1320,1320)
print("PASS",checks,lips,comps,maxratio)
