#!/usr/bin/env python3
"""Exact all-n certificates for pairs of fixed bottom-row deficits."""
from collections import defaultdict
from functools import lru_cache
from math import comb, isqrt
import argparse, time

def add(a,b,scale=1):
    z=a.copy()
    for k,v in b.items(): z[k]=z.get(k,0)+scale*v
    return {k:v for k,v in z.items() if v}

def mul(a,b):
    z=defaultdict(int)
    for (q,m,x),v in a.items():
        for (Q,M,X),w in b.items(): z[q+Q,m+M,x+X]+=v*w
    return {k:v for k,v in z.items() if v}

@lru_cache(None)
def gauss_poly(n,k,step=1):
    if k<0 or k>n: return {}
    if k==0 or k==n: return {(0,0,0):1}
    a=gauss_poly(n-1,k-1,step)
    b={(q+step*k,m,x):v for (q,m,x),v in gauss_poly(n-1,k,step).items()}
    return add(a,b)

@lru_cache(None)
def numerator(t):
    z={}
    for k in range(t+1):
        a={(q+k,m,x):v for (q,m,x),v in gauss_poly(t,k,2).items()}
        for i in range(1,k+1):
            a=mul(a,{(0,1,0):1,(i,0,0):1})
            a=mul(a,{(0,1,0):1,(i-1,0,1):-1})
        for i in range(1,t-k+1):
            a=mul(a,{(0,0,0):1,(i,0,0):1})
            a=mul(a,{(i,2,0):1,(0,0,0):-1})
        z=add(z,a,(-1)**k)
    for i in range(1,t+1): z=mul(z,{(i,1,0):1,(0,0,1):-1})
    return z

def packed_groups(t,u):
    # Pack only the q-variable with signed digits. Each coefficient of the
    # fully shifted numerator is bounded by the product of entry L1 norms,
    # the number of divided-difference terms, and 2^(30*(t+u)+10).
    # In fact each summand has m+M<=3s, ex+ey<=2s-1, and its total
    # A,B,C degree <=3*(m+M)+ex+2*ey<=13s, for s=t+u.
    a0,b0=numerator(t),numerator(u); s=t+u
    bound=2*s*sum(map(abs,a0.values()))*sum(map(abs,b0.values()))
    w=bound.bit_length()+30*s+12; base=1<<w; mask=base-1
    def pack(a):
        z=defaultdict(int)
        for (q,m,x),v in a.items():z[m,x]+=v<<(w*q)
        return z
    z=defaultdict(int)
    for (m,x),a in pack(a0).items():
        for (M,y),b in pack(b0).items():
            if x==y:continue
            d=m+M;v=a*b; e=(t-u)*M
            if x>y:x0,y0,sign=y,x,-1
            else:x0,y0,sign=x,y,1
            for i in range(y0-x0):
                ex=x0+i;ey=y0-1-i
                z[d+ex+ey,d+ey,d]+=sign*(v<<(w*(e+2*d+ex+2*ey)))
    for i in (2,1,0):
        nxt=defaultdict(int)
        for ex,v in z.items():
            if not v:continue
            for j in range(ex[i]+1):
                f=list(ex);f[i]=j;nxt[tuple(f)]+=v*comb(ex[i],j)
        z=nxt
    for abc,v in z.items():
        if not v:continue
        c=[]
        while v:
            digit=v&mask
            if digit>=base//2:digit-=base
            c.append(digit);v=(v-digit)>>w
        yield abc,c

def symbolic_certificate(t,u):
    mn=10**9; K=0; steps=0; maxL=0; count=0
    for abc,c in packed_groups(t,u):
        count+=1; L=0
        while min(c)<0:
            x=sum(c); steps+=1
            assert x>=0,(t,u,abc,L,x)
            if x: mn=min(mn,sum(abc)+L);K=max(K,sum(abc)+L)
            # Exact quotient (P(q)-P(1))/(q-1) by suffix sums.
            for i in range(len(c)-2,-1,-1): c[i]+=c[i+1]
            c=c[1:];L+=1
        if max(c)>0:
            mn=min(mn,sum(abc)+L);K=max(K,sum(abc)+L);maxL=max(maxL,L)
    assert count and mn>=2*(t+u)-1
    return K,mn,count,steps,maxL

def gauss_eval(n,q,mask):
    rows=[[1]]; powers=[pow(q,k,mask+1) for k in range(n+1)]
    for i in range(1,n+1):
        last=rows[-1]
        rows.append([1]+[(last[k-1]+powers[k]*last[k])&mask for k in range(1,i)]+[1])
    return rows

def reduced_rows(n,h,H,K):
    M=max(comb(s-1,j-1)*comb(n+j,s+j) for s in (h,H) for j in range(1,s+1))
    D=2*n*n; bound=2*M*M*comb(D,min(K,D//2)); w=bound.bit_length()+2
    mod=1<<(w*(K+1)); mask=mod-1; q=1+(1<<w)
    g=gauss_eval(2*n,q,mask);g2=gauss_eval(2*n,(q*q)&mask,mask)
    def row(s):
        t=n-s; z=[]
        for j in range(1,s+1):
            S=0
            for e in range(t+1):
                S+=g[j+e][e]*pow(q,(j+1)*(t-e),mod)*g[n-1-e][j-1]*g2[n-e-j][t-e]
                S&=mask
            z.append((pow(q,s*s-j*(s-j),mod)*S)&mask)
        return z
    return row(h),row(H),mask,((mod-1)//((1<<w)-1))<<(w-1)

def cutoff(t,u,K):
    T=2*(t+u);w=K-2; d=isqrt((T*w+11)//12)
    if 12*d*d<T*w:d+=1
    n=max(2*t+1,6)
    while True:
        mu6=6*((n-t)**2+(n-u)**2)-3*n*n-3*T*(n-1)
        if mu6>=6*w+n*(w+12*d) and 18*n>=12*(t+u)+3*T+w+12*d: return n,d
        n+=1

def finite_certificate(t,u,K,N,start=None):
    checked=0; bands=0
    for n in range(t+1 if start is None else start,N):
        h=n-t;H=n-u; k=2*n*n if n<2*t+1 else K-1
        if h<2:continue
        a,b,mask,high=reduced_rows(n,h,H,k)
        for j in range(h):
            for l in range(j+1,h):
                v=(a[j]*b[l]-a[l]*b[j])&mask
                assert not(v&high),(t,u,n,j+1,l+1,k)
                checked+=1;bands+=k+1
    return checked,bands

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-deficit',type=int,default=5)
    p.add_argument('--min-deficit',type=int,default=1);p.add_argument('--upper-deficit',type=int)
    args=p.parse_args()
    for t in range(args.min_deficit,args.max_deficit+1):
        us=range(t) if args.upper_deficit is None else [args.upper_deficit]
        for u in us:
            assert 0<=u<t
            st=time.monotonic(); K,mn,count,steps,L=symbolic_certificate(t,u)
            N,d=cutoff(t,u,K); checks,bands=finite_certificate(t,u,K,N)
            print('PASS',t,u,'K',K,'min',mn,'groups',count,'suffix',steps,'maxL',L,
                  'N',N,'d',d,'minors',checks,'coefficients',bands,
                  'seconds',round(time.monotonic()-st,2),flush=True)
if __name__=='__main__':main()
