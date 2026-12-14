"""Literal component-parity test of the exact full-radical census."""
from collections import Counter
from test_inactive117 import matchings
from test_marked_inactive117 import data
from test_special_inactive117 import is_special
from test_compatible_orientation117 import favored,maximal_radical
from marked_inactive117 import distribution
from compatible_orientation117 import low_a1_distribution
from odd_eligible117 import eligible_distribution
from radical_full117 import radical_full_distribution

if __name__=='__main__':
    total=successful=0
    for N in range(1,7):
        counts=Counter()
        for B in matchings(list(range(2*N))):
            for mark in range(N):
                total+=1
                l,o,cat,C,q,J,kind=data(N,B,mark)
                if not ((o==0 and cat=='se') or (o==2 and cat=='oo')):continue
                if not maximal_radical(N,B,mark):continue
                counts[l,cat,C,q,J,kind,False]+=1
                if kind=='cross' and favored(N,B,mark):counts[l,cat,C,q,J,kind,True]+=1
                if is_special(N,B,mark):
                    counts[l,cat,C,q,J,'special',False]+=1
                    assert favored(N,B,mark)
                    counts[l,cat,C,q,J,'special',True]+=1
        for l in range(1,N+1):
            for C in range(N+1):
                for cat,o in (('se',0),('oo',2)):
                    for q in range(3):
                        for kind in ('same','cross','special'):
                            for low_a1 in ([False] if kind=='same' else [False,True]):
                                ds=radical_full_distribution(N,l,cat,C,q,kind,N,low_a1)
                                assert ds==tuple(counts[l,cat,C,q,j,kind,low_a1] for j in range(len(ds))),(N,l,cat,C,q,kind,low_a1,ds,counts)
                                assert sum(v for (ll,ca,cc,qq,j,ki,ff),v in counts.items() if (ll,ca,cc,qq,ki,ff)==(l,cat,C,q,kind,low_a1))==sum(ds)
                                base=low_a1_distribution(N,l,cat,C,kind,N) if low_a1 else distribution(N,l,o,cat,C,q,kind,N)
                                assert all(v<=base[j] for j,v in enumerate(ds))
                                eligible=eligible_distribution(N,l,cat,C,q,kind,N)
                                assert all(v<=ds[j] for j,v in enumerate(eligible))
        successes=sum(v for key,v in counts.items() if key[-2]!='special' and not key[-1])
        successful+=successes
        print('N',N,'maximal-radical marked matchings',successes,'PASS',flush=True)
    print('TOTAL_LITERAL_MARKED_MATCHINGS',total,'MAXIMAL_RADICAL',successful)
