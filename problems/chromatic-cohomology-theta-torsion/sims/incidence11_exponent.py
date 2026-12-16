#!/usr/bin/env python3
"""Cap-eleven rationally independent closed-support certificate.
Imports the exact complete-star machinery from incidence11_odd.py.
Unlike the odd-primary checker, retains the projective-plane link.
"""
from incidence11_odd import *

def exhaustive(R,i,apices=False):
    P,roots=prepare(R);root,C=rootstar(R[i]);nodes=0;terminals=Counter()
    def rec(C,done):
        nonlocal nodes
        nodes+=1
        V,req=branch_info(C,done,root,apices)
        if len(V)>12:return
        if req<=done:
            assert apices and signed_odd_injective(C,done),(i,C,done)
            assert done=={v for t in C for v in t} and len(done)==7
            F=Counter(f for t in C for f in combinations(t,3))
            d=sorted(Counter(v for t in C for v in t).values())
            assert len(C) in (16,17)
            assert Counter(F.values())=={2:30,4:len(C)-15}
            assert d==([8]*3+[10]*4 if len(C)==16 else [8]+[10]*6)
            terminals[(len(C),len(done))]+=1;return
        u=max(req-done,key=lambda u:(sum(u in t for t in C),sum(any(v in t for t in C if u in t) for v in done),-u))
        for D,j in extend(C,done,u,R,P,roots):rec(D,done|{u})
    rec(C,{root});print('complete-star',i,'nodes',nodes,'terminals',dict(terminals),flush=True)
    return nodes,terminals

def main():
    S,n=enumerate_closed(11)
    assert n==183428 and Counter(map(len,S))=={4:1,6:3,7:5,8:34,9:66,10:481,11:1747}
    C=sorted(set(canon(T) for T in S),key=lambda T:(len(T),max(max(t) for t in T),T));assert len(C)==58
    R={i:T for i,T in enumerate(C) if feasible(T,11)[4]};assert len(R)==45
    # Keep RP2, verifying its precise six-vertex combinatorial type.
    assert R[13]==tuple(tuple(map(int,t)) for t in '012 013 024 035 045 125 134 145 234 235'.split())
    surface(R[13],1,[])
    bad=two_star(R);assert bad==[18,23,25,36,39,40,42,43,48,51,52,53],bad
    for i in bad:del R[i]
    assert len(R)==33 and not two_star(R)
    for T in R.values():
        E=Counter(e for t in T for e in combinations(t,2));B={e for e,d in E.items() if d==3}
        if B:
            assert len(B) in (3,4,5) and connected(B)
            assert set(Counter(v for e in B for v in e).values())=={2}
    bad=[35,38,33,34,37,20]
    for i,nodes in zip(bad,[3,5,25,7,10,5]):assert exhaustive(R,i)==(nodes,{})
    for i in bad:del R[i]
    assert exhaustive(R,5,True)==(13,{})
    assert exhaustive(R,16,True)==(29,{(16,7):2,(17,7):2})
    for i in [5,16,13]:del R[i]
    assert len(R)==24
    final_check(R)
    # Extra RP2-interior-neighbor constraint for the rank proof.
    special=[]
    for i,T in R.items():
        E=Counter(e for t in T for e in combinations(t,2));B={e for e,d in E.items() if d==3}
        if not B:continue
        V={v for e in B for v in e}
        for F in sectors(T):
            E1=Counter(e for t in F for e in combinations(t,2));bd={e for e,d in E1.items() if d==1}
            if not bd:continue
            cnt=Counter(v for t in F for v in t)
            large=[v for v in cnt if v not in V and cnt[v]>=5]
            assert len(large)<=1
            for v in large:
                assert cnt[v]==5 and len(B)==4
                assert V<={w for t in F if v in t for w in t if w!=v}
                special.append(i)
    assert special==[15],special
    print('full rank-cost link/atom certificate PASS; RP2-adjacent disk type',special,flush=True)

if __name__=='__main__':main()
