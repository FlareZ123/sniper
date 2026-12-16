# exact interval proof of representable coprime obstruction, all t >= 10000
from collections import Counter
S=1_000_000
import sys
T=int(sys.argv[1]) if len(sys.argv)>1 else 10000
H=(S+T-1)//T
W=5*S+9*H+(3*H*H+S-1)//S
A=(W*S+2*S-H-1)//(2*S-H)
B=W-2*(S-H)
R=(B+1)//2
class I:
    __slots__=('l','u')
    def __init__(self,l,u=None): self.l=l; self.u=l if u is None else u
    def __add__(a,b):
        if isinstance(b,int): b=I(b*S)
        return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a): return I(-a.u,-a.l)
    def __sub__(a,b): return a+-b
    def __rsub__(a,b): return -a+b
    def __mul__(a,b):
        if isinstance(b,int): return I(min(a.l*b,a.u*b),max(a.l*b,a.u*b))
        z=(a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u)
        return I(min(z)//S,-(-max(z)//S))
    __rmul__=__mul__
    def __repr__(a): return f'[{a.l/S},{a.u/S}]'

def impossible(box):
    a,b,r,x,d=box; y=x+d
    w=a*x+b*y
    # all these are necessary, with outward relaxation of h
    tests=[b-a, a-r, a-y, r-x, d+r-2, I(W)-w,
           w-a*I(S-H)-b*r, I(W)-a*I(S-H)-b*r]
    if any(v.u<0 for v in tests): return 'basic'
    # P=floor(r/d), Q=floor((a-1-r)/d)
    # r>=2d => P>=2 => a>=1+2d; r>=d => P>=1
    if (r-2*d).l>=0 and (a-1-2*d).u<0: return 'P2'
    if (r-d).l>=0 and (a-1-d).u<0: return 'P1'
    # if d<1 then Q>=1 and a>=r+d
    if d.u<S and (a-r-d).u<0: return 'Q1'
    # if u>=d then translate zero edge twice => a>=u+2d
    if (x-d).l>=0 and (a-x-2*d).u<0: return 'translate'
    def two(U,V):
        return all(z.l>=0 for z in [V-U-2*r+2-I(2*H),2-V+U,2*r-V])
    def three(U,V):
        z=U-V
        return all(i.l>=0 for i in [5-I(2*H)-3*r,2*r+1-I(H)-U,3-I(2*H)-V,z-2*r+3-I(2*H),3-r-I(H)-z])
    for U,V in [(x,y),(x-d,y+d),(x-d+b,y+d-a)]:
        if two(U,V) or two(V,U): return 'two'
    for U,V in [(2*x+b,2*y-a),(2*x,2*y),(2*x-b,2*y+a),(2*x-d+b,2*y+d-a)]:
        if three(U,V) or three(V,U): return 'three'
    # Q=0 => S (critical neighbours) subset [0,d-1], d>=t. min neighbour <=d-t.
    if (d-a+r).l>0:
        if d.u<S: return 'Q0'
        U,V=2*x-d+b,2*y+d-a
        if all(z.l>=0 for z in [r+V-U-2*d+2,2-I(2*H)-r-d+1-V+U,2*r-U]): return 'Q0-three'
    return None

def main():
    initial=[I(2*S,A), I(2*S,B), I(S,R), I(0,R), I(2*S-R,A)]
    stack=[initial]; counts=Counter(); n=0; maxdepth=0
    while stack:
        box=stack.pop();n+=1
        why=impossible(box)
        if why: counts[why]+=1;continue
        j=max(range(5),key=lambda j:box[j].u-box[j].l)
        lo,hi=box[j].l,box[j].u
        if hi-lo<=1:
            print('UNRESOLVED',box,n,counts);return False
        mid=(lo+hi)//2
        for l,u in [(lo,mid),(mid,hi)]:
            child=box.copy();child[j]=I(l,u);stack.append(child)
        if n%100000==0:print(n,len(stack),counts,flush=True)
    print('PASS',T,n,counts);return True
if __name__=='__main__': assert main()
