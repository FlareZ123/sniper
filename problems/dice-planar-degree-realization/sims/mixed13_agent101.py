"""Exact degree-13/high critical-ray certificates; no search solver required."""
from collections import Counter
from mixed35_agent101 import Cylinder, INC, LOW
import networkx as nx

# Period rows, columns, flip bits, face codes, hub bits. For each cell,
# ordinary triangles (a,b,e),(a,c,e); flipped (a,b,c),(e,c,b).
# a=(i,j), b=(i,j+1), c=(i+1,j), e=(i+1,j+1).
EXPLICIT = {
    17:(2,4,'00000000','4211111111211114','10000100'),
    19:(3,4,'100000000000','441111141121111111131141','010010000000'),
    20:(3,6,'000111000000000000','111114411114211111211111131141111114','100000000100000000'),
}

def pattern(d):
    if d in EXPLICIT:return EXPLICIT[d]
    if d==15:
        m,n=2,4
        return m,n,'0'*(m*n),''.join('14' if i==0 else '11' for i in range(m) for j in range(n)),''.join(str(i) for i in range(m) for j in range(n))
    q=d-11
    assert d in (14,16,18)
    m=n=q;F='0'*(q*q);codes=[];hubs=[]
    for i in range(q):
        for j in range(q):
            s=(i+(2 if d==18 else 1)*j)%q;hubs.append(str(int(s==0)))
            if d==14:codes.append('21' if s==0 else '11')
            elif d==16:codes.append('12' if s==0 else '41' if s==3 else '11')
            else:codes.append('1'+{0:'2',6:'3',4:'4'}.get(s,'1'))
    return m,n,F,''.join(codes),''.join(hubs)

def faces(i,j,m,n,flip):
    v=lambda a,b:(a%m)*n+b%n
    a,b,c,e=v(i,j),v(i,j+1),v(i+1,j),v(i+1,j+1)
    return ((a,b,c),(e,c,b)) if flip else ((a,b,e),(a,c,e))

def certificate(d):
    m,n,fl,codes,hubs=pattern(d);h=m*n
    assert len(fl)==len(hubs)==h and len(codes)==2*h
    base=[6]*h;deg=[0]*h;end=[0]*h;dist=[0]*h;C=F=0
    for i in range(m):
        for j in range(n):
            k=i*n+j;f=int(fl[k]);v=lambda a,b:(a%m)*n+b%n
            if f:
                for x in (v(i,j),v(i+1,j+1)):base[x]-=1
                for x in (v(i,j+1),v(i+1,j)):base[x]+=1
            for a,T in enumerate(faces(i,j,m,n,f)):
                code=int(codes[2*k+a]);assert 1<=code<=4
                C+=LOW[code][0];F+=LOW[code][1]
                for z,w in enumerate(T):
                    deg[w]+=INC[code][z]
                    if code>=2:
                        if z==code-2:dist[w]+=1
                        else:end[w]+=1
    target=[d if x=='1' else 13 for x in hubs]
    assert [a+b for a,b in zip(base,deg)]==target,(d,base,deg,target)
    assert end==[x%2 for x in target]
    assert [2*k+2*t+e for k,t,e in zip(base,dist,end)]==target
    O=sum(x%2 for x in target);s=d-12-2*(d%2);j=hubs.count('1')
    assert h==(s+1)*j and F*2==O and C==2*h+F
    assert sum(target)==12*h+2*O
    return j,C,F

def fill(g,T,code):
    x=g.new(T)
    if code>1:
        u=T[code-2]
        for v in T:
            if v!=u:g.new((u,v,x))

def graph(d,mult,wide):
    m,n,fl,codes,hubs=pattern(d);j,C,F=certificate(d)
    M,N=m*mult,n*wide;g=Cylinder(M,N);T=[0]*(M*N)
    for i in range(M):
        for j0 in range(N):
            k=(i%m)*n+j0%n;u=i*N+j0;T[u]=d if hubs[k]=='1' else 13
            if i==M-1:continue
            f=int(fl[k]);v=lambda a,b:a*N+b%N
            if f:
                g.g.remove_edge(v(i,j0),v(i+1,j0+1));g.g.add_edge(v(i,j0+1),v(i+1,j0))
            for a,face in enumerate(faces(i,j0,M,N,f)):fill(g,face,int(codes[2*k+a]))
    for u,x in enumerate(T):
        need=x-g.g.degree(u);assert need>=0 and (need==0 or u//N in (0,M-1))
        for _ in range(need):
            v=[g.new() for _ in range(5)]
            g.g.add_edges_from((v[i],v[j]) for i in range(4) for j in range(i+1,4) if (i,j)!=(0,1))
            g.g.add_edges_from(((v[0],v[4]),(v[1],v[4]),(u,v[4])))
    assert [g.g.degree(u) for u in range(g.h)]==T
    low=Counter(g.g.degree(u) for u in g.g if u>=g.h)
    assert set(low)<={3,5} and low[3]<=C*mult*wide+10*N*d and low[5]<=F*mult*wide
    assert T.count(d)==j*mult*wide and nx.is_connected(g.g) and nx.check_planarity(g.g)[0]

if __name__=='__main__':
    for d in range(14,21):
        print(d,pattern(d)[:2],certificate(d))
        for mult in (2,3,4):
            for wide in (1,2):graph(d,mult,wide)
    print('PASS: 7 periodic critical-ray certificates; 42 literal planar cylinder graphs.')
