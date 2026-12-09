"""Exact weak-NP-completeness reduction for binary-encoded spider legs.
No external dependencies.  Run with no arguments to replay finite diagnostics.
"""
from fractions import Fraction
from itertools import combinations_with_replacement
from functools import lru_cache


def balanced_score(legs,c):
    """Best all-pure continuous sum, excluding a possible head event."""
    L=sorted(legs); assert len(L)%2==0
    p=len(L)//2
    return sum((Fraction(L[2*i]+L[2*i+1]+2*c,1<<(p-i))
                for i in range(p)),Fraction())


def reduction(a,terminal=True):
    """PARTITION -> binary spider threshold. Positive integer inputs.
    Returns a fixed NO instance when the total is odd.
    terminal=True: actual CL, False: maximum manual sources.
    """
    a=tuple(a); assert a and min(a)>0
    if sum(a)%2:return (1,),3
    B=sum(a)//2;s=len(a)
    t=max(1,(4*B).bit_length())
    D=1<<(t+1);p=s+t;Q=1<<p
    assert D>4*B and p>=2
    rho=(D-B)<<(s-1)
    R=[]
    for i in range(1,p+1):
        lo=4*i*Q+(rho if i==1 else 0)
        if i<=s:delta=a[i-1]<<(s-i)
        elif i==p:delta=1 if terminal else 2
        else:delta=1<<(p-i+1)
        R.extend((lo,lo+delta))
    assert all(x<y for x,y in zip(R,R[1:]))
    L=tuple(x-1 for x in R)
    target=balanced_score(L,1)+(Fraction(1,2) if terminal else 0)
    assert target.denominator==1
    return L,int(target)


def balanced_assignment(a,L,mask,terminal,bonus_side=1,last_large_side=1):
    """One arm from each sorted pair on each side. All unencoded dummy
    pairs can be assigned arbitrarily since their differences are integral.
    Return exact continuous and integer pure capacities.
    """
    s=len(a);p=len(L)//2
    real=[Fraction(),Fraction()];integers=[0,0]
    for i in range(p):
        if i<s:hi_side=0 if mask>>i&1 else 1
        elif i==p-1:hi_side=last_large_side
        else:hi_side=0
        for side in (0,1):
            R=L[2*i+(side==hi_side)]+1
            if terminal and i==p-1 and side==bonus_side:R+=1
            real[side]=(real[side]+R)/2
            integers[side]=(integers[side]+R)//2
            assert integers[side]==real[side].numerator//real[side].denominator
    return tuple(real),tuple(integers)


def partition_diagnostics():
    cases=assignments=0
    for s in range(1,7):
        for a in combinations_with_replacement(range(1,7),s):
            if sum(a)%2:continue
            B=sum(a)//2
            yes=any(sum(x for i,x in enumerate(a) if mask>>i&1)==B
                    for mask in range(1<<s))
            for terminal in (False,True):
                L,K=reduction(a,terminal)
                hits=0
                for mask in range(1<<s):
                    for bonus in ((0,1) if terminal else (0,)):
                        real,integer=balanced_assignment(a,L,mask,terminal,bonus,1)
                        assert sum(real)==K
                        exact=sum(integer)==K
                        want=(sum(x for i,x in enumerate(a) if mask>>i&1)==B
                              and (not terminal or bonus==1))
                        assert exact==want,(a,mask,terminal,bonus,real,K)
                        hits+=exact;assignments+=1
                assert bool(hits)==yes
                cases+=1
    print('PARTITION reduction diagnostics',cases,'instances',assignments,'exact assignments PASS',flush=True)


def brute_capacity(legs,c):
    """All orders, pure/mixed/special; independent finite capacity oracle.
    Report (ordinary, terminal, ordinary with mixed, terminal with mixed),
    including the head event where applicable.  No canonical restrictions.
    """
    m=len(legs);H=max(legs)
    seen=set();best=[-1]*4
    def visit(used,x,y,special,mixed):
        key=(used,x,y,special,mixed)
        if key in seen:return
        seen.add(key)
        n=x+y+1-c
        best[special]=max(best[special],n)
        if mixed:best[special+2]=max(best[special+2],n)
        duplicate_lengths=set()
        for i,L in enumerate(legs):
            if used>>i&1 or L in duplicate_lengths:continue
            duplicate_lengths.add(L)
            nxt=used|1<<i
            for X in range(x+1,(L+x+c)//2+1):
                visit(nxt,X,y,special,mixed)
            if special:continue
            for Y in range(y+1,(L+y+c)//2+1):
                visit(nxt,x,Y,False,mixed)
            for X in range(x+1,H+c):
                for Y in range(y+1,H+c):
                    if 2*X+2*Y+min(X,Y)-x-y-2*c>L:break
                    visit(nxt,X,Y,False,True)
            for Y in range(max(y+1,1+c),(L+y+c+1)//2+1):
                visit(nxt,x,Y,True,mixed)
            for X in range(x+1,H+c):
                for Y in range(max(y+1,1+c),H+c+1):
                    if 2*X+2*Y+min(X,Y)-x-y-2*c-1-int(Y<=X)>L:break
                    visit(nxt,X,Y,True,True)
    visit(0,0,0,False,False)
    return best,len(seen)


def equality_diagnostics():
    from direct_spider_agent47 import graph_state
    cases=states=exact=0
    for m in (2,4,6):
        for L in combinations_with_replacement(range(1,6),m):
            if sum(L)>22:continue
            result=[]
            for c in (0,1):
                v,n=brute_capacity(L,c);states+=n
                S=balanced_score(L,c)+1-c
                assert v[0]<=S and v[1]<=S+Fraction(1,2),(L,c,v,S)
                if v[0]==S:assert v[2]<S;exact+=1
                if v[1]==S+Fraction(1,2):assert v[3]<S+Fraction(1,2);exact+=1
                result.append(v)
            M=max(v[0] for v in result)
            CL=max(M,max(v[1] for v in result))
            ref,ns=graph_state(L)
            assert (M,CL)==ref,(L,(M,CL),ref)
            cases+=1
    print('mixed equality diagnostics',cases,'spiders',states,'capacity states',exact,'attained continuous equalities PASS',flush=True)


if __name__=='__main__':
    import sys
    if len(sys.argv)==1 or sys.argv[1]=='partition':partition_diagnostics()
    if len(sys.argv)==1 or sys.argv[1]=='equality':equality_diagnostics()
