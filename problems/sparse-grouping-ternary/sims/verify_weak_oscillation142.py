"""Independent exact regression for boundary transport and relative oscillation.
No sampling is used as a substitute for the universal written proof.
"""
from fractions import Fraction as F
from random import Random
from bisect import bisect_right, bisect_left

rng = Random(142506593)

def check_transport(m, r, d, eta, mask):
    k = m**d
    n = r*k
    flags = [(mask >> j) & 1 for j in range(r)]
    pref = [0]
    for flag in flags:
        pref.append(pref[-1] + flag*k)
    def selected(x):
        q, s = divmod(x, k)
        return pref[q] + (s*flags[q] if q < r else 0)
    cuts = [j*k for j in range(1, r) if flags[j-1] != flags[j]]
    def mixed(l, u):
        z = selected(u)-selected(l)
        return 0 < z < u-l
    def phi(l,u):
        return F(selected(u)-selected(l), u-l)
    nodes = [(0,n,F(1))]
    ps, estimates = [], []
    for level in range(d+1):
        ps.append(sum((w for l,u,w in nodes if mixed(l,u)), F(0)))
        estimates.append(sum((w*phi(l,u) for l,u,w in nodes), F(0)))
        if level == d:
            break
        nxt = []
        for l,u,w in nodes:
            h=(u-l)//m
            assert h*m == u-l and h>0
            # A deliberately nonuniform probability vector at every split;
            # exact zero sum and TV <= 2 eta.
            p = [F(1,m)]*m
            i,j = rng.sample(range(m),2)
            transfer=min(2*eta,F(1,2*m))
            p[i]+=transfer
            p[j]-=transfer
            assert sum(p)==1 and min(p)>0
            assert sum(max(F(0),F(1,m)-x) for x in p)<=2*eta
            children=[(l+i*h,l+(i+1)*h,w*p[i]) for i in range(m)]
            if level>=1 and mixed(l,u):
                assert bisect_left(cuts,u)-bisect_right(cuts,l)<=1
                assert sum(mixed(a,b) for a,b,_ in children)<=1
            nxt.extend(children)
        nodes=nxt
    for j in range(d):
        assert abs(estimates[j+1]-estimates[j])<=2*eta*ps[j]
        if j>=1:
            assert 8*ps[j+1]<=5*ps[j]
    # Worst terminal mass placements: all the mass of each mixed leaf
    # can go into its selected part or its complement.
    lo=sum((w for l,u,w in nodes if phi(l,u)==1),F(0))
    hi=lo+ps[-1]
    assert lo<=estimates[-1]<=hi
    target=estimates[0]
    bound=2*eta*sum(ps[:-1])+ps[-1]
    assert max(abs(lo-target),abs(hi-target))<=bound
    assert bound<=8*eta+F(5,8)**(d-1)
    if F(5,8)**(d-1)<=eta:
        assert bound<=9*eta
    return len(nodes),sum(1 for p in ps if p)


def check_stopping(w, alpha):
    """Check every balanced-tree node's GR premise and exact decomposition."""
    n=len(w)
    means={}
    def build(l,r):
        mu=sum(w[l:r],F(0))/(r-l)
        assert sum((abs(x-mu) for x in w[l:r]),F(0))<=alpha*mu*(r-l)
        means[l,r]=mu
        if r-l>1:
            h=(l+r)//2
            build(l,h);build(h,r)
    build(0,n)
    base=means[0,n]
    generation=[(0,n)]
    recon=[base]*n
    count=0; levels=0
    while generation:
        nextgen=[]
        for l,r in generation:
            mu=means[l,r]
            stopped=[]; terminal=[]
            def visit(a,b):
                v=means[a,b]
                if (a,b)!=(l,r) and abs(v-mu)>4*alpha*mu:
                    assert abs(v-mu)<=8*alpha*mu
                    stopped.append((a,b));return
                if b-a==1:
                    assert abs(v-mu)<=4*alpha*mu
                    terminal.append((a,b));return
                h=(a+b)//2
                visit(a,h);visit(h,b)
            visit(l,r)
            assert 4*sum(b-a for a,b in stopped)<=r-l
            for a,b in stopped+terminal:
                inc=means[a,b]-mu
                assert abs(inc)<=8*alpha*mu
                for i in range(a,b):recon[i]+=inc
            count+=len(stopped)
            nextgen.extend((a,b) for a,b in stopped if b-a>1)
        assert sum(b-a for a,b in nextgen)*4<=sum(b-a for a,b in generation)
        generation=nextgen; levels+=1
    assert recon==w
    variance=sum(((x-base)**2 for x in w),F(0))/n
    assert variance<=(32*alpha*base)**2
    return count,levels


def main():
    cases=nodes=active=0
    for m in range(2,8):
        for r in range(1,m+1):
            for d in range(1,4):
                for mask in sorted({0,(1<<r)-1, sum(1<<j for j in range(0,r,2)),rng.randrange(1<<r)}):
                    c,a=check_transport(m,r,d,F(1,16),mask)
                    cases+=1;nodes+=c;active+=a
    # More levels on m=2, including actual terminal-contraction regime.
    for d in range(5,9):
        c,a=check_transport(2,2,d,F(1,16),1)
        cases+=1;nodes+=c;active+=a
    alpha=F(1,16); stops=0; grcases=0
    for n in range(2,48):
        w=[F(1000+rng.randrange(-20,21),1000) for _ in range(n)]
        c,_=check_stopping(w,alpha);stops+=c;grcases+=1
    # A nontrivial, localized nested bias: GR is preserved at every
    # balanced-tree node, but there really are stopped intervals.
    for depth in (10,12,14):
        beta=alpha/2
        w=[F(1)]*(1<<depth)
        for j in range(depth):
            size=1<<(depth-j); half=size//2
            for i in range(half):w[i]*=1+beta
            for i in range(half,size):w[i]*=1-beta
        c,_=check_stopping(w,alpha);stops+=c;grcases+=1
    assert stops>0
    print(f'WEAK_OSCILLATION_142_PASS cases={cases} leaf_nodes={nodes} mixed_levels={active} gr_cases={grcases} stops={stops}')

if __name__=='__main__':main()
