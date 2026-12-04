"""Exact local-rotation relaxation for previously untested packing-twelve cases.
The high graph is generated from connected triangle-free components <=4 edges.
Adaptation of packing_twelve_small_k.py, generalized to degree-five highs,
all four-high squares, exterior excess, and h=9 (not a replay of D=8).
"""
from itertools import product, permutations, combinations, combinations_with_replacement
from collections import Counter
from functools import lru_cache
import argparse,time

def cd(n,d):return -(-n//d)
COMP={1:[(2,((0,1),))],2:[(3,((0,1),(1,2)))],3:[(4,((0,1),(1,2),(2,3))),(4,((0,1),(0,2),(0,3)))],4:[(5,((0,1),(1,2),(2,3),(3,4))),(5,((0,1),(0,2),(0,3),(3,4))),(5,((0,1),(0,2),(0,3),(0,4))),(4,((0,1),(1,2),(2,3),(0,3)))]}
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
def graphs(h,k):
    for cs in components(k):
        n=0;es=[]
        for j,ix,v,e in cs:
            es.extend((a+n,b+n) for a,b in e);n+=v
        if n<=h:yield tuple(sorted(es)),n

def sq_options(h,es):
    nb=[set() for _ in range(h)]
    for a,b in es:nb[a].add(b);nb[b].add(a)
    opts=[(e,(e,),0) for e in es]
    opts += [((a,v,b),tuple(sorted((tuple(sorted((a,v))),tuple(sorted((v,b)))))),1)
             for v in range(h) for a,b in combinations(sorted(nb[v]),2)]
    E=set(es)
    for vs in combinations(range(h),4):
      for rest in permutations(vs[1:]):
        cyc=(vs[0],)+rest
        if cyc[1]>cyc[-1]:continue
        sides=tuple(sorted(tuple(sorted((cyc[i],cyc[(i+1)%4]))) for i in range(4)))
        if all(e in E for e in sides):opts.append((cyc,sides,2))
    return opts,nb

def squares(h,es,ts,q):
    opts,nb=sq_options(h,es)
    cap=[min(4+ts[v],sum(1+ts[w] for w in nb[v])) for v in range(h)]
    maxf=sum(cap)//2
    for f in range(maxf+1):
      for ss in combinations_with_replacement(range(len(opts)),f):
        charge=sum(opts[j][2] for j in ss)
        if charge>q:continue
        sc=Counter(v for j in ss for v in opts[j][0]);
        if any(sc[v]>cap[v] for v in sc):continue
        side=Counter(e for j in ss for e in opts[j][1])
        if any(x>2 for x in side.values()):continue
        left=q-charge;A=2*len(es)-sum(side.values())
        if A>left:continue
        yield tuple(opts[j][0] for j in ss),left,nb

# (B,W,o,u,overlap,T,active mask,eligible port mask,bad stubs,active overlap mask,good double-U corners)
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
                    ue=[];T=0
                    for i,x in enumerate(ds):
                        if x!=LS:continue
                        sides=((i-1)%r,i);sq=[lab[k] for k in sides if k in lab];ng=sum(k in good for k in sides)
                        if len(sq)==2 and all(kind==2 for j,kind in sq):T=1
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
                        out.add((B,W,ds.count(O),U,Ov,T,act,port,bad,ao,gu))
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
def indsets(h,es,pure):
    return sorted(((m.bit_count(),m) for m in range(1<<h) if m&~pure==0 and not any(m>>a&1 and m>>b&1 for a,b in es)),reverse=True)

@lru_cache(None)
def neighbors(h,es):
    return tuple(sum(1<<w for a,b in es for w in ([b] if a==v else [a] if b==v else [])) for v in range(h))

def bound(h,es,ss,prof,p,De):
    pure=sum((x[2]==0 or x[5])<<i for i,x in enumerate(prof))
    T=sum(x[5]<<i for i,x in enumerate(prof));U=sum(x[3] for x in prof);E=De+sum(max(0,x[2]-3) for x in prof)
    best=0;bestinfo=None;ne=neighbors(h,es)
    L0=sum(1 for v,x in enumerate(prof) if not ne[v] and x[0]==0)
    impu=sum(x[3] for i,x in enumerate(prof) if not(pure>>i&1) or T>>i&1)
    if 8*(pure.bit_count()+L0)+6*p-4*E+3*impu>192:return 13,('average',)
    for H,m in indsets(h,es,pure):
        up=sum(x[3] for i,x in enumerate(prof) if m>>i&1 and not(T>>i&1))
        N=max(0,cd(6*p+3*U-6*up-4*E,6))
        if H+cd(3*N,8)>=13:return 13,(H,m,N,0)
        leaf_o=0;leaf_n=0;count=[0]*h
        for j,sq in enumerate(ss):
            if len(sq)!=2:continue
            a,b=sq
            for v,w in ((a,b),(b,a)):
                if not(m>>v&1) and not((m&T)>>w&1) and prof[v][7]>>j&1:
                    count[v]+=1
            if prof[a][6]>>j&1 and bool(m>>a&1)!=bool(m>>b&1):
                selected=a if m>>a&1 else b
                v=b if selected==a else a
                # A selected T replacement removes no U; only an actual high
                # selection deletes the square mate and guarantees a leaf.
                if not(T>>selected&1):
                    if prof[v][9]>>j&1:leaf_o+=1
                    else:leaf_n+=1
        L=max(cd(sum(count),2),max(count))
        L+=sum(1 for v in range(h) if T>>v&1 and not(m>>v&1) and not (ne[v]&m&T))
        lo=cd(leaf_o,2);ln=cd(leaf_n,2);l=lo+ln
        score=max(H+cd(3*(N+L),8),H+l+cd(3*max(0,N-2*l),8),H+lo+cd(3*max(0,N+L-2*lo),8))
        if score>best:best=score;bestinfo=(H,m,N,L)
        if best>=13:return best,bestinfo
    return best,bestinfo

def profiles(h,nz,es,ss,q,opts,ts):
    prof=[]
    masks=[sum(1<<j for j,sq in enumerate(ss) if len(sq)==2 and v==sq[1]) for v in range(h)]
    def rec(v,B,HH,O,act):
        if v==h:
            if O%2 or B<q or act:return
            oo=sum(len(sq)==2 and all(prof[w][9]>>j&1 for w in sq) for j,sq in enumerate(ss))
            if oo>sum(x[10] for x in prof):return
            yield tuple(prof),B
            return
        cap=2*q-B-HH
        start=opts[v].index(prof[-1]) if v>nz and ts[v]==ts[v-1] else 0
        for x in opts[v][start:]:
            if x[0]+x[1]>cap:continue
            if (act^x[6])&masks[v]:continue
            prof.append(x)
            yield from rec(v+1,B+x[0],HH+x[1],O+x[4],act^x[6])
            prof.pop()
    yield from rec(0,0,0,0,0)

def run(D,h,q,stop=False,only=None):
    C=2*D-12-3*(D-h);De=(C-q)//2;t=D-h;R=3*h+D
    kmax=q+q//2*t;assert kmax<=4 and t in (0,1)
    total=0;fails=0;first=None;start=time.time();idx=0
    for k in range(2,kmax+1):
      for es,nz in graphs(h,k):
        if only is not None and idx!=only:idx+=1;continue
        ct=nf=0;failsig=Counter()
        for exc in (range(min(h,nz+1)) if t else [-1]):
          ts=tuple(int(i==exc) for i in range(h))
          if any(sum(v in e for e in es)>4+ts[v] for v in range(h)):continue
          for ss,left,nb in squares(h,es,ts,q):
            opts=patterns(h,es,ss,left,nb,ts)
            if any(not o for o in opts):continue
            for prof,B in profiles(h,nz,es,ss,left,opts,ts):
                ct+=1
                p=R-sum(map(len,ss))-B
                val,info=bound(h,es,ss,prof,p,De)
                if val<13:
                    nf+=1;failsig[(exc,ss,left,p)]+=1
                    if first is None:first=(D,h,q,es,exc,ss,left,p,prof,val,info)
                    if stop:
                        print('FAIL',first,flush=True);return False
                    if nf<=10:print('survivor',es,exc,ss,left,p,prof,val,info,flush=True)
        total+=ct;fails+=nf
        print('graph',idx,es,'profiles',ct,'failures',nf,'signatures',dict(failsig),'sec',round(time.time()-start,2),flush=True);idx+=1
    print('RESULT',D,h,q,'profiles',total,'failures',fails,'first',first,'sec',round(time.time()-start,2),flush=True)
    return total,fails

EXPECTED={(9,9,4):338697,(10,9,3):43692}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('case',nargs='*',type=int);p.add_argument('--only',type=int);a=p.parse_args()
    cases=[tuple(a.case)] if a.case else list(EXPECTED)
    for case in cases:
        assert case in EXPECTED,case
        total,fails=run(*case,only=a.only)
        assert fails==0,(case,fails)
        if a.only is None:assert total==EXPECTED[case],(case,total)
    print('PASS: all tested rotation profiles force packing >=13')
