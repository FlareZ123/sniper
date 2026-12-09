"""Independent Q6.5 quartic symbolic and quintic coefficient checks.
Requires SymPy for the exact F2 Groebner remainders only.
"""
from q65_independent_fields_agent10 import irreducible, mul, power
from itertools import product
from collections import defaultdict
import sympy as sp

def quartic():
    a,b,A,d,u=sp.symbols('a b A d u')
    G=sp.groebner([a*a+a+A,b*b+b+A*a+u], b,a,A,d,u,modulus=2)
    v=a*b+A*a+d
    N=v*(v+b)*(b+1)*(b+a+1)**2+(v+a)*(v+a+b+1)*b*(b+a)**2+a*(b+a)**2*(b+a+1)**2
    E1=u*u+A*A*u+(A+1)*d*d+A*d+A**4
    E0=A**4+A**3*u+A**3+A*A*u+A*d*d+A*u*u+d*d*u+d*d+d*u
    C=A*A+d*d+d
    U=(A*A+1)*d*d+A*A*d+A**3*(A*A+A+1)
    E=U*U+A*A*U*C+((A+1)*d*d+A*d+A**4)*C*C
    assert G.reduce(sp.expand(N+a*E1+E0))[1]==0
    assert G.reduce(sp.expand(E0+A*E1+C*u+U))[1]==0
    def valuations(P):
        P=sp.Poly(P,d,A,modulus=2)
        return [min(i for ((j,i),c) in P.terms() if j==n) for n in range(7)]
    assert valuations(E)==[6,7,4,1,1,1,0]
    assert valuations(E.subs({A:A+1,d:d+1}, simultaneous=True))==[2,1,1,1,1,0,1]
    assert sp.Poly(E,d).degree()==6
    assert sp.Poly(sp.Poly(E,d).nth(6)+A+1,A,modulus=2).is_zero
    assert sp.Poly(sp.Poly(E,d).nth(5)+A,A,modulus=2).is_zero
    print('quartic elimination and Newton valuations PASS')
    p=0x1100b;aa=0x8c39;dd=0xc43f;uu=0xbe86
    assert irreducible(p)
    m=lambda x,y:mul(x,y,p)
    z=lambda x,n:power(x,n,p)
    co=z(aa,2)^z(dd,2)^dd
    Uval=m(z(aa,2)^1,z(dd,2))^m(z(aa,2),dd)^m(z(aa,3),z(aa,2)^aa^1)
    assert (co,Uval)==(0x2d7c,0x40c8) and m(co,uu)==Uval
    e1=z(uu,2)^m(z(aa,2),uu)^m(aa^1,z(dd,2))^m(aa,dd)^z(aa,4)
    e0=z(aa,4)^m(z(aa,3),uu)^z(aa,3)^m(z(aa,2),uu)^m(aa,z(dd,2))^m(aa,z(uu,2))^m(z(dd,2),uu)^z(dd,2)^m(dd,uu)
    assert e1==e0==0
    def tr_subtr(x):
        t=s=0
        for i in range(16):s^=m(t,x);t^=x;x=m(x,x)
        return t,s
    assert tr_subtr(aa)==(1,0) and tr_subtr(uu)[0]==0
    print('quartic q=2^16 boundary PASS')

def quintic():
    def trans(state,S,D,J):
        def visit(r,prev,ns):
            if r==4:
                if prev==0:yield tuple(ns)
                return
            carry,pending=divmod(state[r],2)
            for choice in range(4 if S>>r&1 else 1):
                for bit in range(2 if D>>r&1 else 1):
                    value=carry+pending+prev+int(choice in (1,3))+bit
                    if value%2!=(J>>r&1):continue
                    new=2*(value//2)+int(choice==2)
                    assert new<8
                    yield from visit(r+1,int(choice==3),ns+[new])
        yield from visit(0,0,[])
    def apply(state,typ):
        out=defaultdict(int)
        for s,tag in state.items():
            for t in trans(s,*typ):out[t]^=tag
        return {s:t for s,t in out.items() if t}
    tags={s:i for i,s in enumerate(product(range(8),repeat=3))}
    states={(0,)+s:1<<i for s,i in tags.items()}
    for mask in ((5,8,13),(3,11,1),(5,12,0),(3,10,1)):states=apply(states,mask)
    def accept(st):
        return sum((tag>>tags[s[:3]])&1 for s,tag in st.items() if s[3]==0)%2
    vec=[];acc=[]
    for i in range(7):
        vec.append(states);acc.append(accept(states));states=apply(states,(3,12,1))
    assert vec[2]==vec[6]
    assert acc==[0,1,1,1,1,1,1]
    print('quintic full-vector period PASS', [len(v) for v in vec],acc)
    for k in range(5,25):
        q=1<<k;s=(q-1)*(6*q+1);d=q**4-2*s;j=q**3+q*q+q-5
        cols=[]
        for c in range(k):
            cols.append(tuple(sum(((x>>(r*k+c))&1)<<r for r in range(4)) for x in (s,d,j)))
        assert cols==[(5,8,13),(3,11,1),(5,12,0),(3,10,1)]+[(3,12,1)]*(k-4)

if __name__=='__main__':quartic();quintic()
