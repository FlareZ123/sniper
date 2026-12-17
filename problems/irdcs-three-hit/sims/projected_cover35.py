"""Exact disjoint projected-cover relaxation for literal IRDCS rows.

No numerical optimizer or fixed-width arithmetic. The main entry point
reconstructs the published 14-price m=405 frontier, then checks a new
12-point projected ledger cut. --fixture checks the small exact separation
and the conflict-rectangle enumeration independently of price files.
"""
from collections import defaultdict
from itertools import combinations
from math import lcm
from random import Random
import sys


def need(ok, what):
    if not ok:
        raise ArithmeticError(what)


def submasks(mask):
    out=[]; s=mask
    while True:
        out.append(s)
        if not s: return out
        s=(s-1)&mask


def projection(groups, k, budget, conditional=False, xor=False):
    """groups: lists of (mask, nonnegative integer cost).

    Return minimum projected cost (budget+1 means >budget), and optional
    per-group conditional outside costs indexed by original masks. All
    groups must choose exactly one option; mask zero is a valid option.
    """
    size=1<<k; full=size-1; inf=budget+1
    need(budget>=0 and 0<=k<=20,'budget / projection size')
    opts=[]
    for group in groups:
        m={}
        for mask,cost in group:
            need(0<=mask<size and cost>=0,'option')
            m[mask]=min(m.get(mask,inf),cost)
        opts.append(m)
    used={m for g in opts for m in g};subs={m:submasks(full^m) for m in used}
    def step(v,g):
        w=[inf]*size
        for m,c in g.items():
            if c>=inf:continue
            for s in (range(size) if xor else subs[m]):
                b=s^m if xor else s|m
                val=v[s]+c
                if val<w[b]:w[b]=val
        return w
    v=[inf]*size;v[0]=0;pref=[v]
    for g in opts:pref.append(step(pref[-1],g))
    best=pref[-1][full]
    if not conditional or best>budget:return best,None
    need(not xor,'conditional bounds use disjointness')
    v=[inf]*size;v[0]=0;outside=[None]*len(opts)
    for i in range(len(opts)-1,-1,-1):
        out={}
        for m in opts[i]:
            comp=full^m
            out[m]=min(inf,min(pref[i][s]+v[comp^s] for s in subs[m]))
        outside[i]=out;v=step(v,opts[i])
    return best,outside


# A literal 34-point example, 11 distinct mandatory moduli, three full
# phases per modulus. Fixed lengths sum to 34 for any one-per-group choice.
FIXTURE={6:[1,2,3],7:[2,3,4],8:[4,5,6],10:[6,7,8],
         12:[5,9,10],13:[10,12,13],14:[1,4,5],15:[8,12,15],
         17:[3,7,11],18:[1,6,16],20:[2,11,14]}
FIXTURE_U=[13,16,19,20,23,24,25,27,28,29,30,31,32]
FIXTURE_ODD=[1,2,5,8,10,13,4,12,3,6,14]


def rankmod(A,p):
    A=[list(map(lambda x:x%p,r)) for r in A]
    rank=0
    for col in range(len(A[0])):
        pivot=next((i for i in range(rank,len(A)) if A[i][col]),None)
        if pivot is None:continue
        A[rank],A[pivot]=A[pivot],A[rank]
        v=pow(A[rank][col],-1,p);A[rank]=[(x*v)%p for x in A[rank]]
        for i in range(rank+1,len(A)):
            if A[i][col]:
                v=A[i][col];A[i]=[(a-v*b)%p for a,b in zip(A[i],A[rank])]
        rank+=1
    return rank


def maximal_bicliques(A,B,fast):
    """A,B map phase labels to sets of occupied points.
    fast=True requires unique intersections and the rectangle hypothesis.
    """
    adj={a:{b for b in B if A[a]&B[b]} for a in A}
    rev={b:{a for a in A if b in adj[a]} for b in B}
    out=set()
    for a in A:
        if fast:
            need(all(len(A[a]&B[b])==1 for b in adj[a]),'unique intersection')
            v=sorted(adj[a],key=lambda b:min(A[a]&B[b]))
            cand=(v[i:j] for i in range(len(v)) for j in range(i+1,len(v)+1))
        else:
            v=sorted(adj[a]);cand=(s for k in range(1,len(v)+1) for s in combinations(v,k))
        for V in cand:
            U=set.intersection(*(rev[b] for b in V))
            W=set.intersection(*(adj[u] for u in U))
            out.add((tuple(sorted(U)),tuple(sorted(W))))
    return out


def fixture():
    n=34;rr=[(d,a,set(range(a,n+1,d))) for d,aa in FIXTURE.items() for a in aa]
    byD={d:[i for i,r in enumerate(rr) if r[0]==d] for d in FIXTURE}
    need(all(len(v)==3 and len({len(rr[i][2]) for i in v})==1 for v in byD.values()),'fixed group lengths')
    need(sum(len(rr[v[0]][2]) for v in byD.values())==n,'total length')
    need(all(sum(x in r[2] for r in rr)==3 for x in range(1,n+1)),'uniform fractional cover')
    def conflict(i,j):return rr[i][0]==rr[j][0] or bool(rr[i][2]&rr[j][2])
    need(all(any(not conflict(i,j) for j in v) for i,r in enumerate(rr) for d,v in byD.items() if d!=r[0]),'arc support')
    mat=[[int(x in r[2]) for r in rr] for x in range(1,n+1)]+[[int(r[0]==d) for r in rr] for d in byD]
    need(rankmod(mat,101)==len(rr)==33,'full rational column rank')
    clique=[next(i for i,r in enumerate(rr) if r[:2]==(d,a)) for d,a in [(6,1),(6,3),(14,1),(14,5)]]
    need(all(conflict(i,j) for i,j in combinations(clique,2)),'four-row clique')
    # LP solution is uniquely 1/3, so clique sum=4/3. Arc-consistency
    # and both ordinal Hall relaxations pass (fractional matching by slot).
    # Compare exact vs XOR projection on the SAME selected points.
    def mask(p):return sum(1<<j for j,x in enumerate(FIXTURE_U) if x in p)
    groups=[[(mask(rr[i][2]),0) for i in v] for v in byD.values()]
    need(projection(groups,len(FIXTURE_U),0)[0]==1,'disjoint projection rejects')
    need(projection(groups,len(FIXTURE_U),0,xor=True)[0]==0,'same XOR projection survives')
    chosen=[set(range(a,n+1,d)) for d,a in zip(FIXTURE,FIXTURE_ODD)]
    need([sum(x in p for p in chosen) for x in FIXTURE_U]==[3]+[1]*12,'explicit odd witness')
    # Random tiny groups: compare exact DP and conditional outside bounds
    # against exhaustive products, including empty masks and costs.
    from itertools import product
    rng=Random(3505461);tests=0
    for _ in range(250):
        k=rng.randrange(1,7);full=(1<<k)-1;G=rng.randrange(1,7);budget=30
        gs=[[(rng.randrange(1<<k),rng.randrange(8)) for _ in range(rng.randrange(1,5))] for _ in range(G)]
        def brute(group_seq,target):
            z=budget+1
            for combo in product(*group_seq):
                mask=cost=0;ok=True
                for m,c in combo:
                    if mask&m:ok=False;break
                    mask|=m;cost+=c
                if ok and mask==target:z=min(z,cost)
            return z
        b,out=projection(gs,k,budget,True)
        need(b==brute(gs,full),'projection brute force')
        if out is not None:
            for i,g in enumerate(gs):
                for m,c in g:need(out[i][m]==brute(gs[:i]+gs[i+1:],full^m),'conditional brute force')
        tests+=1
    # Verify rectangle shortcut vs full neighbor-subset enumeration on
    # random reduced literal domains. Hypothesis lcm>2(n-1) is exact.
    rect=0
    for _ in range(500):
        n=rng.randrange(20,101);d=rng.randrange(max(2,n//9),n);e=rng.randrange(max(2,n//9),n)
        if d==e or lcm(d,e)<=2*(n-1):continue
        A={a:set(range(a,n+1,d)) for a in range(1,d+1) if rng.randrange(3)}
        B={b:set(range(b,n+1,e)) for b in range(1,e+1) if rng.randrange(3)}
        need(maximal_bicliques(A,B,True)==maximal_bicliques(A,B,False),'rectangle enumeration')
        rect+=1
    exceptional=sum(lcm(d,e)<=3998 for d,e in combinations(range(201,630),2))
    print('PASS 34-point strict LP/arc/ordinal separation, 13-point exact-vs-XOR separation; rank 33 modulo 101')
    print('PASS',tests,'brute-force DP fixtures;',rect,'rectangle tests; exceptional modulus pairs',exceptional,'of',429*428//2)


def phase_case(ws):
    """Reproduce the exact fixed-m405 four-price baseline then a new cut.
    ws[:4] are the original MIN, MAX, omission, and full-resolution-400 prices.
    All 14-price frontier restrictions are separately verified by main().
    """
    n=2000;low=(201,202,203,205);ds=low+tuple(d for d in range(223,501) if d!=405)+tuple(range(501,595))
    rows=[(d,a,tuple(range(a,n+1,d))) for d in ds for a in range(1,d+1)
          if (d<223 and len(range(a,n+1,d))==9) or (223<=d<501 and 4<=len(range(a,n+1,d))<=8) or (d>=501 and len(range(a,n+1,d))==4)]
    need(len(rows)==130783,'literal phase domain');M=len(rows)
    byD={d:[] for d in ds};byP=[[] for _ in range(n+1)];ks=[];alive=bytearray([1])*M
    for i,(d,a,p) in enumerate(rows):
        byD[d].append(i);ks.append(len(p))
        for x in p:byP[x].append(i)
        if d==low[0] and 2*a>n+1-(len(p)-1)*d:alive[i]=0
    need(sum(alive)==130778,'reflection')
    score=[[-2520*sum(w[x-1] for x in p) for d,a,p in rows] for w in ws[:4]]
    def group_rebase(c,R):
        info={};dif=[];t=1588
        for d in ds:
            v=[i for i in byD[d] if alive[i]];need(v,'nonempty group')
            lo=min(ks[i] for i in v);hi=max(ks[i] for i in v)
            a=min(c[i] for i in v if ks[i]==lo);b=min(c[i] for i in v if ks[i]==hi)
            info[d]=(v,lo,hi,a,b)
            if 223<=d<501:
                t-=lo
                if hi>lo:need(hi==lo+1,'consecutive lengths');dif.append(b-a)
        need(0<=t<=len(dif),'middle quota');dif.sort();lam=dif[t-1 if t else 0] if dif else 0;R-=lam*t
        for d,(v,lo,hi,a,b) in info.items():
            off=min(a,b-lam) if 223<=d<501 and hi>lo else a;R-=off
            for i in v:
                c[i]-=off+(lam*(ks[i]-lo) if 223<=d<501 else 0)
                need(c[i]>=0,'nonnegative group rebase')
        need(R>=0,'nonnegative ledger budget');return R
    def ledger(j):
        c=score[j].copy();R=group_rebase(c,-2520*sum(ws[j]))
        for rep in range(2):
            sh=[0]*(n+1)
            for x in range(1,n+1):
                sh[x]=min(c[i]//ks[i] for i in byP[x] if alive[i]);R-=sh[x]
            for i,(_,_,p) in enumerate(rows):
                if alive[i]:c[i]-=sum(sh[x] for x in p);need(c[i]>=0,'share')
            for q in range(n):
                x=(n-q//2 if q%2 else 1+q//2) if rep==0 else (n//2+1+q//2 if q%2 else n//2-q//2)
                v=min(c[i] for i in byP[x] if alive[i]);R-=v
                for i in byP[x]:
                    if alive[i]:c[i]-=v
            R=group_rebase(c,R)
        return c,R
    def units():
        while True:
            forced=set();old=sum(alive)
            for v in list(byD.values())+byP[1:]:
                u=[i for i in v if alive[i]];need(u,'unit nonempty')
                if len(u)==1:forced.add(u[0])
            for i in sorted(forced):
                need(alive[i],'compatible forced rows');d,a,p=rows[i]
                for j in byD[d]:
                    if j!=i:alive[j]=0
                for x in p:
                    for j in byP[x]:
                        if j!=i:alive[j]=0
            if sum(alive)==old:return
    for it in range(4):
        old=sum(alive)
        for j in range(4):
            c,R=ledger(j)
            for i in range(M):
                if alive[i] and c[i]>R:alive[i]=0
            units()
            print('baseline',it,j,'budget',R,'rows',sum(alive),flush=True)
        if sum(alive)==old:break
    need(sum(alive)==95694,'baseline live count')
    c,R=ledger(3);need(R==1258390,'400-price budget')
    U=(225,640,791,871,966,1035,1130,1202,1210,1361,1607,1776)
    masks=[0]*M
    for j,x in enumerate(U):
        for i in byP[x]:masks[i]|=1<<j
    members=[[i for i in byD[d] if alive[i]] for d in ds]
    groups=[[(masks[i],c[i]) for i in v] for v in members]
    best,outside=projection(groups,len(U),R,True)
    need(best==19800 and outside is not None,'exact projected minimum')
    removed=[]
    for j,v in enumerate(members):
        for i in v:
            if c[i]+outside[j][masks[i]]>R:removed.append(i)
    need(len(removed)==382,'new exact phase deletions')
    for i in removed:alive[i]=0
    need(sum(alive)==95312,'remaining phases')
    print('PASS m405: 95694 -> 95312; projected cost',best,'budget',R,'new deletions',len(removed))
    return [(rows[i][0],rows[i][1]) for i in removed]


def main():
    fixture()
    if '--fixture' in sys.argv:return
    from four_nine_combined_prices61 import weights, row_maxima, capacity, joint
    ws=weights();P=list(map(sum,ws));V=[row_maxima(w) for w in ws]
    B=[{d:max(q.values()) for d,q in v.items()} for v in V]
    lens={d:sorted(V[0][d]) for d in range(201,630)}
    mid=set(range(223,501))-{405};LO={d for d in mid if len(lens[d])==2}
    t=1588-sum(lens[d][0] for d in mid)
    base=[sum(v[d][lens[d][0]] for d in mid) for v in V]
    D=[{d:v[d][lens[d][1]]-v[d][lens[d][0]] for d in LO} for v in V]
    F=set(range(501,551));O=set(range(551,618))
    cap=[capacity(b,F,O,94)[0]+capacity(d,set(),LO,t)[0] for b,d in zip(B,D)]
    survivors=[]
    for low in combinations(range(201,223),4):
        req=[p-x-sum(b[d] for d in low) for p,x,b in zip(P,base,B)]
        if any(c<q for c,q in zip(cap,req)):continue
        res=joint(B,D,req,94,t,F,O,set(),LO)
        if res is not None:survivors.append((low,res))
    need(len(survivors)==1 and survivors[0][0]==(201,202,203,205),'unique low set at m405')
    h,o,lf,lo=survivors[0][1]
    need(h==set(range(501,595)) and not o,'unique high set at m405')
    print('PASS full 14-price frontier: unique m405 low and high sets')
    phase_case(ws)

if __name__=='__main__':main()
