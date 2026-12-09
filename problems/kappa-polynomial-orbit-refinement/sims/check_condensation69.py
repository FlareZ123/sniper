"""Independent diagnostic for the weighted orbit theorem; not proof of limits."""
from fractions import Fraction as F
from itertools import permutations
from collections import Counter
from math import factorial, comb, exp

def components(p,q):
    n=len(p); unseen=set(range(n)); lens=[]
    while unseen:
        todo=[min(unseen)]; block=set(todo)
        while todo:
            x=todo.pop()
            for y in (p[x],q[x]):
                if y not in block: block.add(y); todo.append(y)
        unseen-=block; lens.append(len(block))
    return tuple(sorted(lens))

def cyc(p):
    return len(components(p,tuple(range(len(p)))))

def seq(a,b,n):
    M=[1]
    for i in range(n): M.append(M[-1]*(a+b*i))
    A=[factorial(i)*M[i] for i in range(n+1)]; T=[0]*(n+1)
    for i in range(1,n+1):
        T[i]=A[i]-sum(comb(i-1,j-1)*T[j]*A[i-j] for j in range(1,i))
    return M,A,T

def exact():
    count=0
    for a,b in [(1,1),(3,2),(1,2),(4,3)]:
        _,_,T=seq(a,b,5)
        for n in range(6):
            ps=list(permutations(range(n))); actual=Counter()
            for p in ps:
                for q in ps:
                    profile=components(p,q); c=cyc(q)
                    actual[profile]+=a**c*b**(n-c)
            for profile,got in actual.items():
                pred=F(factorial(n))
                for i,m in Counter(profile).items(): pred*=F(T[i],factorial(i))**m/factorial(m)
                assert pred==got,(a,b,n,profile,pred,got)
                count+=1
    print('Exact profiles PASS:',count)

def approx(a,b,r,k,L=22):
    # normalized positive convolution Q_l(s)=S_l(s)/v_{s-l+1}, avoiding factorial overflow.
    th=F(a,b); _,A,T=seq(a,b,r+1)
    P=[0.0]+[float(F(T[j],A[j])) for j in range(1,r+2)]
    v=[1.0]; # never form enormous factorials; use exact product ratios locally.
    def coef(i,j,h):
        # v_i v_j / v_(i+j-h) with i,j>=h
        if i>j:i,j=j,i
        out=1.0
        for x in range(1,h+1): out*=float(th+x)
        for x in range(h+1,i+1): out*=float((th+x)/(th+j+x-h))
        return out
    # S_l(s)/v_(s-l+1), exact recurrence evaluated numerically.
    prev=[0.0]+[P[s+1] for s in range(1,r+1)]
    vals=[1.0]
    falling=1.0
    for l in range(2,min(k,r,L)+1):
        cur=[0.0]*(r+1)
        for s in range(l,r+1):
            cur[s]=sum(P[i+1]*prev[s-i]*coef(i,s-i-l+2,1) for i in range(1,s-l+2))
        falling*= (k-l+1)/(l*float(th+r-l+2))
        vals.append(falling*cur[r]/P[r+1])
        prev=cur
    lam=float((th+2)/2)*k/r
    Z=sum(vals); print(f'a,b={a,b} r={r} k={k}: truncated W/(k*w_r)={Z:.8f}, e^lambda={exp(lam):.8f}, lambda={lam:.5f}, TV(first {len(vals)} mass)={sum(abs(x/Z-exp(-lam)*lam**i/factorial(i)) for i,x in enumerate(vals))/2:.6f}')

if __name__=='__main__':
    exact()
    for a,b in [(1,1),(3,2),(1,2)]:
        approx(a,b,40,20,10)
        approx(a,b,80,40,10)
