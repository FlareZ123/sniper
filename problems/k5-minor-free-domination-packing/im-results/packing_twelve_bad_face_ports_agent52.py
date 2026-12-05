#!/usr/bin/env python3
"""Quartic high-charge joint port/leaf and saturated LO--LO port certificate.
Adapted from packing_twelve_ordinary_weighted_dp.py, Git blob 5de9e964e9c3e60d436c66ca060d58053ec07cfe.
See packing-twelve-bad-face-ports-agent52.md. Standard library only.
"""
from itertools import product, permutations, combinations
from functools import lru_cache
from collections import Counter, defaultdict
import time,sys

# Packed corner count vector, fields LL,LH,HH,LO,HO,OO (5 bits each).
# All admitted totals are <=16, so no carry in accepted additions.
BASE=32
WGT=tuple(BASE**i for i in range(6))
def vecnum(xs):return sum(x*w for x,w in zip(xs,WGT))
def vecparts(v):return tuple((v>>(5*i))&31 for i in range(6))
def ctype(a,b,LS):
    if a<LS:
        return 2 if b<LS else 1 if b==LS else 4
    if a==LS:return 0 if b==LS else 3
    return 5

def face_types(q,epsilon,Qmax):
    ans=set()
    for n in range(5,7+Qmax):
      for ns in range(max(0,8-n),min(n,8+epsilon-n)+1):
        excess=n+ns-8;Q=max(0,n-6)
        if Q>Qmax:continue
        for ss in combinations(range(n),ns):
          s=tuple(int(i in ss) for i in range(n))
          if s!=min(tuple(x[i:]+x[:i]) for x in (s,s[::-1]) for i in range(n)):continue
          forbidden=[]
          for u,v in combinations(range(n),2):
            if not(s[u-1] or s[u]) or not(s[v-1] or s[v]):continue
            L=v-u+sum(s[u:v]);L2=n+ns-L
            def ok(l,a,b):return (3<=l<=4 and (a or b)) or (5<=l<=6 and a and b)
            if ok(L,s[u],s[v-1]) and ok(L2,s[v],s[u-1]):forbidden.append((u,v))
          for c in range(2 if n==5 else 1,min(4 if n==5 else n,q+int(n==5))+1):
            ch=c-int(n==5)
            for hi in combinations(range(n),c):
              high=set(hi)
              if any(u not in high and v not in high for u,v in forbidden):continue
              vs=0
              for u in high:
                a=0 if s[u-1] and (u-1)%n in high else 1 if s[u-1] else 2
                b=0 if s[u] and (u+1)%n in high else 1 if s[u] else 2
                a,b=sorted((a,b));vs+=WGT[ctype(a,b,1)]
              ans.add((ch,excess,Q,vs))
    return sorted(ans)

@lru_cache(None)
def face_sets(q,epsilon,Qmax):
    ft=face_types(q,epsilon,Qmax)
    dp={(0,0,0):{0}}
    for ch in range(q+1):
      for ex in range(epsilon+1):
        for Q in range(Qmax+1):
          st=dp.get((ch,ex,Q),set())
          if not st:continue
          for c,e,f,v in ft:
            if ch+c>q or ex+e>epsilon or Q+f>Qmax:continue
            dp.setdefault((ch+c,ex+e,Q+f),set()).update(x+v for x in st)
    exact=[set().union(*(v for (c,e,f),v in dp.items() if c==ch)) for ch in range(q+1)]
    down=[];prev=set()
    for ch in range(q+1):
      st=set(exact[ch])|prev;todo=list(st-prev)
      while todo:
        v=todo.pop()
        for i,w in enumerate(WGT):
          if (v>>(5*i))&31 and v-w not in st:
            st.add(v-w);todo.append(v-w)
      down.append(st);prev=st
    print('face signatures',q,epsilon,Qmax,'types',len(ft),'exact',list(map(len,exact)),'down',list(map(len,down)),flush=True)
    return exact,down

@lru_cache(None)
def canonical(n,es):
    ds=[sum(v in e for e in es) for v in range(n)]
    groups=[tuple(v for v in range(n) if ds[v]==d) for d in sorted(set(ds))]
    best=None
    for order in product(*(permutations(g) for g in groups)):
        seq=sum(order,()); lab={v:i for i,v in enumerate(seq)}
        code=tuple(sorted(tuple(sorted((lab[a],lab[b]))) for a,b in es))
        if best is None or code<best:best=code
    return n,best

COMP={1:[(2,((0,1),))]}
def extend_components(kmax):
    for k in range(2,kmax+1):
      if k in COMP:continue
      out=set()
      for n,es in COMP[k-1]:
        E=set(es);nb=[set() for _ in range(n)]
        for a,b in es:nb[a].add(b);nb[b].add(a)
        for v in range(n):
          if len(nb[v])<4:out.add(canonical(n+1,es+((v,n),)))
        for a,b in combinations(range(n),2):
          if len(nb[a])<4 and len(nb[b])<4 and (a,b) not in E and not(nb[a]&nb[b]):out.add(canonical(n,es+((a,b),)))
      COMP[k]=sorted(out)
    components.cache_clear()
    print('connected counts',[len(COMP[k]) for k in range(1,kmax+1)],flush=True)

@lru_cache(None)
def components(k,lo=1):
    if k==0:return ((),)
    ans=[]
    for j in range(lo,k+1):
      for ix,(n,e) in enumerate(COMP[j]):
        for tail in components(k-j,j):
          if tail and tail[0][:2]<(j,ix):continue
          ans.append(((j,ix,n,e),)+tail)
    return tuple(ans)

# Generate square multisets with monotone cap pruning; need enough side
# incidences to leave A<=q-charge. A square uses 1,2,4 high-S sides.
def squares(n,es,ts,q):
    ne=[set() for _ in range(n)]
    for a,b in es:ne[a].add(b);ne[b].add(a)
    E=set(es);ei={e:i for i,e in enumerate(es)}
    opts=[(e,(ei[e],),0) for e in es]
    opts += [((a,v,b),tuple(ei[tuple(sorted(e))] for e in ((a,v),(v,b))),1) for v in range(n) for a,b in combinations(sorted(ne[v]),2)]
    for vs in combinations(range(n),4):
      for rest in permutations(vs[1:]):
        cyc=(vs[0],)+rest
        if cyc[1]>cyc[-1]:continue
        sides=tuple(tuple(sorted((cyc[i],cyc[(i+1)%4]))) for i in range(4))
        if all(e in E for e in sides):opts.append((cyc,tuple(ei[e] for e in sides),2))
    cap=[min(4+ts[v],sum(1+ts[w] for w in ne[v])) for v in range(n)]
    side=[2]*len(es);sq=[];chosen=[]
    conflict=[]
    for vs,ss,c in opts:
        vv=set(vs);S=set(ss);bad=set()
        for j,(ww,tt,_) in enumerate(opts):
            inter=vv.intersection(ww)
            if len(inter)>2 or (len(inter)==2 and not S.intersection(tt)):bad.add(j)
        conflict.append(bad)
    def rec(j,ch,A):
        if A<=q-ch:yield tuple(sq),q-ch,A,ne
        if j==len(opts):return
        # Any additional square uses >= as many high corners as high sides.
        if A-sum(cap)>q-ch:return
        for i in range(j,len(opts)):
          vs,ss,c=opts[i]
          if ch+c>q or any(cap[v]==0 for v in vs) or any(side[e]==0 for e in ss) or any(jj in conflict[i] for jj in chosen):continue
          for v in vs:cap[v]-=1
          for e in ss:side[e]-=1
          sq.append(vs);chosen.append(i);yield from rec(i,ch+c,A-len(ss));chosen.pop();sq.pop()
          for v in vs:cap[v]+=1
          for e in ss:side[e]+=1
    yield from rec(0,0,2*len(es))

# (B,W,o,u,overlap,T,active mask,eligible port mask,bad corner vector,active overlap mask,good double-U corners)
@lru_cache(None)
def local(nbr,spec,q,r,h):
    d=len(nbr);out=set();LS=h;O=h+1
    dirs=set(permutations(nbr+(LS,)*(r-d)))
    for dd in dirs:
        if d and dd[0]!=nbr[0]:continue
        ls=[i for i in range(r) if dd[i]==LS]
        for ob in product((LS,O),repeat=len(ls)):
            ds=list(dd)
            for i,a in zip(ls,ob):ds[i]=a
            if not d and tuple(ds)!=min(tuple(ds[i:]+ds[:i]) for i in range(r)):continue
            cs=[tuple(sorted((ds[i],ds[(i+1)%r]))) for i in range(r)]
            cands=[[i for i,c in enumerate(cs) if c==req] for j,req,kind in spec]
            if any(not a for a in cands):continue
            for assign in product(*cands):
                if len(set(assign))<len(assign):continue
                lab={i:(j,kind) for i,(j,req,kind) in zip(assign,spec)}
                opt=[i for i,c in enumerate(cs) if i not in lab and c==(LS,LS)]
                for gbits in product((0,1),repeat=len(opt)):
                    good={i for i,b in zip(opt,gbits) if b}
                    bad=tuple(sorted(cs[i] for i in range(r) if i not in good and i not in lab))
                    B=len(bad)
                    if B>q:continue
                    W=sum(c==(O,O) or c[1]<LS for c in bad)
                    if B+W>2*q:continue
                    bv=sum(WGT[ctype(a,b,LS)] for a,b in bad)
                    ue=[];T=0;dbl=0
                    for i,x in enumerate(ds):
                        if x!=LS:continue
                        sides=((i-1)%r,i);sq=[lab[k] for k in sides if k in lab];ng=sum(k in good for k in sides)
                        if len(sq)==2 and all(kind==2 for j,kind in sq):T=1
                        if ng==2:dbl+=1
                        if len(sq)==2 or ng==2 or any(kind==3 for j,kind in sq):continue
                        ue.append((i,ng,tuple(j for j,kind in sq)))
                    for ub in product((0,1),repeat=len(ue)):
                        U=sum(ub);Ov=sum(b and ng for b,(i,ng,sq) in zip(ub,ue));act=0;port=0;ao=0
                        uidx={i for bit,(i,ng,sq) in zip(ub,ue) if bit}
                        gu=sum(i in uidx and (i+1)%r in uidx for i in good)
                        for bit,(i,ng,sq) in zip(ub,ue):
                            if sq:
                                if bit:
                                    act|=1<<sq[0]
                                    if ng:ao|=1<<sq[0]
                                elif ng==1:port|=1<<sq[0]
                        bp=sum(((i-1)%r in good and ds[(i+1)%r]==O) or (i in good and ds[(i-1)%r]==O) for i,x in enumerate(ds) if x==LS and i not in uidx)
                        out.add((B,W,ds.count(O),U,Ov,T,act,port,bv,ao,gu,dbl,bp))
    return tuple(sorted(out))

def patterns(h,es,ss,q,nb,ts):
    spec=[[] for _ in range(h)]
    for j,sq in enumerate(ss):
        for i,v in enumerate(sq):
            if len(sq)==4:req=tuple(sorted((sq[i-1],sq[(i+1)%4])))
            else:req=tuple(sorted((sq[i-1] if i>0 else h,sq[i+1] if i<len(sq)-1 else h)))
            spec[v].append((j,req,len(sq)))
    return [local(tuple(sorted(nb[v])),tuple(spec[v]),q,4+ts[v],h) for v in range(h)]

@lru_cache(None)
def indsets(n,es,mask):
    return sorted(((m.bit_count(),m) for m in range(1<<n) if m&~mask==0 and not any(m>>a&1 and m>>b&1 for a,b in es)),reverse=True)

@lru_cache(None)
def local_opt(n,es,ss,pure,T,act,ports,overlaps,u,dbl,clean):
    best=[-10**9]*5
    for hp,m in indsets(n,es,pure):
        o=nn=0;g=0;exc=[0]*n
        for j,sq in enumerate(ss):
            if len(sq)!=2:continue
            a,b=sq
            for v,w in ((a,b),(b,a)):
                if not(m>>v&1) and ports[v]>>j&1:g+=1;exc[w]+=1
            if act[a]>>j&1 and bool(m>>a&1)!=bool(m>>b&1):
                v=b if m>>a&1 else a
                if overlaps[v]>>j&1:o+=1
                else:nn+=1
        x=16*hp-6*sum(u[i] for i in range(n) if m>>i&1)
        gd=sum(dbl[i] for i in range(n) if not(m>>i&1));gb=int(clean and m!=3)
        for ht,t in indsets(n,es,T&~m):
            gs=g-sum(exc[w] for w in range(n) if t>>w&1);v=10*(x+16*ht)
            vals=(v+20*(o+nn),v+50*gs+20*(o+nn),v+46*gs+16*gd+20*o+12*nn,v+46*gs+16*gd+31*gb+20*o+12*nn,v+46*gs+16*gd+31*gb+20*o)
            for i,z in enumerate(vals):best[i]=max(best[i],z)
    return tuple(best)


def insert(d,key,val):
    vals=d.get(key)
    if vals is None:d[key]=[val];return
    if any(all(a<=b for a,b in zip(x,val)) for x in vals):return
    d[key]=[x for x in vals if not all(a<=b for a,b in zip(val,x))]+[val]

@lru_cache(None)
def comp_states(n,es,ts,q,epsilon,Qmax,usefaces):
    out={};cnt=0;sqcnt=0
    exact,down=face_sets(q,epsilon,Qmax)
    for ss,left,A,nb in squares(n,es,ts,q):
        opts=patterns(n,es,ss,left,nb,ts)
        if any(not o for o in opts):continue
        if not usefaces:opts=[tuple(sorted({x[:8]+(0,)+x[9:] for x in opt})) for opt in opts]
        ch=q-left;S=sum(map(len,ss));sqcnt+=1
        prof=[];masks=[sum(1<<j for j,sq in enumerate(ss) if len(sq)==2 and v==sq[1]) for v in range(n)]
        # B,W and vkey are redundant in exact face mode but retain prior monotone cuts.
        def rec(v,B,W,ov,act,gu,bmax,vkey):
            nonlocal cnt
            if v==n:
                if act:return
                oo=sum(len(sq)==2 and all(prof[w][9]>>j&1 for w in sq) for j,sq in enumerate(ss))
                pure=sum((x[2]==0)<<i for i,x in enumerate(prof));T=sum(x[5]<<i for i,x in enumerate(prof));u=tuple(x[3] for x in prof)
                base=-6*(S+B)+3*sum(u)-4*sum(max(0,x[2]-3) for x in prof)
                clean=int(n==2 and len(ss)==1 and len(ss[0])==2 and pure==3 and all(x[0]==1 and x[8]==WGT[1] for x in prof))
                val=local_opt(n,es,ss,pure,T,tuple(x[6] for x in prof),tuple(x[7] for x in prof),tuple(x[9] for x in prof),u,tuple(x[11] for x in prof),clean)
                delta=sum(x[12] for x in prof)-(vkey&31)
                val=val+(val[1]+50*delta,val[3]+46*delta)
                insert(out,(ch,A,B,W,ov%2,gu-oo,bmax,vkey),tuple(10*base+x for x in val));cnt+=1
                return
            for x in opts[v]:
                if B+W+x[0]+x[1]>2*left or (act^x[6])&masks[v]:continue
                nv=vkey+x[8]
                if usefaces and nv not in down[left]:continue
                prof.append(x);rec(v+1,B+x[0],W+x[1],ov+x[4],act^x[6],gu+x[10],max(bmax,x[0]),nv);prof.pop()
        rec(0,0,0,0,0,0,0,0)
    print('comp',n,es,ts,'q',q,'square multisets',sqcnt,'local profiles',cnt,'states',sum(map(len,out.values())),flush=True)
    return out

def merge(X,Y,q,epsilon,Qmax,usefaces):
    out={};exact,down=face_sets(q,epsilon,Qmax)
    for (ch,A,B,W,par,g,bmax,vkey),vals in X.items():
        for (c,a,b,w,p,gg,bm,vvkey),vv in Y.items():
            left=q-ch-c
            if A+a>left or B+W+b+w>2*left or max(bmax,bm)>left:continue
            v=vkey+vvkey
            if usefaces and v not in down[left]:continue
            key=(ch+c,A+a,B+b,W+w,par^p,g+gg,max(bmax,bm),v)
            for val in vals:
                for v in vv:insert(out,key,tuple(x+y for x,y in zip(val,v)))
    return out

@lru_cache(None)
def iso_states(n,exc,q,epsilon,Qmax,usefaces):
    out={(0,0,0,0,0,0,0,0):[(0,)*7]}
    for i in range(n):out=merge(out,comp_states(1,(),(1 if exc and i==0 else 0,),q,epsilon,Qmax,usefaces),q,epsilon,Qmax,usefaces)
    return out

def run(D,h,q,only=None,usefaces=True,max_k=None):
    assert (D,h,q) in ((9,9,6),(10,10,7),(10,10,8)) and usefaces
    C=2*D-12-3*(D-h);De=(C-q)//2;t=D-h;R=3*h+D
    Qmax=C-q;epsilon=2*(10-D);kmax=q+q//2*t;assert kmax<=8 and t in (0,1)
    extend_components(kmax);exact,down=face_sets(q,epsilon,Qmax)
    baseline=10*(6*R-4*De);idx=0;worst=10**9;fails=0;start=time.time();tot=0
    # Include k=0,1 as well; no reliance on separate low-k gates.
    for k in range((kmax if max_k is None else min(kmax,max_k))+1):
      for cs in components(k):
        nz=sum(c[2] for c in cs)
        if nz>h:continue
        if only is not None and idx!=only:idx+=1;continue
        minv=10**9;bad=Counter();states=0
        for exc in (range(min(h,nz+1)) if t else [-1]):
            dp=iso_states(h-nz,exc==nz,q,epsilon,Qmax,usefaces);off=0
            for _,_,n,es in cs:
                ts=tuple(int(i+off==exc) for i in range(n));off+=n
                if any(sum(v in e for e in es)>4+ts[v] for v in range(n)):dp={};break
                dp=merge(dp,comp_states(n,es,ts,q,epsilon,Qmax,usefaces),q,epsilon,Qmax,usefaces)
                if not dp:break
            for (ch,A,B,W,par,g,bmax,vkey),vals in dp.items():
                if B<q-ch or par or g<0 or (usefaces and vkey not in exact[q-ch]):continue
                for val in vals:
                    score=baseline+max(val if B==2*(q-ch) else val[:3]);minv=min(minv,score);states+=1
                    if score<=1920:bad[(exc,ch,A,B,W,bmax,vecparts(vkey),score)]+=1
        tot+=states;fails+=sum(bad.values());worst=min(worst,minv)
        print('GRAPH',idx,cs,'states',states,'min',minv,'fails',sum(bad.values()),'signatures',dict(bad) if sum(bad.values())<50 else 'omitted','sec',round(time.time()-start,2),flush=True);idx+=1
    print('RESULT',D,h,q,'states',tot,'min',worst,'fails',fails,'sec',round(time.time()-start,2),flush=True)
    return tot,worst,fails

if __name__=='__main__':
    run(*map(int,sys.argv[1:4]),only=int(sys.argv[4]) if len(sys.argv)>4 and sys.argv[4].isdigit() else None,max_k=next((int(x.split('=')[1]) for x in sys.argv if x.startswith('--max-k=')),None))
