#!/usr/bin/env python3
"""Independent exact checks; analytic proof establishes all m."""
from collections import defaultdict, deque
from itertools import combinations

def graph_from_faces(faces):
    E={tuple(sorted(e)) for f in faces for e in combinations(f,2)}
    V=sorted(set(v for f in faces for v in f)); d={v:i for i,v in enumerate(V)}
    return len(V),{tuple(sorted(d[v] for v in e)) for e in E}

def graph_info(n,E):
    N=[set() for _ in range(n)]
    for a,b in E:
        assert 0<=a<b<n
        N[a].add(b);N[b].add(a)
    for a,b in combinations(range(n),2):
        if b not in N[a]:
            assert all(y in N[x] for x,y in combinations(N[a]&N[b],2)),(a,b)
    T={tuple(sorted((a,b,c))) for a,b in E for c in N[a]&N[b]}
    for a,b,c in T:
        assert not N[a]&N[b]&N[c]
    return N,T

def boundary(f):
    return [(tuple(sorted((a,b))),1 if a<b else -1) for a,b in zip(f,f[1:]+f[:1])]

def signed_test(n,E,T,expected_boundary):
    N,actual=graph_info(n,E)
    assert actual=={tuple(sorted(f)) for f in T}
    assert len(actual)==len(T)
    edge_faces=defaultdict(list)
    for i,f in enumerate(T):
        for e,s in boundary(f):edge_faces[e].append((i,s))
    assert set(edge_faces)==E
    A=[[] for _ in T]
    for e,inc in edge_faces.items():
        if e in expected_boundary:
            assert sum(s for _,s in inc)==expected_boundary[e]
            assert len(inc)==abs(expected_boundary[e])
        else:
            assert len(inc)==2
            (i,s),(j,t)=inc
            A[i].append((j,-s*t));A[j].append((i,-s*t))
    sign={0:1};q=deque([0]);contradictions=0
    while q:
        i=q.popleft()
        for j,s in A[i]:
            if j in sign:contradictions+=sign[j]!=sign[i]*s
            else:sign[j]=sign[i]*s;q.append(j)
    assert len(sign)==len(T)
    return contradictions, N

def klein():
    V=[(u,v) for v in range(5) for u in range(10) if (u-v)%2==0]
    I={p:i for i,p in enumerate(V)}
    def rep(u,v):
        q,r=divmod(v,5)
        return (((1-u) if q%2 else u)%10,r)
    E={tuple(sorted((i,I[rep(u+du,v+dv)]))) for i,(u,v) in enumerate(V)
        for du,dv in [(2,0),(-2,0),(1,1),(1,-1),(-1,1),(-1,-1)]}
    _,T=graph_info(25,E)
    c,N=signed_test(25,E,sorted(T),{})
    assert (len(E),len(T))==(75,50) and c>0 and all(len(x)==6 for x in N)
    print('Klein:',25,len(E),len(T),'signed contradictions',c)

def rp2():
    F=[(5,i,(i+1)%5) for i in range(5)]+[((i+1)%5,i,(i+3)%5) for i in range(5)]
    midpoint={e:i+6 for i,e in enumerate(combinations(range(6),2))}
    mid=lambda a,b:midpoint[tuple(sorted((a,b)))]
    T=[]
    for a,b,c in F:
        x,y,z=mid(a,b),mid(b,c),mid(c,a)
        T.extend([(a,x,z),(b,y,x),(c,z,y),(x,y,z)])
    n,E=graph_from_faces(T)
    c,N=signed_test(n,E,T,{})
    assert (n,len(E),len(T))==(21,60,40) and c>0
    assert sorted(map(len,N))==[5]*6+[6]*15
    print('RP2:',n,len(E),len(T),'signed contradictions',c)

def disk(m):
    L=5*m; B=lambda i:i%5; A=lambda i:5+i%L; C=lambda i:5+L+i%L; O=5+2*L
    T=[]
    for i in range(L):
        T.extend([(B(i),B(i+1),A(i)),(A(i),B(i+1),A(i+1)),
                  (A(i),A(i+1),C(i)),(C(i),A(i+1),C(i+1)),
                  (C(i),C(i+1),O)])
    n,E=graph_from_faces(T)
    expected={tuple(sorted((B(i),B(i+1)))):m*(1 if B(i)<B(i+1) else -1) for i in range(5)}
    c,N=signed_test(n,E,T,expected)
    assert c==0 and (n,len(E),len(T))==(10*m+6,35*m+5,25*m)
    return n,len(E),len(T)

if __name__=='__main__':
    klein();rp2()
    for m in range(2,31):
        print('degree',m,':',disk(m))
    print('PASS: 31 exact graph / signed top-boundary checks')
