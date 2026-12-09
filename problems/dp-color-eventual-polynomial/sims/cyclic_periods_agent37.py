"""Reproduce cyclic-complex and explicit repair diagnostics (stdlib only)."""
import random

def inv(p):
    z=[0]*len(p)
    for i,j in enumerate(p): z[j]=i
    return tuple(z)
def mul(*p):
    v=tuple(range(len(p[0])))
    for t in reversed(p): v=tuple(t[i] for i in v)
    return v
def dist(p,q): return sum(i!=j for i,j in zip(p,q))
def get(P,i,j): return P[i,j] if i<j else inv(P[j,i])

def cyclic_complex(d):
    base_paths={j:[0,2*j-1,2*j,0] for j in range(1,d)}
    nextv=2*d-1
    edges={}
    def put(a,b,s):
        assert a!=b
        s%=d
        if a>b: a,b,s=b,a,(-s)%d
        assert (a,b) not in edges or edges[a,b]==s
        edges[a,b]=s
    def sign(a,b): return edges[a,b] if a<b else (-edges[b,a])%d
    tree=[]
    for j,path in base_paths.items():
        for i in range(3): put(path[i],path[i+1],j if i==2 else 0)
        tree+=list(zip(path[:2],path[1:3]))
    faces=[]
    relations=[]
    words=[(j,1,-j-1) for j in range(1,d-1)]+[(d-1,1)]
    for word in words:
        path=[0]
        for j in word:
            p=base_paths[abs(j)]
            if j<0:p=p[::-1]
            path+=p[1:]
        assert path[-1]==path[0]
        L=len(path)-1
        b=list(range(nextv,nextv+L));c=nextv+L;nextv=c+1
        tree.extend((path[i],b[i]) for i in range(L));tree.append((b[0],c))
        accum=0
        for i in range(L):
            a,x=path[i:i+2]
            bi,bj=b[i],b[(i+1)%L]
            s=sign(a,x)
            put(a,bi,0);put(bi,x,s);put(bi,bj,s)
            put(bi,c,-accum)
            accum=(accum+s)%d
            faces += [tuple(sorted((a,x,bi))),tuple(sorted((bi,bj,x))),tuple(sorted((bi,bj,c)))]
        assert accum==0
        relations.append((word,path,b,c))
    faces=sorted(set(faces))
    assert nextv==12*d-14
    assert len(edges)==39*d-51 and len(faces)==27*d-36
    for a,b,c in faces: assert (sign(a,b)+sign(b,c)+sign(c,a))%d==0
    assert len(tree)==nextv-1
    V=[(i,) for i in range(nextv)]+sorted(edges)+faces
    ix={f:i for i,f in enumerate(V)}
    G=[]
    A=[[] for _ in V]
    for i,f in enumerate(V):
        for j,g in enumerate(V):
            if len(f)<len(g) and set(f)<set(g):
                G.append((i,j));A[i].append(j);A[j].append(i)
    E={(i,j):(sign(V[i][0],V[j][0]) if V[i][0]!=V[j][0] else 0) for i,j in G}
    assert len(V)==78*d-101 and len(G)==240*d-318
    T=[(i,j,k) for i,j in G for k in A[i] if j<k and (j,k) in E]
    assert len(T)==162*d-216
    assert all((E[i,j]+E[j,k]-E[i,k])%d==0 for i,j,k in T)
    for j,path in base_paths.items():
        cy=[]
        for a,b in zip(path,path[1:]):cy.extend((ix[(a,)],ix[tuple(sorted((a,b)))]))
        assert len(set(cy))==6
        s=0
        for i,k in zip(cy,cy[1:]+cy[:1]):s+=E[i,k] if i<k else -E[k,i]
        assert s%d==j
    return nextv,edges,faces,tree,relations,V,G,T,E,ix

def cyclic_repair(d,K,P,q):
    N,edges,faces,tree,relations,V,G,T,E,ix=K
    I=tuple(range(q))
    def ss(P,a,b):
        i,j,e=ix[(a,)],ix[(b,)],ix[tuple(sorted((a,b)))]
        return mul(get(P,e,j),get(P,i,e))
    def dtri(P):
        return sum(dist(mul(get(P,k,i),get(P,j,k),get(P,i,j)),I) for i,j,k in T)
    D=dtri(P)
    gauge={0:I}
    for a,b in tree:
        assert a in gauge and b not in gauge
        gauge[b]=mul(gauge[a],inv(ss(P,a,b)))
    P={(i,j):mul(gauge.get(j,I),P[i,j],inv(gauge.get(i,I))) for i,j in G}
    t=ss(P,2,0)
    td=I
    for _ in range(d):td=mul(t,td)
    h=tuple(t[i] if td[i]==i else i for i in range(q))
    power=[I]
    for _ in range(d):power.append(mul(h,power[-1]))
    assert power[-1]==I
    R={}
    for i,j in G:
        a,b=V[i],V[j]
        if len(a)==1:
            if a[0]==b[0]:R[i,j]=P[i,j]
            else:R[i,j]=mul(P[ix[(b[0],)],j],power[E[i,j]])
        else:
            c=ix[(a[0],)]
            R[i,j]=mul(R[c,j],inv(R[c,i]))
    assert dtri(R)==0
    H=sum(dist(P[e],R[e]) for e in G)
    assert H<=len(G)*(18*d+22)*D
    for (a,b),s in edges.items():assert ss(R,a,b)==power[s]
    return D,H

if __name__=="__main__":
    for d in range(2,13):cyclic_complex(d)
    rng=random.Random(712205)
    nc=0;maxratio=0
    for d in range(2,9):
        K=cyclic_complex(d);N,edges,faces,tree,relations,V,G,T,E,ix=K
        for q in (2,3,5,8,11):
            I=tuple(range(q))
            h=tuple((i//d)*d+(i+1)%d if i<q-q%d else i for i in range(q))
            power=[I]
            for _ in range(d):power.append(mul(h,power[-1]))
            assert power[-1]==I
            for rep in range(4):
                if rep==0:P={e:tuple(rng.sample(range(q),q)) for e in G}
                else:
                    P={e:power[E[e]] for e in G}
                    for e in rng.sample(G,rep):
                        p=list(P[e]);a,b=rng.sample(range(q),2);p[a],p[b]=p[b],p[a];P[e]=tuple(p)
                    ga=[tuple(rng.sample(range(q),q)) for _ in V]
                    P={e:mul(ga[e[1]],P[e],inv(ga[e[0]])) for e in G}
                D,H=cyclic_repair(d,K,P,q);nc+=1
                if D:maxratio=max(maxratio,H/D)
    print("PASS",nc,"repair checks; max H/D",maxratio)
