#!/usr/bin/env python3
"""Linear-size unmasked projective tower diagrams, with exact finite-field lifts."""
from complexity_agent6 import FastField, tower
from compact_agent6 import check_diagram
from odd_tower_agent6 import field_for_tower
from spectrum_agent6 import Diagram
import random,sys


def frame():
    return {'I':(1,0,0),'J':(0,1,0),'D':(1,1,0),'O':(0,0,1),'X':(1,0,1)}


def odd_diagram(F,t):
    k=len(t)-1;assert t[0]==1
    P=frame();a=['X']+[f'A{i}' for i in range(1,k+1)];b=['']+[f'B{i}' for i in range(1,k+1)]
    ay=['']+[f'ay{i}' for i in range(1,k+1)];by=['']+[f'by{i}' for i in range(1,k+1)]
    T=['']+[f'T{i}' for i in range(1,k+1)];p=['']+[f'P{i}' for i in range(1,k+1)]
    r=['']+[f'R{i}' for i in range(1,k+1)];q=['']+[f'Q{i}' for i in range(1,k+1)]
    groups=[('I','J','D'),tuple(['I','O']+a+b[1:]),tuple(['J','O']+ay[1:]+by[1:]),tuple(['J','X']+T[1:]+[q[1]])]
    for i in range(1,k+1):
        x=t[i];y=F.mul(x,x);z=F.mul(x,y);assert z^x==t[i-1]
        P.update({a[i]:(x,0,1),ay[i]:(0,x,1),T[i]:(1,x,1),b[i]:(y,0,1),by[i]:(0,y,1),p[i]:(x,y,1),r[i]:(y,z,1),q[i]:(t[i-1],z,1)})
        groups += [('D',a[i],ay[i],q[i]),('I',ay[i],T[i]),('O',T[i],p[i],r[i]),tuple(['J',a[i],p[i]]+([q[i+1]] if i<k else [])),('I',by[i],p[i]),('D',b[i],by[i]),('J',b[i],r[i]),('I',r[i],q[i])]
    G=check_diagram(F,P,groups)
    assert (len(G[0])+len(G[1]),len(G[2]))==(16*k+9,32*k+10)
    return G


def even_diagram(F,xs,aa):
    # xs[1..k] and aa[0..k-1] satisfy x_i^2+x_i=a_(i-1), a_i=a_(i-1)x_i.
    k=len(xs)-1;assert k>=2 and aa[0]==1 and aa[1]==xs[1]
    P=frame();a=['']+[f'A{i}' for i in range(1,k+1)];ay=['']+[f'ay{i}' for i in range(1,k+1)]
    T=['']+[f'T{i}' for i in range(1,k+1)];p=['']+[f'P{i}' for i in range(1,k+1)];q=['']+[f'Q{i}' for i in range(1,k+1)]
    c=['X',a[1]]+[f'C{i}' for i in range(2,k)];cy=['','']+[f'cy{i}' for i in range(2,k)]
    r=['','']+[f'R{i}' for i in range(2,k)]
    groups=[('I','J','D'),tuple(['I','O','X']+a[1:]+c[2:]),tuple(['J','O']+ay[1:]+cy[2:]),tuple(['J','X']+T[1:]+[q[1]])]
    for i in range(1,k+1):
        x=xs[i];y=F.mul(x,x);assert y^x==aa[i-1]
        P.update({a[i]:(x,0,1),ay[i]:(0,x,1),T[i]:(1,x,1),p[i]:(x,y,1),q[i]:(aa[i-1],y,1)})
        slope=['O',T[i],p[i]]+([r[i]] if 2<=i<k else [])
        vert=['J',a[i],p[i]]
        if i==1:vert += [q[2]]+([r[2]] if k>2 else [])
        groups += [('D',a[i],ay[i],q[i]),('I',ay[i],T[i]),tuple(slope),tuple(vert),('I',p[i],q[i])]
        if 2<=i<k:
            z=F.mul(x,aa[i-1]);assert z==aa[i]
            P.update({r[i]:(aa[i-1],z,1),c[i]:(z,0,1),cy[i]:(0,z,1)})
            groups += [('I',r[i],cy[i]),('D',c[i],cy[i]),tuple(['J',c[i],q[i+1]]+([r[i+1]] if i+1<k else []))]
    G=check_diagram(F,P,groups)
    assert (len(G[0])+len(G[1]),len(G[2]))==(16*k-3,32*k-14)
    return G


def check_lift(F,P,L,E,seed):
    rng=random.Random(seed);G=Diagram(F,rng);G.points=P;G.lines=L;G.edges=E;G.ps=set(P.values());G.ls=set(L.values())
    n=len(P)+len(L);e=len(E);d=G.validate()
    print(f'projective m={F.m} L={n}v/{e}e digest={d}',flush=True)
    if n>F.q:
        print('anchor degree excludes H',flush=True);return False
    for _ in range(1000):
        try:V=G.determinant_vectors()
        except AssertionError:continue
        try:
            h=G.lift(V);assert h==(1+2*n+2*e,2*n+5*e)
            print(f'ELATION PASS m={F.m} modulus={F.p:#x} H={h[0]}v/{h[1]}e',flush=True);return True
        except AssertionError:pass
    print('no witness found (not a proof)',flush=True);return False


def odd(k):
    F=field_for_tower(k);t=[0]*(k+1);t[k]=2
    for i in range(k,0,-1):t[i-1]=F.mul(F.mul(t[i],t[i]),t[i])^t[i]
    return check_lift(F,*odd_diagram(F,t),17000+k)


def even(k,m):
    # Construct tower by exact Artin--Schreier linear solve; don't depend on
    # the masked circuit topology to extract its field values.
    from complexity_agent6 import solve_as,trace
    F=FastField(m,random.Random(18000+k+m));xs=[0];aa=[1]
    for i in range(1,k+1):
        assert trace(F,aa[-1],1<<(i-1))==1
        x=solve_as(F,aa[-1]);assert x is not None
        xs.append(x)
        if i<k:aa.append(F.mul(aa[-1],x))
    return check_lift(F,*even_diagram(F,xs,aa),18000+k+m)

if __name__=='__main__':
    for k in (1,2,3,4):
        ok=odd(k)
        if k>=3:assert ok
    for k,m in ((2,4),(2,8),(2,12),(3,8),(3,16),(4,16),(5,32)):
        ok=even(k,m)
        if (k,m) in ((3,16),(4,16),(5,32)):assert ok
