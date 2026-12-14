#!/usr/bin/env python3
"""Exact replay of the density-sharpness construction; clique arcs certified by positions."""
from collections import defaultdict

def construct(spec,g):
    R=max(r for k,r in spec)
    assert all(k>=1 and r>=4 for k,r in spec) and g>=1
    W=[]; E=[]; components=[]
    for z,(k,r) in enumerate(spec):
        L={i:('L',z,i) for i in range(1,k+1)}
        H={i:[('H',z,i,j) for j in range(1,g+1)] for i in range(1,k+1)}
        C={i:('C',z,i) for i in range(1,k)}
        N=k*(g+2)-1
        components.append((k,r,N,L,H,C))
        for i in range(1,k+1):
            E.extend((L[i],h) for h in H[i])
            if i<k:E.extend([(L[i],C[i]),(L[i+1],C[i])])
    B0=2+sum(range(3,R+1))
    earlymax=sum(r*r*(g+2) for _,r in spec)
    t=B0+earlymax+R*(R+1)*(g+2)
    B=[('B',i) for i in range(1,t+1)]
    c=('c',); U={j:('u',j) for j in range(3,R+1)}
    W=[c]+B+[c]
    E.extend((c,b) for b in B)
    prev=c
    for j in range(3,R+1):
        W.extend([U[j]]*j); E.append((prev,U[j])); prev=U[j]
    A=len(W)
    def stages(comp,lo,hi):
        k,r,N,L,H,C=comp
        for d in range(lo,hi+1):
            for i in range(min(k,d),max(1,d-r+1)-1,-1):
                W.extend([L[i]]+H[i])
                if i>1:W.append(C[i-1])
    for comp in components:
        k,r,N,L,H,C=comp
        E.append((U[r],L[1]))
        stages(comp,1,r)
    E0=len(W)-A
    a=sum((r-4)*N+2*k for k,r,N,*_ in components)
    clique=[('A',i) for i in range(a)]
    W.extend(clique)
    E.append((c,clique[0]))
    for comp in components:
        k,r,N,L,H,C=comp
        stages(comp,r+1,k+r-1)
    for comp in reversed(components):
        k,r,N,L,H,C=comp
        for i in range(k,0,-1):
            W.append(L[i])
            for h in H[i]+([C[i]] if i<k else []):W.extend([h,h])
    W.extend(clique[::-1]); W.extend(B+B[::-1])
    N=sum(k*(g+2)-1 for k,r in spec)
    k=sum(k for k,r in spec)
    assert len(set(W))==N+a+t+R-1
    assert len(W)==3*(2*N-k+a)+3*t+B0
    assert R*(A+earlymax)<=len(W)
    return W,E,(t,A,E0,R,a)

def defect(pos,m,a,b):
    # Edge turns contribute H; gaps contribute their constant suffix maximum.
    X,Y=pos[a],pos[b]
    es=sorted([(i,-1) for i in X]+[(i,0 if i==Y[-1] else 1) for i in Y])
    h=0;hs=[]
    for i,w in es:
        h+=w;hs.append((i,h))
    last=m+1;j=-10**9;ans=0
    for i,h in reversed(hs):
        j=max(j,h)
        ans+=(last-i-1)*j+h
        last=i
    ans+=(last-1)*max(0,j)
    return ans

if __name__=='__main__':
    for spec,g in [([(20,4)],20), ([(30,5)],20),
                   ([(25,4),(25,5)],20), ([(60,6)],20), ([(100,8)],10)]:
        W,E,p=construct(spec,g); m=len(W); pos=defaultdict(list)
        for i,x in enumerate(W,1):pos[x].append(i)
        t,A,E0,R,a=p
        # Reverse clique tail ordering and x_i<=y_i imply all clique arcs.
        for i in range(a):
            x,y=pos[('A',i)]
            assert x==A+E0+i+1 and m+1-y==2*t+i+1
            assert x<=m+1-y
        best=max(defect(pos,m,x,y) for x,y in E for x,y in [(x,y),(y,x)])
        assert best<=0
        print(spec,g,'n',len(pos),'m',m,'clique',a,'max_nonclique_defect',best)
