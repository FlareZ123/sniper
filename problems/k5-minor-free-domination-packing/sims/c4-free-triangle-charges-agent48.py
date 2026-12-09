#!/usr/bin/env python3
"""Exact finite diagnostics; all charges in integer sixths. NetworkX >=3.2."""
from collections import Counter
from itertools import product
from functools import lru_cache
import networkx as nx

@lru_cache(None)
def cover_cost(corners):
    n=len(corners)
    best=n
    for cut in range(n):
        c=corners[cut:]+corners[:cut]
        dp={(0,False):0}
        for i in range(n):
            for single in (False,True):
                k=dp.get((i,single),n+1)
                if k==n+1: continue
                for sz in (1,2,3):
                    if i+sz>n: continue
                    if sz==2 and not c[i]: continue
                    if sz==3 and c[i:i+2]!=(6,6): continue
                    ns=single or sz==1
                    dp[i+sz,ns]=min(dp.get((i+sz,ns),n+1),k+1)
        best=min(best,dp.get((n,True),n+1),dp.get((n,False),n+1)+1)
    return best

def corner_checks():
    result={}
    for n in range(5,10):
        words=excess=0
        for incidences in product((0,1),repeat=n):
            opts=[]
            for i,a in enumerate(incidences):
                b=incidences[(i+1)%n]
                opts.append((0,2,6) if a==b==0 else (0,3) if a!=b else (0,))
            for c in product(*opts):
                words+=1
                if sum(c)>12*(n-5):
                    excess+=1
                    assert cover_cost(c)<=4,(incidences,c)
                free_r=sum(a==1 and c[i-1]==c[i]==0 for i,a in enumerate(incidences))
                if n>=6 and cover_cost(c)>4:
                    k=free_r//2
                    if k:
                        rate=3 if n<8 else 6
                        assert sum(c)+rate*k<=12*(n-5),(incidences,c,k)
        result[n]=(words,excess)
    return result

def face_checks():
    pay={'X':0,'Q':0,'2':18,'T':15,'F':12,'V':18}
    bs=set('2TFV')
    counts=Counter()
    for ell in (4,5,6,7,8):
        for w in product(pay,repeat=ell):
            if any(w[i] in bs and w[(i+1)%ell] in bs for i in range(ell)):continue
            if any(v=='V' and w[i-1]!='Q' and w[(i+1)%ell]!='Q' for i,v in enumerate(w)):continue
            bdy='Q' in w
            if all(v=='Q' for v in w):continue
            oo=sum(w[i]==w[(i+1)%ell]=='X' for i in range(ell))
            virtual_possible=any(w[i]==w[(i+1)%ell]=='Q' for i in range(ell))
            if ell==4 and not virtual_possible:continue
            if ell==5 and not virtual_possible:oo=0
            debt=sum(pay[v] for v in w)+6*oo-(18*ell-60)
            if bdy:
                assert debt<=12,(ell,w,debt)
                counts['mixed_faces']+=1
            else:
                allowance=0
                if ell==5:
                    if w.count('2')==2:allowance=6
                    elif w.count('2')==1 and w.count('T')==1:allowance=3
                elif ell==6:
                    if w.count('2')==3:allowance=6
                    elif w.count('2')==2 and w.count('T')==1:allowance=3
                assert debt<=allowance,(ell,w,debt,allowance)
                counts['interior_faces']+=1
    return counts

def atlas_checks():
    result=Counter()
    for g in nx.graph_atlas_g():
        n=len(g)
        if not n or not nx.check_planarity(g)[0]:continue
        closed=[(1<<v)|sum(1<<u for u in g[v]) for v in range(n)]
        conflict=[sum(1<<w for w in range(n) if closed[v]&closed[w]) for v in range(n)]
        N=1<<n
        gam=[0]+[n+1]*(N-1)
        rho=[0]*N
        for x in range(1,N):
            v=(x&-x).bit_length()-1
            gam[x]=1+min(gam[x&~c] for c in closed if c&(1<<v))
            rho[x]=max(rho[x&~(1<<v)],1+rho[x&~conflict[v]])
        cycles={3:[],4:[],5:[]}
        for c in nx.simple_cycles(g,length_bound=5):
            if len(c) in cycles:
                cycles[len(c)].append(tuple((1<<c[i-1])|(1<<c[i]) for i in range(len(c))))
        for x in range(1,N):
            if any(all(x&e for e in cy) for cy in cycles[4]):continue
            ooo=[cy for cy in cycles[3] if all((x&e)==e for e in cy)]
            used=set(e for cy in cycles[5] if all(x&e for e in cy) for e in cy)
            unsafe=[cy for cy in ooo if all(e in used for e in cy)]
            assert gam[x]<=4*rho[x]-1,(g.edges(),x,gam[x],rho[x])
            result['C4_free_markings']+=1
            if not ooo:result['C4_free_target_triangle_free']+=1
            if not unsafe:
                result['safe_triangle_markings']+=1
                if used:result['safe_triangle_markings_with_C5']+=1
            if unsafe:result['unsafe_triangle_markings']+=1
    return result

if __name__=='__main__':
    print('corner words (total, excessive):',corner_checks(),flush=True)
    print('face model:',dict(face_checks()),flush=True)
    print('planar atlas:',dict(atlas_checks()),flush=True)
