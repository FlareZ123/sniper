"""Exact finite extremal-diameter obstruction; all-length proof in manuscript."""
from collections import deque,Counter
from itertools import product
import argparse

def turns():
    out={p:[] for p in range(1,5)}
    for p in out:
        for s in (0,p):
            a=p-s
            for t in range(-4,p+5):
                if t in (0,p) or max(0,p,t)-min(0,p,t)>4 or abs(t-a)>2:continue
                P=(0,p);Q=tuple(sorted((s,t)));dr=Q[0];q=Q[1]-dr
                T={0,p,t};N=P.index(a);S=Q.index(s);ex=abs(t-a)
                raw=[[T-(set(P)-{x})-{y} for y in Q] for x in P]
                for e in (0,1):
                    z=[[{w-min(T)+(Q[1-j]-dr if e else 0) for w in raw[i][1-j if e else j]}
                        for j in range(2)]for i in range(2)]
                    lo=tuple(min(x) for row in z for x in row);hi=tuple(max(x) for row in z for x in row)
                    info=(S,a-dr,e,ex)
                    out[p].append((s,t,e,q,dr,N,info,lo,hi))
    return out
TURNS=turns()

def advance(lo,hi,lt,ht):
    L=tuple(min(lo[2*i]+lt[j],lo[2*i+1]+lt[2+j]) for i,j in product(range(2),repeat=2))
    H=tuple(max(hi[2*i]+ht[j],hi[2*i+1]+ht[2+j])-1 for i,j in product(range(2),repeat=2))
    shift=min(L)
    return tuple(x-shift for x in L),tuple(x-shift for x in H)

def spans(lo,hi):return tuple(h-l for l,h in zip(lo,hi))
def prefix_ok(lo,hi,N0):
    w=spans(lo,hi)
    if w[2*N0]+w[2*N0+1]!=-1:return False
    j=1-N0
    if not -2<=w[2*j]+w[2*j+1]<=0:return False
    return w[0]+w[2]<=0 and w[1]+w[3]<=0 and min(w[0]+w[2],w[1]+w[3])<=-1

def link(prev,s,t):
    prevS,old,e,ex=prev
    same=(prevS==int(s!=0))
    good=(same==bool(e))
    rep=old==t and bool(e)
    allowed=bool(e) or old!=t
    return good,rep,allowed

def accepts(lo,hi):return max(hi[0],hi[3])-min(lo[0],lo[3])<=-1

def bfs(p0,first,mod=2,limit=500000):
    s0,t0,e0,p,dr,N0,info,lo0,hi0=first
    shift=min(lo0);lo=tuple(x-shift for x in lo0);hi=tuple(x-shift-1 for x in hi0)
    if not prefix_ok(lo,hi,N0):return 0
    # Incoming link to first is good; unknown previous repeat is optimistic.
    init=(p,info,True,True,(1+e0)%2,dr%mod,lo,hi)
    Q=deque([init]);seen={init};parent={init:None}
    while Q:
        st=Q.popleft();p,prev,lastgood,lastrep,par,dr,lo,hi=st
        for turn in TURNS[p]:
            s,t,e,q,delta,N,info2,lt,ht=turn
            good,rep,allowed=link(prev,s,t)
            if not allowed or (lastgood and not rep) or (good and not lastrep):continue
            if good and (prev[3]!=1 or info2[3]!=1):continue
            w=spans(lo,hi)
            if w[N]+w[N+2]>-1:continue
            L,H=advance(lo,hi,lt,ht)
            par2=(par+1+e)%2;dr2=(dr+delta)%mod
            if q==p0 and par2==0 and dr2==0 and accepts(L,H):
                endgood,endrep,endallow=link(info2,s0,t0)
                if endgood and endallow and rep and info2[3]==1 and first[6][3]==1 and (not good or endrep):
                    seq=[turn];cur=st
                    while parent[cur] is not None:
                        cur,tr=parent[cur];seq.append(tr)
                    seq.append(first);seq.reverse()
                    raise AssertionError(('accepting path',seq))
            if not prefix_ok(L,H,N0):continue
            nxt=(q,info2,good,rep,par2,dr2,L,H)
            if nxt not in seen:
                seen.add(nxt);Q.append(nxt);parent[nxt]=(st,turn)
                assert len(seen)<=limit,'state limit exhausted'
    return len(seen)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--mod',type=int,default=2);args=ap.parse_args()
    counts=Counter()
    for p in range(1,5):
        for tr in TURNS[p]:
            if tr[6][3]==1:counts[p]+=bfs(p,tr,args.mod)
    if args.mod==2:assert dict(counts)=={1:136,2:20,3:8,4:4},counts
    print('PASS',sum(counts.values()),dict(counts))
