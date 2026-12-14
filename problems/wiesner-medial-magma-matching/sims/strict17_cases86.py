#!/usr/bin/env python3
"""Exact scalar and mixed-histogram enumeration for collapsing rank-one n=17.

Usage: python strict17_cases86.py filter {and,or}
       python strict17_cases86.py and {6,7} > cases.txt
       python strict17_cases86.py or > supports.txt
Also has a standalone stable19 command for the next order's scalar census.
"""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations_with_replacement, permutations
from math import comb
import sys


def C2(n): return n*(n-1)//2


@lru_cache(None)
def W(s,t,v,w,T):
    return sum(sorted(v*i+w*j for i in range(s) for j in range(t))[:T])


def term(s,t,v,w,T,q):
    f,r=divmod(T,q)
    return (q-r)*W(s,t,v,w,f)+r*W(s,t,v,w,f+1)


@lru_cache(None)
def G(s,t,v,w,q):
    return term(s,t,v,w,s*t,q) if s*t else 0


@lru_cache(None)
def group_dp(s,q,u,Pcap):
    # Columnwise counts sorted; separate row mass equations are relaxed.
    pats=[]
    for cc in combinations_with_replacement(range(u+1),s):
        E=sum(cc); P=sum(cc[i]*(s-1-i) for i in range(s)); L=sum(C2(x) for x in cc)
        if E<=s*u and P<=Pcap: pats.append((E,P,L))
    states={(0,0):0}
    for _ in range(q):
        nxt={}
        for (E,P),L in states.items():
            for e,p,l in pats:
                if E+e>s*u or P+p>Pcap: continue
                key=(E+e,P+p)
                nxt[key]=min(nxt.get(key,10**9),L+l)
        states=nxt
    return {P:L for (E,P),L in states.items() if E==s*u}


@lru_cache(None)
def layer_lower(s,u,d):
    # One heavy owner in each of s labels, all other entries <=d.
    Pcap=d*C2(s); Ecap=s*(u-d-1); pats=[]
    for seq in combinations_with_replacement(range(s),d):
        cc=seq[::-1]; p=sum(C2(c+1) for c in cc); e=sum(cc); l=sum(j*c for j,c in enumerate(cc))
        if p<=Pcap and e<=Ecap: pats.append((e,p,l))
    st={(0,0):0}
    for _ in range(s):
        nx={}
        for (E,P),L in st.items():
            for e,p,l in pats:
                if E+e>Ecap or P+p>Pcap: continue
                key=(E+e,P+p); nx[key]=min(nx.get(key,10**9),L+l)
        st=nx
    def heavy(E):
        f,r=divmod(E,s)
        return (s-r)*C2(u-f)+r*C2(u-f-1)
    return min((heavy(E)+L for (E,P),L in st.items()),default=10**9)


def aa_grid(a,p,b,k,op='and'):
    T=k*k if op=='and' else a*a-(a-k)**2
    return (term(a,a,1,1,a*a-T,p)+term(a,a,1,1,T,b)+1)//2


def grid(n,m,b,k,weights,op,strict):
    a=n-m; R=(n-1)//2; p=m-b
    pop=[p,b,a-k,k]; bits=[0,0 if strict else 1,0,1]; sizes=[p,b]
    cap=2*sum(w*C2(s)*(R-m if i<2 else R) for i,(w,s) in enumerate(zip(weights,pop)))
    def out(i,j): return bits[i]&bits[j] if op=='and' else bits[i]|bits[j]
    low=sum((1 if i==j else 2)*G(pop[i],pop[j],weights[i],weights[j],sizes[out(i,j)])
            for i in range(4) for j in range(max(i,2),4))
    return low>cap


def strict_pooled(n,m,b,k,op):
    a=n-m; R=(n-1)//2; p=m-b; u=a-k
    BC=(R-m)*C2(m)+b*p*(b if op=='and' else p); AC=R*C2(a)
    T=k*k if op=='and' else a*a-u*u
    aa=term(a,a,1,1,a*a-T,p)+term(a,a,1,1,T,b)
    for v,w in product(range(7),repeat=2):
        if op=='and': mixed=G(m,a,v,w,p)
        else: mixed=term(m,a,v,w,m*u,p)+term(m,a,v,w,m*k,b)
        if 2*mixed+w*aa>2*(v*BC+w*AC): return True
    return False


def bin_bound(L,q,R):
    if L<=R: return 10**9
    if q==1: return 1
    t=1+(L-R-1)//(q//2)
    return sum(comb(j+q-1,q-1) for j in range(max(0,(L-q*(t-1)+t-1)//t),L//t+1))


def strict_filter(op):
    n=17; R=8; wts=sorted(product(range(4),repeat=4),key=lambda w:(sum(w),w))
    surv=[]; stage=[0]*4
    for m in range(3,R): # m=R excluded by A41; c,d distinct unmarked means p>=2
        a=n-m
        for b in range(1,m-1):
            p=m-b
            for k in range(1,a+1):
                if any(grid(n,m,b,k,w,op,True) for w in wts): continue
                stage[0]+=1
                if strict_pooled(n,m,b,k,op): continue
                stage[1]+=1
                if op=='and':
                    if n-k>bin_bound(n,p,R) or k>bin_bound(k,b,R) or k>bin_bound(n-k,p,R): continue
                else:
                    if k>bin_bound(n,b,R) or n-k>bin_bound(n-k,p,R) or n-k>bin_bound(k,b,R): continue
                stage[2]+=1; d=R-m; u=a-k
                def mincost(s,cap):
                    if op=='and': return min(group_dp(s,p,a,cap).values(),default=10**9)
                    return min((v+w for i,v in group_dp(s,p,u,cap).items()
                                for j,w in group_dp(s,b,k,cap).items() if i+j<=cap),default=10**9)
                Q0=layer_lower(p,a,d) if op=='and' and a>p*d else mincost(p,d*C2(p))
                Q1=mincost(b,d*C2(b))
                if Q0+Q1+aa_grid(a,p,b,k,op)>R*C2(a): continue
                stage[3]+=1; surv.append((m,b,k))
    print(n,op,stage,'surv',surv)
    assert stage==([32,31,31,28] if op=='and' else [11,11,11,11])
    if op=='and':
        expected=[(m,b,k) for m,b,kmax in [(5,1,5),(6,1,5),(6,2,7),(7,1,5),(7,2,6)] for k in range(1,kmax+1)]
    else:
        expected=[(6,1,1),(6,2,1)]+[(6,4,k) for k in range(8,12)]+[(7,2,1),(7,4,9)]+[(7,5,k) for k in range(8,11)]
    assert surv==expected


def strict_cases(m):
    n=17; a=n-m; p=m-1; d=8-m
    cap=[8*C2(a)-aa_grid(a,p,1,k) for k in range(1,6)]
    D=[[g[:i]+(a-sum(g),)+g[i:] for g in product(range(d+1),repeat=p-1) if a-sum(g)>d] for i in range(p)]
    ov=lambda g,h:sum(min(x,y) for x,y in zip(g,h))
    Q=lambda g:sum(C2(x) for x in g)
    def add(h,z,t): return h[:z]+(h[z]+t,)+h[z+1:]
    stat=Counter(); res=[]
    for h in product(range(a+1),repeat=p):
        if sum(h)!=a or tuple(sorted(h[2:],reverse=True))!=h[2:]: continue
        stat['h']+=1; hf=add(add(h,0,p),1,1)
        ds=[[g for g in D[i] if ov(g,h)<=d+1 and ov(add(g,0,m),hf)<=8] for i in range(p)]
        if any(not l for l in ds): continue
        lo=[0]*(p+1)
        for i in reversed(range(p)): lo[i]=lo[i+1]+min(map(Q,ds[i]))
        if lo[0]+Q(h)>max(cap): continue
        stat['h_live']+=1
        def rec(gs,q):
            stat['nodes']+=1; i=len(gs)
            if q+lo[i]>max(cap): return
            if i==p:
                stat['leaves']+=1; res.append((h,gs,q)); return
            for g in ds[i]:
                if all(ov(g,f)<=d for f in gs): rec(gs+[g],q+Q(g))
        rec([],Q(h))
    print('m',m,'caps',cap,'stats',stat,file=sys.stderr)
    assert (stat['h'],stat['h_live'],stat['nodes'],stat['leaves'])==((339,2,1615,589) if m==6 else (327,0,0,0))
    print(len(res))
    for h,gs,q in res: print(*h,*[x for g in gs for x in g],q)


def or_supports():
    p=5; P=list(permutations(range(p)))
    D=[[frozenset([i]+[j for j in range(p) if j!=i and ((z>>j)&1)])
        for z in range(1<<p) if not ((z>>i)&1)] for i in range(p)]
    seen=set(); stat=Counter(); reps=[]
    def rec(gs):
        stat['nodes']+=1; i=len(gs)
        if i==p:
            stat['leaves']+=1
            key=tuple(sum(1<<j for j in g) for g in gs)
            if key in seen: return
            orbit=[]
            for pi in P:
                v=[0]*p
                for j in range(p): v[pi[j]]=sum(1<<pi[l] for l in gs[j])
                orbit.append(tuple(v))
            seen.update(orbit); reps.append(min(orbit)); return
        for g in D[i]:
            if all(len(g&h)<=1 for h in gs): rec(gs+[g])
    rec([])
    assert (stat['nodes'],stat['leaves'],len(seen),len(reps))==(12060,8995,8995,107)
    print(stat,'orbit union',len(seen),'representatives',len(reps),file=sys.stderr)
    for v in reps: print(*v)


def stable19():
    n=19; R=9; wts=sorted(product(range(4),repeat=4),key=lambda w:(sum(w),w))
    surv=[(m,b,k) for m in range(2,R+1) for b in range(1,m) for k in range(n-m+1)
          if not any(grid(n,m,b,k,w,'and',False) for w in wts)]
    rem=[]; ex=[]
    for m,b,k in surv:
        if m==R or m-b==1: continue # A41 maximal-image and deletion to collapse n18
        a=n-m; p=m-b; d=R-m; u=a-k
        X=layer_lower(p,a,d) if a>p*d else min(group_dp(p,p,a,d*C2(p)).values(),default=10**9)
        cap=d*C2(b); X1=group_dp(b,p,u,cap); Y1=group_dp(b,b,k,cap)
        Y=min((v+w for i,v in X1.items() for j,w in Y1.items() if i+j<=cap),default=10**9)
        bound=R*C2(a)-aa_grid(a,p,b,k)
        if X+Y>bound: ex.append((m,b,k,X,Y,bound))
        else: rem.append((m,b,k))
    assert (len(surv),len(rem))==(80,65)
    print('stable AND n19',len(surv),'weighted-grid survivors; layer exclusions',ex,'remaining',len(rem),rem)


if __name__=='__main__':
    if sys.argv[1]=='filter': strict_filter(sys.argv[2])
    elif sys.argv[1]=='and': strict_cases(int(sys.argv[2]))
    elif sys.argv[1]=='or': or_supports()
    elif sys.argv[1]=='stable19': stable19()
    else: raise SystemExit('unknown command')
