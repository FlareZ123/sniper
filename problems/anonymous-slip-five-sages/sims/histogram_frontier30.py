#!/usr/bin/env python3
"""Five-sage ten-histogram arithmetic frontier and exact trade/cover census."""
from itertools import permutations, combinations
from collections import defaultdict, Counter
from fractions import Fraction
import json, sys
T=[(a,b,5-a-b) for a in range(6) for b in range(6-a)]
P=list(permutations(range(5)))
W=[tuple(((-1,)+p+(-1,))[i:i+3]) for p in P for i in range(5)]
V=sorted(set(W)); vi={v:i for i,v in enumerate(V)}
SV=[[vi[v] for v in W[5*s:5*s+5]] for s in range(120)]
VS=[[s for s in range(120) if v in SV[s]] for v in range(100)]
assert len(V)==100 and set(map(len,VS))=={6}
def frontier():
    groups={}; triples=cap_cases=moment_cases=0; best9=0
    for a in range(34):
      for b in range(a,(100-a)//2+1):
        m=(a,b,100-a-b);triples+=1
        cap=[min(m[c]//t[c] for c in range(3) if t[c]) for t in T]
        order=sorted(range(21),key=lambda j:(-cap[j],j))
        pref=[0]
        for j in order:pref.append(pref[-1]+cap[j])
        best9=max(best9,pref[9])
        def support(i,s,weight,B):
          nonlocal cap_cases,moment_cases
          need=10-len(s)
          if need==0:
            cap_cases+=1
            if any(B[c]<6*m[c] for c in range(3)):return
            moment_cases+=1
            S=tuple(sorted(s));D=weight-120; d=tuple(B[c]-6*m[c] for c in range(3));out=[]
            def deficits(k,D,d,ns):
              if k==10:
                if D==0 and not any(d):out.append(tuple(ns))
                return
              t=T[S[k]];mx=min([D,cap[S[k]]-1]+[d[c]//t[c] for c in range(3) if t[c]])
              for z in range(mx+1):deficits(k+1,D-z,tuple(d[c]-z*t[c] for c in range(3)),ns+[cap[S[k]]-z])
            deficits(0,D,d,[])
            if out:groups[m,S]=out
            return
          if i+need>21 or weight+pref[i+need]-pref[i]<120:return
          for j in range(i,22-need):
            t=order[j]
            if cap[t]==0 or weight+pref[j+need]-pref[j]<120:break
            support(j+1,s+[t],weight+cap[t],tuple(B[c]+T[t][c]*cap[t] for c in range(3)))
        support(0,[],0,(0,0,0))
    result=sorted(groups.items())
    print('triples',triples,'top9',best9,'cap',cap_cases,'moment-cap',moment_cases,'groups',len(result),'profiles',sum(len(n) for _,n in result),file=sys.stderr)
    assert (triples,best9,cap_cases,moment_cases,len(result),sum(len(n) for _,n in result))==(884,118,15167,180,109,458)
    return result

def rank(A):
    # exact rational elimination, only nonzero pivot rows retained
    basis={}
    for r in A:
      row=[Fraction(x) for x in r]
      for j in sorted(basis):
        if row[j]:
          x=row[j]; row=[a-x*b for a,b in zip(row,basis[j])]
      p=next((i for i,x in enumerate(row) if x),None)
      if p is not None:
        x=row[p];basis[p]=[a/x for a in row]
    return len(basis)

def geometry():
    # a trade is an ordered partition (singleton, ordered pair of unordered pairs)
    keys=[(e,A,tuple(i for i in range(5) if i not in (e,*A))) for e in range(5) for A in combinations([i for i in range(5) if i!=e],2)]
    ids={k:i for i,k in enumerate(keys)}; edges=[]; trades=[[0]*120 for _ in keys]
    for s,(a,b,c,d,e) in enumerate(P):
      u=ids[a,tuple(sorted((b,c))),tuple(sorted((d,e)))];v=ids[e,tuple(sorted((a,b))),tuple(sorted((c,d)))];par=sum(P[s][i]>P[s][j] for i in range(5) for j in range(i+1,5))%2
      if par:u,v=v,u
      edges.append((u,v));trades[u][s]=-1;trades[v][s]=1
    assert len(set(map(frozenset,edges)))==120
    for j,r in enumerate(trades):
      pos=[s for s,x in enumerate(r) if x==1];neg=[s for s,x in enumerate(r) if x==-1]
      assert len(pos)==len(neg)==4
      assert sorted(v for s in pos for v in SV[s])==sorted(v for s in neg for v in SV[s])
      assert len({v for s in pos for v in SV[s]})==20
      for s in pos:assert sorted(len(set(SV[s])&set(SV[t])) for t in neg)==[0,1,2,2]
      for t in neg:assert sorted(len(set(SV[s])&set(SV[t])) for s in pos)==[0,1,2,2]
    for ss in VS:
      nxt={edges[s][0]:edges[s][1] for s in ss};assert len(nxt)==6 and len(set(nxt.values()))==6
      x=next(iter(nxt));seen=set()
      while x not in seen:seen.add(x);x=nxt[x]
      assert len(seen)==6
    rm=[sum(1<<s for s in ss) for ss in VS];vm=[sum(1<<v for v in vs) for vs in SV];bad=[sum(1<<s for s in range(120) if vm[s]&vm[t]) for t in range(120)]
    covers=[];nodes=0
    def dfs(avail,need,chosen):
      nonlocal nodes
      nodes+=1
      if not need:covers.append(tuple(sorted(chosen)));return
      best=None
      while need:
        b=need&-need;need^=b;v=b.bit_length()-1;opts=rm[v]&avail
        if not opts:return
        if best is None or opts.bit_count()<best.bit_count():best=opts
        if best.bit_count()==1:break
      # recover full needed mask from chosen rows, not from scanned suffix
      full=((1<<100)-1)^sum(vm[s] for s in chosen)
      while best:
        b=best&-best;best^=b;s=b.bit_length()-1
        dfs(avail&~bad[s],full&~vm[s],chosen+[s])
    dfs((1<<120)-1,(1<<100)-1,[])
    assert len(set(covers))==len(covers)==408
    C=[[int(s in cover) for s in range(120)] for cover in covers]
    D=[[a-b for a,b in zip(r,C[0])] for r in C[1:]]
    r1=rank(trades);r2=rank(D);r3=rank(trades+D)
    assert (r1,r2,r3)==(29,34,34)
    assert set(map(sum,zip(*C)))=={68}
    print('trade vertices',len(keys),'edges',len(edges),'view cycles',len(V),'covers',len(covers),'DFS nodes',nodes,'ranks',r1,r2,r3)
    return trades,covers
if __name__=='__main__':
    f=frontier();geometry()
    if len(sys.argv)>1:json.dump([[list(m),list(S),list(map(list,N))] for (m,S),N in f],open(sys.argv[1],'w'))
