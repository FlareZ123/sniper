"""Exact standard-library certificate for covariance lifts of two-value permutation orbits.
Agent44, 2026-12-06. No optimization or floating-point dependencies.
"""
from fractions import Fraction as F

PTS = {7:[[-144,-187,-54,-54,72,72,72,79],[-1016,-571,-571,-571,390,425,425,473],[-66328,-1099702,-176626,-176626,-145847,-61931,830366,830366],[-73456,-89524,-12370,-12370,-12370,37939,43742,44953],[-1588952,-683574,-565330,-565330,-565330,762983,762983,853598],[-344,-1316,-293,-244,-244,637,637,823],[-69992,-889354,-297770,-290847,-290847,589606,589606,589606],[0,-1,-1,0,0,0,1,1]],8:[[-139142,-210293,-36899,-36899,-36899,78697,78697,80277,83319],[-244646,-286490,-75035,-75035,-75035,126426,127022,127022,131125],[-207496,-1310113,-228367,-228367,-225843,-225843,739511,739511,739511],[-23416,-69667,-6759,-6759,-6427,-5497,31703,31703,31703],[-2,-1,-1,-1,-1,1,1,1,1],[0,-1,-1,0,0,0,0,1,1],[-60550,-43447,-43447,-43447,25343,25807,25807,25807,27577],[-158,-3861,-3861,-709,-631,-631,3231,3231,3231]]}
OVERLAPS={(6,3):(0,F(3,5),F(3,10),F(1,10)),
          (7,3):(0,F(6,7),0,F(1,7)),
          (8,3):(F(5,56),F(45,56),0,F(3,28)),
          (8,4):(0,F(4,21),F(5,7),0,F(2,21))}

def power_basis(p):
    z,*y=p
    t=sum(x*x for x in y); p3=sum(x**3 for x in y)
    p4=sum(x**4 for x in y); p5=sum(x**5 for x in y); p6=sum(x**6 for x in y)
    return [z**6,z**4*t,z**3*p3,z*z*t*t,z*z*p4,z*t*p3,z*p5,t**3,t*p4,p3**2,p6]

def derivative_basis(p):
    z,*y=p; n=len(y); d=n-1
    t=sum(x*x for x in y); p3=sum(x**3 for x in y); p4=sum(x**4 for x in y)
    A=z**4; B=z*z*t; G=z*p3; T=t*t; U=p4
    Dz=[30*A,12*B,6*G,2*T,2*U,0,0,0,0,0,0]
    Dh=[0,2*d*A,0,4*(d+2)*B,F(12*d,n)*B,(2*d+12)*G,F(20*d,n)*G,
        6*(d+4)*T,(2*d+16)*U+F(12*d,n)*T,18*(U-F(T,n)),F(30*d,n)*U]
    return Dz,Dh

def solve_exact(columns,target):
    m=len(columns); mat=[[F(c[i]) for c in columns]+[F(b)] for i,b in enumerate(target)]
    for j in range(m):
        pivot=next(i for i in range(j,len(mat)) if mat[i][j])
        mat[j],mat[pivot]=mat[pivot],mat[j]
        v=mat[j][j]; mat[j]=[x/v for x in mat[j]]
        for i in range(len(mat)):
            if i!=j:
                v=mat[i][j]
                mat[i]=[x-v*y for x,y in zip(mat[i],mat[j])]
    assert all(not x for row in mat[m:] for x in row)
    w=[mat[i][-1] for i in range(m)]
    assert all(x>0 for x in w)
    assert [sum(wj*c[i] for wj,c in zip(w,columns)) for i in range(len(target))]==target
    return w

def verify(n):
    v=(4,n-2,n-2,*([-2]*(n-2))); z,*y=v; d=n-1
    t=sum(x*x for x in y); beta=F(d*z*z,t)
    a=(n-4)*t; b=-3*(n-4)*z*z; c=2*z**3
    for p in [v,*PTS[n]]:
        q,*x=p
        assert len(x)==n and sum(x)==0 and any(p)
        assert a*q**3+b*q*sum(y*y for y in x)+c*sum(y**3 for y in x)==0
    Dz,Dh=derivative_basis(v)
    target=[beta*x+y for x,y in zip(Dz,Dh)]
    columns=[power_basis(p) for p in PTS[n]]
    weights=solve_exact(columns,target)
    print(f"n={n}: beta={beta}; {len(weights)} strictly positive rational weights; 11 exact identities PASS")
    return v,beta,weights,target

if __name__=='__main__':
    for (n,k),w in OVERLAPS.items():
        assert len(w)==k+1 and all(x>=0 for x in w) and w[-1]>=F(1,16)
        assert sum(w)==1 and sum(j*x for j,x in enumerate(w))==F(k*k,n)
        assert sum(j*(j-1)*x for j,x in enumerate(w))==F(k*k*(k-1)**2,n*(n-1))
        print(f"n={n},k={k}: overlap covariance and diagonal mass PASS")
    for n,alpha in ((7,F(1,225)),(8,F(1,6000))):
        v,beta,weights,target=verify(n)
        d=n-1; t=sum(y*y for y in v[1:])
        reserved=[x-30*alpha*F(d,t)*y for x,y in zip(target,power_basis(v))]
        solve_exact([power_basis(p) for p in PTS[n]],reserved)
        print(f"n={n}: positive reserve {alpha}; 11 additional exact identities PASS")
