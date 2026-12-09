from fractions import Fraction as F
from itertools import combinations

def det(a,b):return a[0]*b[1]-a[1]*b[0]
def sub(a,b):return (a[0]-b[0],a[1]-b[1])

def density_and_spread(ts):
    t=[tuple(map(F,v)) for v in ts];m=len(t)
    for u in [(1,k) for k in range(1,2*m+2)]:
        if all(v==(0,0) or det(v,u)!=0 for v in t):break
    else:raise ValueError('no generic ray')
    A=F(0)
    # Check all basis denominators, not only contributing cones.
    for i,j in combinations(range(m),2):
        a,b=t[i],t[j];de=det(a,b)
        if not de:continue
        q=((b[1]-a[1])/de,(a[0]-b[0])/de)
        den=abs(de)
        for k,v in enumerate(t):
            if k not in (i,j):den*=1-q[0]*v[0]-q[1]*v[1]
        if den==0:raise ValueError('affine triple degeneracy')
        if det(u,b)*de>0 and det(a,u)*de>0:A+=1/den
    D=sum(abs(det(sub(t[j],t[i]),sub(t[k],t[i]))) for i,j,k in combinations(range(m),3))
    return A,D,A*D/(m-2)
if __name__=='__main__':
    v=[(1000,0),(0,1000),(-77,-29),(-30,17),(13,9),(46,47)]
    A,D,r=density_and_spread(v+[(-a,-b) for a,b in v])
    print('A=',A,'D=',D,'relative ratio=',r,'float=',float(r),'gap=',float(r-1))
    assert r>1
