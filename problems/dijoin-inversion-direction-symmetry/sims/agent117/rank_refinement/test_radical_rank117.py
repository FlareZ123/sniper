"""Exhaustive exact c_R=0,1,2 component census through N=6."""
from collections import Counter
from test_inactive117 import matchings
from test_marked_inactive117 import data
from test_special_inactive117 import is_special
from test_radical_zero117 import bits
from radical_rank117 import rank_distribution
from radical_zero117 import zero_distribution

def run(last=6,max_rank=2):
    total_all=0
    for N in range(1,last+1):
        counts=Counter();total=0
        for B in matchings(list(range(2*N))):
            for mark in range(N):
                total+=1;l,o,cat,C,q,J,kind=data(N,B,mark)
                if cat!='oo':continue
                base,beta=bits(N,B,mark)
                for bit in (0,1):counts[l,o,C,base+bit,J,kind,None]+=1
                if kind=='cross':
                    counts[l,o,C,base+beta,J,kind,True]+=1
                    counts[l,o,C,base+1-beta,J,kind,False]+=1
                    if is_special(N,B,mark):
                        assert beta==0
                        counts[l,o,C,base,J,'special',True]+=1
                        counts[l,o,C,base+1,J,'special',False]+=1
                        for bit in (0,1):counts[l,o,C,base+bit,J,'special',None]+=1
        for l in range(2,N+1):
            for o in range(2,l+1):
                for C in range(N+1):
                    for kind in ('same','cross','special'):
                        for a1 in ([None] if kind=='same' else [None,False,True]):
                            for cr in range(max_rank+1):
                                ds=rank_distribution(N,l,o,C,cr,kind,N,a1)
                                assert ds==tuple(counts[l,o,C,cr,j,kind,a1] for j in range(len(ds))),(N,l,o,C,cr,kind,a1,ds)
                                observed=sum(v for (ll,oo,cc,rr,j,ki,ff),v in counts.items() if (ll,oo,cc,rr,ki,ff)==(l,o,C,cr,kind,a1))
                                assert observed==sum(ds)
                                if cr==0:assert ds==zero_distribution(N,l,o,C,kind,N,a1)
        total_all+=total
        print('N',N,'objects',total,'exact ranks through',max_rank,'PASS',flush=True)
    print('TOTAL_LITERAL_MARKED_MATCHINGS',total_all)

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--last',type=int,default=6);p.add_argument('--max-rank',type=int,default=2)
    a=p.parse_args();run(a.last,a.max_rank)
