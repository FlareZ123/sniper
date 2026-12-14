"""Exact rational certificate for the physical-high potential. Python 3 stdlib only."""
from fractions import Fraction as F

X = [0,1000,1089,1185,1290,1405,1529,1665,1812,1973,2148,2338,2545,2771,3016,3284,3575,3892,4237,4612,5021,5466,5950,6478,7052,7677,8357,9098,9905,10783,11738,12779,13911,15144,16487,17948,19539,21271,23156,25209,27443,29876,32524,35406,38545,41961,45680,49729,54137,58936,64160,69847,76038,82777,90114,98102,106797,116263,126568,137787,150000,1000000]
Y = [50000,50000,43647,40679,40055,39462,38836,38174,37475,36740,35969,35161,34318,33440,32529,31587,30616,29618,28596,27555,26496,25426,24347,23264,22181,21104,20035,18981,17945,16930,15941,14979,14049,13153,12291,11466,10679,9930,9219,8546,7911,7312,6749,6221,5726,5263,4831,4427,4051,3700,3373,3068,2785,2515,2230,1965,1722,1503,1312,1146,1000,1000]
a,c,lam,t,b=F(3,20),F(9,5),F(15,2),F(1,65),F(293,1000)


def exp_lo(z,m):
    p=total=F(1)
    for i in range(1,m+1):
        p*=z/i
        total+=p
    return total


def exp_hi(z,m):
    assert 0<=z<m+2
    p=F(1)
    for i in range(1,m+2):
        p*=z/i
    return exp_lo(z,m)+p/(1-z/(m+2))


def ceil_grid(x,D=10**12):
    return -((-x.numerator*D)//x.denominator)


def check():
    xx=[F(x,10**6) for x in X]; rr=[F(y,1000) for y in Y]
    assert len(xx)==len(rr) and xx[0]==0 and xx[-2:]==[a,1]
    assert rr[-2:]==[1,1] and rr[0]==50 and a<F(1,4)
    for u,v,r,s in zip(xx,xx[1:],rr,rr[1:]):
        assert u<v and r>=s>=1
        # For a linear r on [u,v], -x(log r)' increases with x.
        assert v*(r-s)<=c*(v-u)*s
    # Refine each affine interval four times; use more tail cells for x.
    grid=[]; vals=[]
    for u,v,r,s in zip(xx[:-2],xx[1:-1],rr[:-2],rr[1:-1]):
        for k in range(4):
            grid.append(u+(v-u)*k/4);vals.append(r+(s-r)*k/4)
    for i in range(15):
        grid.append(a+F(i,100));vals.append(F(1))
    for i in range(15):
        grid.append(F(3,10)+F(7*i,150));vals.append(F(1))
    grid.append(F(1));vals.append(F(1))
    assert all(u<v for u,v in zip(grid,grid[1:]))
    I=[(v-u)*(r+s)/2 for u,v,r,s in zip(grid,grid[1:],vals,vals[1:])]
    J=[(v-u)*(r*r+r*s+s*s)/3 for u,v,r,s in zip(grid,grid[1:],vals,vals[1:])]
    A=F(0); max_cell=F(0); worst=None; D=10**12
    for i,(u,v) in enumerate(zip(grid,grid[1:])):
        A+=I[i]
        # For x in [u,v], y in a later cell [w,z], use min(z,a(1+v)).
        total=0
        for k in range(i,len(J)):
            z=min(grid[k+1],a*(1+v))
            d=c*min(z,2*max(F(0),z-u))
            total+=ceil_grid(J[k]*exp_hi(d,6),D)
        bound=t*A+F(total,D)/(vals[i+1]*exp_lo(lam*u/(1-u),20))
        assert bound<b,(i,u,v,bound)
        if bound>max_cell:max_cell,worst=bound,i
    # Log bounds, all rational Taylor comparisons.
    assert exp_hi(F(1227,1000),24)*b<1
    assert exp_lo(F(694,1000),24)>2
    assert exp_lo(F(418,100),24)>65
    L=30;M=60
    mass=sum((L-2*r+1)*(F(1,r)-F(1,2*M)) for r in range(1,L//2+1))
    assert exp_hi(F(426,100),24)<mass
    # At n=256, 0.033*n > 4.26+0.5*log n; then both sides /n decrease.
    assert F(33,1000)*256>F(426,100)+4*F(694,1000)
    print('PASS',len(I),'cells; max certified upper bound',float(max_cell),'at',worst)
    print('PASS log and block-mass bounds; L=30, n>=256')

if __name__=='__main__':check()
