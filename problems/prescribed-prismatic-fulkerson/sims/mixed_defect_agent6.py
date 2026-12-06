"""One-mixed-layer integral flow tests, Agent6.
General exact criterion when remaining homogeneous layers share orientation.
"""
from itertools import product
from near_parity_agent6 import signs, check, odd_gap
from parity_flow_agent6 import circulation, factor_positive

def select_with_bounds(R,B,G,sigma,bounds,d):
    n=len(R);pos={x:n+j for j,x in enumerate(B)};E=[]
    shift=max(0,-d,-min(lo for bd in bounds for lo,hi in bd))
    for C,offset,step,bd in ((R,0,1,bounds[0]),(B,n,-1,bounds[1])):
        if not (bd[0][0]<=0<=bd[0][1] and bd[-1][0]<=d<=bd[-1][1]):return None
        for i in range(1,n):
            lo,hi=bd[i];lo+=shift;hi+=shift
            if lo>hi:return None
            u,v=offset+i-1,offset+i
            if step==-1:u,v=v,u
            E.append((u,v,lo,hi))
    E.extend(((n,0,shift,shift),(n-1,2*n-1,shift+d,shift+d)))
    ids={}
    for i,x in enumerate(R):
        if x not in G:continue
        u,v=(pos[x],i) if sigma[x]==1 else (i,pos[x]);ids[x]=len(E);E.append((u,v,0,1))
    f=circulation(2*n,E)
    if f is None:return None
    A={x for x,i in ids.items() if f[i]}
    assert sum(sigma[x] for x in A)==d
    for C,bd in zip((R,B),bounds):
        v=0
        for i,x in enumerate(C,1):
            if x in A:v+=sigma[x]
            assert bd[i][0]<=v<=bd[i][1]
    return A

def one_mixed_layer(R,B,G,Z,eps,oR,oB,h,r):
    """Partition G union Z into one mixed class containing Z and r pure G layers.
    G homogeneous of relative sign eps; Z disjoint forced labels; labels outside
    G union Z ignored, retaining ambient parity. Mixed orientations oR,oB actual;
    pure orientation h normalized red. Exact decision for this restriction.
    """
    sr,sb=signs(R),signs(B);assert G.isdisjoint(Z) and G|Z<=set(R)
    assert all(sr[x]*sb[x]==eps for x in G)
    assert eps in (-1,1) and oR in (-1,1) and oB in (-1,1) and h in (-1,1) and r>=0
    d=oR-sum(sr[x] for x in Z)
    if d!=eps*(oB-sum(sb[x] for x in Z)) or sum(sr[x] for x in G)-d!=h*r:return None
    bounds=[]
    for C,s,e,o in ((R,sr,1,oR),(B,sb,eps,oB)):
        bd=[(0,0)];T,F=0,0;o*=e
        for x in C:
            if x in G:T+=sr[x]
            if x in Z:F+=e*s[x]
            bd.append((max(min(0,o)-F,T-max(0,h*r)),min(max(0,o)-F,T-min(0,h*r))))
        bounds.append(bd)
    H=select_with_bounds(R,B,G,sr,bounds,d)
    if H is None:return None
    W=G-H;out=factor_positive([x for x in R if x in W],[x for x in B if x in W],{x:h*sr[x] for x in W},r)
    assert out is not None
    A=[H|Z]+out
    assert set().union(*A)==G|Z and sum(map(len,A))==len(G|Z)
    assert all(odd_gap(a,C) for a in A for C in (R,B))
    return A

def four_defects(R,B):
    sr,sb=signs(R),signs(B);P={x for x in R if sr[x]==sb[x]};Q=set(R)-P
    if len(Q)!=4:return None
    for a,b in product([x for x in Q if sr[x]==1],[x for x in Q if sr[x]==-1]):
        Z={a,b};A=one_mixed_layer(R,B,P,Z,1,-1,-1,1,2)
        if A is not None:
            A+=[{x} for x in Q-Z];check(R,B,A);return A
    for a in Q:
        A=one_mixed_layer(R,B,P,{a},1,sr[a],sb[a],1,1)
        if A is not None:
            A+=[{x} for x in Q-{a}];check(R,B,A);return A
    return None

def brute(R,B,G,Z,eps,oR,oB,h,r):
    from parity_flow_agent6 import signed_prefix
    sr,sb=signs(R),signs(B);L=list(G)
    for m in range(1<<len(L)):
        H={x for i,x in enumerate(L) if m>>i&1};A=H|Z;W=G-H
        if sum(sr[x] for x in A)!=oR or sum(sb[x] for x in A)!=oB:continue
        if not all(odd_gap(A,C) for C in (R,B)):continue
        if all(all(0<=v<=r for v in signed_prefix([x for x in C if x in W],{x:h*sr[x] for x in W})) for C in (R,B)) and sum(h*sr[x] for x in W)==r:return True
    return False

def test():
    import random
    from defect_width_agent6 import CASES,HARD
    from near_parity_agent6 import support,common_edge
    rng=random.Random(60601234);tests=0;pos=0
    for n in (5,7,9):
        R=list(range(n))
        for _ in range(150):
            B=R[:];rng.shuffle(B);sr,sb=signs(R),signs(B);eps=rng.choice((-1,1));G={x for x in R if sr[x]*sb[x]==eps};Z={x for x in R if x not in G and rng.randrange(2)}
            for oR,oB,h,r in product((-1,1),(-1,1),(-1,1),range(3)):
                A=one_mixed_layer(R,B,G,Z,eps,oR,oB,h,r);z=brute(R,B,G,Z,eps,oR,oB,h,r)
                assert (A is not None)==z;tests+=1;pos+=z
    print('PASS',tests,'mixed-flow subset comparisons;',pos,'positive')
    for n,B in CASES.items():
        R=list(range(n));assert common_edge(R,B) is None;found=False;md=n
        for i,j in product(R,repeat=2):
            C=R[i:]+R[:i];D=B[j:]+B[:j];sr,sb=signs(C),signs(D);q=sum(sr[x]!=sb[x] for x in R);md=min(md,q,n-q)
            assert support(C,D,1) is None and support(C,D,-1) is None
            found|=four_defects(C,D) is not None
        print('all-cut support obstruction',n,'minority',md,'mixed-four test',found)
        if B==HARD:assert not found and md==4

if __name__=='__main__':test()
