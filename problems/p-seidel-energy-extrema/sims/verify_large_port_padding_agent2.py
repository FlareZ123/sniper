#!/usr/bin/env python3
"""Exact replay of the fixed-gadget large-port Seidel construction."""
import sympy as S
from random import Random

def block(n, edges):
    B = S.eye(n)
    for e in edges.split():
        i,j=map(int,e)
        B[i,j]=B[j,i]=2
    return B

def port(n, labels):
    return S.Matrix([int(i in labels) for i in range(n)])

def check_digit(B,u,v,T,d):
    K=B.inv(); one=S.ones(B.rows,1)
    assert B.det()==1 and K*B==S.eye(B.rows)
    assert (u.T*K*u)[0]==(v.T*K*v)[0]==0
    assert (u.T*K*v)[0]==-1
    assert (one.T*K*u)[0]==2 and (one.T*K*v)[0]==2*d
    assert B.rows-(one.T*K*one)[0]==T

D1=block(7,'01 02 03 12 13 14 15 23 24 25 35 46')
u1=port(7,{2,3,4,5}); v1=port(7,{0,2,3,4})
D2=block(7,'03 05 12 14 16 24 26 35 36 45 46 56')
u2=port(7,{1,2,5,6}); v2=port(7,{2,4,5,6})
check_digit(D1,u1,v1,56,1); check_digit(D2,u2,v2,16,2)
C=D1; q=v1
for _ in range(2):
    cross=2*q*u2.T
    C=C.row_join(cross).col_join(cross.T.row_join(D2))
    q=S.zeros(q.rows,1).col_join(v2)
K=C.inv(); one=S.ones(C.rows,1)
assert C.det()==1 and K*C==S.eye(C.rows)
assert (q.T*K*q)[0]==0
assert (one.T*K*q)[0]==20 and C.rows-(one.T*K*one)[0]==168
P=block(7,'01 04 14 24 25 26 34 35'); J=S.ones(7,1)
assert P.det()==1 and 7-(J.T*P.inv()*J)[0]==8
print('fixed 21-vertex gadget and +8 padding verified exactly')

t,a,f=S.symbols('t a f', positive=True); b=a+2*f
Q=S.Matrix([[4*t-1,4*t,0,0],[4*t,4*t-1,0,4],[0,0,1,4],[0,4*t,2*t,1]])
M=S.diag(2*t,2*t,t,2); W=S.Matrix([a,b,f,0]); Kq=Q.inv()
assert S.expand(Q.det())==1
assert S.expand((S.ones(1,4)*M*Kq*S.ones(4,1))[0])==-64*t**3+40*t**2-11*t+2
x=Kq*M.inv()*W
diff=-a+a*a/(2*t)-b+b*b/(2*t)+f-f*f/t
quad=S.factor((W.T*x)[0]+diff)
h=S.factor((S.ones(1,4)*M*x)[0])
assert S.expand(quad)==-2*a-f
assert S.expand(h+8*t*(a+f)-2*a-3*f)==0
assert S.expand(diff)==S.expand(-2*a-f+(a+f)**2/t)
r=S.expand(-168-4*20*h+4*20**2*quad)
assert r==S.expand((640*t-3360)*(a+f)+1520*f-168)
print('symbolic determinant, adjugate, port and correction verified')

def nt(t): return 64*t**3-40*t**2+16*t+1

def select(t0,target):
    t=t0+2; R=nt(t)-target; A=640*t-3360; D=1520
    s,rem=divmod(R+168,A)
    f=(rem+D-1)//D; a=s-f; b=s+f
    assert 0<=f<=s<t and 0<=a<=2*t and 0<=b<=2*t
    r=A*s+D*f-168
    pad=r-R
    assert 0<=pad<D and pad%8==0
    assert nt(t)-r+pad==target
    return a,b,f,pad

# Replays only; the proof gives all sufficiently large t.
rng=Random(1702); count=0; maxpad=0
for t0 in list(range(100,300))+[10**k for k in range(3,51)]:
    low=nt(t0-1)+8; high=nt(t0)
    for n in [low,high]+[low+8*rng.randrange((high-low)//8+1) for _ in range(30)]:
        a,b,f,pad=select(t0,n); count+=1; maxpad=max(maxpad,pad)
print(f'{count} exact target selections; max bounded padding {maxpad}')
