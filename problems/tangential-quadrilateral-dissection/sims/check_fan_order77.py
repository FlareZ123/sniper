"""Three-map clip margins and diagonal-order graph certificates for P2."""
from check_pentagon77 import I,Q,add,sub,mul,dot,cross,norm,gap,tests
from check_fan77 import P,L,s,E,C

def margins(x,y,strict=True):
    O=(I(Q(x,1000)),I(Q(y,1000)))
    assert all((cross(sub(P[(i+2)%5],P[i]),sub(O,P[i])).lo>0 if strict else
                cross(sub(P[(i+2)%5],P[i]),sub(O,P[i])).lo>=0) for i in range(5))
    a=[norm(sub(O,P[i]))-s[i] for i in range(5)]
    b=[norm(sub(O,P[i]))+s[i] for i in range(5)]
    d=[dot(sub(O,C[i]),E[i]) for i in range(5)]
    h2=[cross(E[i],sub(O,C[i])).sq() for i in range(5)]
    def step(j,z,tag):
        k=(j+1)%5
        if tag==('b',j):return a[j],('a',j)
        if tag==('a',k):return b[k],('b',k)
        diff=z-a[k]
        if diff.hi<0:return b[k],('b',k)
        assert diff.lo>0 and (z+d[j]).lo>0,('unresolved',j,z,a[k],tag)
        return d[j]+h2[j]/(z+d[j]),None
    out=[]
    for i in range(5):
        z,tag=a[i],('a',i)
        for k in (1,2,3):z,tag=step((i+k)%5,z,tag)
        out.append(a[i]-z)
    return out

def certificate():
    G=[gap(P[i],P[(i+2)%5],s[i],s[(i+2)%5]) for i in range(5)]
    assert min(g.lo for g in G)>0
    for i in range(5):
        j,k=(i+2)%5,(i+3)%5
        assert min(t.hi for t in tests([P[i],P[j],P[k]],[s[i],s[j],s[k]]))<0
    edges=[]
    for i in range(5):
        v=G[i]-G[(i-2)%5]
        assert v.lo>0 or v.hi<0
        if v.lo>0:edges.append((i,(i+2)%5))
    assert edges==[(0,2),(3,0)]
    x=margins(810,5);y=margins(990,10);z=margins(920,44)
    assert x[0].lo>0 and x[3].lo>0 and y[4].lo>0
    assert all(v.hi<0 for v in z)
    print('allowed edges',edges,'components {0,2,3},{1},{4}')
    print('strict clip anchor',x,'other component',y,'no clip anchor',z)
    print('PASS: three-map margins and diagonal-order transition')
if __name__=='__main__':certificate()
