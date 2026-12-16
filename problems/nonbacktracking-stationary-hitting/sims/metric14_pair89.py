"""Separate expected two-shores and exact bounded-size laminar shore packing."""
from fractions import Fraction as F
from functools import lru_cache
import metric14_unrestricted82 as P

def L(b):return F(b+12,14*b-1)

@lru_cache(None)
def pairprob(j,k,j2,k2,K):
    """Upper bound conditional on the unit edge internal to a two-shore."""
    b=14-2*j;c=14-2*j2
    if k>=b or k2>=c:return F(0)
    vals=[F(0)]
    for z in range(min(k,k2)+1):
        cc=b+c-2-2*z
        if not 4<=cc<=K:continue
        cutfloor=P.w0+P.e(cc)
        mu=max(F(1),(b-k-1)*max(L(b),cutfloor)+(c-k2-1)*max(L(c),cutfloor)-1+F(b+c-2,b*c-1))
        vals.append(F(0) if mu>=cc else ((cc-mu)/(cc-1))**(cc-1))
    return max(vals)

@lru_cache(None)
def pair_coeff(J,s,K):
    # Every unit internal edge of a possible two-shore has conditional
    # probability <= base + A*(j/b_unit+j'/b'_unit)+B*(k/b_unit+k'/b'_unit).
    base=pairprob(0,0,0,0,K)
    con=[]
    for j in range(min(5,J)+1):
        for j2 in range(min(5,J-j)+1):
            b=14-2*j;c=14-2*j2
            for k in range(min(s,b-1)+1):
                for k2 in range(min(s,c-1,2*s-k)+1):
                    delta=pairprob(j,k,j2,k2,K)-base
                    if delta<=0:continue
                    aa=F(j,b-k)+F(j2,c-k2);bb=F(k,b-k)+F(k2,c-k2)
                    assert aa or bb
                    con.append((aa,bb,delta))
    A0=max((d/a for a,b,d in con if not b),default=F(0))
    # A finite set of feasible coefficients suffices; no claim of LP optimality.
    cand={A0}
    if s:
        cand.update(A0+F(i,20) for i in range(1,21))
        cand.add(max((d/a for a,b,d in con if a),default=A0))
    out=[]
    for A in cand:
        B=max([F(0)]+[(d-A*a)/b for a,b,d in con if b])
        assert all(A*a+B*b>=d for a,b,d in con)
        out.append(A*J+2*B*s)
    return base,min(out)

@lru_cache(None)
def pair_upper(t,J,s,K):
    if t<4:return F(0)
    K=min(K,26) # cut of a two-vertex shore is at most 26
    base,cost=pair_coeff(J,s,K)
    ans=min(F(t//2),P.pair_expect(t,J,s,K,True),base*(t-1)+cost+s)
    if K<26:
        # Distinct two-shores are disjoint. Their internal special edges
        # and degree deficits cannot be counted twice.
        ans=min(ans,F((J+s)//((26-K)//2)))
    return ans

@lru_cache(None)
def marked_large(t,K,u,low):
    """Upper bound on selected cuts all of whose smaller shores have mass >=low."""
    if 2*low>t:return 0
    ss=P.small(2*K)
    dmin=min([P.f(m)-2*K for m in range(ss+1,15-ss)]+[10**9])
    z=0
    for marks in range(min(t,u//dmin)+1):
        uu=u-marks*dmin
        for L0 in range(2,(t-marks)//low+1):
            lm=P.leafmass(K,low,L0,uu)
            if lm+marks>t:break
            U=min(L0-2,t-lm-marks);A=t-lm-U-marks;C=L0+U-1+marks
            z=max(z,L0+U+marks+P.chaincount(A,C,ss)-1)
    return z

@lru_cache(None)
def small_items(K,mcut):
    """(mass,min additive deficit,value) for one maximal small shore.
    Internal selected shores have size 3..mcut; proper containment has
    strictly smaller mass. Deficits use degree loss plus all special incidences.
    """
    items=[]
    for m in range(3,mcut+1):
        # Child forests of mass <=m-1. Empty unused vertices are allowed.
        dp=[{0:0} for _ in range(m)]
        for a in range(1,m):
            dp[a].update(dp[a-1])
            for n,b,v in items:
                if n>a:continue
                for c,d in dp[a-n].items():
                    dp[a][c+v]=min(dp[a].get(c+v,10**9),d+b)
        req=max(0,P.f(m)-K)
        items.extend((m,max(req,b),c+1) for c,b in dp[m-1].items())
    return tuple(items)

@lru_cache(None)
def small_table(K,mcut):
    # All finite frontier deficits <= 40; enlarge if using outside it.
    U=40;T=P.T
    tab=[[0]*(U+1) for _ in range(T+1)]
    items=small_items(K,mcut)
    for t in range(1,T+1):
        for u in range(U+1):
            tab[t][u]=max([tab[t-1][u]]+[tab[t-m][u-b]+v for m,b,v in items if m<=t and b<=u])
    return tab

@lru_cache(None)
def qbound_pair(t,K,J,s):
    assert K>=14 and 2*(J+s)<=40
    u=2*(J+s);s1=P.small(K+u);pairs=pair_upper(t,J,s,K)
    ans=F(P.qbound(t,K,J,s,True,True,True))
    # Remove all small selected shores up to mcut, then apply the same
    # interval marking proof to the remaining quotient tree.
    for mcut in range(2,min(7,max(2,t//2))+1):
        low=mcut+1
        if s1<7 and s1<low:low=max(low,15-s1)
        big=marked_large(t,K,u,low)
        small=0 if mcut==2 else small_table(K,mcut)[t][u]
        ans=min(ans,pairs+small+big)
    return ans
