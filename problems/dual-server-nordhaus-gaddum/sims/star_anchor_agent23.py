"""Exact n=35,b=9 closure via partially selected star-shaped anchors."""
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
from colored_domination_frontier import global_pair_lower,global_degree_lower,global_reference,dense_anchor,greedy_anchor
from itertools import combinations_with_replacement
from functools import lru_cache as cache
# D=U0 union {x}: bits 0,1,2 are U0 and bit 3 is x.
LAB=tuple(a for a in range(16) if a&7!=7)

@cache(None)
def star_seed(M,b,A,L,Lglob):
    t=4;g=b-t;c=max(0,Lglob[0]-t+1)
    for k,s in enumerate(L,1):
        if k>g-2 or s>A-1 or s>3:continue
        ok_all=True
        for labels in combinations_with_replacement(LAB,s):
            ok=False;counts=[sum(a>>j&1 for a in labels) for j in range(4)]
            for J in range(1,16):
                j=J.bit_count()
                if j+s>A:continue
                if any(not (J>>i&1) and (not counts[i] or not (J&(7 if i==3 else 8))) for i in range(4)):continue
                deg=[max(0,c-counts[i]) for i in range(4) if J>>i&1]
                incmax=max((a&J).bit_count() for a in LAB)
                cov=max(max(deg),(sum(deg)+incmax-1)//incmax)
                y=max(0,M-s-cov)
                for h in range(A-j-s):
                    if not y:break
                    y=E.advance(M-s-h,y,b,s,h,L,g,j,t,Lglob)
                if not y:ok=True;break
            if not ok and not any(labels) and Lglob[1]>=3 and s+3<=A:
                # Add a common neighbor of two outer anchors red; omit them.
                y=max(0,M-s-1-c)
                for h in range(A-2-s-1):
                    if not y:break
                    y=E.advance(M-s-1-h,y,b,s+1,h,L,g,2,t,Lglob)
                if not y:ok=True
            if not ok:ok_all=False;break
        if ok_all:return True
    return False

@cache(None)
def star_spectrum(M,b,A,L,Lglob):
    t=4;g=b-t;k=len(L);s=L[-1]
    if E.ext_spectrum(M,b,t,A,L,Lglob) or E.small_union(M,b,t,A,L,Lglob) or star_seed(M,b,A,L,Lglob):return True
    if k>=g-1:return False
    return all(star_spectrum(M,b,A,L+(h,),Lglob) for h in range(max(1,g-(k+1)),s))

def global_except_single(n,b,A,s,t):
    for l in range(max(s,t-2),n-1):
        if B.paircase(n,0,0,l,A):return True
        d0=global_degree_lower(n,b,A,l,t)
        if d0==n:continue
        if U.interleave(n,b,(d0,l),A,t) is not None or U.monochrome(n,b,t,l,(d0,l),A):continue
        for d in range(d0,n):
            if B.dense(n,0,0,d,A) or B.low(n,0,0,d,l,A) or B.hybrid(n,0,d,l,A) or global_reference(n,b,l,d,A,t):continue
            for h in range(2,l):
                assert E.spectrum(n,b,t,A,(d,l,h)),(d,l,h)
    return True

def verify_order(n):
    assert n in (34,35)
    b,A=9,11;s=global_pair_lower(n,b,A);assert s==3
    for t in range(1,b+1):
        if B.gb3(n,0,t,b,A) or B.gb3(n-t,t,b-t,b-t,A):continue
        if U.interleave(n,b,(max(s+1,t-1),max(s,t-2)),A,t) is not None:continue
        if E.global_spec(n,b,A,s,t) or E.residual_spec(n,b,A,s,t):continue
        assert t==4,t
        assert global_except_single(n,b,A,s,t)
        M=n-t;g=b-t;d0=E.improved_degree(n,b,A,s,t);assert d0>=9
        c=d0-t+1;Lg=(d0,s)
        for l in range(g-2,M-1):
            if B.ginterleave(M,g,g,l,A-t) is not None or B.paircase(M,t,0,l,A):break
            if B.disjoint(M,t,l,A) or B.pair_repair2(M,t,0,g-2,l,A):continue
            dd=max(l+1,d0-(t-1))
            if U.interleave(M,g,(dd,l),A-t,g) is not None or U.monochrome(M,g,g,l,(dd,l),A-t):continue
            for d in range(dd,M):
                if B.dense(M,t,0,d,A) or B.low(M,t,0,d,l,A) or B.hybrid(M,t,d,l,A):continue
                if dense_anchor(M,t,g,c,s,d,A) or greedy_anchor(M,t,g,c,s,d,l,A):continue
                if E.spectrum(M,g,g,A-t,(d,l)) or E.ext_spectrum(M,b,t,A,(d,l),Lg) or E.small_union(M,b,t,A,(d,l),Lg):continue
                assert star_spectrum(M,b,A,(d,l),Lg),(d,l)
                print("PASS residual",d,l,flush=True)
            E.clear()
    print("PASS b9",n)
def verify35():return verify_order(35)
if __name__=="__main__":
    for n in (34,35):verify_order(n)
