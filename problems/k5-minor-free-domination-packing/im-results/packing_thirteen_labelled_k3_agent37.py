#!/usr/bin/env python3
from pathlib import Path
from itertools import product,combinations
from collections import Counter,defaultdict
from functools import lru_cache
from hashlib import sha1
import time
P=Path(__file__).with_name('packing_thirteen_decorated.py')
if not P.exists():P=Path(__file__).with_name('packing_thirteen_decorated_agent37.py')
raw=P.read_bytes()
assert sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()=='15e03e4a5abffc147ae9e9197e50042f35eb6826'
src=raw.decode(); env={'__file__':str(P),'__name__':'label3'}
exec(src[:src.index('D,h,q=map(int,sys.argv[1:4])')],env)
N=env['ns']; parts=N['vecparts']; WGT=N['WGT']; indsets=N['indsets']; q=4; ep=4; h=8
@lru_cache(None)
def decks_for_faces(sig):
    ds={(0,0,0):0}
    for ch,v in sig:
        opts=[(e,d,g,z) for c,e,f,w,d,g,z in N['face_types'](4,4,0,True) if c==ch and w==v]
        nx={}
        for (d,g,e),z in ds.items():
            for ee,dd,gg,zz in opts:
                if e+ee>4:continue
                key=(d+dd,g+gg,e+ee);nx[key]=max(nx.get(key,-1),z+zz)
        ds=nx
    out={}
    for (d,g,e),z in ds.items():out[d,g]=max(out.get((d,g),-1),z)
    return out

def pair_orbits(prof,es,extra,extra_types,hh,g):
    # W vertices are labelled by owning high and its square arm or -1.
    # In these graph shapes every non-square overlap arm belongs to an endpoint.
    arms=[];S=[];Y=[];per=[[] for _ in range(h)];non={}
    for v,x in enumerate(prof):
        for j,e in enumerate(es):
            if x[9]>>j&1:
                i=len(arms);arms.append((v,j));per[v].append(i)
        n=x[4]-len(per[v]);assert n>=0
        if n>1:return True # conservative unclassified case
        if n:
            non[v]=len(arms);per[v].append(len(arms));arms.append((v,-1))
        if x[10]:
            if len(per[v])!=2 or x[10]!=1:return True
            Y.append(tuple(per[v]))
    ids={a:i for i,a in enumerate(arms)}
    for j,(a,b) in enumerate(es):
        if (a,j) in ids and (b,j) in ids:S.append((ids[a,j],ids[b,j]))
    ng=0
    if extra_types==(3,3):
        a,b=extra
        # LO,LO low S arms share a central pair; both have a good side.
        if (a in non)!=(b in non):return False
        if a in non:S.append((non[a],non[b]));ng+=1
    if g-ng:
        if g-ng!=1 or hh<0:return False
        # The only other bad central overlap pair can be the low-low edge
        # of the three-high face. Its endpoints are the two J-neighbors of hh.
        a,b=[y if x==hh else x for x,y in es if hh in (x,y)]
        if a not in non or b not in non:return False
        S.append((non[a],non[b]));ng+=1
    if ng!=g:return False
    if len(set(i for e in S for i in e))!=2*len(S):return False
    nb=[[] for _ in arms]
    for col,ed in enumerate((S,Y)):
        for a,b in ed:nb[a].append((b,col));nb[b].append((a,col))
    seen=set();ct=Counter()
    for v in range(len(arms)):
        if v in seen:continue
        todo=[v];seen.add(v);vs=[]
        while todo:
            a=todo.pop();vs.append(a)
            for b,c in nb[a]:
                if b not in seen:seen.add(b);todo.append(b)
        ec=[sum(c==i for a in vs for b,c in nb[a])//2 for i in (0,1)]
        if all(len(nb[a])==2 for a in vs):ct['C',len(vs)]+=1
        else:ct['P',len(vs),ec[0],ec[1]]+=1
    return all((n%2==0 if k[0]=='C' or k[2]==k[3] else ct.get(('P',k[1],k[3],k[2]),0)==n) for k,n in ct.items())

def high_score(prof,es,extra,etype,zbad,B):
    # Actual O-conflicts only the two LO,LO endpoint highs; all other
    # impure highs are straight interiors of paths and cannot share them.
    pure=sum((x[2]==0)<<i for i,x in enumerate(prof));T=sum(x[5]<<i for i,x in enumerate(prof))
    u=tuple(x[3] for x in prof);ov=tuple(x[4] for x in prof);od=tuple(x[2] for x in prof)
    oe=(tuple(extra),) if etype==(3,3) else ()
    ds=[sum(v in e for e in oe) for v in range(h)];edges=tuple(sorted(set(es+oe)))
    p=32-6-B;dg=sum(x[11] for x in prof)
    best=0;why=None
    nb=[{b if a==v else a for a,b in es if v in (a,b)} for v in range(h)]
    for nr,m in indsets(h,edges,(1<<h)-1):
        up=sum(u[i] for i in range(h) if m>>i&1);ovp=sum(ov[i] for i in range(h) if m>>i&1)
        # double deletion numerator c2 = 2*o-d, one unit is half a mark.
        c2=sum(2*od[i]-ds[i] for i in range(h) if m>>i&1)
        nt,t=indsets(h,es,T&~m)[0];H=nr+nt
        n2=2*p+sum(u)-2*up-c2
        score=16*(H+(3*((n2+1)//2)+7)//8)
        if score>best:best=score;why=('actual',m,t,n2)
        # Affine bound. oconf degree credit applies to actual selected highs.
        s35=35*H+16*p+8*sum(u)-16*up-8*c2-4*dg-2*(sum(ov)-ovp)-2*zbad
        score=16*((s35+34)//35)
        if score>best:best=score;why=('edge',m,t,s35)
        # Two ordinary split-arm ports at an omitted split interior whose
        # two neighbors are actually selected; all selected impure highs
        # must be adjacent to that owner. For B=7 exclude triple-side arm.
        hh=next((v for v,x in enumerate(prof) if parts(x[8])[2]),-1)
        imp=m&~pure
        for v in range(h):
            if len(nb[v])!=2 or m>>v&1 or T>>v&1 or v==hh or not all(m>>w&1 for w in nb[v]):continue
            if any(imp>>w&1 and w not in nb[v] for w in range(h)):continue
            L=2-int(hh in nb[v])
            sc=16*(H+L+(3*((n2-2*L+1)//2)+7)//8)
            if sc>best:best=sc;why=('nongood',m,t,v,L,n2)
        # Pure/impure-compatible S,D,B/active leaf bound, ignoring ports
        # at owners not J-adjacent to each selected impure actual high.
        # Use the same candidate-conflict estimate as the inherited lemma.
        for ht,t in indsets(h,es,T&~m):
            H=nr+ht;gs=gd=gb=eo=en=0
            allow=lambda v:not any(imp>>w&1 and w not in nb[v] for w in range(h))
            for j,(a,b) in enumerate(es):
                for v,w in ((a,b),(b,a)):
                    if not(m>>v&1) and not(t>>w&1) and allow(v) and prof[v][7]>>j&1:gs+=1
                if bool(m>>a&1)!=bool(m>>b&1) and prof[a][6]>>j&1:
                    v=b if m>>a&1 else a
                    if allow(v):
                        if prof[v][9]>>j&1:eo+=1
                        else:en+=1
            gd=sum(x[11] for v,x in enumerate(prof) if not(m>>v&1) and allow(v))
            if B==8:
                for a,b in es:
                    if len(nb[a])==len(nb[b])==1 and all(prof[v][2]==0 and prof[v][0]==1 and parts(prof[v][8])[1]==1 for v in (a,b)):
                        if any(not(m>>v&1) and allow(v) for v in (a,b)):gb+=1
            base=160*H+30*n2
            s160=base+max(20*(eo+en)+50*gs,46*gs+16*gd+31*gb+20*eo+12*en)
            sc=16*((s160+159)//160)
            if sc>best:best=sc;why=('ports',m,t,gs,gd,gb,eo,en,s160)
        if best>208:return best,why
    return best,why

def run(name,es):
    es=tuple(tuple(sorted(e)) for e in es);es=tuple(sorted(es));nb=[set() for _ in range(h)]
    for a,b in es:nb[a].add(b);nb[b].add(a)
    # One square per edge, all quartic. Enumerate full per-high local
    # profiles, rather than component Pareto minima, under the surviving key.
    opts=N['patterns'](h,es,es,4,nb,(0,)*h)
    opts=[tuple(x for x in op if parts(x[8])[0]+parts(x[8])[3]<=1 and not parts(x[8])[5] and x[2]<=1 and x[0]<=len(nb[v])+1 and parts(x[8])[1]+2*parts(x[8])[2]+parts(x[8])[4]==len(nb[v])) for v,op in enumerate(opts)]
    print(name,'opts',list(map(len,opts)),flush=True)
    prof=[];cnt=Counter();fail=Counter(); examples={};start=time.time()
    msk=[sum(1<<j for j,e in enumerate(es) if v==e[1]) for v in range(h)]
    # Canonical ordering of the isolated high profiles is safe.
    def rec(v,B,extra,hh,act,ov,gu,dkey,vkey):
        if v==h:
            if act or ov%2 or len(extra)!=2 or B not in (7,8) or ((hh<0)!=(B==8)):return
            a,b=extra; etype=tuple(sorted(0 if parts(prof[w][8])[0] else 3 for w in extra))
            if b in nb[a] or (etype!=(0,0) and nb[a]&nb[b]):return
            cnt['basic']+=1
            oo=sum(all(prof[w][9]>>j&1 for w in e) for j,e in enumerate(es));g=gu-oo
            if g<0:return
            # face labels: one face on each edge unless a triple at hh.
            sig=[];used=set()
            if hh>=0:
                assert len(nb[hh])==2
                a,b=sorted(nb[hh]);used={tuple(sorted((a,hh))),tuple(sorted((b,hh)))}
                sig.append((2,WGT[2]+sum(WGT[4 if prof[w][2] else 1] for w in (a,b))))
            for a,b in es:
                if (a,b) not in used:sig.append((1,sum(WGT[4 if prof[w][2] else 1] for w in (a,b))))
            sig.append((1,sum(WGT[t] for t in etype)));sig=tuple(sorted(sig))
            if sum(v for c,v in sig)!=vkey:return
            zbad=decks_for_faces(sig).get((dkey,g),-1)
            if zbad<0:return
            cnt['label_deck']+=1
            if not pair_orbits(prof,es,extra,etype,hh,g):return
            cnt['orbits']+=1
            s,why=high_score(prof,es,extra,etype,zbad,B)
            if s<=208:
                # Record compact signature and full exemplar for targeted next lemma.
                key=(B,tuple(extra),etype,hh,tuple(x[2] for x in prof),tuple(x[5] for x in prof),tuple(x[3] for x in prof),tuple(x[4] for x in prof),dkey,g,s)
                fail[key]+=1;examples.setdefault(key,(tuple(prof),why))
            else:cnt['packed']+=1;cnt['by_'+why[0]]+=1
            return
        for x in opts[v]:
            c=parts(x[8]);ex=c[0]+c[3];H=c[2]
            if B+x[0]>8 or len(extra)+ex>2 or (H and hh>=0) or (act^x[6])&msk[v]:continue
            if not nb[v] and v and not nb[v-1] and x<prof[-1]:continue
            nex=extra+(v,) if ex else extra
            if len(nex)==2:
                a,b=nex
                if b in nb[a]:continue
                if (parts(prof[a][8])[3] or c[3]) and nb[a]&nb[b]:continue
            nv=vkey+x[8];nd=dkey+x[13]
            if nd not in N['allowed_d'](4,4,0,4,nv):continue
            prof.append(x);rec(v+1,B+x[0],nex,v if H else hh,act^x[6],ov+x[4],gu+x[10],nd,nv);prof.pop()
    rec(0,0,(),-1,0,0,0,0,0)
    print(name,cnt,'FAIL',sum(fail.values()),'unique',len(fail),'seconds',time.time()-start,flush=True)
    for key,n in sorted(fail.items()):print('FAIL',key,n,'ex',examples[key],flush=True)
    return fail,examples
if __name__=='__main__':
    run('K2+P3',((0,1),(2,3),(3,4)))
    run('P4',((0,1),(1,2),(2,3)))
