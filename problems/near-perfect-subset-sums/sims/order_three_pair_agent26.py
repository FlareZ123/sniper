from math import comb
count=0
for r in range(3,48):
    for u in range(2,r//3+1):
        m=2*r+u
        N=comb(m,r)
        if N%3: continue
        Q=N//3-comb(m-2,r-1)
        t=(N//3)&-(N//3)
        assert Q>t*comb(m-2,u-2),(m,r)
        count+=1
assert count==250
assert 3**8>70*53
print("PASS",count)
