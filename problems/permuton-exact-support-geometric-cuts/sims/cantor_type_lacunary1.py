"""Exact finite regression for algebra and disjoint digit blocks, not continuum proofs."""
from fractions import Fraction as F
from itertools import product, combinations


def type_algebra():
    n = 0
    for a in map(F, ['1/10','1/4','1/3','3/8','1/2','3/4','9/10']):
        d = 1-a
        for T in (F(11,10),F(3,2),F(2),F(3),F(5),F(10),F(30)):
            h=2/(T+1); L=2/((1+a)*(T+1)-2); U=min(1,2/((1+a)*T))
            assert L>1/T and L<1/a and U>1/T
            assert (1+a)*L/(1+L)==h
            if T>=1/a:
                upper=1/(a*(T+1)-1)
                assert L<=upper and U<=upper
                assert 1/(a*(T+1-1/a))==upper
            for i in range(21):
                t=1+(T-1)*F(i,20)
                v=max(0,d-h*(T-t))
                assert 0<=v<=d
                assert (1+v/(1+a))/t>=2/((1+a)*T)
                assert min(1,(1+v/(1+a))/t)>=U
                n+=1
    return n


def greedy(ks,L):
    out=[]
    for k in sorted(ks):
        if not out or k>=out[-1]+L: out.append(k)
    return out


def finite_blocks():
    checks=0
    for B in (2,3,4):
        for K in range(2,7):
            for L in range(1,4):
                M=B**(K+L-1)
                if M>100000: continue
                for count in (1,2,K):
                    for ks in combinations(range(K),count):
                        s=greedy(ks,L)
                        assert len(s)*L>=len(ks)
                        freq={}
                        for z in range(M):
                            # theta=z/M, its exact L digits after k positions
                            ys=tuple((z*B**k*B**L//M)%B**L for k in s)
                            freq[ys]=freq.get(ys,0)+1
                        assert len(freq)==B**(L*len(s))
                        assert set(freq.values())=={M//B**(L*len(s))}
                        checks+=1
    return checks

if __name__=='__main__':
    print('exact type algebra checks:', type_algebra())
    print('joint finite digit-block checks:', finite_blocks())
