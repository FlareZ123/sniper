# Deterministic random exact tests of the finite breakpoint classification.
from random import Random

def fast_degree(C,S,u):
    n=sum(v+1 for _,v in C); best=n-1; checks=0
    for a,U in C:
        terms=[]; loops=[]; pts={0,U}
        def add(i):
            for k in (i-1,i,i+1):
                if 0<=k<=U: pts.add(k)
        for b,V in C:
            for s,W in S:
                x=s-a-b
                if x%u: continue
                q=x//u
                terms.append((V,q,W))
                for i in (q-V-1,q,q+W-V,q+W+1): add(i)
        for s,W in S:
            x=s-2*a
            if x%u: continue
            q=x//u; lo=-((-q)//2); hi=(q+W)//2
            if lo<=hi: loops.append((lo,hi));add(lo);add(hi)
        for i in pts:
            non=sum(max(0,min(V,q+W-i)-max(0,q-i)+1) for V,q,W in terms)
            self=sum(lo<=i<=hi for lo,hi in loops)
            assert self<=1
            best=min(best,n-1-non+self);checks+=1
    return best,checks

def vals(segments,u): return {a+i*u for a,V in segments for i in range(V+1)}

def main():
    rng=Random(10620261208); tested=checks=0
    for _ in range(50000):
        u=rng.randint(1,9);l,r=rng.randrange(16),rng.randrange(16);a=rng.randint(-100,100);k=rng.randint(1,25)
        R0=(-l*u,l+r+1);R1=(a,k-1)
        if a%u==0 and not (a+(k-1)*u < -(l+1)*u or a>(r+2)*u):continue
        C=([(-l*u,l-1)] if l else [])+([(2*u,r-1)] if r else [])+[R1]
        S=[(R0[0],R0[1]+1),(a,k)]
        c,s=vals(C,u),vals(S,u)
        assert len(s)==len(c)+4
        d=min(sum(x!=y and x+y not in s for y in c) for x in c)
        f,z=fast_degree(C,S,u);assert d==f,(C,S,u,d,f)
        tested+=1;checks+=z
    print('two-run configurations',tested,'breakpoint degree evaluations',checks)
if __name__=='__main__':main()
