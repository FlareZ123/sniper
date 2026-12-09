#!/usr/bin/env python3
"""Exact finite necessary-condition census for h=1 endpoint counterexamples.
See ../im-results/endpoint-h1-exclusion-agent6.md for mathematical completeness.
No finite sample of large t is used; parameters are lower cofinite charges.
"""
import itertools as I

def R(A,C):
    return {a+b for a,b in I.combinations(A,2) if a+b<=C}

def profiles(charge,lmax,small,C,shift):
    # All possible cofinite restricted-sum prefixes. If l holes follow
    # the minimum, that minimum is exactly charge-l.
    out=set()
    for l in range(lmax+1):
        mn=charge-l
        if mn in small:
            continue
        mandatory={x for x in small if x>mn}
        if len(mandatory)>l:
            continue
        hi=C-shift-mn
        free=[x for x in range(mn+1,hi+1) if x not in mandatory]
        left=l-len(mandatory)
        for k in range(min(left,len(free))+1):
            # Any remaining holes lie above the relevant finite prefix;
            # there are infinitely many such positions.
            for add in I.combinations(free,k):
                holes=mandatory|set(add)
                A=[x for x in range(mn,hi+1) if x not in holes]
                out.add(frozenset(s+shift for s in R(A,C-shift)))
    return out

def run():
    counts=[0]*7
    survivors=[]
    for e in range(2,18):
      for g in range(2,18):
        if max(e,g)>2*min(e,g)-1:
            continue
        lF=2 if g==2 else 1
        lO=2 if e==2 else 1
        for a,b,m in ([(a,0,0) for a in range(1-e,0)]
                      +[(0,b,1) for b in range(2-g,1)]):
          f,o=b+g,a+e
          T=min(2*f+1,2*o+2)
          if T<m+3:
              continue
          for h0 in range(m+1,f+o+3):
            C=min(h0+1,T-1)
            budget=C-m-2
            if budget<0:
                continue
            counts[0]+=1
            for missing in range(h0-a-e,h0-a+1):
              E=tuple(x for x in range(h0-a-e,h0-a+1) if x!=missing)
              ep=R(E,C)
              if len(ep)>budget:
                  continue
              fp=profiles(f,lF,E,C,0)
              fp={p for p in fp if len(p|ep)<=budget}
              if not fp:
                  continue
              counts[1]+=1
              for missing_g in range(h0-b-g,h0-b+1):
                G=tuple(x for x in range(h0-b-g,h0-b+1) if x!=missing_g)
                gp={s+1 for s in R(G,C-1)}
                base=ep|gp
                if len(base)>budget:
                    continue
                counts[2]+=1
                op=profiles(o,lO,G,C,1)
                op={p for p in op if len(p|base)<=budget}
                if not op:
                    continue
                counts[3]+=1
                for p in fp:
                  pp=p|base
                  if len(pp)>budget:
                      continue
                  counts[4]+=1
                  for q in op:
                    counts[5]+=1
                    if len(pp|q)<=budget:
                      counts[6]+=1
                      survivors.append((e,g,a,b,m,h0,C,budget,E,G,
                                        sorted(p),sorted(q),sorted(base)))
    print("COUNTS",counts,"survivors",len(survivors))
    assert counts==[53312,16161,292,0,0,0,0],counts
    assert not survivors,survivors[:10]
    return counts

if __name__=="__main__":
    run()
