"""Exact low-grade overlap counts; imports previous K-closure checker."""
from itertools import product
from generic_exterior_agent30 import check
from exact_exterior_strata_agent30 import formulas


def low_counts(n,q,s):
    if q%2 and s==1:
        return q**(n*(n-1)//2),q**n-1
    return q**(n*(n+1)//2)+(q**n-1)*q,(q**n-1)*(q**n-q)


def main():
    for n,q in [(2,2),(2,3),(3,2)]:
        m=1<<n
        for s in (1,-1):
            z=o=0
            for a in product(range(q),repeat=n*(n+1)):
                u=[]
                for i in range(n):
                    row=[0]*m
                    row[0]=a[i*(n+1)]
                    for j in range(n):row[1<<j]=a[i*(n+1)+j+1]
                    u.append(row)
                k=check(n,q,s,u)
                z+=k==0
                o+=k==1
            assert (z,o)==low_counts(n,q,s)
            Z,O,g,E=formulas(n,q,s)
            delta=q**(n*(n+1))+Z+O-z-o
            if n==2:assert q**(n*m)-delta==g
            print(f'n={n} q={q} s={s:+d}: low-Z={z} low-O={o}, Delta={delta}',flush=True)
    print('PASS exact low-grade overlaps')

if __name__=='__main__':main()
