import packing_twelve_rotation_extension as r
from itertools import product, permutations, combinations
from functools import lru_cache
from collections import defaultdict, Counter
import sys,time

# Complete connected triangle-free graph representatives by induction on edges.
# Degree-group canonical labeling is exact: every isomorphism preserves degree.
def canonical(n,es):
    ds=[sum(v in e for e in es) for v in range(n)]
    groups=[tuple(v for v in range(n) if ds[v]==d) for d in sorted(set(ds))]
    best=None
    for order in product(*(permutations(g) for g in groups)):
        seq=sum(order,()); lab={v:i for i,v in enumerate(seq)}
        code=tuple(sorted(tuple(sorted((lab[a],lab[b]))) for a,b in es))
        if best is None or code<best:best=code
    return n,best

def extend_components(kmax):
    for k in range(5,kmax+1):
        out=set()
        for n,es in r.COMP[k-1]:
            E=set(es);nb=[set() for _ in range(n)]
            for a,b in es:nb[a].add(b);nb[b].add(a)
            for v in range(n):out.add(canonical(n+1,es+((v,n),)))
            for a,b in combinations(range(n),2):
                if (a,b) not in E and not(nb[a]&nb[b]):out.add(canonical(n,es+((a,b),)))
        r.COMP[k]=sorted(out)
    r.components.cache_clear()

def compact(opts):
    return tuple(sorted({x[:8]+((),)+x[9:] for x in opts}))

extend_components(6)
assert [len(r.COMP[k]) for k in range(1,7)]==[1,1,2,4,8,18]

# For a fixed local profile, maximize a linear certificate on this component.
# 3/8 bound, overlap-leaf deletion, and port count/2 all admit additive weights.
@lru_cache(None)
def local_opt(n,es,ss,pure,T,act,ports,overlaps,u):
    ne=r.neighbors(n,es);b2=b3=-10**9
    for H,m in r.indsets(n,es,pure):
        leaf_o=0;leaf_n=0;count=0
        for j,sq in enumerate(ss):
            if len(sq)!=2:continue
            a,b=sq
            for v,w in ((a,b),(b,a)):
                if not(m>>v&1) and not((m&T)>>w&1) and ports[v]>>j&1:count+=1
            if act[a]>>j&1 and bool(m>>a&1)!=bool(m>>b&1):
                selected=a if m>>a&1 else b;v=b if selected==a else a
                if not(T>>selected&1):
                    if overlaps[v]>>j&1:leaf_o+=1
                    else:leaf_n+=1
        Ts=sum(1 for v in range(n) if T>>v&1 and not(m>>v&1) and not(ne[v]&m&T))
        x=16*H-6*sum(u[i] for i in range(n) if m>>i&1 and not(T>>i&1))
        b2=max(b2,x+2*(leaf_o+leaf_n))
        b3=max(b3,x+3*count+6*Ts+2*leaf_o)
    return b2,b3

def insert(d,key,val):
    # Pareto minima: if an easier profile is dominated by a harder one, discard it.
    a,b=val
    vals=d.get(key)
    if vals is None:d[key]=[val];return
    if any(x<=a and y<=b for x,y in vals):return
    d[key]=[(x,y) for x,y in vals if not(a<=x and b<=y)]+[val]

@lru_cache(None)
def comp_states(n,es,ts,q):
    out={};cnt=0
    for ss,left,nb in r.squares(n,es,ts,q):
        opts=r.patterns(n,es,ss,left,nb,ts)
        if any(not o for o in opts):continue
        opts=[compact(o) for o in opts]
        ch=q-left;A=2*len(es)-sum({2:1,3:2,4:4}[len(sq)] for sq in ss);S=sum(map(len,ss))
        # For a component allow odd overlap parity and a deficit of double-U corners,
        # since other components can pay them. Active square endpoints must match.
        prof=[];masks=[sum(1<<j for j,sq in enumerate(ss) if len(sq)==2 and v==sq[1]) for v in range(n)]
        def rec(v,B,W,ov,act,gu,bmax):
            nonlocal cnt
            if v==n:
                if act:return
                oo=sum(len(sq)==2 and all(prof[w][9]>>j&1 for w in sq) for j,sq in enumerate(ss))
                pure=sum((x[2]==0 or x[5])<<i for i,x in enumerate(prof));T=sum(x[5]<<i for i,x in enumerate(prof));u=tuple(x[3] for x in prof)
                base=-6*(S+B)+3*sum(u)-4*sum(max(0,x[2]-3) for x in prof)
                s2,s3=local_opt(n,es,ss,pure,T,tuple(x[6] for x in prof),tuple(x[7] for x in prof),tuple(x[9] for x in prof),u)
                insert(out,(ch,A,B,W,ov%2,gu-oo,bmax),(base+s2,base+s3));cnt+=1
                return
            for x in opts[v]:
                if B+W+x[0]+x[1]>2*left or (act^x[6])&masks[v]:continue
                prof.append(x);rec(v+1,B+x[0],W+x[1],ov+x[4],act^x[6],gu+x[10],max(bmax,x[0]));prof.pop()
        rec(0,0,0,0,0,0,0)
    print('comp',n,es,ts,'q',q,'local profiles',cnt,'states',sum(map(len,out.values())),flush=True)
    return out

def merge(X,Y,q):
    out={}
    for (ch,A,B,W,par,g,bmax),vals in X.items():
        for (c,a,b,w,p,gg,bm),vv in Y.items():
            left=q-ch-c
            if A+a>left or B+W+b+w>2*left or max(bmax,bm)>left:continue
            key=(ch+c,A+a,B+b,W+w,par^p,g+gg,max(bmax,bm))
            for x,y in vals:
                for xx,yy in vv:insert(out,key,(x+xx,y+yy))
    return out

@lru_cache(None)
def iso_states(n,exc,q):
    out={(0,0,0,0,0,0,0):[(0,0)]}
    for i in range(n):out=merge(out,comp_states(1,(),(1 if exc and i==0 else 0,),q),q)
    return out

def run(D,h,q,only=None):
    C=2*D-12-3*(D-h);De=(C-q)//2;t=D-h;R=3*h+D
    kmax=q+q//2*t;assert kmax<=6 and t in (0,1)
    baseline=6*R-4*De;idx=0;worst=10**9;fails=0;start=time.time();tot=0
    for k in range(2,kmax+1):
      for cs in r.components(k):
        nz=sum(c[2] for c in cs)
        if nz>h:continue
        if only is not None and idx!=only:idx+=1;continue
        minv=10**9;bad=Counter();states=0
        for exc in (range(min(h,nz+1)) if t else [-1]):
            dp=iso_states(h-nz,exc==nz,q);off=0
            for _,_,n,es in cs:
                ts=tuple(int(i+off==exc) for i in range(n));off+=n
                if any(sum(v in e for e in es)>4+ts[v] for v in range(n)):dp={};break
                dp=merge(dp,comp_states(n,es,ts,q),q)
            for (ch,A,B,W,par,g,bmax),vals in dp.items():
                if B<q-ch or par or g<0:continue
                for s2,s3 in vals:
                    score=baseline+max(s2,s3);minv=min(minv,score);states+=1
                    if score<=192:bad[(exc,ch,A,B,W,bmax,score)]+=1
        tot+=states;fails+=sum(bad.values());worst=min(worst,minv)
        print('GRAPH',idx,cs,'states',states,'min',minv,'fails',sum(bad.values()),'signatures',dict(bad),'sec',round(time.time()-start,2),flush=True);idx+=1
    print('RESULT',D,h,q,'states',tot,'min',worst,'fails',fails,'sec',round(time.time()-start,2),flush=True)
    return tot,worst,fails
EXPECTED={(10,10,5):(1640,211,0),(10,9,4):(2422,204,0),(9,9,5):(1636,179,16)}
if __name__=='__main__':
    cases=[tuple(map(int,sys.argv[1:4]))] if len(sys.argv)>1 else list(EXPECTED)
    for case in cases:
        only=int(sys.argv[4]) if len(sys.argv)>4 else None
        result=run(*case,only=only)
        if only is None and case in EXPECTED:assert result==EXPECTED[case],(case,result)
    print('PASS: expected component-DP certificates')
