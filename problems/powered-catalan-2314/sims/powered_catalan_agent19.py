#!/usr/bin/env python3
"""Finite weighted automata for 23-1-4 and 110, fixed ascents/repeats.
Weights: (rmin/zero, lmin/max, rmax/rmin). Exact rational series equality.
"""
from collections import Counter, deque
import sys

def runword(K):
    allmask=(1<<K)-1
    initial=(0,0,(0,)*K)
    def outgoing(s):
        seen,done,req=s
        for i in range(K):
            b=1<<i
            if done&b: continue
            first=not seen&b
            newseen=seen|b
            newreq=list(req)
            if first and i+1<K:
                greater=seen & ~((b<<1)-1)
                if greater:
                    j=(greater&-greater).bit_length()-1
                    newreq[i+1]=allmask & ~((1<<(j+1))-1)
            a=int(first and not(seen & ~((b<<1)-1)))
            l=int(not(seen & (b-1)))
            for last in (False,True):
                ndone=done
                rq=newreq.copy()
                if last:
                    if i and not(seen & (b>>1)): continue
                    if rq[i] & ~done: continue
                    ndone|=b; rq[i]=0
                r=int(not((allmask^ndone) & ~((b<<1)-1)))
                yield (newseen,ndone,tuple(rq)),(a,l,r)
    return build(initial,outgoing,lambda s:s[1]==allmask)

def inversion(R):
    initial=(0,(),True)
    def outgoing(s):
        E,items,start=s
        for m in range(R-E+2):
            ne=E+max(0,m-1)
            active=items+(((m,False,start),) if m else ())
            for i,(rem,used,z) in enumerate(active):
                if used and i: continue
                rems=active[:i]+(((rem-1,True,z),) if rem>1 else ())+active[i+1:]
                wt=(int(z),int(m>0 and i==len(active)-1),int(i==0 and rem==1))
                yield (ne,rems,False),wt
    return build(initial,outgoing,lambda s:s[0]==R and not s[1] and not s[2])

def build(initial,outgoing,accept):
    states=[initial]; ids={initial:0}; edges=[]; final=[]
    for s in states:
        d=Counter()
        for t,w in outgoing(s):
            if t not in ids: ids[t]=len(states); states.append(t)
            d[ids[t],w]+=1
        edges.append(d); final.append(accept(s))
    rev=[[] for _ in states]
    for i,d in enumerate(edges):
        for j,w in d: rev[j].append(i)
    live={i for i,f in enumerate(final) if f}; q=deque(live)
    while q:
        for i in rev[q.popleft()]:
            if i not in live: live.add(i); q.append(i)
    keep=sorted(live); rename={i:j for j,i in enumerate(keep)}
    return ([Counter({(rename[j],w):m for (j,w),m in edges[i].items() if j in live}) for i in keep], [final[i] for i in keep])

def degree_bound(A,mask=(1,1,1)):
    edges,final=A; n=len(edges)
    suc=[{j for j,w in d if j!=i} for i,d in enumerate(edges)]
    indeg=[0]*n
    for s in suc:
        for j in s: indeg[j]+=1
    q=deque(i for i,d in enumerate(indeg) if not d); order=[]
    while q:
        i=q.popleft(); order.append(i)
        for j in suc[i]:
            indeg[j]-=1
            if not indeg[j]:q.append(j)
    assert len(order)==n,(n,len(order))
    loop=[]
    for i,d in enumerate(edges):
        c=Counter()
        for (j,w),m in d.items():
            if i==j:c[tuple(a*b for a,b in zip(w,mask))]+=m
        loop.append(tuple(sorted(c.items())) if c else None)
    factors=set(loop)-{None}
    maxmult={}
    for f in factors:
        dist=[-10**9]*n; dist[0]=int(loop[0]==f)
        for i in order:
            for j in suc[i]:dist[j]=max(dist[j],dist[i]+int(loop[j]==f))
        maxmult[f]=max(dist[i] for i in range(n) if final[i])
    dist=[-10**9]*n; dist[0]=-int(loop[0] is not None)
    for i in order:
        for j in suc[i]:dist[j]=max(dist[j],dist[i]+1-int(loop[j] is not None))
    excess=max(dist[i] for i in range(n) if final[i])
    return maxmult,excess

def exact_check(K,mask=(1,1,1),dump=False,ev=None):
    A=runword(K); B=inversion(K-1)
    fa,ea=degree_bound(A,mask); fb,eb=degree_bound(B,mask)
    factors=fa|fb
    D=sum(max(fa.get(f,0),fb.get(f,0)) for f in factors)
    N=D+max(ea,eb)
    print('K',K,'states',len(A[0]),len(B[0]),'factors',len(factors),'D',D,'extra',ea,eb,'N',N, 'mask',mask,'eval',ev,flush=True)
    if dump:
        for f in sorted(factors):print(' ',f,fa.get(f,0),fb.get(f,0))
    if N>300 and sum(mask)>1:raise ValueError('too large for this implementation')
    bits=(K**N * (N+1)**(2*(K-1)) * (max(1,ev)**K if ev is not None else 1)).bit_length()+1
    stride=1; steps=[]
    for enabled,maxdeg in zip(mask,(K,N,N)):
        steps.append(bits*stride if enabled else 0)
        if enabled: stride*=maxdeg+1
    if ev is not None:
        assert mask==(1,1,1) and ev>0
        steps=(0,bits,bits*(N+1))
    shifts=lambda w:sum(a*b*c for a,b,c in zip(w,mask,steps))
    def packed(M):
        d,f=M; return [[(j,shifts(w),m*(ev**w[0] if ev is not None else 1)) for (j,w),m in es.items()] for es in d],f
    def step(M,v):
        d,f=M; u=[0]*len(v)
        for i,x in enumerate(v):
            if x:
                for j,s,m in d[i]:u[j]+=((x*m)<<s)
        return u
    A=packed(A); B=packed(B)
    x=[1]+[0]*(len(A[0])-1); y=[1]+[0]*(len(B[0])-1)
    for n in range(N+1):
        pa=sum(a for a,f in zip(x,A[1]) if f); pb=sum(b for b,f in zip(y,B[1]) if f)
        assert pa==pb,('mismatch',K,n,mask)
        if n<N:x=step(A,x); y=step(B,y)
    print('PROVED all n for K=',K,'mask',mask,flush=True)

if __name__=='__main__':
    if len(sys.argv)>1:
        K=int(sys.argv[1]); mask=tuple(map(int,sys.argv[2])) if len(sys.argv)>2 else (1,1,1)
        exact_check(K,mask,'--dump' in sys.argv,next((int(a.split('=')[1]) for a in sys.argv if a.startswith('--eval=')),None))
    else:
        for k in range(1,6):exact_check(k)
