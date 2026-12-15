#!/usr/bin/env python3
"""Independent exact finite diagnostics for balanced native-rank payments.
Not a proof of the analytic norm, reset horizon, or full UD theorem.
"""
from itertools import product

RANK = 6
UNIT = 1 << (RANK - 2)
VALUE = [1 << (RANK-b) for b in range(RANK+1)]


def ordered_bundles(c):
    groups = []
    for b in range(RANK, 2, -1):
        groups += [(b,)]*c[b]
        groups = [groups[i]+groups[i+1] for i in range(0,len(groups)-1,2)]
    assert len(groups) == sum(c[b]*VALUE[b] for b in range(3,RANK+1))//UNIT
    for b in range(3,RANK+1):
        floor = sum(c[j]*VALUE[j] for j in range(b,RANK+1))//UNIT
        assert all(min(g)>=b for g in groups[:floor])
    assert all(sum(VALUE[b] for b in g)==UNIT for g in groups)
    return groups


def pick(v, L1, L2, n2):
    lo=max(0,v-2*L1)
    hi=min(L2,v)
    lp=lo+(lo-v)%2
    hp=hi-(hi-v)%2
    assert lp<=hp
    a2=lp if n2<=lp else hp if hp<=n2 else n2-(n2-v)%2
    opts=[a for a in range(lo,hi+1) if (a-v)%2==0]
    assert a2 in opts and abs(a2-n2)==min(abs(a-n2) for a in opts)
    a1=(v-a2)//2
    assert 0<=a1<=L1 and 0<=a2<=L2
    assert min(n2,L2,v)-1 <= a2 <= max(n2,lo)+1
    assert a2<=n2+1 or a1==L1
    return a1,a2


def check():
    count=high_only=mixed=0
    for high in product(range(4), repeat=RANK-2):
        g=ordered_bundles([0,0,0]+list(high))
        U=len(g)
        highmass=sum(high[b-3]*VALUE[b] for b in range(3,RANK+1))
        tail6=high[-1]*VALUE[6]
        for axis,L1,L2 in product(range(2),range(5),range(5)):
            # Expanded nonsingular inventories in the analytic invariant.
            if L1 and not L2: continue
            if axis and (L1<2 or not L2): continue
            total=(4*axis+2*L1+L2)*UNIT+highmass
            for n0,n1,n2 in product(range(2),range(5),range(5)):
                W=4*n0+2*n1+n2
                if W*UNIT>total: continue
                if tail6>=W*UNIT:
                    a0=a1=a2=0;z=W;high_only+=1
                else:
                    a0=int(axis and W>=4)
                    r=W-4*a0
                    z=min(U,r)
                    a1,a2=pick(r-z,L1,L2,n2)
                    mixed+=1
                leaves=[b for group in g[:z] for b in group]
                used=[a0,a1,a2]+[leaves.count(b) for b in range(3,RANK+1)]
                available=[axis,L1,L2]+list(high)
                assert all(0<=a<=b for a,b in zip(used,available))
                assert sum(a*VALUE[b] for b,a in enumerate(used))==W*UNIT
                if axis and not a0: assert L1-a1>=1
                before=L2*UNIT+highmass
                after=before-(a2+z)*UNIT
                for ref2 in range(n2+1):
                    assert after<=max(0,before-ref2*UNIT)+6*UNIT
                if tail6<W*UNIT:
                    assert tail6-used[6]*VALUE[6]<4*UNIT
                E1=max(0,n1-L1);E2=max(0,n2-L2)
                if tail6<W*UNIT:
                    assert a2-n2<=5+2*E1 and n2-a2<=5+E2+z
                V=abs(a0-n0)+abs(a1-n1)+abs(a2-n2)+len(leaves)
                assert 2*V<=6*abs(a0-n0)+3*abs(a2-n2)+z+2*len(leaves)
                count+=1
    print(f'PASS ordered bundles {4**(RANK-2)}, payments {count}, high-only {high_only}, mixed {mixed}')

if __name__=='__main__':
    check()
