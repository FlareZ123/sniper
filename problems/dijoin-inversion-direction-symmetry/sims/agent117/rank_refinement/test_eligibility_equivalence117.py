"""Literal sufficiency check in the compatible low-rank orientation."""
from itertools import permutations
from test_odd_eligible117 import eligible
from common_kernel_probe117 import parameters,common_components
from test_compatible_orientation117 import favored,maximal_radical

def normalized_matching(pi,mask):
    N=len(pi)
    starts=[2*i+((mask>>i)&1) for i in pi]
    B=[(starts[i]^1,starts[(i+1)%N]) for i in range(N)]
    A=[(2*i+1,2*((i+1)%N)) for i in range(N)]
    relabel={}
    for label,i in enumerate([N-1]+list(range(N-1))):
        for u in A[i]:relabel[u]=2*label+((u//2)%2)
    mapped=[(relabel[u],relabel[v]) for u,v in B]
    return mapped

def matching_eligible(pi,mask):
    N=len(pi)
    return eligible(N,normalized_matching(pi,mask),N-1)

if __name__=='__main__':
    total=extensions=0
    for N in (2,4,6):
        count=ext=0
        for pi in permutations(range(N)):
            for mask in range(1<<N):
                d,r,a,s,l,o,cat,C=parameters(pi,mask)
                if not (((o==0 and cat=='se') or (o==2 and cat=='oo')) and d==N-l):continue
                count+=1
                maximal=maximal_radical(N,normalized_matching(pi,mask),N-1)
                assert maximal==(r==N-d),(pi,mask,d,r,a,l,o,cat,C,maximal)
                if pi[0]%2!=pi[-1]%2:
                    fav=favored(N,normalized_matching(pi,mask),N-1)
                    assert fav==(a==N//2-C//2+1)
                free,*_=common_components(pi,mask)
                yes=matching_eligible(pi,mask)
                assert yes==(s>free),(pi,mask,d,r,a,s,l,o,cat,C,free,yes)
                if yes:
                    ext+=1
                    assert r==N-d
                    if pi[0]%2!=pi[-1]%2:
                        assert pi[0]%2==0 and pi[-1]%2==1
                        assert a==N//2-C//2+1
        total+=count;extensions+=ext
        print('N',N,'compatible low orders',count,'extensions',ext,'PASS',flush=True)
    print('TOTAL_COMPATIBLE_LOW',total,'EXTENSIONS',extensions)
