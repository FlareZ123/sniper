#!/usr/bin/env python3
"""All-rank higher-order bottom-window certificates via discrete gaps.

Uses the exact entry numerator and modular Gaussian evaluation from
prefix_bottom_window_agent23.py. No nonstandard dependencies.
"""
from prefix_bottom_window_agent23 import numerator,gauss_eval
from collections import defaultdict
from itertools import product,combinations
from functools import lru_cache
from math import comb,factorial,prod,isqrt
import argparse,time

@lru_cache(None)
def schur(lam):
    m=len(lam)
    if m==1:return {(lam[0],):1}
    z=defaultdict(int)
    for mu in product(*(range(lam[i+1],lam[i]+1) for i in range(m-1))):
        d=sum(lam)-sum(mu)
        for ex,c in schur(mu).items():z[ex+(d,)]+=c
    return dict(z)

@lru_cache(None)
def alternants(ts):
    m=len(ts);s=sum(ts)
    ns=[numerator(t) for t in ts]
    # L1 bound on coefficient minors times tableau count and gap shifts.
    norm=factorial(m)*prod(sum(map(abs,N.values())) for N in ns)*m**(2*s)
    w=norm.bit_length()+6*s*(m+1)+16
    packed=[]
    for t,N in zip(ts,ns):
        row=defaultdict(int)
        for (q,a,b),v in N.items():row[a,b]+=v<<(w*(q+(ts[0]-t)*a))
        packed.append(row)
    dp={((),0):1}
    for row in packed:
        nxt=defaultdict(int)
        for (ds,e),a in dp.items():
            if not a:continue
            for (f,d),b in row.items():
                if d in ds:continue
                sign=(-1)**sum(x>d for x in ds)
                nxt[tuple(sorted(ds+(d,))),e+f]+=sign*a*b
        dp={k:v for k,v in nxt.items() if v}
    return w,dp

def symbolic(ts,tail=(),gaps=None):
    m=len(ts);s=sum(ts);p=m-len(tail);c=m*(m-1)//2
    if not p:return None
    w,dp=alternants(ts);B=1<<w;mask=B-1
    z=defaultdict(int)
    for (ds,e),val in dp.items():
        lam=tuple(d-i for i,d in reversed(list(enumerate(ds))))
        for x,mul in schur(lam).items():
            # X_i=q^i prod_{a<=i} A_a (i<=p), M=X_p A_(p+1),
            # X_i=M q^tail_i otherwise.
            ep=e+sum(x[p:]);ex=tuple(ep+sum(x[i:p]) for i in range(p))+(ep,)
            q=p*ep+sum((i+1)*v for i,v in enumerate(x[:p]))+sum(d*v for d,v in zip(tail,x[p:]))
            z[ex]+=mul*(val<<(w*q))
    if gaps is not None:
        nxt=defaultdict(int)
        for ex,v in z.items():
            ep=sum(a*g[0] for a,g in zip(ex,gaps))
            ee=tuple(a if g[1] else 0 for a,g in zip(ex,gaps))
            nxt[ee]+=v<<(w*ep)
        z={k:v for k,v in nxt.items() if v}
    for i in reversed(range(p+1)):
        nxt=defaultdict(int)
        for ex,v in z.items():
            if v:
                for j in range(ex[i]+1):
                    y=list(ex);y[i]=j;nxt[tuple(y)]+=v*comb(ex[i],j)
        z={k:v for k,v in nxt.items() if v}
    count=0;steps=0;min_e=10**9;max_e=0
    for ex,v in z.items():
        count+=1; arr=[]
        while v:
            digit=v&mask
            if digit>=B//2:digit-=B
            arr.append(digit);v=(v-digit)>>w
        L=0
        while min(arr)<0:
            x=sum(arr);steps+=1
            if x<0:return ('NEGATIVE',ex,L,x,count)
            if x:min_e=min(min_e,sum(ex)+L);max_e=max(max_e,sum(ex)+L)
            for i in range(len(arr)-2,-1,-1):arr[i]+=arr[i+1]
            arr=arr[1:];L+=1
        if max(arr)>0:min_e=min(min_e,sum(ex)+L);max_e=max(max_e,sum(ex)+L)
    if not count:return (0,0,0,0)
    if min_e<2*s-c:return ('BAD VALUATION',min_e,2*s-c)
    return count,steps,min_e,max_e

def cert(ts,tail=(),limit=8):
    p=len(ts)-len(tail)
    stack=[((0,True),)*(p+1)]
    count=steps=groups=K=mx=splits=0
    while stack:
        g=stack.pop();v=symbolic(ts,tail,g)
        if v and isinstance(v[0],str):
            if v[0]!='NEGATIVE':return ('FAIL',tail,g,v)
            ex=v[1];cand=[i for i in range(len(g)) if g[i][1] and ex[i]>0 and g[i][0]<limit]
            if not cand:return ('FAIL',tail,g,v)
            i=max(cand,key=lambda i:ex[i]);g0=list(g);g1=list(g)
            g0[i]=(g[i][0],False);g1[i]=(g[i][0]+1,True)
            stack.append(tuple(g1));stack.append(tuple(g0));splits+=1
        else:
            count+=1
            if v:
                C,S,lo,hi=v;groups+=C;steps+=S
                K=max(K,hi+len(ts)*(len(ts)-1)//2-1)
            mx=max(mx,max(i[0] for i in g))
    return count,splits,K,groups,steps,mx

def uniform_cutoff(ts,K):
    m=len(ts);s=sum(ts);T=2*s;w=K-2;d=isqrt((T*w+11)//12)
    if 12*d*d<T*w:d+=1
    n=max(2*ts[0]+1,6)
    while True:
        mu12=12*sum((n-t)**2 for t in ts)-3*m*n*n-6*T*(n-1)
        if mu12>=12*w+n*(2*w+24*d) and 18*m*n>=24*s+6*T+2*w+24*d:return n,d
        n+=1

def finite(ts,K,N,start=None):
    m=len(ts);t=ts[0];C=0;B=0
    for n in range(t+1 if start is None else start,N):
        hs=tuple(n-v for v in ts);cut=m*n*n if n<2*t+1 else K-1;D=m*n*n
        M=max(comb(h-1,j-1)*comb(n+j,h+j) for h in hs for j in range(1,h+1))
        bound=factorial(m)*M**m*comb(D,min(cut,D//2));w=bound.bit_length()+2
        mod=1<<(w*(cut+1));mask=mod-1;q=1+(1<<w);high=((mod-1)//((1<<w)-1))<<(w-1)
        g=gauss_eval(2*n,q,mask);g2=gauss_eval(2*n,q*q&mask,mask);rows=[]
        for h in hs:
            t0=n-h;r=[]
            for j in range(1,n+1):
                if j>h:r.append(0);continue
                S=0
                for e in range(t0+1):
                    S=(S+g[j+e][e]*pow(q,(j+1)*(t0-e),mod)*g[n-1-e][j-1]*g2[n-e-j][t0-e])&mask
                r.append((pow(q,h*h-j*(h-j),mod)*S)&mask)
            rows.append(r)
        dp={():1}
        for i,r in enumerate(rows):
            nxt={}
            for js in combinations(range(n),i+1):
                if any(j>=h for j,h in zip(js,hs[:i+1])):continue
                v=sum((-1)**(i-k)*dp.get(js[:k]+js[k+1:],0)*r[j] for k,j in enumerate(js))&mask
                if i+1==m:
                    assert not(v&high),(ts,n,js,cut)
                    C+=1;B+=cut+1
                else:nxt[js]=v
            dp=nxt
    return C,B

def full(ts):
    m=len(ts);K=0;M=0;counts=[0,0,0,0];pattern=0
    for l in range(min(m-1,ts[0])+1):
        for tail in combinations(range(1,ts[0]+1),l):
            v=cert(ts,tail);assert v[0]!='FAIL',(ts,tail,v)
            a,b,k,g,s,ma=v;pattern+=1;K=max(K,k);M=max(M,ma)
            counts=[x+y for x,y in zip(counts,[a,b,g,s])]
    N,d=uniform_cutoff(ts,K);checks,bands=finite(ts,K,N)
    print(ts,'patterns',pattern,'K',K,'leaves/splits/groups/suffix',counts,
          'offset',M,'N,d',N,d,'minors,coeffs',checks,bands,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--deficits',help='comma-separated decreasing deficits, e.g. 3,2,1,0')
    p.add_argument('--tail',help='comma-separated offsets of columns above the first row; empty means none')
    p.add_argument('--max-deficit',type=int,default=3)
    a=p.parse_args()
    if a.deficits:
        ts=tuple(map(int,a.deficits.split(',')))
        if a.tail is not None:
            tail=tuple(map(int,a.tail.split(','))) if a.tail else ()
            print(ts,tail,cert(ts,tail),flush=True)
        else:full(ts)
    else:
        for m in range(3,a.max_deficit+2):
            for ts in combinations(range(a.max_deficit,-1,-1),m):full(ts)
