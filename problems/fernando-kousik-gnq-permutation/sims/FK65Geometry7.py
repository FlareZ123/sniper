#!/usr/bin/env python3
"""Independent exact checks for the quartic and quintic analytic bridges.
Polynomial elimination uses symbolic GF(2) normal forms, not sampling.
"""
from itertools import product
from FK65Finite7 import mul,power,rabin,require

# Tuple exponents for (a,b,A,d,u).  GF(2) polynomials are supports.
Z=tuple([0]*5); one={Z}
a,b,A,d,u=({tuple(int(i==j) for i in range(5))} for j in range(5))
def add(*ps):
    z=set()
    for p in ps:z^=p
    return z

def m(*ps):
    z=one
    for p in ps:
        t=set()
        for x,y in product(z,p):
            v=tuple(i+j for i,j in zip(x,y))
            t.symmetric_difference_update([v])
        z=t
    return z

def sq(x):return m(x,x)

def normal(p):
    p=set(p);out=set()
    while p:
        v=p.pop();i,j,*rest=v
        if j>=2:
            t=list(v);t[1]-=2;p^=m({tuple(t)},add(b,m(A,a),u))
        elif i>=2:
            t=list(v);t[0]-=2;p^=m({tuple(t)},add(a,A))
        else:out.symmetric_difference_update([v])
    return out

def quartic():
    v=add(m(a,b),m(A,a),d)
    vp=add(m(add(a,one),add(b,a)),m(A,add(a,one)),d)
    require(normal(add(vp,v,b))==set(),'v Frobenius')
    require(normal(add(m(a,sq(add(b,a)),sq(add(b,a,one))),m(v,add(v,b),add(b,one),sq(add(b,a,one))),m(add(v,a),add(v,a,b,one),b,sq(add(b,a)))))==normal(add(m(a,add(sq(u),m(sq(A),u),m(add(A,one),sq(d)),m(A,d),sq(sq(A)))),sq(sq(A)),m(A,sq(A),u),m(A,sq(A)),m(sq(A),u),m(A,sq(d)),m(A,sq(u)),m(sq(d),u),sq(d),m(d,u))),'quartic numerator')
    E1=add(sq(u),m(sq(A),u),m(add(A,one),sq(d)),m(A,d),sq(sq(A)))
    E0=add(sq(sq(A)),m(A,sq(A),u),m(A,sq(A)),m(sq(A),u),m(A,sq(d)),m(A,sq(u)),m(sq(d),u),sq(d),m(d,u))
    C=add(sq(A),sq(d),d);U=add(m(add(sq(A),one),sq(d)),m(sq(A),d),m(A,sq(A),add(sq(A),A,one)))
    require(add(E0,m(A,E1))==add(m(C,u),U),'linear elimination')
    E=add(sq(U),m(sq(A),U,C),m(add(m(add(A,one),sq(d)),m(A,d),sq(sq(A))),sq(C)))
    def vals(P):
        return [min((v[2] for v in P if v[3]==j),default=100) for j in range(7)]
    require(vals(E)==[6,7,4,1,1,1,0],'Newton A=0')
    shifted=set()
    for _,_,i,j,_ in E:
        f=one
        for _ in range(i):f=m(f,add(A,one))
        for _ in range(j):f=m(f,add(d,one))
        shifted^=f
    require(vals(shifted)==[2,1,1,1,1,0,1],'Newton A=1,d=1')
    p=0x1100b;av=0x8c39;dv=0xc43f;uv=0xbe86
    require(rabin(p),'quartic boundary modulus')
    def evaluate(P):
        result=0
        for _,_,i,j,l in P:result^=mul(p,mul(p,power(p,av,i),power(p,dv,j)),power(p,uv,l))
        return result
    require(evaluate(E1)==evaluate(E0)==evaluate(E)==0,'boundary equations')
    require(evaluate(C)==0x2d7c and evaluate(U)==0x40c8,'boundary C,U')
    def trace_sub(x):
        t=s=0
        for _ in range(16):s^=mul(p,t,x);t^=x;x=mul(p,x,x)
        return t,s
    require(trace_sub(av)==(1,0) and trace_sub(uv)[0]==0,'trace/subtrace')
    print('PASS quartic symbolic elimination, Newton valuations and q=2^16 boundary')

# Quintic coefficient: each row state is (carry, pending).  Direct
# enumeration of local binary choices, with explicit boundary relation.
def qstep(mask,state):
    S,D,J=mask;res=[]
    def rec(r,prev,output):
        if r==4:
            if not prev:res.append(tuple(output))
            return
        carry,pending=divmod(state[r],2)
        for a in range(4 if S>>r&1 else 1):
            for b in range(2 if D>>r&1 else 1):
                s=carry+pending+prev+(a in (1,3))+b
                if s%2==J>>r&1:rec(r+1,int(a==3),output+[2*(s//2)+int(a==2)])
    rec(0,0,[]);return res

def quintic():
    init={(0,)+s:1<<i for i,s in enumerate(product(range(8),repeat=3))}
    # tag i corresponds to desired terminal state (s0,s1,s2,0)
    ends={s+(0,):i for i,s in enumerate(product(range(8),repeat=3))}
    def step(v,mask):
        out={}
        for c,tag in v.items():
            for d in qstep(mask,c):out[d]=out.get(d,0)^tag
        return {s:t for s,t in out.items() if t}
    def accept(v):return sum((v.get(s,0)>>i)&1 for s,i in ends.items())%2
    v=init
    for mask in [(5,8,13),(3,11,1),(5,12,0),(3,10,1)]:v=step(v,mask)
    vs=[v]
    for _ in range(6):vs.append(step(vs[-1],(3,12,1)))
    require(vs[2]==vs[6],'whole vector period four')
    require([accept(v) for v in vs]==[0,1,1,1,1,1,1],'acceptance parity')
    require([len(v) for v in vs]==[34,22,36,28,34,24,36],'vector cardinalities')
    # Independently recompute the binary column masks for the first 100 k.
    for k in range(5,105):
        q=2**k;s=6*q*q-5*q-1;d=q**4-2*s;j=q**3+q*q+q-5
        mask=lambda n,c:sum(((n>>(r*k+c))&1)<<r for r in range(4))
        require([(mask(s,c),mask(d,c),mask(j,c)) for c in range(k)]==[(5,8,13),(3,11,1),(5,12,0),(3,10,1)]+[(3,12,1)]*(k-4),'column formula')
    print('PASS quintic whole-vector period and all positive repeat acceptances')
if __name__=='__main__':quartic();quintic()
