#!/usr/bin/env python3
"""Exact constructions and arc-defect checks for maximum universal star words.

The input N is the number of leaves (n=N+1). Center is symbol 0; leaves 1..N.
The theorem applies for N>=495 using the preceding sharp-count theorem.
"""
from itertools import chain
from math import isqrt


def first_ge(f, target):
    lo, hi = 0, target
    while lo < hi:
        mid = (lo + hi) // 2
        if f(mid) >= target:
            hi = mid
        else:
            lo = mid + 1
    return lo


def distribute(caps, total):
    assert 0 <= total <= sum(caps)
    out = []
    for cap in caps:
        x = min(cap, total)
        out.append(x)
        total -= x
    assert total == 0
    return out


def head(N, s, e):
    assert 0 <= e <= min(4, s) <= N
    A, B = list(range(1, s+1)), list(range(s+1, N+1))
    return A[:e] + [0] + A[e:] + [0], A, B


def word_min_second(N):
    s = first_ge(lambda x: x*(x+3)//2+4, N)
    D = N-s
    w, A, B = head(N, s, 2)
    w += B + B[::-1] + A + [0]
    # k=2N+3-L2 is the slack of A against the common tail-pair sum.
    caps = [s-i+2*(i < 2) for i in range(s)]
    d = distribute(caps, D)
    order, perm, cursor = [], [], 0
    b = iter(B)
    for a, length in zip(A, d):
        block = list(range(cursor, cursor+length+1))
        order.extend(chain((next(b) for _ in range(length)), [a]))
        perm.extend(block[1:] + block[:1])
        cursor += length+1
    assert next(b, None) is None and cursor == N
    upper = [None]*N
    for a, j in zip(order, perm):
        upper[N-1-j] = a
    return w + order + upper


def word_min_third(N):
    s = first_ge(lambda x: x*(x+5)//2+8, 3*N)
    D = N-s
    w, A, B = head(N, s, 4)
    w.append(0)
    # Choose which A leaves have the +2 exceptional reverse-arc allowance.
    exception_indices = [1, s-3, s-2, s-1]
    regular_indices = [k for k in range(s) if k not in exception_indices]
    leaf_at_k = [None]*s
    for k,a in zip(exception_indices+regular_indices,A):
        leaf_at_k[k] = a
    caps = [k+2*(k in exception_indices) for k in range(s)]
    p = s//2
    r = distribute(list(range(p)), D//2)
    base = [0]*s
    for j,x in enumerate(r):
        base[2*j] = base[2*j+1] = 2*x
    if D % 2:
        assert base[0] == base[1] == 0
        base[1] = 2
    assert sum(base) == 2*D
    extra = distribute([cap-u for cap,u in zip(caps,base)],D)
    d = [u+v for u,v in zip(base,extra)]
    T = 2*N-s
    perm, owner, neg1, neg2 = [None]*T, [None]*T, [], []
    cursor = 0
    def cycle(local, k):
        path = [cursor+x for x in local]
        assert path
        for i,j in zip(path,path[1:]+path[:1]):
            assert perm[i] is None
            perm[i] = j
        owner[path[-1]] = leaf_at_k[k]
        for i,j in zip(path,path[1:]):
            assert j-i in (1,2)
            (neg1 if j-i==1 else neg2).append(i)
    start = 0
    if D%2:
        cycle([1],0)
        cycle([0]+list(range(2,d[1]+1)),1)
        cursor += d[1]+1
        start = 1
    for j in range(start,p):
        q = r[j]
        a, b = d[2*j]-2*q, d[2*j+1]-2*q
        cycle(list(range(a+1)) + [a+2*t for t in range(1,q+1)],2*j)
        u = a+1+2*q
        cycle([a+1+2*t for t in range(q+1)] + list(range(u+1,u+b+1)),2*j+1)
        cursor += a+b+2*q+2
    if s%2:
        cycle(list(range(d[-1]+1)),s-1)
        cursor += d[-1]+1
    assert cursor == T and sorted(perm)==list(range(T))
    assert len(neg1)==len(neg2)==D
    for b,i,j in zip(B,neg1,neg2):
        owner[i] = owner[j] = b
    upper = [None]*T
    for a,j in zip(owner,perm):
        upper[T-1-j] = a
    return w + owner + upper + leaf_at_k[::-1]


def word_max_first(N):
    A = list(range(1,N+1))
    # 3 permutations with constant or almost constant rank sum.
    # Let even N=2h: use an increasing row, the cyclic h-shift,
    # and decreasing order of their sum; odd N similarly h-shift.
    h=N//2
    P1 = A
    P2 = A[h:]+A[:h]
    pos2 = {a:i for i,a in enumerate(P2)}
    P3 = sorted(A,key=lambda a: (-(a+pos2[a]), a))
    return A[:4]+[0]+A[4:]+[0,0]+P1+P2+P3


def exact_defect(own, target, m):
    """Theorem 2.1 / independent suffix-lift formula (integer arithmetic)."""
    turns = sorted([(p,-1) for p in own]+[(p,1) for p in target[:-1]]+[(target[-1],0)])
    h = [0]
    for _,x in turns:
        h.append(h[-1]+x)
    J = h[:]
    for r in range(len(h)-2,-1,-1):
        J[r] = max(J[r],J[r+1])
    E = sum(J[r]-h[r] for r in range(1,len(h)))
    S = m*h[-1] + sum((p-1)*(J[r]-J[r+1]) for r,(p,_) in enumerate(turns))
    return S-E


def check(N,w,which):
    m=4*N+3
    assert len(w)==m and min(w)==0 and max(w)==N
    pos=[[] for _ in range(N+1)]
    for t,a in enumerate(w,1):
        pos[a].append(t)
    assert len(pos[0])==3 and all(len(p)==4 for p in pos[1:])
    C1,C2,C3=pos[0]
    if which==2:
        assert C2==2+first_ge(lambda x:x*(x+3)//2+4,N)
    elif which==3:
        assert C3==3+first_ge(lambda x:x*(x+5)//2+8,3*N)
    else:
        assert C1==5
    for p in pos[1:]:
        assert exact_defect(pos[0],p,m)<=0,(N,which,pos[0],p,'center')
        assert exact_defect(p,pos[0],m)<=0,(N,which,pos[0],p,'leaf')
        L1,L2,L3,L4=p
        assert L2>C2 and L3>C3
        early = L1<C1
        if early:
            assert C1-1 <= (2 if L2<C3 else 4)
        if L1<C2:
            assert L2+L3+L4<=2*m+4+2*early
        else:
            assert sum(p)<=2*m+5


def main():
    Ns=list(range(495,550)) + [1000,2000,5000,10000]
    # Saturation points of the exact lower bound, including no-slack cases.
    for s in range(53,101,2):
        t=(s*(s+5)//2+8)//3
        if t>=495:
            Ns.extend([t-1,t,t+1])
    Ns=sorted(set(Ns))
    for N in Ns:
        check(N,word_min_second(N),2)
        check(N,word_min_third(N),3)
        check(N,word_max_first(N),1)
    print(f'PASS {len(Ns)} sizes, N={Ns[0]}..{Ns[-1]}, {3*len(Ns)} words, {6*sum(Ns)} exact directed arc defects')

if __name__=='__main__':
    main()
