"""Exact variance-refined generic-tail certificates for r=8 and r=9."""
from fractions import Fraction as F
from functools import lru_cache
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations
from math import comb, factorial
from pathlib import Path

source=Path(__file__).with_name("ordinarization-component-tail85.py")
spec=spec_from_file_location("component_tail85",source)
assert spec is not None and spec.loader is not None
component=module_from_spec(spec); spec.loader.exec_module(component)

def binom_derivative(x,k,q):
    if k<q or k<0: return F(0)
    z=F(0)
    for omitted in combinations(range(k),q):
        omitted=set(omitted); p=F(1)
        for j in range(k):
            if j not in omitted: p*=x-j
        z+=p
    return z*factorial(q)/factorial(k)

def H_derivative(r,x,q):
    z=binom_derivative(x,r-1,q)
    for c in range(1,r//2+1):
        for e in range(c,r-c+1):
            z-=component.B(c,e)*binom_derivative(x+1-e,r-c-e,q)
    return z

def H_value(r,x):
    def choose(y,k):
        if k<0:return F(0)
        z=F(1)
        for j in range(k):z*=y-j
        return z/factorial(k)
    return choose(x,r-1)-sum(component.B(c,e)*choose(x+1-e,r-c-e)
        for c in range(1,r//2+1) for e in range(c,r-c+1))

def path_poly(n,d):
    p0=[1]+[0]*d
    if n==0:return p0
    p1=[1,1]+[0]*(d-1)
    if n==1:return p1
    for _ in range(2,n+1):p0,p1=p1,[p1[i]+(p0[i-1] if i else 0) for i in range(d+1)]
    return p1

def cycle_poly(n,d):
    a=path_poly(n-1,d);b=path_poly(n-3,d)
    return [a[i]+(b[i-1] if i else 0) for i in range(d+1)]

def poly_mul(a,b,d):
    z=[0]*(d+1)
    for i,x in enumerate(a):
        for j,y in enumerate(b[:d+1-i]):z[i+j]+=x*y
    return z

def avoid_two(h,s,t,q):
    adj=[set() for _ in range(h+1)];loops=set()
    for target in (s,t):
        for u in range(max(1,target-h),target//2+1):
            v=target-u
            if u==v:loops.add(u)
            else:adj[u].add(v);adj[v].add(u)
    for v in loops:
        for w in adj[v]:adj[w].discard(v)
        adj[v].clear()
    seen=set(loops);total=[1]+[0]*q
    for start in range(1,h+1):
        if start in seen:continue
        vs=[];stack=[start];seen.add(start)
        while stack:
            v=stack.pop();vs.append(v)
            for w in adj[v]:
                if w not in seen:seen.add(w);stack.append(w)
        edges=sum(len(adj[v]) for v in vs)//2
        p=path_poly(1,q) if len(vs)==1 else (cycle_poly(len(vs),q) if edges==len(vs) else path_poly(len(vs),q))
        total=poly_mul(total,p,q)
    return total[q]

def avoid_one(h,s,q):
    m=h-s//2;loop=int(s%2==0);iso=h-2*m-loop
    return sum(comb(m,j)*2**j*comb(iso,q-j)
        for j in range(max(0,q-iso),min(m,q)+1))

@lru_cache(None)
def moments(r,h):
    q=r-1;N=comb(h,q);ss=list(range(h+1,2*h+1))
    A={s:avoid_one(h,s,q) for s in ss}
    p={s:F(N-A[s],N) for s in ss}
    mean=F(r)+sum(p.values())
    second=F(r*r)+(2*r+1)*sum(p.values())
    for i,s in enumerate(ss):
        for t in ss[i+1:]:
            both=avoid_two(h,s,t,q)
            second+=2*F(N-A[s]-A[t]+both,N)
    return mean,second-mean*mean

def refined_lower(r,g):
    assert (r*(r+3))%4==0
    maximum=comb(r+1,2);q=r-1;total=F(0)
    for h in range(q,(g-1)//2+1):
        a=g-h;mean,var=moments(r,h)
        left=a-maximum;alpha=F(maximum)-mean
        correction=var*sum((k-1)*H_derivative(r,F(left),k)*alpha**(k-2)/factorial(k)
            for k in range(2,r))
        total+=2*comb(h,q)*(H_value(r,F(a)-mean)+correction)
    return total

def verify_moments(r):
    q=r-1
    for h in range(q,min(q+8,17)):
        vals=[]
        for U in combinations(range(1,h+1),q):
            sums={u+v for i,u in enumerate(U) for v in U[i:] if u+v>h}
            vals.append(r+len(sums))
        mu=F(sum(vals),len(vals))
        var=F(sum(x*x for x in vals),len(vals))-mu*mu
        assert (mu,var)==moments(r,h),(r,h)

def main():
    newton={
      8:(21,[-424829,-52797,611,2941,976,183,20,1],137,range(131,137)),
      9:(24,[-489354,-81926,1469,13618,11131,4515,1000,111,5],177,range(168,177))
    }
    for r,(base,expected,old,window) in newton.items():
        actual=component.newton([component.H(r,base+i) for i in range(r)])
        assert actual==expected
        verify_moments(r)
        component.verify(r,old)
        domain=base+r-2
        for g in window:
            assert g//2+1-comb(r+1,2)>=domain
            gap=refined_lower(r,g)-component.U(r,g)
            assert gap>0,(r,g,gap)
            print(f"PASS r={r} g={g} exact_gap={gap.numerator}/{gap.denominator}")
    print("PASS strict monotonicity tails: r=8 for g>=131; r=9 for g>=168")

if __name__=="__main__":
    main()
