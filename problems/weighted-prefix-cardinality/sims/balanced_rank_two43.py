#!/usr/bin/env python3
"""Exact finite diagnostics for balanced-rounding rank-two theorem (Agent43).

The proof is analytic. These tests exercise integer rounding, scalar inventory
recurrences, both tag capacities, complete and first-deficient head profiles,
and selected literal UD examples. No census is repeated.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb, factorial, isqrt
import random

C = F(1, 10**10)
L = 80
BETA = C / (16*(L+1))
P = F(2, 3)
A0 = 6 * 2**(L+2) / BETA
B0 = 3 * 2**(L+8) / BETA

def round_balanced(counts, W):
    """counts in increasing denomination order; exact integers throughout."""
    assert counts and all(n >= 1 for n in counts)
    T = sum(n << i for i,n in enumerate(counts))
    assert 0 <= W <= T
    t,w = T,W
    out=[]
    for n in counts[:-1]:
        B = t-n
        assert B >= 2 and B % 2 == 0
        lo=max(0,w-B)
        hi=min(n,w)
        lo += (w-lo) % 2
        hi -= (hi-w) % 2
        assert lo <= hi
        y_num=w*T-W*B
        q=(y_num//T-(w%2))//2*2+(w%2)
        candidates={lo,hi,max(lo,min(hi,q)),max(lo,min(hi,q+2))}
        x=min(candidates,key=lambda x:(abs(x*T-y_num),x))
        assert lo<=x<=hi and (w-x)%2==0
        assert abs(x*T-y_num)<=2*T
        out.append(x)
        w=(w-x)//2
        t=B//2
        assert 0<=w<=t and abs(w*T-W*t)<=T
    out.append(w)
    assert t==counts[-1]
    assert all(0<=x<=n and abs(x*T-W*n)<=3*T
               for x,n in zip(out,counts))
    assert sum(x<<i for i,x in enumerate(out))==W
    return out

def expand(stock):
    out=Counter()
    for b,n in stock.items():
        out[b]+=n
        out[b+1]+=n
    return dict(out)

def mass(stock):
    return sum((F(n,1<<b) for b,n in stock.items()),F(0))

def interval(stock):
    return bool(stock) and set(stock)==set(range(min(stock),max(stock)+1))

def pay(stock, target, balanced=False):
    """Pay normalized dyadic target from expanded contiguous rank stock."""
    assert interval(stock)
    low,high=min(stock),max(stock)
    assert target>=0 and target<=mass(stock)
    protected={b:1 for b in range(low+1,high)} if balanced else {}
    avail={b:n-protected.get(b,0) for b,n in stock.items()}
    assert all(n>0 for n in avail.values())
    w=target*(1<<high)
    assert w.denominator==1
    w=int(w)
    counts=[avail[b] for b in range(high,low-1,-1)]
    if balanced:
        xs=round_balanced(counts,w)
    else:
        xs=[0]*len(counts)
        for i in reversed(range(len(counts))):
            xs[i]=min(counts[i],w>>i)
            w-=xs[i]<<i
        assert w==0
    used={b:x for b,x in zip(range(high,low-1,-1),xs) if x}
    left={b:n-used.get(b,0) for b,n in stock.items() if n>used.get(b,0)}
    assert mass(used)==target
    assert mass(left)==mass(stock)-target
    assert not left or interval(left)
    if balanced:
        f=target/(mass(stock)-mass(protected))
        assert abs(sum(used.values())-f*sum(avail.values()))<=3*len(stock)
    return left,sum(used.values())

def constants():
    # Fixed scalar inequalities used in the proof.
    q=1-P
    assert P**4*q**9/13>C
    for m in (1,2):
        lam=q**5
        a=m*P*q**(m-1)/(1-q**m)
        assert lam**2*a*a*q**(4-m)/(64*m*P)>C
    assert P**L<=C/(16*(L+1))
    assert F(7,8)*C*(1/P)**L>=8
    assert F(3,2)**1024*F(9,8)>=A0*1027*(1024+L+6)**2
    assert (1+F(2,1025))**3<F(9,8)
    assert B0*(F(4,2**200)+F(2,2**240))<=F(1,2**7*factorial(7))

def pars(X):
    m=(X-1).bit_length()
    n=2*m+1024
    t0=L+2+n
    j=(n+1)//3
    root=isqrt(isqrt(X))
    if root**4<X: root+=1
    T0=(1<<40)*root
    return t0,j,T0

def capacity_checks():
    values=set(range(2,130))
    for k in (8,16,24,32,64,100,128,256,512):
        values.update([2**k-1,2**k,2**k+1])
    for X in sorted(values):
        t0,j,T0=pars(X)
        for t in (t0,t0+1,t0+100):
            assert F(comb(t-L-2,j),1<<j)>=A0*X*(t+2)**2
        for t in (T0,T0+1,2*T0):
            assert comb(t-L-2,7)>=B0*((t+2)**2+X*(t+2))
        # Integer fourth-root boundary and exact splitting exponent.
        assert (T0//2**40)**4>=X
        assert j<=(2*(X-1).bit_length()+1025)//3
    return len(values)

def sp(words):
    """Literal Sardinas-Patterson without a search horizon."""
    words=tuple(sorted(set(words)))
    assert all(words)
    cur={y[len(x):] for x in words for y in words if x!=y and y.startswith(x)}
    seen=set()
    while cur:
        if '' in cur: return False
        key=frozenset(cur)
        if key in seen: return True
        seen.add(key)
        cur={y[len(x):] for x in cur for y in words if y.startswith(x)} | {
            x[len(y):] for x in cur for y in words if x.startswith(y)}
    return True

def hist(words):
    return Counter((w.count('a'),w.count('b')) for w in words)

def first_deficit(H):
    pure=[s for (s,b),n in H.items() if b==0 and n]
    assert len(pure)<=1 and (not pure or H[pure[0],0]==1)
    N=pure[0] if pure else None
    get_u=lambda s:int(N is None or s<N)
    # First nonzero f before max A+1, unless identically zero.
    # This sparse routine jumps zero-demand gaps; no iteration to a giant marker.
    events={0}
    for (s,b),n in H.items():
        if n: events.add(s); events.add(s+1)
    prev=-1
    h1=0
    for s in sorted(events):
        if s>prev+1:
            k=prev+1
            r=h1
            h1+=get_u(k)
            if h1!=0:
                assert h1>0
                return k,h1,r,N
            # If u_k=0, h1 stays zero until next event.
            assert get_u(k)==0
        r=h1
        h1+=get_u(s)-H[s,1]
        f=h1-H[s,2]
        if f:
            assert f>0
            return s,f,r,N
        prev=s
    return None

def exact_construct(H):
    """Construct rank counts, not literal words; tags count exact capacities."""
    n=sum(H.values())
    fd=first_deficit(H)
    if fd is None:
        return {'complete':True,'n':n,'leaves':n}
    e,h,R,N=fd
    u=lambda s:int(N is None or s<N)
    assert 1<=h<=R+1 and R<=e
    assert n>=R*(R+1)//2
    head=sum(v for (s,b),v in H.items() if s<e)
    init=head+H[e,0]+H[e+1,0]+H[e,1]
    st={1:R+u(e)-H[e,1]}
    if u(e+1): st[0]=1
    assert st[1]>=h
    demand=Counter()
    for (s,b),cnt in H.items():
        if s+b>e+1:
            demand[s+b-e]+=F(cnt,1<<b)
    last=max(demand,default=1)
    leaves=init
    X=max(2,(R+h)//h)
    t0,j,T0=pars(X)
    # If all targets have ended, no need to expand just to select a reserve.
    upto=min(last,L)
    for t in range(2,upto+1):
        st,m=pay(expand(st),demand[t])
        leaves+=m
    if last<=L:
        return {'complete':False,'e':e,'h':h,'R':R,'n':n,'leaves':leaves,'balanced_steps':0}
    assert P**L*mass(st)>=C*h
    b0=max(st,key=lambda b:F(st[b],1<<b))
    mu=P**L/F(1<<b0)
    Q0=min(st[b0]//2,int(C*h/(8*mu)))
    assert BETA*h<=Q0<st[b0]
    assert Q0*mu<=C*h/8
    st[b0]-=Q0
    assert interval(st)
    assert mass(st)>=F(7,8)*C*h*(1/P)**L>=8
    start_count=sum(st.values())
    start_mass=mass(st)
    budget=F(start_count)/start_mass/(F(4,3)**L)
    balanced_steps=0
    for t in range(L+1,min(last,t0-1)+1):
        oldc=sum(st.values()); oldm=mass(st)
        ex=expand(st); dm=demand[t]
        st,m=pay(ex,dm,balanced=True)
        leaves+=m
        newm=mass(st); newc=sum(st.values())
        assert newm>=F(7,8)*C*h*(1/P)**t>=8
        assert newc<=F(4,3)*newm/oldm*oldc+4*(t+1)
        budget+=4*(t+1)/newm/(F(4,3)**t)
        assert F(newc)/newm<=budget*F(4,3)**t
        assert m<=F(8,3)*dm*oldc/oldm+3*(t+1)
        if dm: balanced_steps+=1
    inter=long=0
    for t,dm in demand.items():
        if t<t0 or dm==0: continue
        if t<T0:
            D=b0+j+2; cap=Q0*comb(t-L-2,j); inter+=1
        else:
            D=b0+8; cap=Q0*comb(t-L-2,7); long+=1
        need=dm*(1<<D)
        assert need.denominator==1 and need<=cap
        leaves+=int(need)
    return {'complete':False,'e':e,'h':h,'R':R,'n':n,'leaves':leaves,
            'balanced_steps':balanced_steps,'intermediate_levels':inter,'long_levels':long}

def literal_fixtures():
    shor={'a'*i+'b'+'a'*j for i,js in [(0,[0,1,7,13,14]),(3,[0,2,4,6]),
              (8,[0,2,4,6]),(11,[0,1,2])] for j in js}
    assert sp(shor)
    fixtures=[{'a','b'},{'aa','ab','b'},{'bb','ba','ab','aa'},shor]
    w='a'*3+'b'
    mixed=(shor-{w}) | {w+v for v in shor}
    assert sp(mixed)
    fixtures.append(mixed)
    # Complete prefix tree cut at A=e or B=2, with a possible pure-b root.
    for e in (2,4,7):
        stack=['']; complete=set()
        while stack:
            w=stack.pop()
            if w and (w.count('a')==e or w.count('b')==2):
                complete.add(w)
            else:
                stack.extend((w+'a',w+'b'))
        assert sp(complete)
        fixtures.append(complete)
    # Conjugate rank-two head with h=1 and R=e-1, neither orientation canonical.
    for e in (3,7,15):
        raw={'b'} | {'a'*i+'b'+'a'*(s-i)+'b' for s in range(1,e+1) for i in range(1,s+1)}
        raw.remove('a'*e+'bb')
        rotated={'b'+w[:-1] for w in raw}
        assert sp(rotated) and 'bab' in rotated
        fixtures.append(rotated)
    ans=[]; negative=0
    for words in fixtures:
        assert sp(words)
        H=hist(words)
        # One or more negative literal Pascal stocks are allowed.
        H1=J=0
        for s in range(max(a for a,b in H)+1):
            H1+=int(not any(b==0 and a<=s for a,b in H))-H[s,1]
            J+=H1-H[s,2]
            if min(H1,J)<0:
                negative+=1; break
        ans.append(exact_construct(H))
        if not any(w.count('b')==0 for w in words):
            # A pure-a marker longer than twice the max length preserves UD:
            # quotient/remainder of each a-run by N gives the number of inserted
            # marker factors and the original run; each run crosses at most
            # one boundary of positive-b factors. Use a symbolic giant marker.
            K=max(map(len,words))
            for N in (max(2*K+1,95),max(2*K+1,1200),2**60+2*K):
                G=H.copy(); G[N,0]+=1
                ans.append(exact_construct(G))
    # A symbolic near-complete prefix source with large R/h and a delayed tail.
    for e in (100,1000):
        H=Counter({(0,1):1})
        for s in range(1,e): H[s,2]=s
        H[e,2]=e-1
        H[2*e+85,0]=1
        ans.append(exact_construct(H))
    assert negative>0
    return ans,negative

def tests():
    constants()
    c=capacity_checks()
    total=0
    for n in range(1,6):
        for counts in product(range(1,5),repeat=n):
            T=sum(x<<i for i,x in enumerate(counts))
            for w in range(T+1):
                round_balanced(counts,w); total+=1
    rng=random.Random(435689)
    for _ in range(1500):
        counts=[rng.randrange(1,1<<rng.randrange(1,40)) for _ in range(rng.randrange(1,150))]
        T=sum(x<<i for i,x in enumerate(counts))
        for w in (0,T,rng.randrange(T+1),1,T-1):
            round_balanced(counts,w); total+=1
    # Deliberately skewed synthetic inventories: arbitrary exact targets,
    # protecting the strict interior in each of 100 transition sequences.
    trans=0
    for _ in range(100):
        st={0:1,1:rng.randrange(100,10000),2:rng.randrange(100,10000)}
        for t in range(3,40):
            ex=expand(st)
            oldc=sum(st.values()); oldm=mass(st)
            # Keep at least 8 units and 1/5 of the expanded mass.
            maxq=max(0,int((mass(ex)-max(F(8),mass(ex)/5))*4))
            dm=F(rng.randrange(maxq+1),4)
            st,k=pay(ex,dm,balanced=True)
            assert mass(st)>=8
            assert sum(st.values())<=F(4,3)*mass(st)/oldm*oldc+4*(t+1)
            assert k<=F(8,3)*dm*oldc/oldm+3*(t+1)
            trans+=1
    ans,neg=literal_fixtures()
    assert any(v.get('complete') for v in ans)
    assert any(v.get('balanced_steps',0)>0 for v in ans)
    assert any(v.get('intermediate_levels',0)>0 for v in ans)
    assert any(v.get('long_levels',0)>0 for v in ans)
    print('PASS exact balanced dyadic rounding targets:',total)
    print('PASS protected inventory transitions:',trans)
    print('PASS uniform capacity constants and boundary X values:',c)
    print('PASS complete and noncomplete UD construction fixtures:',len(ans),
          'negative literal-stock fixtures:',neg)
    print('  balanced levels with nonzero targets:',sum(v.get('balanced_steps',0) for v in ans))
    print('  intermediate/long tag levels:',sum(v.get('intermediate_levels',0) for v in ans),
          sum(v.get('long_levels',0) for v in ans))
    print('Finite diagnostics only; unbounded theorem is analytic.')

if __name__=='__main__':
    tests()
