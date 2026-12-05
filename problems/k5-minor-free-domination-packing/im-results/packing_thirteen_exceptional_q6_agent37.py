#!/usr/bin/env python3
"""Labelled all-high D9q6 exceptional face relaxation, packing 13."""
from pathlib import Path
from hashlib import sha1
from itertools import combinations,permutations,product
from collections import Counter,defaultdict
from functools import lru_cache
import sys,time
P=Path(__file__).with_name('packing_thirteen_decorated.py')
if not P.exists(): P=Path(__file__).with_name('packing_thirteen_decorated_agent37.py')
raw=P.read_bytes()
assert sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()=='15e03e4a5abffc147ae9e9197e50042f35eb6826'
src=raw.decode(); env={'__file__':str(P),'__name__':'exceptional6'}
exec(src[:src.index('D,h,q=map(int,sys.argv[1:4])')],env)
s=env['src'];s=s.replace('bp,demand))','bp,demand,bad))');assert s!=env['src']
# reserve the S sides of the distinguished face in the square recurrence
s=s.replace('def squares(n,es,ts,q):','def squares(n,es,ts,q,fe=()):').replace('side=[2]*len(es)','side=[2-int(e in fe) for e in es]').replace('yield from rec(0,0,2*len(es))','yield from rec(0,0,2*len(es)-len(fe))')
N={'__name__':'exceptional6'};exec(compile(s,str(P),'exec'),N)
h=9; F=tuple(range(5)); FE=tuple(sorted(tuple(sorted((i,(i+1)%5))) for i in F)); O=(0,4); FO=tuple(e for e in FE if e!=O)
parts=N['vecparts'];indsets=N['indsets'];WGT=N['WGT'];W=h;OO=h+1;DWP=N['DW']

def canon_extra(es):
    best=None;used=sorted(set(v for e in es for v in e)-set(F))
    for t in range(5):
        for sign in (-1,1):
            c={i:(t+sign*i)%5 for i in F}
            for w in permutations(range(5,5+len(used))):
                lab=c|dict(zip(used,w));e=tuple(sorted(tuple(sorted((lab[a],lab[b]))) for a,b in es))
                if best is None or e<best:best=e
    return best

def graphs(oneO):
    if oneO:
        yield FO;yield tuple(sorted(FO+((0,5),)));return
    opts=[e for e in combinations(range(h),2) if e not in FE];seen=set()
    for k in range(3):
        for ex in combinations(opts,k):
            ee=FE+ex;nb=[set() for _ in range(h)]
            for a,b in ee:nb[a].add(b);nb[b].add(a)
            if any(len(x)>4 for x in nb) or any(nb[a]&nb[b] for a,b in ee):continue
            c=canon_extra(ex)
            if c in seen:continue
            seen.add(c);yield tuple(sorted(FE+c))

def sqpatterns(es,ss,q,nb,oneO):
    spec=[[] for _ in range(h)]
    for v in F:
        pair=tuple(sorted(OO if oneO and tuple(sorted((v,w)))==O else w for w in ((v-1)%5,(v+1)%5)))
        spec[v].append((-1,pair,5))
    for j,sq in enumerate(ss):
        for i,v in enumerate(sq):
            req=tuple(sorted((sq[i-1],sq[(i+1)%4]))) if len(sq)==4 else tuple(sorted((sq[i-1] if i>0 else W,sq[i+1] if i<len(sq)-1 else W)))
            spec[v].append((j,req,len(sq)))
    return [N['local'](tuple(sorted(nb[v])),tuple(spec[v]),q,4,h) for v in range(h)]

def valid_square(sq,oneO):
    vs=set(sq)&set(F)
    return len(vs)<2 or len(vs)==2 and tuple(sorted(vs)) in (FO if oneO else FE)

@lru_cache(None)
def templates(es,oneO):
    E=set(es);out={1:defaultdict(set),2:defaultdict(set)};ep=1 if oneO else 0
    for n,cs in ((5,(2,3)),(6,(1,2))):
        for S in range(max(0,8-n),min(n,8+ep-n)+1):
            ex=n+S-8
            for s0 in combinations(range(n),S):
                s=tuple(int(i in s0) for i in range(n))
                if s!=min(tuple(x[i:]+x[:i]) for x in (s,s[::-1]) for i in range(n)):continue
                forbid=[]
                for u,v in combinations(range(n),2):
                    if not(s[u-1] or s[u]) or not(s[v-1] or s[v]):continue
                    L=v-u+sum(s[u:v]);L2=n+S-L
                    def ok(l,a,b):return (3<=l<=4 and (a or b)) or (5<=l<=6 and a and b)
                    if ok(L,s[u],s[v-1]) and ok(L2,s[v],s[u-1]):forbid.append((u,v))
                for c in cs:
                    ch=c-1 if n==5 else c
                    if oneO and ch!=2:continue
                    for pos in combinations(range(n),c):
                        if any(u not in pos and v not in pos for u,v in forbid):continue
                        # all required degree information at a face is in its named stubs
                        ftypes=[]
                        zcap=sum(u not in pos and s[u-1] and s[u] and (u-1)%n in pos and (u+1)%n in pos for u in range(n))
                        # decorate_face uses membership, not high labels
                        ftypes=list(set(N['decorate_face'](s,pos)))
                        for vv in permutations(range(h),c):
                            high=dict(zip(pos,vv));st=[];valid=True;direct=set();oconf=set()
                            for i,v in high.items():
                                d=[]
                                for e,j in (((i-1)%n,(i-1)%n),(i,(i+1)%n)):
                                    if s[e]:
                                        if j in high and tuple(sorted((v,high[j]))) not in E:valid=False;break
                                        d.append(high.get(j,W))
                                    else:
                                        if j in high:
                                            ee=tuple(sorted((v,high[j])))
                                            if ee in E or not oneO or ee!=O:valid=False;break
                                            direct.add(ee)
                                        d.append(OO)
                                if not valid:break
                                st.append((v,tuple(sorted(d))))
                            if not valid or (oneO and direct!={O}):continue
                            # A high-S edge cannot be a chord of an original
                            # facial cycle of length at most ten (shorter arc <=5).
                            if any(tuple(sorted((high[i],high[j]))) in E and not ((j-i==1 and s[i]) or (i==0 and j==n-1 and s[j])) for i,j in combinations(pos,2)):continue
                            for i in range(n):
                                if i not in high and (i-1)%n in high and (i+1)%n in high and not s[i-1] and not s[i]:
                                    ee=tuple(sorted((high[(i-1)%n],high[(i+1)%n])))
                                    if ee in E or ee in direct:valid=False;break
                                    oconf.add(ee)
                            if not valid:continue
                            # F intersection: if >=2 F highs, must share one F side.
                            on=set(vv)&set(F)
                            if len(on)>2:continue
                            if len(on)==2:
                                v,w=sorted(on)
                                if tuple(sorted((v,w))) not in FE:continue
                                if (pos[vv.index(v)]-pos[vv.index(w)])%n not in (1,n-1):continue
                            key=tuple(sorted(st))
                            for d,g in ftypes:out[ch][key].add((ex,d,g,zcap,tuple(sorted(oconf))))
    return {c:{k:tuple(v) for k,v in x.items()} for c,x in out.items()}

@lru_cache(None)
def face_match(es,oneO,left,st,dkey,g):
    if left==0:return ((0,()),) if not st and not dkey and not g else ()
    fs=templates(es,oneO);ep=1 if oneO else 0;out={}
    for ex,d,gg,z,oe in fs[left].get(st,()):
        if ex<=ep and d==dkey and gg==g:out[oe]=max(out.get(oe,-1),z)
    if left==2 and not oneO:
        for n in (1,2):
            if n>=len(st):continue
            for inds in combinations(range(1,len(st)),n-1):
                ids={0,*inds};a=tuple(x for i,x in enumerate(st) if i in ids);b=tuple(x for i,x in enumerate(st) if i not in ids)
                for ex,d,gg,z,oe in fs[1].get(a,()):
                    for ee,dd,ggg,zz,oo in fs[1].get(b,()):
                        if ex+ee>ep or d+dd!=dkey or gg+ggg!=g:continue
                        # same O-conflict via two different face corners impossible
                        if set(oe)&set(oo):continue
                        k=tuple(sorted(set(oe)|set(oo)));out[k]=max(out.get(k,-1),z+zz)
    return tuple((z,k) for k,z in out.items())

def profiles(es,ss,left,opts,oneO):
    prof=[];masks=[sum(1<<j for j,sq in enumerate(ss) if len(sq)==2 and v==sq[1]) for v in range(h)]
    def rec(v,B,W,ov,act,gu,dkey):
        if v==h:
            if ov%2 or B<left or act:return
            oo=sum(len(sq)==2 and all(prof[w][9]>>j&1 for w in sq) for j,sq in enumerate(ss));g=gu-oo
            if g<0:return
            if not oneO and all(sum(v in e for e in es)==2 and prof[v][0]==0 and sum(v in sq for sq in ss)==2 for v in F):
                if sum(prof[v][3] for v in F)>sum(prof[v][4] for v in range(5,h)):return
            st=tuple(sorted((v,c) for v,x in enumerate(prof) for c in x[14]))
            for z,oe in face_match(es,oneO,left,st,dkey,g):yield tuple(prof),B,z,oe
            return
        for x in opts[v]:
            if B+W+x[0]+x[1]>2*left or (act^x[6])&masks[v]:continue
            prof.append(x);yield from rec(v+1,B+x[0],W+x[1],ov+x[4],act^x[6],gu+x[10],dkey+x[13]);prof.pop()
    yield from rec(0,0,0,0,0,0,0)

def score(es,ss,prof,B,zbad,oe,oneO):
    pure=sum((x[2]==0)<<i for i,x in enumerate(prof));T=sum(x[5]<<i for i,x in enumerate(prof));u=tuple(x[3] for x in prof);ov=tuple(x[4] for x in prof);od=tuple(x[2] for x in prof)
    direct=(O,) if oneO else (); oedges=tuple(sorted(set(oe)|set(direct)));ds=[sum(v in e for e in oedges) for v in range(h)];rs=[sum(v in e for e in direct) for v in range(h)]
    if any(ds[v]>2*od[v]+2*rs[v] or od[v]<rs[v] for v in range(h)):return 16*14,('impossible_o',)
    edges=tuple(sorted(set(es)|set(oedges)));p=36-sum(map(len,ss))-5-B;dg=sum(x[11] for x in prof);zbad+=sum(len(sq)==3 for sq in ss)
    nb=[{b if a==v else a for a,b in es if v in (a,b)} for v in range(h)]
    best=0;why=None
    for nr,m in indsets(h,edges,(1<<h)-1):
        up=sum(u[i] for i in range(h) if m>>i&1);ovp=sum(ov[i] for i in range(h) if m>>i&1)
        c2=sum(2*od[i]+2*rs[i]-ds[i] for i in range(h) if m>>i&1)
        n2=2*p+sum(u)-2*up-c2;imp=m&~pure
        for ht,t in indsets(h,es,T&~m):
            H=nr+ht
            sc=16*(H+(3*((n2+1)//2)+7)//8)
            if sc>best:best=sc;why=('actual',m,t,n2)
            s35=35*H+16*p+8*sum(u)-16*up-8*c2-4*dg-2*(sum(ov)-ovp)-2*zbad
            sc=16*((s35+34)//35)
            if sc>best:best=sc;why=('edge',m,t,s35)
            gs=gd=gb=eo=en=0
            # Ports/leaf compatible with every selected impure actual high by girth.
            allow=lambda v:not any(imp>>w&1 and w not in nb[v] for w in range(h))
            for j,sq in enumerate(ss):
                if len(sq)!=2:continue
                a,b=sq
                for v,w in ((a,b),(b,a)):
                    if not(m>>v&1) and not(t>>w&1) and allow(v) and prof[v][7]>>j&1:gs+=1
                if bool(m>>a&1)!=bool(m>>b&1) and prof[a][6]>>j&1:
                    v=b if m>>a&1 else a
                    if allow(v):
                        if prof[v][9]>>j&1:eo+=1
                        else:en+=1
            gd=sum(x[11] for v,x in enumerate(prof) if not(m>>v&1) and allow(v))
            base=160*H+30*n2
            s160=base+max(20*(eo+en)+50*gs,46*gs+16*gd+31*gb+20*eo+12*en)
            sc=16*((s160+159)//160)
            if sc>best:best=sc;why=('ports',m,t,gs,gd,gb,eo,en,s160)
            if best>208:return best,why
    return best,why

def terminal(es,ss,left,A,B,prof,oe):
    # Each returned type has its own analytic exclusion in the proof note.
    assert tuple(ss)==tuple(es) and left==2 and not oe
    ringbad=sum(x[0] for x in prof[:5]); U=sum(x[3] for x in prof); od=sum(x[2] for x in prof)
    k=len(es)
    if k==5:
        assert A==0 and B==4 and ringbad==2 and U==0 and od==1
        assert sorted((x[0],x[2]) for x in prof[:5])==[(0,0)]*3+[(1,0)]*2
        assert sorted((x[0],x[2]) for x in prof[5:])==[(0,0)]*3+[(2,1)]
        return 'two_ring_LL_same_O'
    if k==6:
        assert set(es)-set(FE)=={(5,6)} and A==1
        if B==3 and ringbad==1:
            assert od==0 and all(x[0]==1 for x in prof[5:7]) and all(x[0]==x[3]==0 for x in prof[7:])
            assert all(x[3]==x[6].bit_count() for x in prof)
            return 'one_ring_hexagon'
        if B==3 and ringbad==0:
            assert od==1 and sorted((x[0],x[2],x[3]) for x in prof[5:7])==[(1,0,2),(2,1,2)]
            assert all(x[3]==0 for x in prof[:5]+prof[7:])
            return 'clean_ring_active_edge'
        assert B==4 and U==0 and od==1 and sorted((x[0],x[2]) for x in prof[5:7])==[(1,0),(2,1)], (B,U,od,prof)
        assert all(x[2]==0 for x in prof[:5]+prof[7:])
        if ringbad:
            assert ringbad==1 and all(x[0]==0 for x in prof[7:]);return 'one_ring_LL_mixed'
        assert sum(x[0] for x in prof[7:])==1
        assert all(x[7]>>es.index((5,6))&1 for x in prof[5:7])
        return 'clean_ring_impure_edge'
    assert k==7 and A==2 and B==4 and ringbad==0 and all(x[3]==0 for x in prof[:5])
    if set(es)-set(FE)=={(5,6),(5,7)}:
        assert [x[0] for x in prof[5:]]==[2,1,1,0] and prof[6][2]==prof[7][2]==prof[8][2]==0
        assert U in (0,2,4)
        if prof[5][2]:
            assert prof[5][2]==1 and prof[5][5] and U in (0,2)
            if U==2:assert prof[6][3]==prof[7][3]==1 and prof[6][4]==prof[7][4]==1
            return 'clean_ring_impure_path'
        assert U in (0,4)
        return 'clean_ring_pure_path'
    assert set(es)-set(FE)=={(5,6),(7,8)} and [x[0] for x in prof[5:]]==[1]*4 and U==od==0
    return 'clean_ring_matching'

def run(oneO):
    start=time.time();tot=Counter();fail=Counter();examples={}
    for i,es in enumerate(graphs(oneO)):
        ct=Counter()
        for ss,left,A,nb in N['squares'](h,es,(0,)*h,2,FO if oneO else FE):
            if any(not valid_square(sq,oneO) for sq in ss):continue
            opts=sqpatterns(es,ss,left,nb,oneO)
            if any(not o for o in opts):continue
            for prof,B,z,oe in profiles(es,ss,left,opts,oneO):
                ct['profiles']+=1
                val,why=score(es,ss,prof,B,z,oe,oneO)
                if val>208:ct['by_'+why[0]]+=1;continue
                ct['fail']+=1
                ct['terminal_'+terminal(es,ss,left,A,B,prof,oe)]+=1
                key=(es,ss,left,A,B,tuple(x[0] for x in prof),tuple(x[2] for x in prof),tuple(x[3] for x in prof),tuple(x[5] for x in prof),oe,val)
                fail[key]+=1;examples.setdefault(key,(prof,why))
        tot.update(ct);print('GRAPH',oneO,i,es,ct,'secs',time.time()-start,flush=True)
    print('RESULT',oneO,tot,'unique fails',len(fail),'secs',time.time()-start,flush=True)
    assert tot['profiles']==(2 if oneO else 720)
    assert tot['fail']==(0 if oneO else 77)
    if not oneO:
        assert {k[9:]:v for k,v in tot.items() if k.startswith('terminal_')}=={'two_ring_LL_same_O':20,'one_ring_hexagon':35,'clean_ring_active_edge':2,'one_ring_LL_mixed':10,'clean_ring_impure_edge':4,'clean_ring_pure_path':3,'clean_ring_impure_path':2,'clean_ring_matching':1}
    if '--examples' in sys.argv:
        for k,n in sorted(fail.items()):print('FAIL',k,n,'example',examples[k],flush=True)

if __name__=='__main__':
    run(bool(int(sys.argv[1])))
