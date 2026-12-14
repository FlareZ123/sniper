"""Exact cycle exclusion: strict centered Fourier Schur inequality."""
from fractions import Fraction as F
from collections import Counter
import sys
def gate(X,b,a,Y,g,v0):
    u=X-3;t=F(1,X+Y);w=F(1,u+a+1);v=F(1,v0+b+1);h=F(X,X+Y);eta=1/(h/w+(1-h)/v)
    G=1/(1-t-w);ci=1/(1-2*w);c=1/(1-w-v)
    L=G+X*ci+a*c
    D=(1-t-w)*(w+t-2*t*eta/(1+eta));U=(1-2*t)*t/(1+eta)+(w-t)**2
    Q=(1-t-w)*(h+(1-h)*w/(1-t));A=Q-X*U;zeta=D-U-A
    s0=zeta-2*ci/L**2;ds=1/L-A
    if s0<=0 or ds<=0:return 'margin'
    if ds>=20*s0/X**2:return 'fourier'
    return None
cnt=Counter()
for line in open(sys.argv[1]):
    if not line.strip():continue
    t=tuple(map(int,line.split()));k=gate(*t);cnt[k]+=1
    if k is None:print(*t)
print(dict(cnt),file=sys.stderr)
print('profiles=',sum(cnt.values()),'residual=',cnt[None],file=sys.stderr)
