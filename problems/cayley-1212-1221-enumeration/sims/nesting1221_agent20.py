"""Independent checks of 1221 nesting digraph, q profiles, and length theorem."""
from collections import Counter
from itertools import combinations
from check_profiles_agent20 import tables, profile
import sys


def partitions(n, k=0, p=()):
    if n == 0:
        yield p
        return
    for a in range(k+1):
        yield from partitions(n-1, max(k,a+1), p+(a,))


def nest(w):
    P = [[i for i,x in enumerate(w) if x==a] for a in sorted(set(w))]
    E = {(a,b) for a in range(len(P)) for b in range(len(P)) if a!=b
         and sum(P[a][0]<i<P[a][-1] for i in P[b])>=2}
    mutual = any((b,a) in E for a,b in E)
    rem = set(range(len(P)))
    while rem:
        sinks = {a for a in rem if not any((a,b) in E for b in rem)}
        if not sinks:
            return mutual, True
        rem -= sinks
    return mutual, False


def binary_obstruction(w):
    # Direct subsequence check of the three minimal equality patterns.
    return any(a==c==d==f and b==e and a!=b or
               a==c==e and b==d==f and a!=b or
               a==d==e and b==c==f and a!=b
               for a,b,c,d,e,f in combinations(w,6))


def q_profiles(n, p=()):
    if len(p)==n:
        yield p
        return
    for a in range(p[-1] if p else 0,len(p)+1):
        yield from q_profiles(n,p+(a,))


def q_canonical(q):
    pred={j:i for j,i in enumerate(q,1) if i>(q[j-2] if j>1 else 0)}
    w=[]; k=0
    for j in range(1,len(q)+1):
        if j in pred:w.append(w[pred[j]-1])
        else:k+=1; w.append(k)
    return tuple(w)


def has6(w):
    for a,b in combinations(set(w),2):
        prev=None; count=0
        for x in w:
            if x in (a,b) and x!=prev:
                count+=1; prev=x
        if count>=6:return True
    return False


def witness(k):
    if k==1:return (1,)
    if k==2:return (2,1,2,1,2)
    if k==3:return (3,1,3,1,2,1,2,3,2,3)
    return ((k,1,k,1)+tuple(x for a in range(k-1,3,-1) for x in (a,1))+(2,1,2)
            +tuple(x for a in range(4,k+1) for x in (a,2))+(3,2,3)
            +tuple(x for a in range(4,k+1) for x in (a,3))+(k,))


def markers(w):
    P={a:[i for i,x in enumerate(w) if x==a] for a in set(w)}
    E={i for p in P.values() for i in (p[0],p[-1])}
    M={}
    for a,pa in P.items():
        for b,pb in P.items():
            if b<=a:continue
            v=[i for i in pb if pa[0]<i<pa[-1]]
            assert len(v)<=1
            if v and v[0] not in E:
                M[v[0]]=max(M.get(v[0],-1),pa[-1])
    assert len(set(M.values()))==len(M)
    U=set(range(len(w)))-E-M.keys()
    assert all(i+1 not in U for i in U)
    assert all(i+2 not in U or w[i]==w[i+2] for i in U)
    assert all(c<=len(P)-2 for c in Counter(w[i] for i in U).values())
    d=sum(i not in U and i+1 not in U for i in range(len(w)-1))
    assert len(w)==2*(len(E)+len(M))-1-d
    return len(E),len(M),d,len(U)


def main(B=9,L=10):
    nchecked=0
    for n in range(B+1):
        for w in partitions(n):
            m,c=nest(w)
            assert m==c==binary_obstruction(w),w
            nchecked+=1
    print('PASS nesting digraph and three obstructions on',nchecked,'equality partitions',flush=True)
    D=tables(L,1221)
    for n in range(L+1):
        predicted=set()
        for q in q_profiles(n):
            w=q_canonical(q)
            assert profile(w,1221)==q
            mutual,cycle=nest(w)
            assert cycle==mutual==has6(w)
            if not cycle:
                predicted.add(q)
                assert max(w,default=0)==max(D[n][q],default=0)
        assert predicted==set(D[n]),n
        print('q states',n,len(predicted),flush=True)
    for k in range(1,101):
        w=witness(k)
        assert set(w)==set(range(1,k+1)) and all(a!=b for a,b in zip(w,w[1:]))
        assert len(w)==([0,1,5,10][k] if k<=3 else 6*k-9)
        assert not any(sum(i<j<l for j,x in enumerate(w) if x==b)>=2
                       for a in set(w) for b in set(w) if b>a
                       for i,l in [(w.index(a),len(w)-1-w[::-1].index(a))])
        if k>=2: markers(w)
    print('PASS explicit extremal witnesses k=1..100',flush=True)


if __name__=='__main__':main(*(int(x) for x in sys.argv[1:]))
