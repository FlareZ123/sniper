"""Exact integer certificate for Agent90 rank11 (40,52) peak-sensitive energy.

The analytic bridge is in im-results/peak-sensitive-energy-40-52-agent90.md.
No solver or non-standard dependency. All energy upper bounds are multiplied
by 2048; all signed-slice square sums are in units of 512.
"""
from itertools import product

def surviving_rows(K, extra, Mmax=16, block=0, collision=False):
    """Enumerate every necessary row of the independent-XOR case."""
    budget = (K+32)//4
    msum = (360-3*K//2+7)//8
    for a,b in product(range(max(0,msum-24),19),
                       range(max(0,msum-18),25)):
        if a+b < msum:
            continue
        for ap,bq in product(range(min(18,budget//b if b else 18)+1),
                             range(min(24,budget//a if a else 24)+1)):
            for ar,br in product(range(min(18,20-a+ap)+1),
                                 range(min(24,26-b+bq)+1)):
                if ap*b+a*bq+ar*br > budget:
                    continue
                DA = 40+2*(-ap-a+ar)-4
                DB = 52+2*(-b-bq+br)-4
                if min(DA,DB)<0:
                    continue
                ca = min(14,(40-2*a-2)//4*4+2)
                cb = min(14,(52-2*b-2)//4*4+2)
                ma,mb = ca*ca-4,cb*cb-4
                if (not ma and DA) or (not mb and DB):
                    continue
                if ma and mb and DA*mb+DB*ma>ma*mb:
                    continue
                if (not ma and DB>mb) or (not mb and DA>ma):
                    continue
                EA3=64+(32+4*ma)*DA+16*DB
                EB3=64+(32+4*mb)*DB+16*DA
                erbase=(16+4*(DA+DB)-K)//2
                for ep,eq in product(range(0,K//2+1,2),repeat=2):
                    er=erbase+ep+eq
                    if not 0<=er<=K//2 or er%2:
                        continue
                    if collision and (ep<ap*b or eq<a*bq or er<ar*br):
                        continue
                    if 8*(a+b)<360-3*K//2+ep+eq+er:
                        continue
                    S0=K+2*(ep+eq+er)
                    S1=K+2*(-ep+eq-er)
                    S2=K+2*(ep-eq-er)
                    if min(S0,S1,S2)<0:
                        continue
                    V2=52+2*(-b+bq-br)
                    U2=40+2*(ap-a-ar)
                    n1=S1-4*V2
                    n2=S2-4*U2
                    if min(n1,n2)<0 or max(n1,n2)>512:
                        continue
                    W1=512*V2-16*n1
                    W2=512*U2-16*n2
                    if min(W1,W2)<0:
                        continue
                    c1=min(16,(52-2*b)//4*4)
                    c2=min(16,(40-2*a)//4*4)
                    if W1>c1*c1*(512-n1) or W2>c2*c2*(512-n2):
                        continue
                    EA1=16*W1+20736*n1
                    EB1=4*c1*c1*W1+9216*n1
                    EB2=16*W2+20736*n2
                    EA2=4*c2*c2*W2+9216*n2
                    EA0=800+4*S0-32+24*Mmax
                    EB0=1352+4*S0-32+24*Mmax
                    joint0=2152+8*S0-40+24*Mmax
                    ua=2048*EA0+EA1+EA2+512*EA3
                    ub=2048*EB0+EB1+EB2+512*EB3
                    uj=2048*joint0+EA1+EB1+EA2+EB2+512*(EA3+EB3)
                    if (ua>=2048*(40*(64+extra)+block)
                        and ub>=2048*(52*(64+extra)+block)
                        and uj>=2048*(92*(64+extra)+2*block)):
                        yield (a,b,ap,bq,ar,br,ep,eq,er,n1,n2,ua,ub,uj)

def profiles():
    for n5 in range(7):
        for n4 in range(9):
            for n3 in range(11):
                for n2 in range(17):
                    n1=32-5*n5-4*n4-3*n3-2*n2
                    if n1<0:
                        continue
                    t=n1+n3+n5
                    if t not in (16,20,24,28,32):
                        continue
                    K=n1+4*n2+9*n3+16*n4+25*n5
                    extra=8*(n3+n4)+24*n5
                    yield t,K,extra,(n1,n2,n3,n4,n5)

def main():
    # K<=52 independent of peak-sensitive correction.
    tests={(K,0) for K in range(32,53,4)}
    # All low-energy profiles and all t>=24 under E<=5.
    ps=list(profiles())
    tests.update((K,extra) for t,K,extra,_ in ps if K<=60 or t>=24)
    # Monotonicity in extra permits only the smallest value per energy.
    mins={K:min(h for k,h in tests if k==K) for K,_ in tests}
    assert sorted(mins.items())==[(32,0),(36,0),(40,0),(44,0),(48,0),
                                 (52,0),(56,8),(60,16),(64,32),(72,48)]
    for K,extra in sorted(mins.items()):
        n=sum(1 for _ in surviving_rows(K,extra))
        print(f"K={K} h={extra}: {n} surviving rows")
        assert n==0
    assert all(t<24 or (K in mins and extra>=mins[K])
               for t,K,extra,_ in ps)
    print("PASS: t=24,28,32; K<=60 (for t>=16 and E<=5); "
          "K<=52 without peak-sensitive correction.")

if __name__=="__main__":
    main()
