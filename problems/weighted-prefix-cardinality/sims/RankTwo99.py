"""Exact rank-two weighted-prefix optimization and effective-rank diagnostics.
Agent 99, 2026-12-14. No external dependencies.

Rows are (depth, c), where demand at depth k is c * 2^(k-2);
c is an integer and the actual weight must be integral. A pure-a coin
costs 4 units. Rank-one and rank-two coins cost 2 and 1 units.
"""
from functools import lru_cache
from itertools import product
from math import comb
from random import Random

def schedule(rows, axis=None):
    """Fixed rank-zero choice; axis=None means never select it."""
    out=[]; prev=0
    for k,c in rows:
        assert k>prev and c>=0
        g=k-prev
        z=int(axis is None or k<=axis)
        r=c-4*int(k==axis)
        if r<0:return None
        out.append((k,g,z,r))
        prev=k
    return out

def least_terminal(s):
    """Ignoring the rank-two stock, exact minimum final rank-one stock."""
    H=0; tail=0
    for k,g,z,r in reversed(s):
        tail+=z*g-r//2
        H=max(H,tail)
    return H

def greedy(s,H,virtual=0):
    """Exact rank-two feasibility with final rank-one stock <= H.
    virtual optional test: add rank-two stock at first occupied depth >=3.
    Such coins are not literal and used only for relaxation diagnostics.
    """
    if s is None:return None
    caps=[0]*(len(s)+1); caps[-1]=H
    for i in range(len(s)-1,-1,-1):
        k,g,z,r=s[i]
        caps[i]=caps[i+1]-z*g+r//2
    if min(caps)<0:return None
    h1=h2=0;out=[];pending=virtual
    for i,(k,g,z,r) in enumerate(s):
        a=h1+z*g
        b=h2+g*h1+z*comb(g,2)
        if k>=3:b+=pending;pending=0
        E=2*a+b-r
        h=min(a,caps[i+1],E//2)
        if h<max(0,a-r//2):return None
        x=a-h;y=r-2*x
        if not (0<=y<=b and 0<=x<=a):return None
        h1=h;h2=b-y
        assert h2+2*h1==E and h2>=0
        out.append((x,y,h1,h2))
    return out

def fixed_opt(rows,axis=None):
    """True rank<=2 optimum for a fixed choice of pure-a leaf."""
    s=schedule(rows,axis)
    if s is None:return None
    H=least_terminal(s)
    for t in (H,H+1):
        p=greedy(s,t)
        if p is not None:
            cost=sum(x+y for x,y,_,_ in p)+int(axis is not None)
            return cost,p
    return None

def rank2_opt(rows):
    """Exact optimum for any rank<=2 solution; O(m^2) arithmetic."""
    axes=[None]+[k for k,c in rows if c>=4]
    out=[]
    for a in axes:
        p=fixed_opt(rows,a)
        if p is not None:out.append((p[0],a,p[1]))
    return min(out,key=lambda a:a[0]) if out else None

@lru_cache(None)
def choices(c,d,relax=False):
    """Independent enumeration: c in rank-two units; d=2 or 3."""
    q=1<<(d-2);target=q*c;out=[]
    def visit(j,t,x):
        if j>d:
            if t==0 or relax:
                out.append((tuple(x),sum(x)+(2*t if relax else 0)))
            return
        w=1<<(d-j)
        for z in range(t//w+1):
            visit(j+1,t-z*w,x+[z])
    visit(0,target,[])
    return out

def brute(rows,d=2,relax=False,axis_choice="any"):
    """Independent gap-compressed DP, no terminal lemma.
    d=2, relax=True is precisely A26 R_2."""
    S={(1,)+(0,)*d:0};prev=0
    for k,c in rows:
        g=k-prev;prev=k;T={}
        for h,cost in S.items():
            a=tuple(sum(h[j]*comb(g,i-j) for j in range(i+1) if i-j<=g)
                    for i in range(d+1))
            for x,lc in choices(c,d,relax and k>=3):
                if axis_choice!="any" and x[0]!=int(k==axis_choice):continue
                if any(u>v for u,v in zip(x,a)):continue
                hh=tuple(v-u for u,v in zip(x,a))
                T[hh]=min(T.get(hh,10**100),cost+lc)
        S=T
        if not S:return None
    return min(S.values())

def prefix_profiles(K,d=2):
    """Every scalar profile from a prefix code with B in 1..d, depth <=K."""
    S={((1,)+(0,)*d,())}
    for k in range(1,K+1):
        T=set()
        for h,c in S:
            a=tuple(h[j]+(h[j-1] if j else 0) for j in range(d+1))
            for v in product(*(range(x+1) for x in a[1:])):
                x=(0,)+v
                u=sum(x[j]*(1<<(d-j)) for j in range(d+1))
                T.add((tuple(s-t for s,t in zip(a,x)),c+(u,)))
        S=T
    return sorted(set(c for _,c in S))

def rows_of(c):
    return [(k,v) for k,v in enumerate(c,1) if v]

def random_prefix(K,rng):
    h1=h2=0;out=[]
    for k in range(1,K+1):
        a=h1+1;b=h2+h1
        x=rng.randrange(a+1);y=rng.randrange(b+1)
        h1=a-x;h2=b-y
        out.append(2*x+y)
    return out

def sp(C):
    """Literal Sardinas-Patterson, no length cutoff."""
    C=set(C)
    R={v[len(u):] for u in C for v in C if len(v)>len(u) and v.startswith(u)}
    seen=set()
    while R:
        if "" in R or any(s in C for s in R):return False
        R-=seen
        if not R:return True
        seen|=R
        R={v[len(s):] for s in R for v in C if v.startswith(s)}|{s[len(v):] for s in R for v in C if s.startswith(v)}
    return True

def gap_family(k,d):
    L=1<<(k-d)
    c=(3**k-(1<<k))//L
    if c%2==0:c-=1
    W=c*L
    rem=3**k-(1<<k)-W
    assert 0<=rem<2*L<=(1<<k)
    # Delete one word of each binary denomination of rem, and a^k.
    deletions=[0]+[k-j for j in range(k) if rem>>j&1]
    stock=[comb(k,j) for j in range(k+1)]
    for j in deletions:stock[j]-=1
    assert min(stock)>=0 and sum(n*(1<<(k-j)) for j,n in enumerate(stock))==W
    # True short optimum with pure-a preserved; exact descending count.
    res=W;cost=0
    for j in range(1,k+1):
        x=min(stock[j]+deletions[1:].count(j),res//(1<<(k-j)))
        res-=x*(1<<(k-j));cost+=x
    assert res==0 and cost<=sum(stock)
    # Any short optimum (axis allowed) needs nearly every depth-k word.
    q=k//4
    omitted_bound=sum(comb(k,j) for j in range(q))+((3**k-W)//(1<<q))
    Rlower=2*c-sum(((1<<(d+1-j))-1)*comb(k,j) for j in range(d+1))+1
    Rupper=2*c+1
    assert Rlower<=Rupper
    return cost+1,Rlower,Rupper,(1<<k)-omitted_bound

def main():
    rng=Random(99);count=0;axes=0;relaxes=0
    # Exhaustive prefix profiles through depth 5, with a remote marker.
    for c in prefix_profiles(5):
        rows=rows_of(c)+[(9,4)]
        got=rank2_opt(rows);want=brute(rows,2,True)
        assert got is not None and got[0]==want,(c,got,want)
        count+=1
    # Arbitrary scalar profiles: exact comparison for each fixed axis.
    for _ in range(600):
        K=rng.randint(1,6)
        c=[rng.randrange(0,4*k+1) if k>1 else 2*rng.randrange(4) for k in range(1,K+1)]
        rows=rows_of(c)
        for a in [None]+[k for k,v in rows if v>=4]:
            p=fixed_opt(rows,a);want=brute(rows,2,False,a)
            assert (None if p is None else p[0])==want,(rows,a,p,want)
            axes+=1
            if p is not None:
                assert brute(rows,2,True,a)==p[0]
                relaxes+=1
    # Literal feasible rank-two profiles with large compressed gaps.
    for _ in range(500):
        c=random_prefix(rng.randint(1,14),rng)
        rows=rows_of(c)+[(10**12+rng.randrange(100),4)]
        p=rank2_opt(rows)
        assert p is not None
        # The marker follows a huge gap, but exact stock arithmetic uses
        # only binomial coefficients of degree <=2.
        assert p[0]<=sum(c)+1
    # Tight one-spare example: c=(0,0,6,3,3,3,3).
    # All low-rank capacity is spent after the fourth odd layer if
    # the terminal rank-one stock is forced to zero.
    tight=(0,0,6,3,3,3,3)
    s=schedule(rows_of(tight));H=least_terminal(s)
    assert H==0 and greedy(s,H) is None and greedy(s,H+1) is not None
    print("PASS prefix profiles",count,"fixed-axis brute comparisons",axes,
          "fixed-axis relaxation equalities",relaxes,"remote marker tests",500,
          "tight one-spare profile",tight)
    # Unbounded effective-rank gap, real prefix source.
    for d in (1,2,3):
        for k in range(max(6,d+2),101):
            cost,rl,ru,lb=gap_family(k,d)
            assert cost>=lb
        print("PASS effective gap family d",d,"k=100 joint lower/relax upper",lb,ru)
if __name__=="__main__":main()
