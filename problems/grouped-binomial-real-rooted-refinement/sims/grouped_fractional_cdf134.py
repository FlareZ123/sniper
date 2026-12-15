"""Numerically propose, then certify rational fractional-CDF refinements exactly."""
import math
from fractions import Fraction
import mpmath as mp

S = 1 << 144

def integer_blocks(n,p):
    N = p*n-1
    return [sum(math.comb(N,p*k+s) for s in range(p)) for k in range(n)]

def negative_sign(nums,t):
    # Evaluate S*P(-t) times denominator**D by exact integer Horner.
    x, den = -t.numerator,t.denominator
    acc,power = nums[-1],den
    for c in reversed(nums[:-1]):
        acc=acc*x+c*power
        power*=den
    return (acc>0)-(acc<0)

def construct(n,p,q):
    N,D = p*n-1,q*n-1
    assert 2*q<p<4*q and p%q
    total=1<<N
    blocks=integer_blocks(n,p)
    with mp.workdps(max(100,int(N*0.302)+95)):
        beta=mp.mpf(p)/q
        def cdf(t):
            if t==0: return mp.mpf(0)
            if t==N+1: return mp.mpf(total)
            if t>(N+1)/2: return total-cdf(N+1-t)
            return total*mp.betainc(N+1-t,t,0,mp.mpf("0.5"),regularized=True)
        vals=[cdf(mp.mpf(p*j)/q) for j in range(D+2)]
        nums=[]
        for k,b in enumerate(blocks):
            first=[int(mp.nint((vals[j+1]-vals[j])*S)) for j in range(q*k,q*k+q-1)]
            nums.extend(first+[b*S-sum(first)])
        assert len(nums)==D+1 and all(c>0 for c in nums)
        assert [sum(nums[q*k:q*k+q]) for k in range(n)]==[b*S for b in blocks]
        theta=mp.pi/beta
        ct,st=mp.cos(theta),mp.sin(theta)
        def phase(u):
            return theta+N*mp.atan2(u*st,1+u*ct)+mp.atan2(u*st,1-u*ct)
        nodes=[]
        for k in range(1,(D+2)//2+1):
            if D%2==0 and k==(D+2)//2:
                nodes.append(Fraction(1))
                continue
            lo,hi=mp.mpf(0),mp.mpf(1)
            for _ in range(180):
                u=(lo+hi)/2
                if phase(u)<k*mp.pi: lo=u
                else: hi=u
            nodes.append(Fraction(int(mp.nint(((lo+hi)/2)**beta*S)),S))
        nodes += [1/t for t in reversed(nodes) if t!=1]
    assert len(nodes)==D+1 and all(a<b for a,b in zip(nodes,nodes[1:]))
    assert [negative_sign(nums,t) for t in nodes]==[(-1)**i for i in range(D+1)], (n,p,q)
    print(f"EXACT rational positivity, block sums, {D+1} alternating signs: n={n} p={p} q={q}",flush=True)
    return nums

def trim(a):
    while a and not a[-1]: a.pop()
    return a

def remainder(a,b):
    a=a[:]
    while a and len(a)>=len(b):
        k=len(a)-len(b)
        s=a[-1]/b[-1]
        for j,c in enumerate(b):
            a[k+j]-=s*c
        trim(a)
    return a

def neg_roots(a):
    a=list(map(Fraction,a))
    st=[a,[j*a[j] for j in range(1,len(a))]]
    while True:
        r=[-x for x in remainder(st[-2],st[-1])]
        if not r: break
        st.append(r)
    def variations(v):
        v=[x>0 for x in v if x]
        return sum(a!=b for a,b in zip(v,v[1:]))
    return variations([p[-1]*(-1)**(len(p)-1) for p in st])-variations([p[0] for p in st])

def main():
    cases=[(3,5,2),(4,7,3),(5,8,3),(3,7,2),(5,10,3),(6,11,3),
           (4,19,6),(4,23,6),(3,41,20),(3,59,20),(3,61,20),(3,79,20)]
    for case in cases: construct(*case)
    for n,p,q in [(4,9,2),(3,17,3),(3,19,2)]:
        m=p//(2*q)
        a=construct(n,p,m*q)
        b=[sum(a[j:j+m]) for j in range(0,len(a),m)]
        assert all(c>0 for c in b) and len(b)==q*n
        assert [sum(b[q*k:q*k+q]) for k in range(n)]==[c*S for c in integer_blocks(n,p)]
        assert neg_roots(b)==len(b)-1
        print(f"EXACT grouped Sturm witness: n={n} p={p} q={q} m={m}",flush=True)
    print("All fractional-CDF certificates passed.",flush=True)
if __name__=="__main__": main()
