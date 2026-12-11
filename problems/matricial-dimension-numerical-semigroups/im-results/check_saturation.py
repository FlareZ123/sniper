from math import gcd
from itertools import product

def lucas_mod(P,Q,M,n):
    a,b=0,1
    for _ in range(n+1):
        yield a
        a,b=b,(P*b-Q*a)%M

def check_lucas():
    ct=0
    for M in range(2,61):
        for P,Q in product(range(M),repeat=2):
            d=0
            # all n until cycle of recurrence state; plus 2 cycles
            a,b=0,1; seen={}; n=0
            vals=[]
            while (a,b) not in seen:
                seen[a,b]=n; vals.append(a); a,b=b,(P*b-Q*a)%M; n+=1
            start=seen[a,b]
            vals += vals[start:]*2
            for i,v in enumerate(vals[1:],1):
                if d and i%d==0:
                    assert v==0,(M,P,Q,i,d)
                if v==0: d=gcd(d,i)
            ct+=1
    print('Lucas residue tuples checked:',ct)

if __name__=='__main__': check_lucas()
