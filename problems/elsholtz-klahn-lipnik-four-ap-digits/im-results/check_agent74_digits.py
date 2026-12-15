#!/usr/bin/env python3
"""Exact finite diagnostic for the Agent 74 analytic proofs (no solver).
The unbounded proofs are the two adjacent markdown notes. Nonconstant
progressions are forbidden, including order-three cycles in composite modulus.
"""
from collections import Counter
from itertools import combinations
import argparse

def rows(p, D):
    S = set(D)
    for a in D:
        for b in D:
            if a == b:
                continue
            c, d = (2*b-a) % p, (3*b-2*a) % p
            if c in S and d in S:
                yield (a,b,c,d)

def gap(row, f):
    a,b,c,d = row
    return f(a)+f(d)-f(b)-f(c)

def verify_rows(m, D, A):
    p=2*m+1
    assert A
    for a,b,c,d in A:
        assert {a,b,c,d} <= set(D), (m,D,(a,b,c,d))
        step=(b-a)%p
        assert step and (c-b)%p == step == (d-c)%p, (m,(a,b,c,d))

def gap_counts(A):
    cnt=Counter()
    for a,b,c,d in A:
        cnt[a]+=1; cnt[d]+=1
        cnt[b]-=1; cnt[c]-=1
    return cnt

def unit_completion(m, A):
    """Complete an endpoint-balanced mixed-row certificate using parity
    monotone g_i=f(i+1)-f(i), and only positive copies of unit rows."""
    A=list(A)
    C=gap_counts(A)
    assert sum(C.values())==0 and all(not v for x,v in C.items() if x>m)
    # Coefficient of g_i in the total gap.
    B=[sum(C[x] for x in range(i+1,m+1)) for i in range(m)]
    for parity in (0,1):
        low=[i for i in range(parity,m,2) for _ in range(max(B[i],0))]
        high=[i for i in range(parity,m,2) for _ in range(max(-B[i],0))]
        assert len(low)==len(high), (m,A,B)
        for b,a in zip(low,high):
            assert b<=a, (m,A,b,a)
            A.extend((i,i+1,i+2,i+3) for i in range(b,a,2))
    assert not any(gap_counts(A).values())
    return A

def check_balanced(m,D,A):
    """Verify exact gap identity, and build the actual uniform-column witness."""
    verify_rows(m,D,A)
    assert not any(gap_counts(A).values()), (m,A)
    V=[r for row in A for r in (row,row[::-1])]
    cols=[Counter(r[j] for r in V) for j in range(4)]
    assert cols[0]==cols[1]==cols[2]==cols[3]
    target=max(cols[0].values())
    for x in D:
        V.extend([(x,x,x,x)]*(target-cols[0][x]))
    expected=Counter({x:target for x in D})
    assert all(Counter(r[j] for r in V)==expected for j in range(4))
    assert any(r[0]!=r[1] for r in V)
    return len(V)

def reflect(m,A):
    return [tuple((m-x)%(2*m+1) for x in r) for r in A]

def orbit3(m,t):
    p=2*m+1
    assert p%3==0
    d=p//3
    return [tuple((t+(j+i)*d)%p for i in range(4)) for j in range(3)]

def single_kind(m,s):
    p=2*m+1
    s=min(s,m+1-s)
    if s<=2 and (m+s)%2==0:
        return "small"
    if p%3 and m%2 and 2*s==m+1:
        return "odd-central"
    if p%3 and m%4==0 and 2*s==m:
        return "even-central"
    return None

def single_positive(m,s,kind):
    norm=min(s,m+1-s)
    t=m+norm
    D=list(range(m+1))+[t]
    n=0
    for row in rows(2*m+1,D):
        if kind=="small":
            fs=[lambda x:-x, lambda x:x%2, lambda x:x*x]
        elif kind=="odd-central":
            fs=[lambda x:-int(x==t), lambda x:x*x]
        else:
            assert kind=="even-central"
            fs=[lambda x:-x, lambda x:x%2, lambda x:int(x==0),
                lambda x:-int(x==t), lambda x:x*x]
        gs=tuple(gap(row,f) for f in fs)
        assert gs>(0,)*len(gs), (m,s,row,gs)
        n+=1
    return n

def single_negative(m,s):
    p=2*m+1
    norm=min(s,m+1-s)
    t=m+norm
    if p%3==0 and 3*norm>=m+2:
        A=orbit3(m,t)
    else:
        q=m-2*norm
        u=m+1-norm
        j=int(t%2==0)
        A=unit_completion(m,[(q,m-norm,m,t),(2*norm-1-j,t,j,u+2*j)])
    if norm!=s:
        A=reflect(m,A)
    return A

def pair_negative(m,S):
    S=set(S)
    if m%2:
        k=(m-1)//2
        X,Y,Z=m+1,2*m,3*k+2
        if S=={X,Y}:
            return unit_completion(m,[(m-2,m-1,m,X),(Y,0,1,2),(2,X,Y,m-2)])
        j=int(k%2==0)
        A=unit_completion(m,[(2,k+2,X,Z),(2*k-1,2*k,2*k+1,X),
                             (2*k+1-j,Z,j,k+1+2*j)])
        if S=={Y,Z}: return reflect(m,A)
        assert S=={X,Z}
        return A
    X,Y=m+2,2*m-1
    if S=={X,Y}:
        if m==6:
            return [(0,8,3,11),(1,6,11,3),(2,4,6,8),(2,5,8,11),(3,8,0,5),
                    (4,2,0,11),(6,11,3,8),(6,11,3,8),(0,1,2,3)]
        if m==8:
            return [(0,5,10,15),(3,15,10,5),(4,2,0,15),(4,6,8,10),
                    (8,3,15,10),(2,3,4,5),(3,4,5,6)]
        assert m==10
        return orbit3(m,X)
    h=m//2
    Z,W=3*h,3*h+1
    assert h%2==0 and (2*m+1)%3
    if S in ({Y,W},{Y,Z}):
        return reflect(m,pair_negative(m,{(m-x)%(2*m+1) for x in S}))
    if S=={X,Z}:
        return unit_completion(m,[(X,h+1,0,Z),(3,X,0,2*h-1),(h-2,2*h-1,Z,0)])
    if S=={X,W}:
        if h==4:
            return [(0,10,3,13),(1,4,7,10),(3,10,0,7),(4,6,8,10),(6,1,13,8)]
        if h==6:
            return [(4,9,14,19),(9,19,4,14)]
        assert h>=10
        return unit_completion(m,[(4,h+3,X,W),(2*h-7,2*h-4,2*h-1,X),
                                  (2*h-3,W,4,h+8)])
    assert S=={Z,W}
    a=h//3
    C=(Z,2*h-a,a,W) if h%3==0 else (Z,a,2*h-a,W)
    A=[]
    for j in ([a-1] if h%3==0 else [a-1,a]):
        M=(2*h-1-j,Z,j,h+1+2*j)
        A += [C,M]+reflect(m,[M])
    return unit_completion(m,A)

def double_positive(m):
    D=list(range(m+1))+[m+2,2*m-1]
    F=lambda x: ((6*m*m+3)*(x%2)+x*x if x<=m else 2*m*m+1)
    count=0
    cross=set()
    X,Y=m+2,2*m-1
    for row in rows(2*m+1,D):
        assert gap(row,F)>0,(m,row,gap(row,F))
        if X in row and Y in row:
            assert len(set(row))==4
            if row.index(X)>row.index(Y): row=row[::-1]
            cross.add(row)
        count+=1
    expected={(5,X,Y,m-5)}
    if m%3==2:
        expected.add((X,(2*m+2)//3,(m-2)//3,Y))
    assert cross==expected,(m,cross,expected)
    return count

def main(N):
    singles_pos=singles_neg=pairs_pos=pairs_neg=0
    tested_rows=largest_witness=0
    for m in range(6,N+1):
        allowed=[]
        for s in range(1,m+1):
            D=list(range(m+1))+[m+s]
            kind=single_kind(m,s)
            if kind:
                allowed.append(m+s)
                tested_rows+=single_positive(m,s,kind)
                singles_pos+=1
            else:
                A=single_negative(m,s)
                largest_witness=max(largest_witness,check_balanced(m,D,A))
                singles_neg+=1
        for S in combinations(allowed,2):
            D=list(range(m+1))+list(S)
            if m>=12 and m%2==0 and set(S)=={m+2,2*m-1}:
                tested_rows+=double_positive(m)
                pairs_pos+=1
            else:
                A=pair_negative(m,S)
                largest_witness=max(largest_witness,check_balanced(m,D,A))
                pairs_neg+=1
    print(f"PASS m=6..{N}: {singles_pos} positive singles, {singles_neg} explicit negative singles; "
          f"{pairs_pos} positive pairs, {pairs_neg} explicit negative pairs")
    print(f"Checked {tested_rows} nonconstant rows against strict lexicographic/integer potentials; "
          f"largest explicit balanced witness dimension {largest_witness}")
    print("Finite diagnostic only; the symbolic proofs establish the unbounded statements.")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--max-m",type=int,default=150)
    main(p.parse_args().max_m)
