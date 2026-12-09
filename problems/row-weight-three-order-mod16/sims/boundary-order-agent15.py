from runpy import run_path
from pathlib import Path
_lib=run_path(str(Path(__file__).with_name('construct-agent15.py')))
power,eye,primes,primitive=(_lib[k] for k in ('power','eye','primes','primitive'))
from math import lcm

def parts(n,k=1):
    if n==0:yield ()
    for i in range(k,n+1):
        for p in parts(n-i,i):yield (i,)+p

def v2(x):return (x&-x).bit_length()-1

def prime_powers(q):
    x=q;out=[];p=3
    while p*p<=x:
        a=1
        while x%p==0:x//=p;a*=p
        if a>1:out.append(a)
        p+=2
    if x>1:out.append(x)
    return out

def check_formula(n,s):
    h=max(1,s+1-v2(n-2))
    actual=0
    for p in parts(n):
        d=lcm(*p,2); t=d*2**max(0,s+1-v2(n-2)-v2(d));actual=max(t,actual)
        if n<=10:
            P=[[0]*n for _ in range(n)];j=0
            for a in p:
                for i in range(a):P[j+i][j+(i+1)%a]=1
                j+=a
            A=[[1-v for v in x] for x in P]
            I=eye(n);mod=2**s
            assert power(A,t,mod)==I
            assert all(power(A,t//q,mod)!=I for q in primes(t))
    candidates={lcm(*p)//2**v2(lcm(*p)) for p in parts(n)}
    ans=max(q*2**max(h,(n-sum(prime_powers(q))).bit_length()-1) for q in candidates)
    assert ans==actual
    return ans

if __name__=='__main__':
    for n in range(4,21,2):
        print(n,[check_formula(n,s) for s in range(1,7)])
