"""Closed-core edge certificate via the diagonal exclusion theorem."""
from check_pentagon77 import I,Q,add,sub,mul,cross,dot,norm,gap
from check_fan_order77 import P,L,s,E,C,margins

def intersect(a,b,c,d):
    p=[tuple(x.lo for x in v) for v in P]
    u=sub(p[b],p[a]);v=sub(p[d],p[c]);den=cross(u,v)
    assert den!=0
    return add(p[a],mul(u,cross(sub(p[c],p[a]),v)/den))

def certificate():
    G=[gap(P[i],P[(i+2)%5],s[i],s[(i+2)%5]) for i in range(5)]
    for i in range(5):
        a,c,d,e=i,(i+2)%5,(i+3)%5,(i+4)%5
        u=mul(sub(P[c],P[a]),I(1)/norm(sub(P[c],P[a])))
        M=add(P[a],mul(u,s[a]+G[i]));Q0=C[d];w=sub(u,E[d])
        assert (cross(sub(Q0,M),w).sq()-G[i].sq()*dot(w,w)).lo>0
    X=intersect(1,3,0,2);Y=intersect(1,3,2,4)
    p=[tuple(x.lo for x in v) for v in P]
    for O in (X,Y):
        assert all(cross(sub(p[(i+2)%5],p[i]),sub(O,p[i]))>=0 for i in range(5))
        assert cross(sub(p[3],p[1]),sub(O,p[1]))==0
    A=add(X,mul(sub(Y,X),Q(1,10)));B=add(X,mul(sub(Y,X),Q(1,5)))
    a=margins(A[0]*1000,A[1]*1000,strict=False)
    b=margins(B[0]*1000,B[1]*1000,strict=False)
    assert a[0].lo>0 and b[4].lo>0
    assert all(a[i].hi<0 for i in (1,2,4))
    assert all(b[i].hi<0 for i in (0,1,2,3))
    print('rational core edge endpoints',X,Y)
    print('witness A',A,a,'witness B',B,b)
    for t0,t1,positive_first in [(Q(1148,10000),Q(1149,10000),True),
                                 (Q(1150,10000),Q(1151,10000),False)]:
        U=add(X,mul(sub(Y,X),t0));V=add(X,mul(sub(Y,X),t1))
        c=margins(U[0]*1000,U[1]*1000,strict=False)
        d=margins(V[0]*1000,V[1]*1000,strict=False)
        if positive_first:assert max(v.lo for v in c)>0 and max(v.hi for v in d)<0
        else:assert max(v.hi for v in c)<0 and max(v.lo for v in d)>0
        print('H sign bracket',t0,t1,[float(max(v.lo for v in c)),float(max(v.hi for v in c))],
              [float(max(v.lo for v in d)),float(max(v.hi for v in d))])
    print('PASS: two distinct closed-core diagonal-edge roots give strict four-piece dissections.')
if __name__=='__main__':certificate()
