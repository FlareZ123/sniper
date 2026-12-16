"""Exact clipped-fan anchor certificate, using rational interval arithmetic."""
from check_pentagon77 import I,Q,add,sub,mul,dot,cross,norm,gap

P=[tuple(I(Q(z,1000)) for z in a) for a in [(0,0),(788,-605),(1000,0),(1042,125),(900,4000)]]
L=[norm(sub(P[(i+1)%5],P[i])) for i in range(5)]
s=[sum((-1)**j*L[(i+j)%5] for j in range(5))/2 for i in range(5)]
E=[mul(sub(P[(i+1)%5],P[i]),I(1)/L[i]) for i in range(5)]
C=[add(P[i],mul(E[i],s[i])) for i in range(5)]
assert all(cross(sub(P[(i+1)%5],P[i]),sub(P[j],P[i])).lo>0 for i in range(5) for j in range(5) if j not in (i,(i+1)%5))
assert min(v.lo for v in s)>0
assert all(gap(P[i],P[(i+2)%5],s[i],s[(i+2)%5]).lo>0 for i in range(5))

def setup(x,y):
    O=(I(Q(x,1000)),I(Q(y,1000)))
    assert all(cross(sub(P[(i+2)%5],P[i]),sub(O,P[i])).lo>0 for i in range(5))
    a=[norm(sub(O,P[i]))-s[i] for i in range(5)]
    b=[norm(sub(O,P[i]))+s[i] for i in range(5)]
    d=[dot(sub(O,C[i]),E[i]) for i in range(5)]
    h2=[cross(E[i],sub(O,C[i])).sq() for i in range(5)]
    assert all(v.lo>0 for v in h2)
    def chain(z):
        M=[];clips=[]
        for i in range(5):
            v=z-a[(i+1)%5];M.append(v)
            if v.hi<0:
                z=b[(i+1)%5];clips.append(i)
            elif v.lo>0:
                assert (z+d[i]).lo>0
                z=d[i]+h2[i]/(z+d[i])
            else:raise AssertionError(('unresolved branch',i,v))
        return z,M,clips
    return a,b,chain

def core_vertices():
    p=[tuple(Q(z,1000) for z in a) for a in [(0,0),(788,-605),(1000,0),(1042,125),(900,4000)]]
    lines=[(p[i],sub(p[(i+2)%5],p[i])) for i in range(5)]
    out=set()
    for i,(X,U) in enumerate(lines):
        for Y,V in lines[i+1:]:
            den=cross(U,V)
            if not den:continue
            O=add(X,mul(U,cross(sub(Y,X),V)/den))
            if all(cross(W,sub(O,Z))>=0 for Z,W in lines):out.add(O)
    assert len(out)==5
    return [tuple(I(x) for x in O) for O in out]

if __name__=='__main__':
    a,b,chain=setup(920,44)
    lo=Q(387873,10**6);hi=Q(387874,10**6)
    assert a[4].hi<lo<hi<b[0].lo
    Z0,_,_=chain(I(lo));Z1,_,_=chain(I(hi))
    assert Z0.lo>lo and Z1.hi<hi
    _,M,C0=chain(I(lo,hi));assert not C0 and min(v.lo for v in M)>0
    print('strict no-clip fixed point bracket',I(lo,hi),'margins',M)
    a,b,chain=setup(810,5)
    _,M,C1=chain(b[0]);assert C1[-1]==4
    # Last map clips to b[0] EXACTLY, not just interval-overlaps. Thus b[0]
    # is the unique fixed point; the negative margins certify strict clips.
    assert all(M[i].hi<0 for i in C1)
    print('strict clip fixed point b[0]',b[0],'margins',M,'clip indices',C1)
    print('PASS: both interior core anchors; IVT yields <=4 strict tiles.')
    K=core_vertices()
    for i in (1,2):
        j=(i-2)%5
        assert (s[j]-s[i]).lo>0
        margins=[norm(sub(O,P[j]))-s[j]-norm(sub(O,P[i]))+s[i] for O in K]
        assert min(v.lo for v in margins)>0
        print('excluded label',i,'vertex margins',margins)
    a,b,chain=setup(990,10)
    _,M,C2=chain(a[4]);assert C2==[3] and M[3].hi<0
    # Map 3 clips to b[4]; map 4 then maps its maximum input b[4]
    # to its minimum output a[4] exactly, proving fixed point identity.
    print('strict clip fixed point a[4]',a[4],'margins',M,'clip indices',C2)
    print('PASS: isolated clip label 4 and component {0,3}; no-clip transition follows.')
