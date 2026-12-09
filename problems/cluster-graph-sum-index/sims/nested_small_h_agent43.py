"""Exact nested pure-parity h=1,2 census at t=11,12.

See the mathematical proof for the unbounded-label completeness reduction.
Only Python standard-library exact integer/set operations are used.
"""
from itertools import combinations
from collections import defaultdict, Counter
from functools import lru_cache
from time import monotonic

@lru_cache(None)
def shapes(m,k):
    if m==1:return ((0,),)
    return tuple((0,)+tail+(m+q-1,) for q in range(k+1)
                 for tail in combinations(range(1,m+q-1),m-2))
def restricted(A):return {x+y for x,y in combinations(A,2)}
def ordinary(A,B):return {x+y for x in A for y in B}
def catalog(t,h):
    Wcap=2*t-4-h; Hcap=t-1+h
    cat=defaultdict(list)
    for s in range(1,t//2+1):
        m=t-s
        if s>=h+2:ka=kb=h
        else:
            ka=2*s-h-1; kb=ka+h
            if ka<0:continue
        for A in shapes(m,ka):
            R=restricted(A)
            if len(R)>Wcap:continue
            for B in shapes(s,kb):
                H=ordinary(A,B)
                if len(H)>Hcap:continue
                S=restricted(B)
                if len(S)>Wcap:continue
                cat[tuple(sorted(H))].append((A,B))
    return cat

@lru_cache(None)
def z_options(m,shift,H,e):
    """All size-m sets D with <=e new colors in R(D)+shift.
    Uses good-triangle bounds; for m=5 with e=2 a single good edge
    to a triangle suffices. For m=4 require e<=1 (see proof).
    """
    H=set(H); a=min(H)-shift; b=max(H)-shift
    if m==4:assert e<=1
    if m==5 and e==2:
        lo=(3*a-2*b+1)//2; hi=(3*b-2*a)//2
    else:
        lo=(2*a-b+1)//2; hi=(2*b-a)//2
    out=[]
    def rec(A,extra,start):
        rem=m-len(A)
        if rem==0:
            out.append((tuple(A),tuple(sorted(extra))))
            return
        for x in range(start,hi-rem+2):
            new=extra|{x+y+shift for y in A if x+y+shift not in H}
            if len(new)<=e:rec(A+[x],new,x+1)
    rec([],set(),lo)
    return out

def base_catalog(t,h):
    cat=catalog(t,h); cap=t-1+h
    Hbases=set()
    for A in cat:
        for B in cat:
            for d in range(-B[-1],A[-1]+1):
                C=set(A)|{b+d for b in B}
                if len(C)<=cap:
                    q=min(C); Hbases.add(tuple(sorted(c-q for c in C)))
    out={}
    for H in Hbases:
        Hset=set(H); ss=set()
        for A,arr in cat.items():
            for c in range(H[-1]-A[-1]+1):
                if all(a+c in Hset for a in A):
                    for X,Y in arr:
                        ss.add((X,Y,c));ss.add((Y,X,c))
        out[H]=tuple(sorted(ss))
    return out

def z_crosses(t,h,H):
    cap=t-1+h; Wcap=2*t-4-h; e=cap-len(H); W=set(); nz=0
    for m in range((t+1)//2, min(t-1,(cap+3)//2)+1):
        s=t-m
        if 2*s-3>cap:continue
        for shift in (0,1):
            if m==s and shift==1:continue # m=s: both ordered sets already covered
            for A,extra in z_options(m,shift,H,e):
                H1=tuple(sorted(set(H)|set(extra)))
                rem=cap-len(H1)
                if s==4:assert rem<=1, (t,h,m,s,H,extra)
                for B,extra2 in z_options(s,1-shift,H1,rem):
                    nz+=1
                    w=tuple(sorted({a+b+1 for a in A for b in B}))
                    if len(w)<=Wcap:W.add(w)
    return W,nz

@lru_cache(None)
def rtuple(A):return tuple(sorted(restricted(A)))

def findpack(t,h,shapes,W):
    Wset=set(W); budget=2*t-4-h-len(Wset)
    if budget<0:return None,0
    cs=[]
    for A,B,c in shapes:
        R,S=rtuple(A),rtuple(B)
        if len(A)>=len(B):
            es={(w-r)//2 for w in W for r in R if (w-r)%2==0}
        else:
            es={c-(w-s-1)//2 for w in W for s in S if (w-s-1)%2==0}
        for e in es:
            o=c-e
            extra={r+2*e for r in R if r+2*e not in Wset}
            if len(extra)>budget:continue
            extra.update(s+2*o+1 for s in S if s+2*o+1 not in Wset)
            if len(extra)>budget:continue
            E=frozenset(a+e for a in A);O=frozenset(b+o for b in B)
            cs.append((E,O,frozenset(extra)))
    for i,(E,O,C) in enumerate(cs):
        for F,G,D in cs[:i]:
            if E.isdisjoint(F) and O.isdisjoint(G) and len(C|D)<=budget:
                return (E,O,F,G,W,C|D),len(cs)
    return None,len(cs)

def run(t,h):
    st=monotonic();cat=base_catalog(t,h); totals=Counter(); print('RUN',t,h,'bases',len(cat),flush=True)
    for H,shapes in sorted(cat.items()):
        Ws,nz=z_crosses(t,h,H)
        totals['zpair']+=nz;totals['W']+=len(Ws)
        for W in sorted(Ws):
            ans,n=findpack(t,h,shapes,W);totals['candidates']+=n
            if ans is not None:
                print('SURVIVOR',t,h,H,ans,flush=True);return False
        print('base',H,'shapes',len(shapes),'zpair',nz,'W',len(Ws),'elapsed',round(monotonic()-st,2),flush=True)
    expected={(11,1):(1884,336,34144),(12,1):(2104,336,46584),
              (11,2):(30934,2868,503763),(12,2):(36403,2857,847783)}
    assert tuple(totals[k] for k in ('zpair','W','candidates'))==expected[t,h], totals
    print('PASS',t,h,dict(totals),'secs',round(monotonic()-st,2),flush=True);return True
if __name__=='__main__':
    import sys
    profiles=[(int(sys.argv[1]),int(sys.argv[2]))] if len(sys.argv)>1 else [(11,1),(12,1),(11,2),(12,2)]
    for t,h in profiles:
        assert run(t,h)
