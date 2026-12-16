from fractions import Fraction as Q
from itertools import product

def A(k):
    return Q(k) + Q(1,k+2) - Q(1,2)

def value(n,c,d):
    k=n-d-1
    q,r=divmod(k,c)
    return Q(3*d*d,8)+Q(3*d,2)+Q(d%2,8)+k+A(c)*(q*d-(q+1)**2//4)+A(r)*(d-(q+2)//2)

def candidate_diameters(n,c):
    N=n-1
    a=A(c)
    H=a*(c+Q(1,4))-Q(3*c*c,8)
    L=(a-Q(3*c,4))*N-(c+a)/2
    m=max(Q(1), L/(2*H))
    u=(N-1)//(c+1)
    result=set()
    # The strict bound m-5/2 < q < m+3/2 is sufficient.
    for q in range(max(1, (m-Q(5,2)).__floor__()+1), min(u, (m+Q(3,2)).__ceil__()-1)+1):
        d0=N-c*q
        R=max(0,min(c-1,d0-q-2))
        f=(q+2)//2
        B=Q(d0,4)-f-a*q
        J=d0-f+2
        for s in (0,1):
            if s>R:
                continue
            M=(R-s)//2
            result.add(d0-s)
            if M==0:
                continue
            def delta(i):
                r=s+2*i
                return -Q(5*(r+1),2)+2*B-Q(2*J,(r+2)*(r+4))
            lo,hi=0,M-1
            while lo<hi:
                mid=(lo+hi)//2
                if delta(mid)<delta(mid+1):
                    lo=mid+1
                else:
                    hi=mid
            peak=lo
            if delta(peak)<0:
                continue
            lo,hi=peak,M-1
            while lo<hi:
                mid=(lo+hi+1)//2
                if delta(mid)>=0:
                    lo=mid
                else:
                    hi=mid-1
            j=lo
            result.add(d0-(s+2*j))
            result.add(d0-(s+2*(j+1)))
    return result

def brute(n,c):
    lo=(n+c-1+c)//(c+1) # ceil((n+c-1)/(c+1))
    hi=n-c-1
    scores={d:value(n,c,d) for d in range(lo,hi+1)}
    best=max(scores.values())
    return best,{d for d,v in scores.items() if v==best}

def fast(n,c):
    cand=candidate_diameters(n,c)
    assert 0<len(cand)<=24,(n,c,cand)
    scores={d:value(n,c,d) for d in cand}
    best=max(scores.values())
    return best,{d for d,v in scores.items() if v==best}

if __name__=='__main__':
    import sys,random
    bound=int(sys.argv[1]) if len(sys.argv)>1 else 120
    count=0
    maxsize=0
    for n in range(5,bound+1):
        for c in range(2,n-2):
            assert brute(n,c)==fast(n,c),(n,c,brute(n,c),fast(n,c))
            maxsize=max(maxsize,len(candidate_diameters(n,c)))
            count+=1
    rng=random.Random(31016448)
    for _ in range(300):
        n=rng.randrange(100,3000)
        c=rng.randrange(2,n-2)
        assert brute(n,c)==fast(n,c),(n,c)
        maxsize=max(maxsize,len(candidate_diameters(n,c)))
        count+=1
    print(f'PASS {count} order/degree pairs; maximum candidate count {maxsize}')
