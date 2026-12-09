"""Exact sufficient certificate for all 2x2 Hankel minors, width three."""
from math import comb
from itertools import product
from functools import lru_cache

def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

def rising(a,n):
    out=[1]
    for i in range(n):
        out.append(out[-1]*(a+i))
    return out

def criterion(h1,v1,h2,v2,h3):
    A,B,C,D,E=h1+1,v1+1,h2+1,v2+1,h3+1
    H1,H2=A+B-1,C+D-1
    c1,c2=B+C-1,D+E-1
    N=H1+H2
    rc,rd=rising(C,N),rising(D,N)
    p=[choose(c1+H1,H1-i) for i in range(H1+1)]+[0]*N
    q=[choose(c2+H2,H2-i) for i in range(H2+1)]+[0]*N
    @lru_cache(None)
    def W(i,t):
        return sum(comb(t,j)*rc[j]*rd[t-j]*p[i+j]*q[t-j]
                   for j in range(t+1))
    for i in range(H1):
        for t in range(N-i):
            if (A+B+i)*W(i,t+1)<(B+i)*(C+D+t)*W(i+1,t):
                return False,(i,t)
    return True,None

if __name__=="__main__":
    for M in (2,3,5,8):
        both=one=fail=0
        for z in product(range(M),repeat=5):
            if z>z[::-1]:
                continue
            a=criterion(*z)[0]; b=criterion(*z[::-1])[0]
            A,B,C,D,E=(x+1 for x in z)
            if A*C>=(A+2*B-2)*D:
                assert a
            if E*C>=(E+2*D-2)*B:
                assert b
            if a and b: both+=1
            elif a or b: one+=1
            else: fail+=1
        print(M,both+one+fail,both,one,fail)
