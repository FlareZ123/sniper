#!/usr/bin/env python3
"""Exhaustive reverse decorated spatial census of unpaid B=3 multiset cases."""
import math,functools,itertools,collections,concurrent.futures,subprocess,argparse,pathlib
from forest_quota39 import res_profiles,feasible
F=math.factorial
HERE=pathlib.Path(__file__).resolve().parent
@functools.lru_cache(None)
def perms(a):return tuple(set(itertools.permutations(a)))
def orient(seqset,thresholds):
    # Upper bound on an actual binary rank tree: one child on each side.
    def go(depth,seqs):
        if not seqs:return 0
        if depth==3:return 1
        g=collections.defaultdict(list)
        for seq in seqs:g[seq[depth]].append(seq)
        b=[0,0]
        for v,ls in g.items():
            side=v>thresholds[depth]
            b[side]=max(b[side],go(depth+1,ls))
        return sum(b)
    return go(0,seqset)
def pairings(t,k,oddpairs,a):
    m={1:t-k,**dict(oddpairs)};typ=list(m);ans=set()
    for ss in itertools.product(typ,repeat=3):
        x=collections.Counter(ss)
        if any(v>m[s] for s,v in x.items()):continue
        ordinary={s:m[s]-x[s] for s in m};u=ordinary[1]
        if any(v>min(u,t//s) for s,v in ordinary.items() if s>1):continue
        ex=tuple(sorted(zip(a,ss)))
        sizes=tuple(sorted([s for s,v in ordinary.items() for _ in range(v)]+[s-a0 if s>a0 else a0-s+1 for a0,s in ex]))
        if feasible(sizes):ans.add(ex)
    return ans
def count_cpp(e,t,k,pairs,a):
    m={1:t-k,**dict(pairs)};ps=pairings(t,k,pairs,a);inp=[f'{e} {t} {len(ps)}']
    for ex in ps:
        x=collections.Counter(s for a0,s in ex)
        D=collections.Counter({(0,s):v-x[s] for s,v in m.items() if v>x[s]});D.update(ex)
        inp.append(str(len(D)));inp.extend(f'{a0} {s} {v}' for (a0,s),v in D.items())
    return tuple(map(int,subprocess.check_output([str(HERE/'reverse_spatial39')],input='\n'.join(inp)+'\n',text=True).split()))
def residual_words(e,t,k):
    o=t-k;S=min(t-1,k+3);Cf=S*(S+4)*(S+5)//6;Cd=math.prod(min(t-i,S+2*i) for i in range(3));C=min(Cf,Cd);cap=F(t-e//2)
    for pairs,prod,q0 in res_profiles(t,k,e):
        base=F(o)*prod;types=((1,o),)+pairs;N=len(types);valid={}
        for seq in itertools.product(range(N),repeat=3):
            xs=[seq.count(i) for i in range(N)]
            if any(x>m for x,(_,m) in zip(xs,types)):continue
            ordinary=[(s,m-x) for (s,m),x in zip(types,xs)];u=ordinary[0][1]
            if any(m>min(u,t//s) for s,m in ordinary[1:]):continue
            odd=tuple(types[i][0] for i in seq);valid[odd]=tuple(s for s,m in ordinary for _ in range(m))
        for a in itertools.combinations_with_replacement(range(1,t),3):
            A=perms(a);P=len(A)
            if C*P*q0*base<=cap:continue
            if any(sum(1 for s,m in types if m and s>H)<max(0,e-2*H-2*sum(x>H for x in a)) for H in range(e//2+1)):continue
            vals=[]
            for aa in A:
                ls=[]
                for ss,ordp in valid.items():
                    h=tuple(s0-a0 if s0>a0 else a0-s0+1 for s0,a0 in zip(ss,aa))
                    if feasible(tuple(sorted(ordp+h))):ls.append(ss)
                vals.append(orient(ls,aa))
            fw=min(Cf*P*max(vals),Cd*sum(vals))
            if fw*base>cap:yield pairs,a,base,cap,fw
def cell(e,t,k,jobs):
    n=nodes=complete=states=distinct=mx=bad=0;worst=None
    def run(w):
        pairs,a,base,cap,fw=w
        v,nd,co,st,di=count_cpp(e,t,k,pairs,a)
        return w,v,nd,co,st,di
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as ex:
        W=iter(residual_words(e,t,k))
        while True:
            batch=list(itertools.islice(W,64))
            if not batch:break
            for w,v,nd,co,st,di in ex.map(run,batch):
                pairs,a,base,cap,fw=w;n+=1;nodes+=nd;complete+=co;states+=st;distinct+=di
                if v*base>mx:mx=v*base;worst=(pairs,a,v,base,fw)
                if v*base>cap:
                    bad+=1;print('FAIL',e,t,k,w,v,flush=True)
                if n%100==0:print('progress',e,t,k,n,nodes,complete,states,distinct,mx,bad,flush=True)
    got=(n,nodes,complete,states,distinct,mx)
    print('RESULT',e,t,k,*got,F(t-e//2),bad,worst,flush=True)
    assert bad==0
    return got
EXPECTED={
 (6,19,13):(2121,1225003,1421,1419,1420,6270566400),
 (6,18,13):(3229,9182144,3354,3127,3354,580608000),
 (6,20,13):(1546,1323684,1644,1644,1644,109734912000),
 (4,20,12):(5327,81529618,2523,2277,2487,3218890752000),
 (4,15,11):(1120,18432348,2636,2563,2614,4147200),
 (4,16,11):(688,13598780,11031,9997,10920,116121600),
 (4,17,11):(1031,18833216,21618,17250,21245,1567641600),
}
def main():
    a=argparse.ArgumentParser();a.add_argument('--cell',type=int,nargs=3,action='append')
    a.add_argument('--jobs',type=int,default=4);a=a.parse_args()
    for c in map(tuple,a.cell or EXPECTED):
        got=cell(*c,a.jobs)
        if c in EXPECTED:assert got==EXPECTED[c],(c,got,EXPECTED[c])
if __name__=='__main__':main()
