"""Independent exact forward/backward/terminal-anchored comparison."""
from anchored_orbit import anchored
from backward_orbit import backward
from check_backward import forward
from time import monotonic
import random

if __name__=='__main__':
    nF=nB=nA=nH=0;t=monotonic()
    for r in range(3,301):
        F,n,_=forward(r);sb=[];sa=[];B=backward(r,True,sb)[1];A=anchored(r,True,sa)[1]
        assert F=={h[1] for h in B}=={h[1] for h in A},r
        nF+=n;nB+=sb[0];nA+=sa[0];nH+=len(F)
    print('PASS all nonconstant trajectories m>=3, r=3..300:',nH,'hits, forward/backward/anchored nodes',nF,nB,nA,'seconds',round(monotonic()-t,3),flush=True)
    rng=random.Random(5901)
    tests=[3**10,5**8,7**6,2**18,10**6,1234567]+[rng.randint(10**4,10**6) for _ in range(50)]
    nf=na=0;tf=ta=0
    for r in tests:
        t=monotonic();F,n,_=forward(r,max(4,(3*r+1).bit_length()-1));tf+=monotonic()-t
        t=monotonic();sa=[];A=anchored(r,True,sa)[1];ta+=monotonic()-t
        assert F=={h[1] for h in A},r
        nf+=n;na+=sa[0]
    print('PASS',len(tests),'large starts, forward/anchored nodes',nf,na,'seconds',round(tf,3),round(ta,3),flush=True)
