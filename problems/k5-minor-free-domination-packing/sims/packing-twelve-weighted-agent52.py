import itertools as it
from collections import Counter
from functools import lru_cache
import time,sys

# Connected triangle-free graphs with at most five edges. At k=5:
# six trees on six vertices, and C5 / C4 with one leaf on five.
COMP={
  1:[(2,((0,1),))],
  2:[(3,((0,1),(1,2)))],
  3:[(4,((0,1),(1,2),(2,3))),(4,((0,1),(0,2),(0,3)))],
  4:[(5,((0,1),(1,2),(2,3),(3,4))),(5,((0,1),(0,2),(0,3),(3,4))),(5,((0,1),(0,2),(0,3),(0,4))),(4,((0,1),(1,2),(2,3),(0,3)))],
  5:[(6,((0,1),(1,2),(2,3),(3,4),(4,5))),
     (6,((0,1),(0,2),(0,3),(0,4),(0,5))),
     (6,((0,1),(0,2),(0,3),(0,4),(4,5))),
     (6,((0,1),(0,2),(0,3),(3,4),(3,5))),
     (6,((0,1),(0,2),(0,3),(3,4),(4,5))),
     (6,((0,1),(0,2),(2,3),(0,4),(4,5))),
     (5,((0,1),(1,2),(2,3),(3,4),(0,4))),
     (5,((0,1),(1,2),(2,3),(0,3),(0,4)))],
}
def components(k):return COMP[k]

@lru_cache(None)
def graph_components(k,lo=1):
    if k==0:return ((),)
    out=[]
    for j in range(lo,k+1):
        for ix,c in enumerate(components(j)):
            for tail in graph_components(k-j,j):
                if tail and tail[0][:2]<(j,ix):continue
                out.append(((j,ix,c),)+tail)
    return tuple(out)

def graphs(h,k):
    for cs in graph_components(k):
        es=[];n=0
        for _,_,(v,e) in cs:
            es.extend((a+n,b+n) for a,b in e);n+=v
        if n<=h:yield tuple(sorted(es))

def weights(h,t):
    if t==0:yield (0,)*h
    elif t==1:
        for v in range(h):yield tuple(int(i==v) for i in range(h))
    elif t==2:
        for v in range(h):yield tuple(2*int(i==v) for i in range(h))
        for a,b in it.combinations(range(h),2):yield tuple(int(i in (a,b)) for i in range(h))
    else:raise ValueError(t)

@lru_cache(None)
def indsets(h,es,pure):
    return tuple((m.bit_count(),tuple(i for i in range(h) if m>>i&1)) for m in range(1<<h) if m&~pure==0 and all(not(m>>a&1 and m>>b&1) for a,b in es))

def sqpatterns(h,es):
    eid={tuple(sorted(e)):i for i,e in enumerate(es)}
    ne=[[] for _ in range(h)]
    for a,b in es:ne[a].append(b);ne[b].append(a)
    pats=[]
    for i,(a,b) in enumerate(es):pats.append((0,(i,),(a,b)))
    for v in range(h):
        for a,b in it.combinations(ne[v],2):pats.append((1,tuple(sorted((eid[tuple(sorted((a,v)))],eid[tuple(sorted((b,v)))]))),(a,b,v)))
    for vs in it.combinations(range(h),4):
        for v in it.permutations(vs[1:]):
            cyc=(vs[0],)+v
            if cyc[1]>cyc[-1]:continue
            e=tuple(tuple(sorted((cyc[i],cyc[(i+1)%4]))) for i in range(4))
            if all(x in eid for x in e):pats.append((2,tuple(sorted(eid[x] for x in e)),vs))
    return pats,ne

def square_configs(h,es,ts,q):
    pats,ne=sqpatterns(h,es)
    cap=[sum(1+ts[w] for w in ns) for ns in ne]
    r=[4+x for x in ts]
    ds=list(map(len,ne));sc=[0]*len(es);sq=[0]*h
    def rec(j,left):
        A=[0]*h
        for i,(a,b) in enumerate(es):A[a]+=2-sc[i];A[b]+=2-sc[i]
        if sum(A)//2<=left:
            yield left,tuple(sq),tuple(A),tuple(2-x for x in sc)
        for i in range(j,len(pats)):
            c,edges,vs=pats[i]
            if c>left or any(sc[e]>=2 for e in edges) or any(sq[v]>=min(cap[v],r[v]) for v in vs):continue
            for e in edges:sc[e]+=1
            for v in vs:sq[v]+=1
            yield from rec(i,left-c)
            for v in vs:sq[v]-=1
            for e in edges:sc[e]-=1
    yield from rec(0,q)

def distributions(lo,hi,B):
    n=len(lo);m=sum(lo)
    if m>B:return
    out=list(lo)
    def rec(i,left):
        if i==n:yield tuple(out);return
        for a in range(min(hi[i]-lo[i],left)+1):
            out[i]=lo[i]+a
            yield from rec(i+1,left-a)
    yield from rec(0,B-m)

def evaluate(h,es,ts,sq,A,b,De,threshold,octagonal=False,remaining_charge=0):
    r=[4+t for t in ts];d=Counter(v for e in es for v in e)
    opts=[]
    for v in range(h):
        o=[]
        for j in range(r[v]-d[v]+1):
            if A[v]+2*j>2*b[v]:continue
            if j and b[v]<(j+(j<r[v])):continue
            u=min(r[v]-d[v]-j,2*(sq[v]+b[v]-d[v]-j))
            if u<0:continue
            o.append((j,u))
        if not o:return None
        opts.append(o)
    p=sum(r)-sum(sq)-sum(b)
    worst=999;example=None
    for ou in it.product(*opts):
        pure=sum(1<<i for i,(o,u) in enumerate(ou) if o==0)
        E=De+sum(max(0,o-3) for o,u in ou)
        ins=indsets(h,es,pure)
        # In an octagonal host, equality B=2q' forces all bad faces
        # to be two-high pentagons; isolated S-edge with one square and
        # one bad corner per pure endpoint is a clean edge.
        K=0
        if octagonal and De==0 and sum(b)==2*remaining_charge:
            K=sum(d[a]==d[b0]==sq[a]==sq[b0]==b[a]==b[b0]==A[a]==A[b0]==1 and ou[a][0]==ou[b0][0]==0 for a,b0 in es)
        for w in it.product(*(range(u+1) for o,u in ou)):
            u=sum(w)
            best=0
            for m,vs in ins:
                up=sum(w[i] for i in vs)
                N=max(0,(6*p+3*u-6*up-4*E+6*((K+1)//2)+5)//6)
                a=m+(3*N+7)//8
                if a>best:best=a
                if best>=threshold:break
            if best<worst:worst=best;example=(tuple(o for o,u in ou),w,p,b,sq,A,E)
            if best<threshold:return worst,example
    return worst,example

def run(D,h,q,threshold=13,stop=True):
    BUD=2*D-12-3*(D-h);assert 0<=q<=BUD
    De=(BUD-q)//2;t=D-h
    kmax=q+(q//2 if t==1 else q+1 if t==2 else 0)
    nprof=0;nfail=0;worst=999;first=None;start=time.time();seen=set()
    for k in range(kmax+1):
        for es in graphs(h,k):
            d=Counter(v for e in es for v in e)
            for ts in weights(h,t):
                tw=sum(ts[v]*d[v] for v in range(h))
                if 2*k>2*q+tw:continue
                if any(d[v]>4+ts[v] for v in range(h)):continue
                for left,sq,A,AE in square_configs(h,es,ts,q):
                    if any(sq[v]*2+A[v]<2*d[v] for v in range(h)):continue
                    lo=[(a+1)//2 for a in A];hi=[min(left,4+ts[v]-sq[v]) for v in range(h)]
                    for i,(a,b0) in enumerate(es):
                        lo[a]=max(lo[a],AE[i]);lo[b0]=max(lo[b0],AE[i])
                    if any(a>b for a,b in zip(lo,hi)):continue
                    for b in distributions(lo,hi,2*left):
                        if sum(max(0,a-bv) for a,bv in zip(A,b))>2*left-sum(b):continue
                        key=(es,ts,left,sq,A,b)
                        if key in seen:continue
                        seen.add(key)
                        rr=evaluate(h,es,ts,sq,A,b,De,threshold,D==10,left)
                        if rr is None:continue
                        nprof+=1
                        value,ex=rr
                        if value<worst:worst=value
                        if value<threshold:
                            nfail+=1
                            if first is None:first=(es,ts,q,ex,value)
                            if stop:
                                print('FAIL',D,h,q,'nprof',nprof,'first',first,'sec',round(time.time()-start,2),flush=True);return False
        print('K DONE',D,h,q,k,'profiles',nprof,'fails',nfail,'worst',worst,'sec',round(time.time()-start,2),flush=True)
    print('RESULT',D,h,q,'profiles',nprof,'fails',nfail,'worst',worst,'first',first,'sec',round(time.time()-start,2),flush=True)
    return nfail==0
if __name__=='__main__':
    if len(sys.argv)>1:
        D,h,q=map(int,sys.argv[1:4]);assert run(D,h,q,int(sys.argv[4]) if len(sys.argv)>4 else 13)
    else:
        for D,h,qs in [(7,7,range(3)),(8,8,range(4)),(9,7,range(1)),(9,8,range(4)),(10,8,range(3))]:
            for q in qs:assert run(D,h,q)
        print('PASS: every enumerated profile forces packing at least 13')
