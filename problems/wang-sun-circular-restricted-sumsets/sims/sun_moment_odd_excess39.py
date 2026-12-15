"""Exact odd-excess extension: only linear moment certificates at E=13."""
import argparse
from concurrent.futures import ProcessPoolExecutor
from sun_moment_excess11_39 import profiles_fast
from sun_moment_obstruction39 import moment_system

def check(ds):
    V,K,Q=moment_system(ds)
    ns=V.nullspace()
    n=len(ds)
    forced=[j for j in range(n+1) if all(v[j]==0 for v in ns)]
    assert forced,ds
    return forced[0]

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--workers',type=int,default=4)
    a=parser.parse_args()
    P,raw,c=profiles_fast(13)
    assert (len(P),raw,c)==(284,25165763,482),(len(P),raw,c)
    print('E=13 residual',len(P),'raw',raw,'compressed zero',c,flush=True)
    with ProcessPoolExecutor(max_workers=a.workers) as executor:
        for i,j in enumerate(executor.map(check,P,chunksize=1)):
            if (i+1)%50==0:
                print('linear certificates',i+1,flush=True)
    print('COMPLETE: 284 of 284 E=13 profiles excluded by linear moments',flush=True)
if __name__=='__main__':
    main()
