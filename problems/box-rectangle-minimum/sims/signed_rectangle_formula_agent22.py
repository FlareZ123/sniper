from collections import Counter
from itertools import combinations
from math import comb

def pairs(n): return list(combinations(range(n),2))
def add(C,T,w):
    T=tuple(sorted(T));C[T]+=w
    if not C[T]:del C[T]
def edge_sum(C,n):
    E=Counter({e:0 for e in pairs(n)})
    for B,w in C.items():
        for e in combinations(B,2):E[e]+=w
    return E

def degrees(E,n):
    d=[0]*n
    for (i,j),w in E.items():d[i]+=w;d[j]+=w
    return d

def edge_vector(d):
    n=len(d);assert n>=3 and sum(d)%2==0
    E=Counter({e:0 for e in pairs(n)})
    for i in range(1,n):E[0,i]=d[i]
    t=(d[0]-sum(d[1:]))//2
    E[0,1]+=t;E[0,2]+=t;E[1,2]-=t
    assert degrees(E,n)==d
    return E

def clique_lattice(E,n,m):
    assert 2<=m<=n-2
    D=degrees(E,n);assert all(x%(m-1)==0 for x in D)
    d=[x//(m-1) for x in D];assert sum(d)%m==0
    C=Counter();base=tuple(range(m));t=sum(d)//m;add(C,base,t)
    rem=[d[i]-t*(i<m) for i in range(n)]
    for i in range(1,n):
        if rem[i]:
            H=[j for j in range(n) if j not in (0,i)][:m-1]
            add(C,H+[i],rem[i]);add(C,H+[0],-rem[i])
    W=edge_sum(C,n);R=Counter({e:E[e]-W[e] for e in pairs(n)})
    assert degrees(R,n)==[0]*n
    def switch(a,b,c,d,t):
        if not t:return
        H=[j for j in range(n) if j not in (a,b,c,d)][:m-2]
        for i,j,w in ((a,b,t),(c,d,t),(a,c,-t),(b,d,-t)):
            add(C,H+[i,j],w);R[tuple(sorted((i,j)))]-=w
    for i,j in combinations(range(2,n),2):switch(i,j,0,1,R[i,j])
    for i in range(3,n):switch(0,i,2,1,R[0,i])
    assert not any(R.values()) and edge_sum(C,n)==E
    return C

def signed_columns(a,b,x,y,p):
    m=a//2;E=pairs(a);P=set(range(a))
    assert sum(x.values())+sum(y.values())==b*(comb(m,2)+comb(a-m,2))
    assert all(x[i,j]-y[i,j]==p[i]+p[j]-b for i,j in E)
    if a%2==0:
        assert degrees(x,a)==[(m-1)*v for v in p] and sum(p)==m*b
        C=clique_lattice(x,a,m)
    elif a==3:
        C=Counter()
        for (i,j) in E:
            add(C,[i,j],x[i,j]);add(C,P-{i,j},y[i,j])
    else:
        t=(m+1)*b-sum(p)
        dx,dy=degrees(x,a),degrees(y,a)
        px=[m*p[i]-dx[i] for i in range(a)]
        py=[m*(b-p[i])-dy[i] for i in range(a)]
        assert sum(px)==m*t and sum(py)==m*(b-t)
        Z=Counter({(i,j):x[i,j]-(b-t)+py[i]+py[j] for i,j in E})
        X=edge_vector([(m-1)*v for v in px]);Y=Counter({e:Z[e]-X[e] for e in E})
        assert degrees(Y,a)==[(m-1)*v for v in py]
        C=clique_lattice(X,a,m)
        for B,w in clique_lattice(Y,a,m).items():add(C,P-set(B),w)
    assert sum(C.values())==b
    X,Y=Counter({e:0 for e in E}),Counter({e:0 for e in E})
    for B,w in C.items():
        assert len(B) in (m,a-m)
        for e in combinations(B,2):X[e]+=w
        for e in combinations(sorted(P-set(B)),2):Y[e]+=w
    assert X==x and Y==y
    return C

def regular(n,d,extra=False):
    assert 0<=d<n and (n*d)%2==extra
    E=set()
    if extra:
        assert n%2==d%2==1 and d+1<n
        for u in range(n):
            for k in range(1,(d-1)//2+1):E.add(tuple(sorted((u,(u+k)%n))))
        c=[i*((n-1)//2)%n for i in range(n)]
        E.add(tuple(sorted((c[0],c[1]))));E.add(tuple(sorted((c[0],c[-1]))))
        for j in range(2,n-1,2):E.add(tuple(sorted((c[j],c[j+1]))))
    else:
        for u in range(n):
            for k in range(1,d//2+1):E.add(tuple(sorted((u,(u+k)%n))))
        if d%2:
            assert n%2==0
            E.update((u,u+n//2) for u in range(n//2))
    assert degrees({e:1 for e in E},n)==[d+extra]+[d]*(n-1)
    return E

def target(a,b):
    m=a//2;k=comb(m,2)+comb(a-m,2);S=a*(a-1);q,R=divmod(b*k,S);E=pairs(a)
    x,y=Counter(),Counter();gap=0
    if b%2==0:
        p=[b//2]*a
        if a%2==0:H=regular(a,(m-1)*b//2-(a-1)*q)
        else:H=set(E[:R//2])
        for e in E:x[e]=y[e]=q+(e in H)
    else:
        p=[b//2+(i<m) for i in range(a)]
        if a%2==0:
            h=(m-1)*(b-1)//2-(a-1)*q
            assert R==k+2*m*h
            d=max(0,-h,h-m);extra=(m*d)%2
            H=regular(m,d,bool(extra)) if d else set()
            gap=m*d+extra
            for i,j in E:
                if i<m<=j:
                    if h<0:z=int(extra and i==0 and j==m)
                    elif h>m:z=1-int(extra and i==0 and j==m)
                    else:z=int((j-m-i)%m<h)
                    x[i,j]=y[i,j]=q+z
                elif j<m:
                    z=(i,j) in H
                    x[i,j]=q+1+(int(z) if h>m else -int(z));y[i,j]=x[i,j]-1
                else:
                    z=(i-m,j-m) in H
                    x[i,j]=q+(int(z) if h>m else -int(z));y[i,j]=x[i,j]+1
        else:
            high=R>S-k;U=S-R if high else R
            H=[e for e in E if (e[0]<m)==(e[1]<m)]
            cross=[e for e in E if e[0]<m<=e[1]]
            assert len(H)==k and (U-k)%2==0
            bad=set(H[:max(0,(k-U)//2)])
            good=set(cross[:max(0,(U-k)//2)])
            gap=max(0,(k-U)//2)
            for i,j in E:
                if i<m<=j:z=w=int((i,j) in good)
                elif j<m:z=1-int((i,j) in bad);w=z-1
                else:z=-int((i,j) in bad);w=z+1
                if high:z,w=1-w,1-z
                x[i,j]=q+z;y[i,j]=q+w
    assert sum(x.values())+sum(y.values())==b*k
    assert all(x[i,j]-y[i,j]==p[i]+p[j]-b for i,j in E)
    value=sum(v*(v-1)//2 for v in list(x.values())+list(y.values()))
    assert value==S*q*(q-1)//2+R*q+gap,(a,b,q,R,gap,value)
    return x,y,p,value,gap

if __name__=='__main__':
    count=0
    for a in range(3,31):
        L=2*(a-(a%2==0))
        for b in range(L,2*L):
            x,y,p,rho,gap=target(a,b);C=signed_columns(a,b,x,y,p);count+=1
            if b==L:assert gap==0
    print('PASS',count,'signed optimal target vectors across full periods, a=3..30')
    for a in range(3,26):
        x,y,p,r,g=target(a,a);C=signed_columns(a,a,x,y,p)
        print(a,r,g,'negative multiplicity',max(0,-min(C.values(),default=0)))
