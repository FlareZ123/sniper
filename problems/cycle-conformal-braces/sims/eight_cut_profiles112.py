"""Exact necessary-profile reduction for an eight-cut. No graph/order search."""
from itertools import combinations, permutations, combinations_with_replacement

K = 8
EXPECTED = {
    0: [(3,5),(4,4),(5,3),(6,2),(3,2,3),(4,2,2)],
    1: [(2,4),(3,3),(4,2),(5,1),(3,1,2),(4,1,1),(3,1,1,1)],
    2: [(1,3),(2,2),(3,1),(2,1,1)],
    3: [(0,2),(1,1),(2,0)],
    4: [(-1,1),(0,0),(1,-1),(0,0,0)],
}

def fits(d, a, b):
    return sum(max(0,x) for x in d)<=b and sum(max(0,-x) for x in d)<=a

def hall_profiles(a):
    b=K-a
    for n in range(2,K):
        for f in range(2-a,b-1):
            for rs in combinations_with_replacement(range(2-a,b-1),n-1):
                d=(f,)+rs
                if sum(d)!=b-a:
                    continue
                if all(2-a<=sum(d[i] for i in U)<=b-2
                       for l in range(1,n) for U in combinations(range(n),l)):
                    yield d

def route_types(a):
    S=set(range(K)); A=set(range(a)); B=S-A
    result=set()
    for qq in combinations(S,4):
        Q=set(qq); x=len(Q&A)
        for p,q in combinations(qq,2):
            e=(p in A)+(q in A)
            for n in range(K-3):
                for mid in permutations(S-Q,n):
                    P=(p,)+mid+(q,)
                    u=tuple(1-(i in A)-(j in A) for i,j in zip(P,P[1:]))
                    left=S-Q-set(mid)
                    result.add((3-2*x+e,u,len(left&A),len(left&B)))
    return result

def profiles(a):
    routes=route_types(a)
    def safe(d):
        for u,seg,aa,bb in routes:
            if len(seg)>=len(d):
                continue
            for ix in permutations(range(1,len(d)),len(seg)):
                rem=list(d); rem[0]-=u
                for i,v in zip(ix,seg):
                    rem[i]-=v
                if not fits(rem,aa,bb):
                    return False
        return True
    return [d for d in hall_profiles(a) if safe(d)]

def status_tests(a,f,r):
    S=set(range(K)); A=set(range(a)); B=S-A
    tests=set()
    for qq in combinations(S,4):
        Q=set(qq); x=len(Q&A)
        for p,q in combinations(qq,2):
            e=(p in A)+(q in A); f0=f-(3-2*x+e)
            for n in range(3):
                for mm in combinations(S-Q,n):
                    mid=set(mm); left=S-Q-mid
                    r0=r-(1-e+len(mid&B)-len(mid&A))
                    aa=len(left&A); bb=len(left&B)
                    if not fits([f0,r0],aa,bb):
                        tests.add((mm,n==2,None))
                    if n<2:
                        for v in left:
                            if not fits([r0],aa-(v in A),bb-(v in B)):
                                tests.add((mm,False,v))
    return tests

def patterns(a,f,r):
    tests=status_tests(a,f,r)
    for sa in combinations_with_replacement(range(1,4),a):
        for sb in combinations_with_replacement(range(1,4),K-a):
            st=sa+sb
            if not any(all(st[i]>=2 for i in mid) and
                       (not high or any(st[i]>=3 for i in mid)) and
                       (private is None or st[private]==1)
                       for mid,high,private in tests):
                yield sa,sb

def necessary(a,f,sa,sb):
    P=lambda s: all(x==1 for x in s)
    N=lambda s: all(x>=2 for x in s)
    L=lambda s: all(x<=2 for x in s)
    H=lambda s: sum(x>=3 for x in s)
    U=lambda: P(sa+sb) or all(x==2 for x in sa+sb)
    if a==0:
        return N(sb) if f==3 else (L(sb) or sum(x>=2 for x in sb)<=1) if f==6 else True
    if a==1:
        return {2:P(sa) and N(sb),3:P(sa) or N(sb),4:H(sb)<=1,5:P(sb)}[f]
    if a==2:
        return {1:P(sa) and N(sb),2:H(sb)<=1,3:P(sb)}[f]
    if a==3:
        return {0:P(sa) and N(sb),1:U(),2:P(sb) and N(sa)}[f]
    return {-1:P(sa) and N(sb),0:U(),1:P(sb) and N(sa)}[f]

if __name__=='__main__':
    for a,expected in EXPECTED.items():
        actual=profiles(a)
        assert actual==expected,(a,actual,expected)
        print('profiles',a,actual)
        for d in actual:
            if len(d)==2:
                f,r=d; pp=list(patterns(a,f,r))
                assert pp and all(necessary(a,f,sa,sb) for sa,sb in pp),(a,f,r)
                print('status',a,f,r,len(pp))
    print('PASS: all profile equalities and necessary status restrictions')
