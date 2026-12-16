#!/usr/bin/env python3
"""Build exact weighted DAGs for Lin-Fu fixed-descent rational identities."""
import functools
import sys
import time

def p_graph(d):
    m=d+1
    ALL=(1<<m)-1
    start=(0,ALL,0,(m,)*d)
    def transitions(st):
        S,R,D,H=st
        if not R:
            return
        maxS=S.bit_length()-1
        minS=(S&-S).bit_length()-1 if S else m
        maxR=R.bit_length()-1
        for r in range(m):
            if not (R>>r&1):
                continue
            if r<d and H[r]<=maxR:
                continue
            newD=D | ((1<<r) if r<d and S>>(r+1)&1 else 0)
            newS=S | 1<<r
            H2=list(H)
            if r<d:
                larger=S&~((1<<(r+1))-1)
                if larger:
                    H2[r]=min(H2[r],(larger&-larger).bit_length()-1)
            for last in (0,1):
                if last and r<d and not newD>>r&1:
                    continue
                newR=R^(last<<r)
                maxR2=newR.bit_length()-1
                H3=tuple(h if (newR>>k&1 and h<=maxR2) else m
                         for k,h in enumerate(H2))
                yield ((newS,newR,newD,H3),
                       (int(r>=maxS),int(r<minS),int(last and r==maxR)))
    def accepting(st):
        return st[1]==0 and st[2]==(1<<d)-1
    return start,transitions,accepting

def i_graph(d):
    m=d+1
    ALL=(1<<m)-1
    start=(0,ALL,0,0)
    def transitions(st):
        S,R,M,K=st
        if not R:
            return
        minR=(R&-R).bit_length()-1
        for mark in range(2 if K<m else 1):
            newK=K+mark
            for r in range(M,newK):
                if not R>>r&1:
                    continue
                newS=S|1<<r
                newM=max(M,r) if S>>r&1 else M
                for last in (0,1):
                    newR=R^(last<<r)
                    yield ((newS,newR,newM,newK),
                           (int(r==0),int(mark and r==K),int(last and r==minR)))
    def accepting(st):
        return st[1]==0 and st[3]==m
    return start,transitions,accepting

def build(d,typ):
    start,trans,acc=(p_graph if typ=='p' else i_graph)(d)
    E=[]; A=[]; C={}; vis=set(); raw=0
    @functools.lru_cache(None)
    def dfs(st):
        nonlocal raw
        raw+=1
        vis.add(st)
        L=[]; ls=[]
        for nxt,w in trans(st):
            if nxt==st:
                ls.append(w)
                continue
            assert nxt not in vis, "non-loop cycle"
            j=dfs(nxt)
            if j>=0:
                L.append((j,w))
        vis.remove(st)
        if not L and not acc(st):
            return -1
        assert len(ls)<=1 and all(w in ((0,0,0),(1,0,0)) for w in ls)
        sig=(acc(st),tuple(sorted(ls)),tuple(sorted(L)))
        if sig not in C:
            C[sig]=len(E)
            E.append((list(sig[2]),list(sig[1])))
            A.append(sig[0])
        return C[sig]
    assert dfs(start)==len(E)-1
    depth=[]
    for i,(l,ls) in enumerate(E):
        assert all(j<i for j,_ in l)
        depth.append(max((depth[j]+1 for j,_ in l),default=0))
    assert depth[-1]<63, "packed path exponent bound"
    return E,A,raw,depth[-1]

def main():
    for d in map(int,sys.argv[1:] or range(8)):
        for typ in 'pi':
            t=time.time()
            E,A,raw,depth=build(d,typ)
            print(d,typ,"raw",raw,"states",len(E),"depth",depth,
                  "seconds",round(time.time()-t,3),flush=True)
            with open(f"runword_graph_{d}_{typ}.txt","w") as f:
                print(len(E),file=f)
                for i,(l,ls) in enumerate(E):
                    loop=1+ls[0][0] if ls else 0
                    print(int(A[i]),loop,len(l),file=f)
                    for j,w in l:
                        print(j,*w,file=f)
if __name__=="__main__":
    main()
