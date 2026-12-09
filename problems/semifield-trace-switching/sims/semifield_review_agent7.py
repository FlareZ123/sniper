"""Independent exact arithmetic diagnostic; not a premise of the analytic proof."""
from itertools import product


def V(v):
    return sum(max(0, b-a) for a,b in zip(v[-1:]+v[:-1],v))


def digits(a, base, n):
    z=[]
    for _ in range(n):
        a,r=divmod(a,base); z.append(r)
    assert a==0
    return tuple(z)


def number(v, base):
    return sum(x*base**i for i,x in enumerate(v))


def planes(v,p,h):
    return tuple(tuple((x//p**j)%p for x in v) for j in range(h))


def possible(v, p, J):
    """Necessary tests, exact for saturated endpoint matching via finite recursion."""
    n=len(v); delta=[v[i]-v[i-1] for i in range(n)]; k=p-1
    if V(v)>k: return False
    if V(v)<k:
        # Other cases needed here have a full coordinate, or zeros outside support.
        if max(v)==k:
            i=v.index(k)
            if 1 not in J and v[i-1]+v[(i+1)%n]<k: return False
        return True
    starts=[i for i in range(n) for _ in range(max(0,delta[i]))]
    ends=[max(0,-d) for d in delta]
    def walk(t, sums):
        if t==len(starts): return tuple(sums)==tuple(v)
        a=starts[t]
        for b in range(n):
            d=(b-a)%n
            if ends[b] and d in J:
                I=[(a+i)%n for i in range(d)]
                if any(sums[i]>=v[i] for i in I): continue
                ends[b]-=1
                for i in I: sums[i]+=1
                if walk(t+1,sums): return True
                for i in I: sums[i]-=1
                ends[b]+=1
        return False
    return walk(0,[0]*n)


def test():
    counts=[0]*4
    for p in (3,5,7,11,13):
        m=(p-1)//2
        for h in (1,2,3):
            q=p**h; R=(q-1)//(p-1)
            # Overlapping interior length witnesses, test actual ordinary sums.
            for n in range(5,9):
                N=sum(q**i for i in range(n))
                for d in range(2,n-2):
                    for D in range(d+1,min(2*d,n-1)):
                        for k in (m,m+1):
                            A=(k,)*(D-d)+(p-1,)*(2*d-D)+(m,)*(D-d)+(0,)*(n-D)
                            t=number(tuple(q-p+x if x else 0 for x in A),q)
                            assert 0<t<N
                            for s in range(1,q-1):
                                w=planes(digits(t+s*N,q,n),p,h)[0]
                                assert V(w)>p-1,(p,h,n,d,D,k,s,w)
                                counts[0]+=1
                # The middle witness when length d+1 is absent.
                for d in range(3,n-2):
                    t=number(tuple(R*x for x in (m,)+(p-1,)*(d-1)+(m,)+(0,)*(n-d-1)),q)
                    for s in range(1,q-1):
                        w=planes(digits(t+s*N,q,n),p,h)[0]
                        assert V(w)>p-1,(p,h,n,d,s,w)
                        counts[1]+=1
                # Singleton exclusion if length three is unavailable.
                t=number(tuple(R*x for x in (m,0,m)+(0,)*(n-3)),q)
                J=set(range(1,n))-{3}
                for s in range(1,q-1):
                    ws=planes(digits(t+s*N,q,n),p,h)
                    assert not all(possible(w,p,J) for w in ws),(p,h,n,s,ws)
                    counts[2]+=1
                # Final d=2 witness; r=0 is excluded by adjacent shoulder sum.
                t=number(tuple(R*x for x in (m,p-1,m)+(0,)*(n-3)),q)
                J={2,n-2} if n>5 else {2,4}
                for s in range(1,q-1):
                    ws=planes(digits(t+s*N,q,n),p,h)
                    w=ws[0]
                    shoulder_impossible=(w[1]==p-1 and w[0]+w[2]>p-1 and all(x==0 for x in w[3:]))
                    assert shoulder_impossible or not all(possible(w,p,J) for w in ws),(p,h,n,s,ws)
                    counts[3]+=1
    print('PASS overlap, middle, singleton, final:', *counts)


if __name__=='__main__': test()
