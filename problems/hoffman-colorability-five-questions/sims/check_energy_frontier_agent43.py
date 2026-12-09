"""Exact necessary spectral-profile test for class-size ten, order <=35.
Run in the problem's sims directory with check_order32_agent43.py present.
The degree<=3 and energy inequalities are proved in the linked manuscript.
"""
from check_order32_agent43 import S,S2,matched,profiles,nonintegral_candidates


def energy_ok(edges,L):
    z=L*L
    a,b,c=(v*S2-z for v in edges)
    return min(a,b,c)>=0 and a*b*c>=8*z**3


def main():
    # sqrt(5)>2.236, and n/9 <= 35/9 < 3.89.
    candidates=nonintegral_candidates([(l,l+10) for l in range(22360,38900,10)])
    expected=[(2,2,0,1,24140,24150),(2,2,0,2,27320,27330),
              (2,2,0,4,32360,32370),(2,2,0,5,34490,34500),
              (2,2,0,6,36450,36460),(2,2,0,7,38280,38290),
              (2,3,0,1,33020,33030),(2,3,0,2,35610,35620),
              (2,3,0,3,37910,37920),(3,1,-6,3,31810,31820)]
    assert candidates==expected
    survivors={}
    for n in range(33,36):
        for b in range(10,(n-10)//2+1):
            m=(10,b,n-10-b)
            keep=[]
            for d,t,bcoef,N,L,R in candidates:
                if L*9>=n*S:continue
                if any(energy_ok(e,L) for e in matched(m,L,R)):
                    keep.append((d,t,bcoef,N,L,R))
                profiles.cache_clear()
            survivors[m]=keep
    remaining=[expected[i] for i in [2,3,4,6,7,9]]
    assert survivors=={(10,10,13):[],(10,11,12):[],
                       (10,10,14):[],(10,11,13):[],(10,12,12):remaining,
                       (10,10,15):[],(10,11,14):[],(10,12,13):remaining}
    degrees={m:[(a,b,m-a-b) for a in range(m+1) for b in range(m-a+1)
                if a+4*b+9*(m-a-b)==90] for m in range(10,16)}
    assert degrees=={10:[(0,0,10)],11:[],12:[(1,2,9)],13:[],
                     14:[(2,4,8)],15:[(0,9,6),(5,1,9)]}
    print('10 nonintegral candidates; eight partitions checked, six eliminated for nonintegral nu.')
    print('Exact nu=3 cross-degree multisets:',degrees)
    print('PASS')

if __name__=='__main__':main()
