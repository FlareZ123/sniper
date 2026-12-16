#!/usr/bin/env python3
"""Exact threshold diagnostics for signed prefixes, not a proof of the theorem."""

def prefixes(L):
    def rec(c, remaining):
        if len(c) == L-1:
            yield c
            return
        for x in range(remaining+1):
            yield from rec(c+[x], remaining-x)
    yield from rec([1], L-1)


def affine(c):
    L=len(c)+1
    p=[0]
    for x in c: p.append(p[-1]+1-x)
    a=[]; r=[]
    for n in range(2*L):
        a.append(sum(x*a[n-i] for i,x in enumerate(c,1) if i<=n)+p[min(n,L-1)]+2*(n>=L))
        r.append(sum(x*r[n-i] for i,x in enumerate(c,1) if i<=n)+(1-a[n-L] if n>=L else 0))
    return a,r


def brown(c,N,horizon):
    coeff=c+[N];L=len(coeff)
    H=[];B=[];total=0
    for n in range(horizon):
        h=int(n<L)+sum(x*H[n-i] for i,x in enumerate(coeff,1) if i<=n)
        H.append(h);B.append(1+total-h);total+=h
    return B


def diagnostic(maxL=9):
    totals=[0]*7
    for L in range(2,maxL+1):
        counts=[0]*7
        for c in prefixes(L):
            counts[0]+=1
            a,r=affine(c)
            if min(a[:L])<0:
                assert min(brown(c,1,L))<0
                continue
            counts[1]+=1
            Z=[i for i in range(L) if a[i]==0]
            T=min(a[L+i]//r[L+i] for i in Z if r[L+i]>0)
            T_full=min(a[i]//r[i] for i in range(L,2*L) if r[i]>0)
            assert T>=1 and T==T_full
            counts[2]+=int(max(c)>1)
            counts[3]+=int(max(Z)==L-1 and max(c)>1)
            for N in {1,T,T+1}:
                b=brown(c,N,6*L)
                assert b[:2*L]==[x-N*y for x,y in zip(a,r)]
                assert (min(b)>=0)==(N<=T)
                if N<=T: assert all(b[i+L]>=b[i] for i in range(5*L))
                counts[4]+=1
                if N==T+1:
                    fail=next(i+1 for i,x in enumerate(b) if x<0)
                    assert fail<=L+max(Z)+1
                    counts[5]+=int(fail==2*L)
            counts[6]+=int(max(c)>1 and any(a[i]==0 for i in range(next((j+1 for j,x in enumerate(c) if x!=1),L),L)))
        print(L,*counts,flush=True)
        totals=[x+y for x,y in zip(totals,counts)]
    print('total',*totals)

if __name__=='__main__':
    diagnostic()
    for c,N in [([1,0,0,2,2],9),([1,0,0,3],5),([1,0,3,0,3,0],4),([1,0,3,0,0,0,2],22)]:
        a,r=affine(c);L=len(c)+1;Z=[i for i in range(L) if a[i]==0]
        print('example',c+[N], 'd',L-1-sum(c),'Z',Z,'T',min(a[L+i]//r[L+i] for i in Z if r[L+i]>0),'B',brown(c,N,2*L))
