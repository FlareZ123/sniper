"""Exact interval certificate for a false local shortcut and a valid anchor."""
from check_pentagon77 import I,Q,add,sub,mul,dot,cross,norm,gap,tests

def pentagon(points,denom):
    P=[tuple(I(Q(z,denom)) for z in pt) for pt in points]
    L=[norm(sub(P[(i+1)%5],P[i])) for i in range(5)]
    s=[sum((-1)**j*L[(i+j)%5] for j in range(5))/2 for i in range(5)]
    assert all(cross(sub(P[(i+1)%5],P[i]),sub(P[j],P[i])).lo>0
               for i in range(5) for j in range(5) if j not in (i,(i+1)%5))
    assert min(a.lo for a in s)>0
    assert min(gap(P[i],P[(i+2)%5],s[i],s[(i+2)%5]).lo for i in range(5))>0
    return P,L,s

def crossing(P,L,i):
    A,B,C,D=[P[(i+j)%5] for j in range(4)]
    v,w=sub(C,A),sub(D,B)
    t=cross(sub(B,A),w)/cross(v,w)
    u=cross(sub(B,A),v)/cross(v,w)
    assert 0<t.lo<=t.hi<1 and 0<u.lo<=u.hi<1
    O=add(A,mul(v,t)); e=mul(sub(C,B),I(1)/L[(i+1)%5])
    x=dot(sub(O,B),e); h2=cross(sub(O,B),e).sq()
    f=norm(sub(O,A))+x-L[i]
    g=norm(sub(O,D))+L[(i+1)%5]-x-L[(i+2)%5]
    cos_eps=-dot(sub(B,O),sub(C,O))/(norm(sub(B,O))*norm(sub(C,O)))
    return f,g,f*g-h2,cos_eps

def certificate():
    P,L,s=pentagon([(91236926,43959716),(0,0),(99958996,-16016177),(206874322,0),(100211912,42264788)],10**8)
    assert (L[0]-L[1]).lo>0 and (L[2]-L[1]).lo>0
    for ids in ((0,1,3),(0,2,3)):
        T=tests([P[i] for i in ids],[s[i] for i in ids]); assert min(t.hi for t in T)<0
        print('strict local blocker',ids,T)
    f,g,det,co=crossing(P,L,0)
    assert f.lo>0 and g.lo>0 and det.hi<0
    print('failed local-shortest crossing',f,g,det,co)
    T=tests([P[i] for i in (1,3,4)],[s[i] for i in (1,3,4)])
    assert min(t.lo for t in T)>0
    print('other triangle succeeds',T)
    P,L,s=pentagon([(0,0),(788,-605),(1000,0),(1042,125),(900,4000)],1000)
    assert all((L[i]-L[2]).lo>0 for i in range(5) if i!=2)
    f,g,det,co=crossing(P,L,1)
    assert f.lo>0 and g.lo>0 and det.lo>0 and (co-I(Q(1,4))).lo>0
    print('known P2 crossing anchor',f,g,det,co)
    print('PASS: exact strict comparisons')
if __name__=='__main__':certificate()
