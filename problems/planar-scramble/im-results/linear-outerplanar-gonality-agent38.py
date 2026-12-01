#!/usr/bin/env python3
"""Exact finite sanity replay for the linear gonality proof (stdlib only)."""
from fractions import Fraction as Q
from itertools import product
import random, math


def solve(A,b):
    n=len(b)
    M=[list(map(Q,row))+[Q(rhs)] for row,rhs in zip(A,b)]
    for k in range(n):
        i=next(i for i in range(k,n) if M[i][k]); M[k],M[i]=M[i],M[k]
        v=M[k][k]; M[k]=[x/v for x in M[k]]
        for i in range(n):
            if i!=k and M[i][k]:
                v=M[i][k]; M[i]=[x-v*y for x,y in zip(M[i],M[k])]
    return [r[-1] for r in M]


def edge(u,v): return tuple(sorted((u,v)))


def square(j): return {(i,i+k) for i in range(j) for k in (1,2) if i+k<j}


def graph(types):
    m=len(types); n=3*m+2
    E={(0,1)}; faces=[]; layers=[[0]]; strips=[]
    for i,j in enumerate(types):
        a,b,c=1+3*i,2+3*i,3+3*i
        for tri in [(c-3,a,b),(a,b,c),(a,c,a+3)]:
            faces.append((i,tri)); E.update(edge(tri[k],tri[(k+1)%3]) for k in range(3))
        p=[c,b]+list(range(n,n+j-2)); n+=j-2; strips.append(p)
        for k in range(j-2):
            tri=p[k:k+3]; faces.append((i,tuple(tri))); E.update(edge(tri[t],tri[(t+1)%3]) for t in range(3))
        layers.append([a,b,c]+p[2:])
    layers.append([3*m+1]); A=[[] for _ in range(n)]
    for u,v in E: A[u].append(v); A[v].append(u)
    assert len(E)==2*n-3 and len(faces)==n-2
    assert max(map(len,A))<=5 and 4*m+2<=n<=5*m+2
    layer_of={u:i-1 for i,L in enumerate(layers) for u in L}
    assert len(layer_of)==n and all(abs(layer_of[u]-layer_of[v])<=1 for u,v in E)
    for i in range(m-1):
        a,b,c=1+3*i,2+3*i,3+3*i
        cross={e for e in E if {layer_of[v] for v in e}=={i,i+1}}
        assert cross=={edge(a,a+3),edge(c,a+3),edge(c,b+3)}
    # Verify dual adjacency and orientation (the graph is a triangle-attachment tree).
    F=[tri for _,tri in faces]; dual=[[] for _ in F]
    face_edges={}
    for t,tri in enumerate(F):
        for k in range(3):
            u,v=tri[k],tri[(k+1)%3]; e=edge(u,v)
            if e in face_edges:
                s=face_edges[e][-1]; dual[t].append(s); dual[s].append(t)
            face_edges.setdefault(e,[]).append(t)
    assert all(1<=len(ts)<=2 for ts in face_edges.values())
    assert sum(map(len,dual))==2*(len(F)-1)
    assert all(len(N)<=3 and (len(N)<3 or any(len(dual[v])<=2 for v in N)) for N in dual)
    assert all(abs(faces[t][0]-faces[s][0])<=1 for t,N in enumerate(dual) for s in N)
    return E,A,faces,dual,layers,strips


def lap(A,f): return [sum(f[v]-f[w] for w in N) for v,N in enumerate(A)]


def fluxes(layers,sigma):
    F={-2:0}; q=0
    for i,L in enumerate(layers): q+=sum(sigma[v] for v in L); F[i-1]=q
    assert q==0
    return F


def state(f,F,i): return f[1+3*(i-1)]-f[3+3*(i-1)],f[1+3*i]-f[3+3*(i-1)],F[i-1]


def transfer(x,y,F,j,sig):
    # sig: A,B,C,strip interior in order; local strip vertices are C,B,x2,x3.
    b=x-2*y-F; K=sig[1]+5*y-2*x+2*F
    E=square(j); A=[[] for _ in range(j)]
    for u,v in E: A[u].append(v); A[v].append(u)
    rows=[1]+list(range(2,j)); cols=[0]+list(range(2,j))
    rhs=[K]+list(sig[3:])
    rhs=[v+(b if 1 in A[i] else 0)-(len(A[i])*b if i==1 else 0) for i,v in zip(rows,rhs)]
    z=solve([[len(A[i]) if i==k else -int(k in A[i]) for k in cols] for i in rows],rhs)
    c=z[0]; a_next=5*y-b-c-x-sig[0]
    return y-c,a_next-c,F+sum(sig)


def clean(x,y,F,j):
    r=Q(2,3) if j==3 else Q(5,8)
    K=5*y-2*x+2*F
    return 3*y-x+F+r*K,11*y-4*x+3*F+2*r*K,F


def test_transfer():
    rng=random.Random(3815); count=0
    for m in range(4,20):
        for _ in range(20):
            ts=[rng.choice([3,4]) for _ in range(m)]
            E,A,faces,dual,layers,strips=graph(ts)
            f=[rng.randint(-30,30) for _ in A]; sigma=lap(A,f); F=fluxes(layers,sigma)
            for i in range(1,m-1):
                x,y,q=state(f,F,i)
                sig=[sigma[v] for v in layers[i+1]]
                assert transfer(x,y,q,ts[i],sig)==state(f,F,i+1)
                assert transfer(x,y,q,ts[i],[0]*len(sig))==clean(x,y,q,ts[i]); count+=1
    return count


def test_clean():
    rng=random.Random(3816); count=0
    for _ in range(1000):
        F=rng.choice([i for i in range(-20,21) if i]); x,y=rng.randint(-30,30),rng.randint(-30,30)
        j,k=rng.choice([3,4]),rng.choice([3,4]); r=Q(2,3) if k==3 else Q(5,8)
        x1,y1,_=clean(x,y,F,j); x2,y2,_=clean(x1,y1,F,k)
        Ks=[5*b-2*a+2*F for a,b in [(x,y),(x1,y1),(x2,y2)]]
        assert Ks[2]==(10+8*r)*Ks[1]-Ks[0]-4*F
        assert max(map(abs,Ks))>=Q(abs(F),5)
        # Difference between two types, followed by 12 identical random types.
        t=next(i for i,k0 in enumerate(Ks) if abs(k0)>=Q(abs(F),5))
        a,b=[(x,y),(x1,y1),(x2,y2)][t]
        u,v,_=clean(a,b,F,3); U,V,_=clean(a,b,F,4)
        assert abs(v-V)>=Q(abs(F),60)
        for _ in range(12):
            j=rng.choice([3,4]); old=abs(v-V)
            u,v,_=clean(u,v,F,j); U,V,_=clean(U,V,F,j)
            assert abs(v-V)>=5*old
        assert abs(v-V)>60000*abs(F); count+=1
    return count


def test_localization():
    rng=random.Random(3817); count=0; face_checks=0
    # Solve exact bounded-divergence electrical problems on mixed motifs and
    # independently reconstruct the flow from a backbone tree and face cycles.
    for m in range(3,13):
        for _ in range(5):
            E,A,faces,dual,layers,strips=graph([rng.choice([3,4]) for _ in range(m)])
            n=len(A); sigma=[0]*n
            perm=list(range(n)); rng.shuffle(perm)
            for v,w in zip(perm[::2],perm[1::2]):
                a=rng.randint(-5,5); sigma[v]=a; sigma[w]=-a
            f=[Q(0)]+solve([[len(A[v]) if v==w else -int(w in A[v]) for w in range(1,n)] for v in range(1,n)],sigma[1:])
            assert lap(A,f)==sigma
            F=fluxes(layers,sigma)
            # Backbone and internal star/path tree.
            T={edge(0,1)}|{edge(1+3*i,1+3*(i+1)) for i in range(m)}
            for i,L in enumerate(layers[1:-1]):
                a,b,c=L[:3]; T|={edge(a,b),edge(a,c)}
                for v in L[3:]: T.add(edge(b,v)) # B connected to both extra vertices
            assert T<=E and len(T)==n-1
            TA=[[] for _ in A]
            for u,v in T: TA[u].append(v); TA[v].append(u)
            parent={0:-1}; order=[0]
            for v in order:
                for w in TA[v]:
                    if w not in parent: parent[w]=v; order.append(w)
            assert len(order)==n
            mass=sigma[:]; I0={e:Q(0) for e in E}
            for v in reversed(order[1:]):
                p=parent[v]; I0[edge(v,p)]=mass[v] if v<p else -mass[v]; mass[p]+=mass[v]
            # Orient faces coherently by BFS on dual; c_t dictionary entries.
            Cs=[]
            for _,tri in faces:
                Cs.append({edge(tri[k],tri[(k+1)%3]):1 if tri[k]<tri[(k+1)%3] else -1 for k in range(3)})
            signs={0:1}; todo=[0]
            for t in todo:
                for s in dual[t]:
                    if s not in signs:
                        e=next(iter(set(Cs[t])&set(Cs[s]))); signs[s]=-signs[t]*Cs[t][e]*Cs[s][e]; todo.append(s)
            assert len(todo)==len(faces)
            Cs=[{e:v*signs[t] for e,v in C.items()} for t,C in enumerate(Cs)]
            h=[sum(v*I0[e] for e,v in C.items()) for C in Cs]
            u=solve([[3 if t==s else -int(s in dual[t]) for s in range(len(faces))] for t in range(len(faces))],[-x for x in h])
            I=I0.copy()
            for k,C in enumerate(Cs):
                for e,v in C.items(): I[e]+=u[k]*v
            assert all(I[(v,w)]==f[v]-f[w] for v,w in E); face_checks+=1
            for i in range(1,m):
                x,y,F0=state(f,F,i)
                assert max(abs(x),abs(y))<=5000*(abs(F0)+5); count+=1
    return count,face_checks


def test_entropy():
    c=Q(1,10000); a=float(c)
    h=2*a*math.log(math.e*(1+2*a)/(2*a))+2*a*math.log(math.e*(10+2*a)/(2*a))+a*math.log(48*60001**2)
    assert h<0.008<math.log(2)/32
    assert (1-c)/30-3*c>Q(1,32)
    assert Q(5**12,60)>60000
    return h,math.log(2)/32


if __name__=='__main__':
    graphs=0
    for m in range(1,9):
        for ts in product([3,4],repeat=m): graph(ts); graphs+=1
    print('graph and dual checks:',graphs)
    print('exact dirty/clean transfer checks:',test_transfer())
    print('exact clean recurrence and cone checks:',test_clean())
    print('localization states and exact face decompositions:',test_localization())
    print('entropy upper exponent and rejection exponent:',test_entropy())


def ladder(types):
    m=len(types); n=2*(m+1); E={edge(2*i,2*i+1) for i in range(m+1)}; F=[]; L=[]
    for i,a in enumerate(types):
        t,b=2*i,2*i+1; T,B=t+2,b+2
        E.add(edge(b,B))
        if a==1: E.add(edge(t,T)); tri=[t,T,B,b]; layer=[t,b]
        else:
            u=n; n+=1; E.update([edge(t,u),edge(u,T)]); tri=[t,u,T,B,b]; layer=[t,b,u]
        F.append((i,tuple(tri))); L.append(layer)
    L.append([2*m,2*m+1]); A=[[] for _ in range(n)]
    for u,v in E: A[u].append(v); A[v].append(u)
    assert max(map(len,A))<=3 and len(E)-n+1==m
    assert 2*m+2<=n<=3*m+2
    dual=[[j for j in (i-1,i+1) if 0<=j<m] for i in range(m)]
    return E,A,F,dual,L


def ladder_flux(L,sig):
    F={-1:0}; q=0
    for i,ls in enumerate(L): q+=sum(sig[v] for v in ls); F[i]=q
    assert q==0; return F


def ladder_state(f,F,L,i):
    return f[2*i]-f[2*i+1],f[L[i-1][-1] if len(L[i-1])==3 else L[i-1][0]]-f[2*i],F[i-1]


def ladder_transfer(delta,p,F,a,sig):
    h=p-delta+sig[0]; p1=h+(sig[2] if a==2 else 0)
    q=F-p+delta+sig[1]; delta1=delta-h-(p1 if a==2 else 0)+q
    return delta1,p1,p1+q


def test_ladder():
    rng=random.Random(3818); count=0; graphs=0; cone=0
    for m in range(1,9):
        for ts in product([1,2],repeat=m): ladder(ts); graphs+=1
    for m in range(2,30):
        for _ in range(30):
            ts=[rng.choice([1,2]) for _ in range(m)]; E,A,faces,dual,L=ladder(ts)
            f=[rng.randint(-30,30) for _ in A]; sigma=lap(A,f); F=ladder_flux(L,sigma)
            for i in range(1,m):
                d,p,q=ladder_state(f,F,L,i)
                assert ladder_transfer(d,p,q,ts[i],[sigma[v] for v in L[i]])==ladder_state(f,F,L,i+1)
                count+=1
    for _ in range(1000):
        d,p=rng.randint(-30,30),rng.randint(-30,30); F=rng.choice([i for i in range(-20,21) if i])
        a,b=rng.choice([1,2]),rng.choice([1,2]); states=[(d,p,F)]
        for j in (a,b): states.append(ladder_transfer(*states[-1],j,[0]* (j+1)))
        ps=[q-v for v,q,_ in states]
        assert ps[2]==(b+3)*ps[1]-ps[0]-F
        assert max(map(abs,ps))>=Q(abs(F),7)
        idx=next(i for i,p0 in enumerate(ps) if abs(p0)>=Q(abs(F),7))
        S=ladder_transfer(*states[idx],1,[0,0]); T=ladder_transfer(*states[idx],2,[0,0,0])
        assert abs(S[0]-T[0])>=Q(abs(F),7)
        for _ in range(10):
            j=rng.choice([1,2]); old=abs(S[0]-T[0]); S=ladder_transfer(*S,j,[0]*(j+1)); T=ladder_transfer(*T,j,[0]*(j+1))
            assert abs(S[0]-T[0])>=3*old
        assert abs(S[0]-T[0])>800*abs(F); cone+=1
    # Rational bounded-divergence Laplacian and localization check.
    loc=0
    for m in range(3,14):
        for _ in range(6):
            E,A,faces,dual,L=ladder([rng.choice([1,2]) for _ in range(m)]); n=len(A)
            sigma=[0]*n; perm=list(range(n)); rng.shuffle(perm)
            for v,w in zip(perm[::2],perm[1::2]): a=rng.randint(-3,3); sigma[v]=a; sigma[w]=-a
            f=[Q(0)]+solve([[len(A[v]) if v==w else -int(w in A[v]) for w in range(1,n)] for v in range(1,n)],sigma[1:]); assert lap(A,f)==sigma
            F=ladder_flux(L,sigma)
            for i in range(1,m+1):
                delta,p,q=ladder_state(f,F,L,i); assert max(abs(delta),abs(p))<=200*(abs(q)+1); loc+=1
    c=Q(1,10000); a=float(c)
    h=2*a*math.log(math.e*(1+2*a)/(2*a))+2*a*math.log(math.e*(6+2*a)/(2*a))+a*math.log(48*801**2)
    assert h<0.006<math.log(2)/28 and (1-c)/26-3*c>Q(1,28)
    return graphs,count,cone,loc,h,math.log(2)/28


if __name__=='__main__': print('subcubic graph, transfer, cone, localization, entropy checks:',test_ladder())
