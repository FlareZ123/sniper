#!/usr/bin/env python3
"""Exact covariance and lattice-gadget diagnostics for the joint-count CLT."""
import sympy as sp
from fractions import Fraction


def calc(K,delta=0,rrt=False):
    states=[(k,l) for k in range(1,K+1) for l in range(k-1,-1,-1)]
    d=len(states); zero=sp.zeros(d,1)
    vecs={s:sp.eye(d)[:,i] for i,s in enumerate(states)}
    e=lambda k,l: vecs.get((k,l),zero)
    a=1 if rrt else 1+sp.Rational(delta)
    lam=1 if rrt else 2+sp.Rational(delta)
    b=lambda k: 1 if rrt else k+sp.Rational(delta)
    e1=e(1,0); e2=e(2,1)
    G=sp.zeros(d)
    for i,(k,l) in enumerate(states):
        G[:,i]=b(k)*(e(k+1,l+1)-e(k,l))+a*l*(e(k,l-1)-e(k,l))
    A=G/lam
    pi=(sp.eye(d)-A).inv()*e1
    pL=a*pi[0]/lam
    pN=1-pL
    dist=[]
    for i,(k,l) in enumerate(states):
        if k==1:continue
        p=b(k)*pi[i]/lam
        dist.append((p,e1+e(k+1,l+1)-e(k,l)))
        pN-=p
        if l:
            p=a*l*pi[i]/lam
            dist.append((p,e2+e(k,l-1)-e(k,l)))
            pL-=p
    dist.extend([(pN,e1),(pL,e2)])
    assert all(p>=0 for p,_ in dist) and sum(p for p,_ in dist)==1
    mean=sum((p*v for p,v in dist),zero)
    assert mean==pi
    Q=sum((p*v*v.T for p,v in dist),sp.zeros(d))-pi*pi.T
    # Lower triangular A, solve the Lyapunov equation entry by entry.
    S=sp.zeros(d)
    for i in range(d):
        for j in range(d):
            src=Q[i,j]+sum(A[i,h]*S[h,j] for h in range(i))+sum(S[i,h]*A[j,h] for h in range(j))
            S[i,j]=src/(1-A[i,i]-A[j,j])
    assert S==S.T and S-A*S-S*A.T==Q
    assert all(S[:j,:j].det()>0 for j in range(1,d+1))
    return states,pi,S


def gadget(K):
    # root 0 has L leaves and H high-degree reservoir children.
    L=2*K+2; H=K+1
    children={0:list(range(1,L+H+1))}
    for v in range(1,L+1):children[v]=[]
    n=L+H+1
    for v in range(L+1,L+H+1):
        children[v]=list(range(n,n+K))
        for j in children[v]: children[j]=[]
        n+=K
    states=[(k,l) for k in range(1,K+1) for l in range(k)]
    def counts(t):
        # Every parent is nonleaf, including the root's external parent.
        out={s:0 for s in states}
        for v,c in t.items():
            s=(1+len(c),sum(not t[u] for u in c))
            if s in out:out[s]+=1
        return out
    base=counts(children)
    U=L+H # designate high-degree node to delete
    for k,l in states:
        t={v:list(c) for v,c in children.items()}
        moved=list(range(1,l+1))+list(range(L+1,L+1+k-1-l))
        assert U not in moved
        t[0].remove(U);t[0].extend(t.pop(U))
        for v in moved:t[0].remove(v)
        t[0].append(n);t[n]=moved
        assert len(t)==n
        now=counts(t)
        assert all(now[s]-base[s]==int(s==(k,l)) for s in states)
    return len(states),n


if __name__=='__main__':
    states,p,S=calc(2)
    assert p==sp.Matrix([sp.Rational(2,3),sp.Rational(2,15),sp.Rational(1,30)])
    assert S[0,0]==sp.Rational(1,9) and S[1,1]==sp.Rational(49,600)
    assert S[0,1]==-sp.Rational(1,18)
    v=sp.Matrix([0,1,1])
    assert (v.T*S*v)[0]==sp.Rational(23,180)
    assert (S*v)[0]==-sp.Rational(4,45)
    print('PA K=2 covariance exact:', S)
    for K in range(1,6):
        for d in (-sp.Rational(3,4),0,sp.Rational(5,2)):
            calc(K,d)
        calc(K,rrt=True)
    print('20 exact covariance/Lyapunov/positive-definiteness cases PASS')
    ncheck=0
    for K in range(1,31):
        d,n=gadget(K);ncheck+=d
    print(ncheck,'lattice basis gadget differences PASS')
