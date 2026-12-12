#!/usr/bin/env python3
"""Finite forbidden-gap cluster pressure, exact affine envelopes of chain masses."""
from pressure import automaton_dict,cert
from h54_joint import Q,SCALE,XS,comb
from collections import Counter,defaultdict
from functools import lru_cache
from math import floor,ceil,gcd,lcm
from itertools import product
import random

@lru_cache(None)
def endpoint(w):
    return len(w)-len(w.lstrip('a')),len(w)-len(w.rstrip('a'))

@lru_cache(None)
def graph(d,L,k=0):
    P=tuple((l,r)for l in range(d+1)for r in range(d+1-l));I={p:i for i,p in enumerate(P)}
    G=tuple(tuple(j for j,(l,r)in enumerate(P)if p[1]+l>L and (not k or p[1]+l<k))for p in P)
    H=tuple(tuple(i for i,E in enumerate(G)if j in E)for j in range(len(P)))
    return P,I,G,H

def polyadd(ps,n):
    v=[0]*n
    for p in ps:
        for i,x in enumerate(p):v[i]+=x
    return v

def mul1(p,a,b):
    v=[0]*(len(p)+1)
    for i,x in enumerate(p):v[i]+=a*x;v[i+1]+=b*x
    return v

def conv(p,q):
    v=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):v[i+j]+=a*b
    return v

def chains(d,L,F,U,D,k=0):
    """D_q(F+O) constant and exact affine upper/lower derivatives, O<=U.
    F,U integer scaled by D. Returns q>=1 up to maximal possible chain.
    """
    P,I,G,H=graph(d,L,k);N=len(P);qmax=d//(L+1-d);assert L>=d
    # pre[s][v] is the path polynomial of s vertices BEFORE a vertex v.
    # suf[s][v] is the path polynomial of s vertices AFTER a vertex v.
    pre=[[[1]for v in P]];suf=[[[1]for v in P]]
    for s in range(1,qmax+1):
        a=[mul1(pre[-1][v],F[v],U[v])for v in range(N)]
        b=[mul1(suf[-1][v],F[v],U[v])for v in range(N)]
        pre.append([polyadd((a[i]for i in H[v]),s+1)for v in range(N)])
        suf.append([polyadd((b[i]for i in G[v]),s+1)for v in range(N)])
    out=[]
    for q in range(1,qmax+1):
        C=Q(sum(F[v]*pre[q][v][0]for v in range(N)),D**(q+1));lo=[];hi=[]
        for v in range(N):
            grad=polyadd((conv(pre[j][v],suf[q-j][v])for j in range(q+1)),q+1)
            lo.append(Q(grad[0],D**q));hi.append(sum((Q(c,(j+1)*D**q)for j,c in enumerate(grad)),Q(0)))
        out.append((C,lo,hi))
    # The forbidden-edge graph may have chains on abstract types, but no chain longer than qmax.
    # This property follows from l+r<=d at every vertex; verify the finite endpoint graph as well.
    R=set(range(N))
    for _ in range(qmax+1):R={j for i in R for j in G[i]}
    assert not R
    return out

def window_edges(d,L):
    return [(L+1,0,[(g,max(0,i+g-d))for g in range(L+1)if max(0,i+g-d)<=d])for i in range(d+1)]

def cut_edges(E,L):
    assert all(P==0 for T,P,r in E)
    return [(T,0,[(g,j)for g,j in r if g<=L])for T,P,r in E]

def product_edges(E,d,L,maxstates=30000):
    assert all(P==0 for T,P,r in E)
    st=[(0,0)];ix={st[0]:0};out=[]
    for u,i in st:
        row=[]
        for g,v in E[u][2]:
            j=max(0,i+g-d)
            if g>L or j>d:continue
            p=v,j
            if p not in ix:
                if len(st)>=maxstates:return None
                ix[p]=len(st);st.append(p)
            row.append((g,ix[p]))
        out.append((L+1,0,row))
    return out

def make_row(F,V,d,L,x,y,m=0,cap_override=None,k=0,alpha=Q(1)):
    P,I,G,H=graph(d,L,k);N=len(P)
    S=max(w.count('b')for w in F+V)
    reserve=1-x**k if k else Q(1)
    D=x.denominator**d*y.denominator**S*reserve.numerator
    def weight(w):return x**w.count('a')*y**w.count('b')/reserve
    W={w:weight(w)for w in F+V};f=[0]*N;u=[0]*N
    for w in F:f[I[endpoint(w)]]+=int(D*W[w])
    types=defaultdict(list)
    for w in V:types[(w.count('a'),w.count('b'),*endpoint(w))].append(w)
    for t,ws in types.items():
        a,b,l,r=t;cap=len(ws)
        if a<=3:cap=min(cap,1)
        if m:
            cap=min(cap,len({(w.strip('b'),(len(w)-len(w.lstrip('b')))%m,(len(w)-len(w.rstrip('b')))%m)for w in ws}))
        if cap_override is not None:cap=min(cap,cap_override.get(t,cap))
        u[I[l,r]]+=cap*int(D*W[ws[0]])
    ch=chains(d,L,f,u,D,k);rhs=1-Q(sum(f),D);coef=[Q(1)]*N
    for q,(C,lo,hi)in enumerate(ch,1):
        s=(1 if q%2 else -1)*alpha**q;rhs+=s*C
        for i,v in enumerate(hi if s>0 else lo):coef[i]-=s*v
    # Rounding down must be mathematical floor (coefficients can be negative).
    return ({i:floor(SCALE*W[w]*coef[I[endpoint(w)]])for i,w in enumerate(V)},ceil(SCALE*rhs))

def periodic_window_edges(d,L,k):
    return [(0,k,[(g,max(0,i+g-d))for g in range(L+1)if max(0,i+g-d)<=d])for i in range(d+1)]

def periodic_cut_edges(E,L,k):
    out=[]
    for T,P,r in E:
        period=lcm(P,k)if P else 0;row=[]
        for g,j in r:
            if P and g>=T:
                for a in range(g,g+period,P):
                    if a%k<=L:row.append((a,j))
            elif g%k<=L:row.append((g,j))
        out.append((T,period,row))
    return out

def periodic_product_edges(E,d,k,maxstates=30000):
    st=[(0,0)];ix={st[0]:0};out=[]
    for u,i in st:
        T,P,r=E[u];row=[]
        for g,v in r:
            j=max(0,i+g%k-d)
            if j>d:continue
            p=v,j
            if p not in ix:
                if len(st)>=maxstates:return None
                ix[p]=len(st);st.append(p)
            row.append((g,ix[p]))
        out.append((T,P,row))
    return out

def pressure_cluster(F,V,d=5,m=0,Ls=(5,6,7,8,9),xs=None,dictionary=True,combined=False,gradients=0,k=0):
    if xs is None:xs=[Q(i,1000)for i in (600,625,650,660,665,675,680,690,710,730,770,820,850,870)]+[Q(2,3)]
    E=automaton_dict(F+V+(['a'*k]if k else []))if dictionary else None;rows=[];details=[]
    for L in Ls:
        if k and L>=k:continue
        mats=[periodic_window_edges(d,L,k)if k else window_edges(d,L)]
        if E is not None:
            if k:
                M=periodic_cut_edges(E,L,k)
                if combined:
                    T=periodic_product_edges(M,d,k)
                    if T is not None:mats.append(T)
                mats.append(M)
            elif combined:
                M=product_edges(E,d,L)
                if M is not None:mats.append(M)
            else:mats.append(cut_edges(E,L))
        for x in xs:
            y=max(cert(M,x)for M in mats)
            if y<=1-x:continue
            rows.append(make_row(F,V,d,L,x,y,m,k=k));details.append((L,x,y))
            if gradients:rows+=effective_rows(F,V,d,L,x,y,m,gradients,k=k)
    return rows,details

def direct_chain(d,L,z,q,k=0):
    P,I,G,H=graph(d,L,k);v=list(z)
    for _ in range(q):v=[z[j]*sum(v[i]for i in H[j])for j in range(len(P))]
    return sum(v)

def selftest():
    rng=random.Random(121);n=0
    for d in range(1,8):
        for L in range(d,2*d):
            P,I,G,H=graph(d,L);N=len(P);D=17
            for _ in range(20):
                f=[rng.randrange(4)for _ in P];u=[rng.randrange(4)for _ in P];o=[rng.randrange(v+1)for v in u]
                for q,(C,lo,hi)in enumerate(chains(d,L,f,u,D),1):
                    exact=Q(direct_chain(d,L,[a+b for a,b in zip(f,o)],q),D**(q+1))
                    low=C+sum(v*Q(z,D)for v,z in zip(lo,o));high=C+sum(v*Q(z,D)for v,z in zip(hi,o))
                    assert low<=exact<=high,(d,L,q,low,exact,high)
                    n+=1
    print('exact affine chain envelope checks',n)
if __name__=='__main__':selftest()

def effective(d,L,t,k=0,alpha=Q(1)):
    """E(t)=sum alternating forbidden chains; exact left/right factors."""
    P,I,G,H=graph(d,L,k);N=len(P);a=[Q(1)]*N;b=a[:]
    for i in range(N):a[i]=1-alpha*sum(t[j]*a[j]for j in H[i])
    for i in range(N-1,-1,-1):b[i]=1-alpha*sum(t[j]*b[j]for j in G[i])
    return sum(t[i]*b[i]for i in range(N)),a,b

def intervals(d,L,F,U,k=0,alpha=Q(1)):
    P,I,G,H=graph(d,L,k);N=len(P)
    alo=[Q(0)]*N;ahi=[Q(1)]*N;blo=alo[:];bhi=ahi[:]
    for i in range(N):
        alo[i]=max(Q(0),1-alpha*sum((F[j]+U[j])*ahi[j]for j in H[i]))
        ahi[i]=min(Q(1),1-alpha*sum(F[j]*alo[j]for j in H[i]))
    for i in range(N-1,-1,-1):
        blo[i]=max(Q(0),1-alpha*sum((F[j]+U[j])*bhi[j]for j in G[i]))
        bhi[i]=min(Q(1),1-alpha*sum(F[j]*blo[j]for j in G[i]))
    # Any contradiction to the interval conditions would rule out the branch.
    return alo,ahi,blo,bhi

def effective_rows(F,V,d,L,x,y,m=0,orders=4,k=0,alpha=Q(1)):
    P,I,G,H=graph(d,L,k);N=len(P);reserve=1-x**k if k else Q(1);W={w:x**w.count('a')*y**w.count('b')/reserve for w in F+V};f=[Q(0)]*N;u=f[:]
    for w in F:f[I[endpoint(w)]]+=W[w]
    ts=defaultdict(list)
    for w in V:ts[(w.count('a'),w.count('b'),*endpoint(w))].append(w)
    for (a,b,l,r),ws in ts.items():
        cap=len(ws)if a>3 else 1
        if m:cap=min(cap,len({(w.strip('b'),(len(w)-len(w.lstrip('b')))%m,(len(w)-len(w.rstrip('b')))%m)for w in ws}))
        u[I[l,r]]+=cap*W[ws[0]]
    E,A,B=effective(d,L,f,k,alpha);rhs=1-E
    # Every fractionally weighted subset of an actual code also satisfies E<=1.
    # Fixed factors alone are valid, so their two-sided factors lie in [0,1].
    if rhs<0 or min(A+B)<0:return [({},-1)]
    inds=[i for i in range(N)if u[i]>0];out=[]
    sequences=[inds,inds[::-1],sorted(inds,key=lambda i:u[i],reverse=True),sorted(inds,key=lambda i:A[i]*B[i],reverse=True)]
    for seq in sequences[:orders]:
        cap=[Q(0)]*N;co=[Q(0)]*N
        for i in seq:
            lo,hi,Lr,Hr=intervals(d,L,f,cap,k,alpha)
            co[i]=lo[i]*Lr[i];cap[i]=u[i]
        row=({j:floor(SCALE*W[w]*co[I[endpoint(w)]])for j,w in enumerate(V)},ceil(SCALE*rhs));out.append(row)
    # Every endpoint rectangle with l+r budget <=L has no forbidden transition.
    for a in range(L+1):
        selected=lambda w:endpoint(w)[0]<=a and endpoint(w)[1]<=L-a
        row=({j:floor(SCALE*W[w])for j,w in enumerate(V)if selected(w)},ceil(SCALE*(1-sum(W[w]for w in F if selected(w)))))
        if row[0] or row[1]<0:out.append(row)
    return out

def effective_selftest():
    rng=random.Random(222);count=0
    for d in range(1,7):
        for L in range(d,2*d):
            P,I,G,H=graph(d,L);N=len(P)
            for _ in range(20):
                f=[Q(rng.randrange(5),20*N)for i in P];u=[Q(rng.randrange(6),10*N)for i in P];o=[z*Q(rng.randrange(11),10)for z in u]
                # total mass <=1 ensures the entire box has E<=1 for every subset.
                E,a,b=effective(d,L,[x+y for x,y in zip(f,o)]);F,aa,bb=effective(d,L,f)
                assert min(a+b)>=0 and max(a+b)<=1 and E>=F
                ch=chains(d,L,[0]*N,[0]*N,1)
                exact=sum(((-1)**q*direct_chain(d,L,[x+y for x,y in zip(f,o)],q)for q in range(0,d//(L+1-d)+1)),Q(0));assert E==exact
                cap=[Q(0)]*N;low=F
                seq=list(range(N));rng.shuffle(seq)
                for i in seq:
                    l,h,Lr,Hr=intervals(d,L,f,cap);low+=o[i]*l[i]*Lr[i];cap[i]=u[i]
                assert low<=E;count+=1
    print('effective mass and ordered-gradient checks',count)


def soft_cert(edges,x,L,alpha,k=0,Y=10**11,iterations=35):
    """Positive integer vector certificate with rational long-gap penalties."""
    a,b=x.numerator,x.denominator
    M=max((g for T,P,r in edges for g,j in r),default=0)
    cyc=lcm(*(b**P-a**P for T,P,r in edges if P),1)
    h=alpha.denominator;den=b**M*cyc*h;rr=[]
    for T,P,r in edges:
        row=defaultdict(int)
        for g,j in r:
            if k and P:assert P%k==0
            v=a**g*b**(M-g)*cyc
            if P and g>=T:v=v*b**P//(b**P-a**P)
            if (g%k if k else g)>L:v*=h-alpha.numerator
            else:v*=h
            row[j]+=v
        rr.append(tuple(row.items()))
    q=[10**11]*len(rr)
    for _ in range(iterations):
        v=[sum(w*q[j]for j,w in r)for r in rr];mx=max(v)
        if mx==0:return Q(1)
        q=[max(1,t*10**11//mx)for t in v]
    v=[sum(w*q[j]for j,w in r)for r in rr]
    yi=min(qi*den*Y//vi for qi,vi in zip(q,v)if vi)
    assert yi>0 and all(yi*vi<=Y*den*qi for qi,vi in zip(q,v))
    return Q(yi,Y)


def soft_pressure(F,V,d=5,m=0,Ls=(5,6,7,8,9),xs=None,dictionary=True,combined=False,gradients=2,k=0,alphas=(Q(1,2),Q(3,4))):
    if xs is None:xs=[Q(i,1000)for i in (625,650,660,675,690,730,820)]+[Q(2,3)]
    E=automaton_dict(F+V+(['a'*k]if k else []))if dictionary else None
    mats=[periodic_window_edges(d,k-1,k)if k else window_edges(d,2*d)]
    if E is not None:
        if k:
            M=periodic_cut_edges(E,k-1,k);mats.append(M)
            if combined:
                T=periodic_product_edges(M,d,k)
                if T is not None:mats.append(T)
        else:
            M=cut_edges(E,2*d);mats.append(M)
            if combined:
                T=product_edges(M,d,2*d)
                if T is not None:mats.append(T)
    rows=[];details=[]
    for L in Ls:
        if k and L>=k:continue
        for alpha in alphas:
            for x in xs:
                y=max(soft_cert(M,x,L,alpha,k)for M in mats)
                if y<=1-x:continue
                rows.append(make_row(F,V,d,L,x,y,m,k=k,alpha=alpha));details.append((L,x,y,alpha))
                if gradients:rows+=effective_rows(F,V,d,L,x,y,m,gradients,k,alpha)
    return rows,details


def cluster_recurrence_selftest():
    rng=random.Random(121);count=0
    for d in range(1,7):
        for L in range(d,2*d):
            for k in (0,*range(L+1,2*d+1)):
                P,I,G,H=graph(d,L,k);N=len(P);qmax=d//(L+1-d)
                for alpha in (Q(1),Q(1,2),Q(3,4)):
                    t=[Q(rng.randrange(5),20*N)for i in P]
                    C=[alpha**q*direct_chain(d,L,t,q,k)for q in range(qmax+1)]
                    Z=[Q(1)];v=t[:]
                    for n in range(1,9):
                        z=sum(v);assert z==sum((-1)**(j-1)*C[j-1]*Z[n-j]for j in range(1,min(n,qmax+1)+1))
                        Z.append(z);v=[t[j]*sum(v[i]*(1-alpha if j in G[i] else 1)for i in range(N))for j in range(N)]
                    e,a,b=effective(d,L,t,k,alpha);assert e==sum((-1)**q*c for q,c in enumerate(C))
                    for i in range(N):
                        T=t[:];T[i]+=Q(1,11)
                        ee,_,_=effective(d,L,T,k,alpha);assert ee-e==Q(1,11)*a[i]*b[i]
                    count+=1
    print('cluster recurrence, periodic cuts, soft weights and exact derivative identities',count)
