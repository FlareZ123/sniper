from path_routing121 import *

def example(extra=0):
    n=12+4*extra
    A0=[0,1,2];A1=[3,4,5,6,7]+list(range(12,n));B0=[8,9];C0=[10,11]
    blocks=[A0+A1,B0,C0];classes=[A0,A1,B0,C0]
    E=[];B=[0]*n;c0=[0]*n
    for k,g in enumerate(classes):
        for j,v in enumerate(g):B[v]=k in (1,2);c0[v]=int((j+(k in (1,2)))%2)
        E.extend(zip(g,g[1:]))
    E.extend([(0,8),(8,10),(10,3),(3,0),(2,5),(4,1),(6,1)])
    genuine=len(E);F=set(A0+C0);c=[c0[v]^(v in F) for v in range(n)];p=[c[v]^B[v] for v in range(n)]
    d=Counter(v for e in E for v in e)
    N=n;normal_blocks=[]
    def add(u,v,b):
        nonlocal N
        E.extend([(u,N),(v,N)]);d[u]+=1;d[v]+=1;d[N]=2;normal_blocks.append(b);p.append(0);N+=1
    for k,g in enumerate(blocks):
        odds=[v for v in g if d[v]%2];assert len(odds)%2==0
        for i in range(0,len(odds),2):add(odds[i],odds[i+1],k)
        for v in g:
            if d[v]//2%2!=B[v]:add(v,v,k)
    for k,g in enumerate(blocks):
        ns=[n+j for j,b in enumerate(normal_blocks) if b==k];assert ns
        p[ns[0]]=(sum(p[v] for v in g)%2)^(k!=0)
    assert sum(p)%2==0
    assert sum(B)%2 and sum(c0)%2==0
    assert not cut_one(n,E,B,c0)
    P=prepare(n,E,p,c);M=matching_repair(P);assert M and len(M)==1 and set(E[M[0]])=={8,10}
    assert route(P) is None
    spins=route(P,M);assert spins is not None
    return n,E,B,c0,c,p,M,spins,classes,P

if __name__ == '__main__':
    for k in range(101):
        n,E,B,c0,c,p,M,s,classes,P=example(k)
        if k==0:
            print('n',n,'edges',E,'c0',c0,'B',B,'c',c,'p',p,'M',M,'s',s,'components',P['cc'],'classes',classes)
    print('101 unbounded-family cases PASS')
