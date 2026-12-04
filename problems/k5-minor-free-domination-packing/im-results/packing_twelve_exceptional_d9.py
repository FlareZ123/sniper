#!/usr/bin/env python3
"""Local necessary-profile certificate for a D=h=9, q=6 all-S all-high pentagon.
Every face constraint is a relaxation; no bound on host order.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from functools import lru_cache
from collections import Counter, defaultdict
H=9
F=tuple(range(5))
FE=frozenset(tuple(sorted((i,(i+1)%5))) for i in F)

def cd(n,d):return -(-n//d)

def canon_extra(es):
    # The cycle is distinguished. D5 and arbitrary permutations of four outsiders.
    best=None
    used=sorted(set(sum((list(e) for e in es),[]))-set(F))
    for t in range(5):
      for sign in (-1,1):
        c={i:(t+sign*i)%5 for i in F}
        for w in permutations(range(5,5+len(used))):
          lab=c|dict(zip(used,w))
          e=tuple(sorted(tuple(sorted((lab[a],lab[b]))) for a,b in es))
          if best is None or e<best:best=e
    return best

def graphs():
    opts=[e for e in combinations(range(H),2) if e not in FE]
    seen=set()
    for k in range(3):
      for extra in combinations(opts,k):
        ee=FE|set(extra)
        nbr=[set() for _ in range(H)]
        for a,b in ee:nbr[a].add(b);nbr[b].add(a)
        if any(len(x)>4 for x in nbr) or any(nbr[a]&nbr[b] for a,b in ee):continue
        c=canon_extra(extra)
        if c in seen:continue
        seen.add(c)
        yield tuple(sorted(FE|set(c)))

def square_multisets(es):
    ne=[set() for _ in range(H)]
    for a,b in es:ne[a].add(b);ne[b].add(a)
    opts=[(e,(e,),0) for e in es]
    opts += [((a,v,b),tuple(sorted((tuple(sorted((a,v))),tuple(sorted((v,b)))))),1)
             for v in range(H) for a,b in combinations(sorted(ne[v]),2)]
    E=set(es)
    for vs in combinations(range(H),4):
      for rest in permutations(vs[1:]):
        cyc=(vs[0],)+rest
        if cyc[1]>cyc[-1]:continue
        sides=tuple(sorted(tuple(sorted((cyc[i],cyc[(i+1)%4]))) for i in range(4)))
        if all(e in E for e in sides):opts.append((cyc,sides,2))
    cap=[min(4,len(ne[v])) for v in range(H)]
    for f in range(sum(cap)//2+1):
      for inds in combinations_with_replacement(range(len(opts)),f):
        ch=sum(opts[j][2] for j in inds)
        if ch>2:continue
        sc=Counter(v for j in inds for v in opts[j][0]);
        if any(sc[v]>cap[v] for v in sc):continue
        side=Counter(e for j in inds for e in opts[j][1]);
        if any(x>2-int(e in FE) for e,x in side.items()):continue
        extraA=2*len(es)-sum(side.values())-5
        if extraA>2-ch:continue
        yield tuple(opts[j][0] for j in inds),2-ch,extraA,ne

# Tuple fields: extra bad count, special extra bad count, O degree, U count,
# number of overlap U, T replacement flag, active square mask, eligible good port mask,
# extra-bad stubs, active overlap mask, double-U good faces, nonsquare U count.
@lru_cache(None)
def local(nbr,spec,q,r=4):
    LS=H; O=H+1;d=len(nbr);out=set()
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
              sides=((i-1)%r,i);sq=[lab[k] for k in sides if k in lab and lab[k][1]!=5];ng=sum(k in good for k in sides)
              if len(sq)==2 and all(kind==2 for j,kind in sq):T=1
              if len(sq)==2 or ng==2 or any(kind==3 for j,kind in sq):continue
              ue.append((i,ng,tuple(j for j,kind in sq)))
            for ub in product((0,1),repeat=len(ue)):
              U=sum(ub);Ov=sum(b and ng for b,(i,ng,sq) in zip(ub,ue));act=port=ao=0
              uidx={i for bit,(i,ng,sq) in zip(ub,ue) if bit}
              gu=sum(i in uidx and (i+1)%r in uidx for i in good)
              for bit,(i,ng,sq) in zip(ub,ue):
                if sq:
                  if bit:
                    act|=1<<sq[0]
                    if ng:ao|=1<<sq[0]
                  elif ng==1:port|=1<<sq[0]
              un=sum(b for b,(_,_,sq) in zip(ub,ue) if not sq)
              out.add((B,W,ds.count(O),U,Ov,T,act,port,bad,ao,gu,un))
    return tuple(sorted(out))

def patterns(es,ss,q,ne):
    spec=[[] for _ in range(H)]
    for v in F:spec[v].append((-1,tuple(sorted(((v-1)%5,(v+1)%5))),5))
    for j,sq in enumerate(ss):
      for i,v in enumerate(sq):
        if len(sq)==4:req=tuple(sorted((sq[i-1],sq[(i+1)%4])))
        else:req=tuple(sorted((sq[i-1] if i>0 else H,sq[i+1] if i<len(sq)-1 else H)))
        spec[v].append((j,req,len(sq)))
    return [local(tuple(sorted(ne[v])),tuple(spec[v]),q) for v in range(H)]

@lru_cache(None)
def bad_face_signatures(es):
    E=set(es);out={1:set(),2:set()}
    # The all-S all-high pentagon consumes the only two units of
    # original facial excess, hence every other face lifts to an octagon.
    for n,S,cs in [(5,3,(2,3)),(6,2,(1,2))]:
      for s0 in combinations(range(n),S):
        s=tuple(int(i in s0) for i in range(n))
        if s!=min(tuple(x[i:]+x[:i]) for x in (s,s[::-1]) for i in range(n)):continue
        # All forced cubic pairs from the arc rule. Only use endpoints
        # incident to an S edge, so neither can be an exterior vertex.
        forbidden=[]
        for u,v in combinations(range(n),2):
          if not(s[u-1] or s[u]) or not(s[v-1] or s[v]):continue
          L=v-u+sum(s[u:v]);L2=8-L
          def ok(l,a,b):return (3<=l<=4 and (a or b)) or (5<=l<=6 and a and b)
          if ok(L,s[u],s[v-1]) and ok(L2,s[v],s[u-1]):forbidden.append((u,v))
        for c in cs:
          charge=c-1 if n==5 else c
          for pos in combinations(range(n),c):
            if any(u not in pos and v not in pos for u,v in forbidden):continue
            for vv in permutations(range(H),c):
              high=dict(zip(pos,vv));st=[];valid=True
              for i,v in high.items():
                d=[]
                for e,j in (((i-1)%n,(i-1)%n),(i,(i+1)%n)):
                  if s[e]:
                    if j in high and tuple(sorted((v,high[j]))) not in E:valid=False;break
                    d.append(high.get(j,H))
                  else:
                    if j in high and tuple(sorted((v,high[j]))) in E:valid=False;break
                    d.append(H+1)
                if not valid:break
                st.append((v,tuple(sorted(d))))
              if valid:out[charge].add(tuple(sorted(st)))
    return out

def face_match(st,faces,q):
    st=tuple(sorted(st))
    if q==0:return not st
    if st in faces[q]:return True
    if q!=2:return False
    for n in (1,2):
      if n>=len(st):continue
      for inds in combinations(range(1,len(st)),n-1):
        ids={0,*inds}
        a=tuple(x for i,x in enumerate(st) if i in ids)
        b=tuple(x for i,x in enumerate(st) if i not in ids)
        if a in faces[1] and b in faces[1]:return True
    return False

def profiles(es,ss,q,opts):
    prof=[];faces=bad_face_signatures(es)
    masks=[sum(1<<j for j,sq in enumerate(ss) if len(sq)==2 and v==sq[1]) for v in range(H)]
    def rec(v,B,W,O,act):
      if v==H:
        if O%2 or B<q or act:return
        if not face_match([(v,c) for v,x in enumerate(prof) for c in x[8]],faces,q):return
        # O-matching exchanges S-pair and Y-pair edges. Each partial
        # active ring run is S-heavy and maps to external overlap marks.
        # A full active cycle needs ten external overlap marks or closes M.
        if all(sum(v in e for e in es)==2 and prof[v][0]==0 and sum(v in sq for sq in ss)==2 for v in F):
            if sum(prof[v][3] for v in F)>sum(prof[v][4] for v in range(5,H)):return
        oo=sum(len(sq)==2 and all(prof[w][9]>>j&1 for w in sq) for j,sq in enumerate(ss))
        if oo>sum(x[10] for x in prof):return
        yield tuple(prof),B
        return
      for x in opts[v]:
        if x[0]+x[1]>2*q-B-W or (act^x[6])&masks[v]:continue
        prof.append(x);yield from rec(v+1,B+x[0],W+x[1],O+x[4],act^x[6]);prof.pop()
    yield from rec(0,0,0,0,0)

@lru_cache(None)
def indsets(es,pure):
    return sorted(((m.bit_count(),m) for m in range(1<<H) if m&~pure==0 and not any(m>>a&1 and m>>b&1 for a,b in es)),reverse=True)

@lru_cache(None)
def neighbors(es):
    return tuple(sum(1<<w for a,b in es for w in ([b] if a==v else [a] if b==v else [])) for v in range(H))

def bound(es,ss,prof,p):
    pure=sum((x[2]==0)<<i for i,x in enumerate(prof))
    T=sum(x[5]<<i for i,x in enumerate(prof));U=sum(x[3] for x in prof);E=sum(max(0,x[2]-3) for x in prof)
    best=0;bestinfo=None
    for hp,m in indsets(es,pure):
      up=sum(x[3] for i,x in enumerate(prof) if m>>i&1)
      N=max(0,cd(6*p+3*U-6*up-4*E,6))
      for ht,t in indsets(es,T&~m):
        H0=hp+ht
        if H0+cd(3*N,8)>=13:return 13,('base',m,t,N)
        leaf_o=0;leaf_n=0;count=[0]*H
        for j,sq in enumerate(ss):
            if len(sq)!=2:continue
            a,b=sq
            for v,w in ((a,b),(b,a)):
                if not(m>>v&1) and not(t>>w&1) and prof[v][7]>>j&1:
                    count[v]+=1
            if prof[a][6]>>j&1 and bool(m>>a&1)!=bool(m>>b&1):
                v=b if m>>a&1 else a
                if prof[v][9]>>j&1:leaf_o+=1
                else:leaf_n+=1
        L=max(cd(sum(count),2),max(count))
        l=cd(leaf_o,2)+cd(leaf_n,2)
        lo=cd(leaf_o,2)
        score=max(H0+l+cd(3*max(0,N-2*l),8), H0+L+lo+cd(3*max(0,N-L-2*lo),8))
        if score>best:best=score;bestinfo=(m,t,N,L,l)
        if best>=13:return best,bestinfo
    return best,bestinfo

def terminal(es,ss,left,A,B,p,prof):
    # The only non-numerically-excluded signatures; each is ruled out by
    # the corresponding analytic argument in the accompanying note.
    assert tuple(ss)==tuple(es) and left==2 and B==4
    extras=set(es)-FE
    if extras=={(5,6)}:
        assert A==1 and p==15
        assert sum(prof[v][0] for v in F)==1
        assert all(prof[v][2]==0 and prof[v][3]==2 for v in F)
        assert sorted((prof[v][0],prof[v][2]) for v in (5,6))==[(1,0),(2,1)]
        assert all(prof[v][0]==prof[v][2]==0 for v in (7,8))
        return 'active_ring_one_impure'
    assert A==2 and p==13
    assert all(prof[v][2]==0 for v in range(H))
    assert all(prof[v][0]==prof[v][3]==0 for v in F)
    if extras=={(5,6),(5,7)}:
        assert [prof[v][0] for v in range(5,H)]==[2,1,1,0]
        assert not prof[5][5]
        return 'inactive_ring_path'
    assert extras=={(5,6),(7,8)}
    assert [prof[v][0] for v in range(5,H)]==[1,1,1,1]
    return 'inactive_ring_matching'

def run():
    total=0; numerical=0;term=Counter(); per_graph=[]
    for i,es in enumerate(graphs()):
      ct=nf=0
      for ss,left,A,ne in square_multisets(es):
        opts=patterns(es,ss,left,ne)
        if any(not o for o in opts):continue
        for prof,B in profiles(es,ss,left,opts):
          ct+=1
          p=36-sum(map(len,ss))-5-B
          val,info=bound(es,ss,prof,p)
          if val>=13:numerical+=1
          else:
            nf+=1;term[terminal(es,ss,left,A,B,p,prof)]+=1
      total+=ct;per_graph.append((ct,nf))
      print('GRAPH',i,es,'profiles',ct,'analytic terminal',nf)
    assert per_graph==[(11445,0),(10,0),(1130,20),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(14,8),(8,8)]
    assert total==12607 and numerical==12571
    assert term=={'active_ring_one_impure':20,'inactive_ring_path':8,'inactive_ring_matching':8}
    print('PASS: profiles',total,'numerically excluded',numerical,'analytic terminals',dict(term))

if __name__=='__main__':run()
