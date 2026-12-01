"""Exact independent assignment-union check of 20-clause MUS witnesses."""
from collections import Counter
import sys
W6=[(0,3),(0,5),(0,7),(0,9),(1,3),(1,5),(1,7),(1,9),(2,5),(2,10),(2,11),(3,8),(4,7),(4,10),(4,11),(6,9),(6,10),(6,11),(8,10),(8,11)]
W10=[(0,8),(0,18),(0,19),(1,5),(1,11),(2,16),(4,10),(4,11),(4,14),(5,18),(5,19),(7,12),(8,10),(8,11),(9,15),(9,18),(9,19),(10,15),(14,18),(14,19)]
def check(n,clauses):
    assert len(clauses)==len(set(clauses))==20
    assert all(0<=a<b<2*n and a//2!=b//2 for a,b in clauses)
    assert set(i//2 for c in clauses for i in c)==set(range(n))
    full=(1<<(1<<n))-1
    masks=[sum(1<<x for x in range(1<<n)
               if (x>>(a//2))&1==a%2 and (x>>(b//2))&1==b%2)
           for a,b in clauses]
    U=[0]*(1<<20); h=Counter(); inc=[0]*20
    for s in range(1,1<<20):
        l=s&-s; U[s]=U[s^l]|masks[l.bit_length()-1]
        if U[s]!=full: continue
        t=s
        while t:
            b=t&-t
            if U[s^b]==full: break
            t^=b
        else:
            h[s.bit_count()]+=1
            t=s
            while t:
                b=t&-t;inc[b.bit_length()-1]+=1;t^=b
    print('n',n,'histogram',dict(sorted(h.items())),'total',sum(h.values()),'incidence',inc)
    return dict(h)
if __name__=='__main__':
    if len(sys.argv)>1:
        check(int(sys.argv[1]),[tuple(map(int,x.split(','))) for x in sys.argv[2:]])
    else:
        assert check(6,W6)=={4:4,5:20,6:76,7:324,8:480}
        assert check(10,W10)=={4:2,5:10,6:37,7:142,8:205}
