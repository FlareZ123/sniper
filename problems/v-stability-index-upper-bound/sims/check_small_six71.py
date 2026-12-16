#!/usr/bin/env python3
"""All-parameter certificate: smaller persistent defect for the six-row family.
Substitute j=29*h+r for each r=0,...,28. All margins are affine in h.
"""
from dataclasses import dataclass
@dataclass(frozen=True)
class A:
    a:int=0
    b:int=0
    def __add__(self,x):
        x=lift(x);return A(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return A(-self.a,-self.b)
    def __sub__(self,x):return self+(-lift(x))
    def __rsub__(self,x):return lift(x)+(-self)
    def __mul__(self,n):return A(self.a*n,self.b*n)
    __rmul__=__mul__
    def at(self,h):return self.a*h+self.b

def lift(x):return x if isinstance(x,A) else A(0,x)
def ce(n,d):return -((-n)//d)
checks=0
def check(r0):
    global checks
    h0=ce(125-r0,29);j=A(29,r0);D=A(4,ce(4*r0+8,29));m=80*j+7;d=2*m
    E=45*j+29*D+12;k=240*j-D+20
    r=[32*D-1,40*j+3-2*D,lift(19),d-1,85*j-D,m-2]
    q=[2*m-D-32,lift(2),m-6,lift(0),lift(4),lift(29)]
    def ge(x):
        global checks
        x=lift(x);assert x.a>=0 and x.at(h0)>=0,(r0,x,h0);checks+=1
    def eq(x,y):
        global checks
        assert lift(x)==lift(y),(r0,x,y);checks+=1
    def ca(n,den):
        c=ce(n.at(h0),den.at(h0));ge(n-(c-1)*den-1);ge(c*den-n);return c
    def fa(n,den):
        c=n.at(h0)//den.at(h0);ge(n-c*den);ge((c+1)*den-n-1);return c
    ge(29*D-4*j-8);ge(4*j+36-29*D)
    ge(D-18);ge(5*j-D);ge(E-(49*j+20));ge(49*j+48-E)
    eq(sum(q)+2,k);eq(sum(r)-2*d+1,E);ge(3*m-2-k-1)
    for i in range(6):ge(r[i]);ge(d-1-r[i]);ge(q[i])
    W=[(2*m-D,m-1),(m+20*j+2-D,64*j+4),(lift(0),m-2),
       (m-D+1,lift(0)),(5*j+1-D,m-1),(lift(0),m-1)]
    P=[(lift(0),0,0,0,0,0),(60*j-7,1,16*j+1,0,1,11),
       (q[0],2,1,0,1,29),(80*j-10,1,m-6,1,4,15),
       (155*j-18,2,0,0,1,28),(q[0],2,0,0,1,29)]
    L=[(-1,40*j+3,9,1,5*j,29*D-1),
       (7,-1,3,32*j+5,17*j+5,29*D-4*j-8),
       (32*D-1,40*j+3-2*D,-1,3,5*j+7-D,0),
       (31,40*j+1,19,-1,5*j-8,29*D-31),
       (17,30*j+1,9,1,-1,15*j+29*D-16),
       (32*D-1,40*j+3-2*D,9,1,5*j-D,-1)]
    for l,((s,t),p,w) in enumerate(zip(W,P,L)):
        ge(s);ge(t)
        for z in p:ge(z)
        eq(s+t+sum(p),k)
        coeff=[q[0]-s-p[0],q[1]-p[1],q[2]-t-p[2],q[3]-p[3],q[4]-p[4],q[5]-p[5]]
        rem=[r[0]+32*s,r[1]-2*s,r[2]+10*t,r[3]-2*t,r[4]-s-7*t,r[5]-29*s-t]
        for i,(a,b,z) in enumerate(zip(coeff,rem,w)):
            assert a.a==0,(r0,l,i,a);eq(a.b*d+b,z)
            if i==l:eq(z,-1)
            else:ge(z)
        eq(sum(w),E-1)
    # Row 1 caps s by 2m-D-1 ordinarily; adding row-2 pure factors leaves it unchanged.
    smax=2*m-D-1
    a=smax+1-q[0];assert a.a==0
    eq(a.b*d-32*(smax+1)-r[0],1)
    # Row 4 caps t by m-1. Thus only h=0,1 needed.
    S=[lift(0)]+[5*i*j+ce(7*i+1,16)-D for i in range(1,17)]
    T=[lift(0)]+[16*l*j+ce(7*l-9,5) for l in range(1,6)]
    eq(S[4],20*j+2-D);eq(S[16],m-D+1);eq(T[5],m-1)
    ge(S[16]-(m-D-1)-1)
    for pts,K,B in [(S,16,16*D-1),(T,5,lift(9))]:
        for i,s in enumerate(pts):
            ge(s);ge(m-1-s)
            if i:ge(s-pts[i-1]-1)
            assert fa(K*s+B,m)==i
            if i:ge(i*m-(K*(s-1)+B)-1)
        assert fa(K*(m-1)+B,m)==len(pts)-1
    bad=[];tables=[]
    for hi in range(2):
        tab=[]
        for i,s0 in enumerate(S):
            row=[]
            for l,t in enumerate(T):
                s=s0+hi*m
                c5=ca(s+7*t-r[4],d);c6=ca(29*s+t-r[5],d)
                gain=i-int(i>=4)+l+15*hi-c5-c6
                row.append(gain)
                if gain>1:bad.append((hi,i,l,gain))
            tab.append(row)
        tables.append(tab)
    assert bad==[(1,16,5,2)],(r0,bad)
    return tables
T0=check(0)
for r0 in range(1,29):assert check(r0)==T0
for a,b in zip(*T0):print(' '.join(map(str,a)),'  ',' '.join(map(str,b)))
print('all residue classes passed; exact affine comparisons/identities:',checks)
