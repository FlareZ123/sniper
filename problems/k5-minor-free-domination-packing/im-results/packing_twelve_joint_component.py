"""Joint weighted port/leaf packing relaxation; no host-order cutoff."""
import packing_twelve_rotation_extension as r
from itertools import product, permutations, combinations
from functools import lru_cache
from collections import Counter
import sys,time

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
print('COMPONENT COUNTS', [len(r.COMP[k]) for k in range(1,7)],flush=True)

@lru_cache(None)
def local_opt(n,es,ss,pure,T,act,ports,u):
    best=-10**9
    for hp,m in r.indsets(n,es,pure):
        leaf=0
        for j,sq in enumerate(ss):
            if len(sq)!=2:continue
            a,b=sq
            if act[a]>>j&1 and bool(m>>a&1)!=bool(m>>b&1):leaf+=1
        x=16*hp-6*sum(u[i] for i in range(n) if m>>i&1)+2*leaf
        for ht,t in r.indsets(n,es,T&~m):
            count=0
            for j,sq in enumerate(ss):
                if len(sq)!=2:continue
                a,b=sq
                count+=sum(not(m>>v&1) and not(t>>w&1) and bool(ports[v]>>j&1) for v,w in ((a,b),(b,a)))
            best=max(best,x+16*ht+5*count)
    return best

@lru_cache(None)
def comp_states(n,es,ts,q):
    out={};cnt=0
    for ss,left,nb in r.squares(n,es,ts,q):
        opts=r.patterns(n,es,ss,left,nb,ts)
        if any(not o for o in opts):continue
        opts=[compact(o) for o in opts]
        ch=q-left;A=2*len(es)-sum({2:1,3:2,4:4}[len(sq)] for sq in ss);S=sum(map(len,ss))
        prof=[];masks=[sum(1<<j for j,sq in enumerate(ss) if len(sq)==2 and v==sq[1]) for v in range(n)]
        def rec(v,B,W,ov,act,gu,bmax):
            nonlocal cnt
            if v==n:
                if act:return
                oo=sum(len(sq)==2 and all(prof[w][9]>>j&1 for w in sq) for j,sq in enumerate(ss))
                pure=sum((x[2]==0)<<i for i,x in enumerate(prof));T=sum(x[5]<<i for i,x in enumerate(prof));u=tuple(x[3] for x in prof)
                base=-6*(S+B)+3*sum(u)-4*sum(max(0,x[2]-3) for x in prof)
                score=base+local_opt(n,es,ss,pure,T,tuple(x[6] for x in prof),tuple(x[7] for x in prof),u)
                key=(ch,A,B,W,ov%2,gu-oo,bmax)
                out[key]=min(out.get(key,10**9),score);cnt+=1
                return
            for x in opts[v]:
                if B+W+x[0]+x[1]>2*left or (act^x[6])&masks[v]:continue
                prof.append(x);rec(v+1,B+x[0],W+x[1],ov+x[4],act^x[6],gu+x[10],max(bmax,x[0]));prof.pop()
        rec(0,0,0,0,0,0,0)
    print('comp',n,es,ts,'q',q,'local profiles',cnt,'states',len(out),flush=True)
    return out

def merge(X,Y,q):
    out={}
    for (ch,A,B,W,par,g,bmax),x in X.items():
        for (c,a,b,w,p,gg,bm),y in Y.items():
            left=q-ch-c
            if A+a>left or B+W+b+w>2*left or max(bmax,bm)>left:continue
            key=(ch+c,A+a,B+b,W+w,par^p,g+gg,max(bmax,bm))
            out[key]=min(out.get(key,10**9),x+y)
    return out

@lru_cache(None)
def iso_states(n,exc,q):
    out={(0,0,0,0,0,0,0):0}
    for i in range(n):out=merge(out,comp_states(1,(),(1 if exc and i==0 else 0,),q),q)
    return out

def run(D,h,q,only=None):
    C=2*D-12-3*(D-h);De=(C-q)//2;t=D-h;R=3*h+D
    kmax=6 if (D,h,q)==(10,9,5) else q+q//2*t;assert kmax<=6 and t in (0,1)
    baseline=6*R-4*De;idx=0;worst=10**9;fails=0;start=time.time();tot=0;terminal=Counter()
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
            for (ch,A,B,W,par,g,bmax),s in dp.items():
                if B<q-ch or par or g<0:continue
                score=baseline+s;minv=min(minv,score);states+=1
                if score<=192:bad[(exc,ch,A,B,W,bmax,score)]+=1
        if (D,h,q)==(10,9,5):
            for (exc,ch,A,B,W,bmax,score),count in bad.items():
                signature=(idx,ch,A,B,W,bmax,score)
                allowed={(25,0,4,10,0,2,191),(39,0,5,10,0,2,184),(39,0,5,10,0,2,189),(60,1,4,8,0,2,180)}
                assert signature in allowed, (cs,signature)
                assert (idx==25 and 0<=exc<5) or (idx==39 and 2<=exc<7) or (idx==60 and exc==5)
                terminal[signature]+=count
        tot+=states;fails+=sum(bad.values());worst=min(worst,minv)
        print('GRAPH',idx,cs,'states',states,'min',minv,'fails',sum(bad.values()),'signatures',dict(bad),'sec',round(time.time()-start,2),flush=True);idx+=1
    print('RESULT',D,h,q,'states',tot,'min',worst,'fails',fails,'sec',round(time.time()-start,2),flush=True)
    if (D,h,q)==(10,9,5) and only is None:
        assert (idx,tot,worst,fails)==(73,8720,180,16)
        assert terminal=={(25,0,4,10,0,2,191):5,(39,0,5,10,0,2,184):5,(39,0,5,10,0,2,189):5,(60,1,4,8,0,2,180):1}
        print('PASS: all surviving states in the three analytic terminal classes')
    return tot,worst,fails
if __name__=='__main__':
    case=tuple(map(int,sys.argv[1:4]));only=int(sys.argv[4]) if len(sys.argv)>4 else None
    run(*case,only=only)
