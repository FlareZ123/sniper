"""Exact diagnostics for mixed-primary universal trees, no external packages."""
from collections import defaultdict
from itertools import product
from math import gcd, prod
from random import Random


def fac(n):
    out = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        out[n] = 1
    return out


def divs(f):
    return [prod(p**i for p,i in zip(f, e)) for e in product(*(range(b+1) for b in f.values()))]


def powers(f):
    return sorted(p**i for p,b in f.items() for i in range(1,b+1))


def grid(R,k,d):
    t = R//d
    if k == 1:
        return 2*(t-1)
    g = gcd(k,d)
    z = (t-1)//(k//g)
    if g == 1:
        u = pow(d,-1,k)
        z += 1+(t-1-u)//k
    return z


def pair(t,d):
    return int(t%d == 0) + int((t+1)%d == 0)


def rich_plan(R,k):
    K = gcd(R,k)
    F = fac(K)
    E = max(F.values(), default=0)
    eps = int(R%k == 0 and E >= 2)
    X = (R+k-2)//k
    x = X+eps
    special = K > 1 and k%2 == 1 and R%2 == 0
    if special and R%k == 0 and E == 1:
        assert X >= 4 and X%2 == 0
        return x, 'branch', (), X-1
    levels = ([2] if special else []) + [prod(p**min(i,b) for p,b in F.items()) for i in range(1,E)]
    c = x-1-len(levels)
    assert 0 <= c <= X-1
    S = k*x-(R-1)
    deficits = [v-u for u,v in zip([0]+levels,levels+[S])]
    assert all(0 <= v < k for v in deficits)
    assert sum(deficits) == S
    return x, 'suffix', tuple(levels), c


def rich_hist(R,k,d,plan):
    x,kind,levels,c = plan
    v = grid(R,k,d)
    if kind == 'branch':
        return v-int((k+1)%d == 0)-int((2*k)%d == 0)+int(k%d == 0)
    X = (R+k-2)//k
    return v-sum(pair(k*i,d) for i in range(c+1,X))+sum(pair(k*(c+i)-z,d) for i,z in enumerate(levels,1))


def literal(R,k,plan):
    x,kind,levels,c = plan
    if kind == 'suffix':
        S=k*x-(R-1)
        deficits=[0]*c+[v-u for u,v in zip([0]+list(levels),list(levels)+[S])]
    else:
        deficits=[0]*(x-1)+[1]
    assert len(deficits)==x
    adj=[[] for _ in range(x)]
    sign=[-1]*x
    def new(vs):
        u=len(adj);adj.append([]);sign.append(1)
        for v in vs:adj[u].append(v);adj[v].append(u)
    if kind=='branch':
        new([0,1,2]); start=2
    else:start=0
    for i in range(start,x-1):new([i,i+1])
    for i in range(x):
        for _ in range(k+2-deficits[i]-len(adj[i])):new([i])
    assert len(adj)==R+2*x and sum(sign)==R
    assert max(map(len,adj))<=k+2
    vals=[]
    def dfs(v,pa):
        z=sign[v]
        for u in adj[v]:
            if u!=pa:
                s=dfs(u,v);vals.append(s);z+=s
        return z
    assert dfs(0,-1)==R and len(vals)==len(adj)-1
    return vals


def high(d,K,k):
    return K%d==0 or (d==2 and k%2==1)


def decode_trial(F,k,plan,rng):
    R=prod(p**b for p,b in F.items());K=gcd(R,k)
    Ds=[d for d in divs(F) if d>1]
    hist={d:rich_hist(R,k,d,plan) for d in Ds}
    Q=powers(F)
    L=[q for q in Q if not high(q,K,k)]
    assert len({hist[q] for q in L})==len(L)
    HH=[d for d in Ds if high(d,K,k)]
    LL=[d for d in Ds if not high(d,K,k)]
    if HH and LL:assert min(hist[d] for d in HH)>max(hist[d] for d in LL)
    # Random primary partitions of fixed order exponent 2b or 2b+1.
    ex={}
    for p,b in F.items():
        n=2*b+rng.randrange(2); parts=[]
        while n:
            r=rng.randint(1,n);parts.append(r);n-=r
        prev=1
        for i in range(1,b+1):
            t=p**sum(min(i,r) for r in parts)
            ex[p**i]=t-prev;prev=t
    def pop(d):return prod(ex[p**i] for p,i in fac(d).items())
    digits=defaultdict(int)
    for d in Ds:digits[hist[d]]+=pop(d)
    known={}
    fK=fac(K);E=max(fK.values(),default=0)
    if K>1:
        hi=sorted({hist[d] for d in HH if K%d==0},reverse=True)
        assert len(hi)==E
        total=1
        for i,e in enumerate(hi,1):
            total+=digits[e]
            for p,b in fK.items():
                j=min(i,b);t=1;v=total
                while v%p==0:v//=p;t*=p
                if i<=b:known[p**j]=t-1-sum(known[p**s] for s in range(1,j))
    if R%2==0 and k%2==1:
        if K>1:assert hist[2] not in {hist[d] for d in HH if K%d==0}
        known[2]=digits[hist[2]]
    for q in sorted(L,key=hist.get,reverse=True):
        e=hist[q];constant=coef=0
        for d in Ds:
            if hist[d]!=e:continue
            pp=[p**i for p,i in fac(d).items()]
            if q in pp:
                coef+=prod(known[r] for r in pp if r!=q)
            else:constant+=prod(known[r] for r in pp)
        assert coef>0 and (digits[e]-constant)%coef==0
        known[q]=(digits[e]-constant)//coef
    assert known==ex
    return len(Ds)


def repair(R,k,F):
    Q=powers(F)
    t=k.bit_length()+16  # ceil(log2(k+1))
    H=64*t**4
    vals={q:grid(R,k,q) for q in Q}
    S={q for q in Q if any(r!=q and abs(vals[r]-vals[q])<=H for r in Q)}
    assert len(S)<=10*t*t
    ins=[];seen=set()
    for q in sorted(S,reverse=True):
        v=vals[q]+sum(pair(i,q) for i in ins)
        while v in seen:
            assert q<R
            ins.append(q-1);v+=1
        seen.add(v)
    out=[vals[q]+sum(pair(i,q) for i in ins) for q in Q]
    assert len(out)==len(set(out)) and len(ins)<=H
    return len(ins)


def main():
    rng=Random(17051207)
    cases=literal_checks=rich_cases=digits_checks=repairs=0
    mode_counts=defaultdict(int)
    # All literal small graphs for applicable suffix plans and special branches,
    # independently of the richness separation threshold.
    for R in range(2,180):
        F=fac(R)
        for k in range(2,min(R,22)+1):
            for d in divs(F):
                if d==1:continue
                X=(R+k-2)//k
                assert grid(R,k,d)==sum(pair(k*i,d) for i in range(1,X))
                cases+=1
            try:plan=rich_plan(R,k)
            except AssertionError:continue
            vals=literal(R,k,plan)
            for d in divs(F):
                if d>1:
                    assert rich_hist(R,k,d,plan)==sum(v%d==0 for v in vals)
                    literal_checks+=1
    P=[2,3,5,7,11,13,17,19]
    for _ in range(500):
        F={p:rng.randint(1,4) for p in rng.sample(P,rng.randint(3,5))}
        R=prod(p**b for p,b in F.items())
        # Bias k toward gcd>1, k|R, squarefree and squareful cases.
        ps=list(F); k=prod(p**rng.randint(0,min(3,F[p]+1)) for p in rng.sample(ps,rng.randint(1,2)))
        if rng.randrange(3)==0:k=rng.randint(2,100)
        if k<2:k=2
        repairs+=repair(R,k,F)
        top=sorted((p**b for p,b in F.items()),reverse=True)
        A=R//(top[0]*top[1]);a=max(fac(k).values())
        if A<=12*k*(a+3):continue
        plan=rich_plan(R,k)
        rich_cases+=1;mode_counts[(plan[1],plan[0]-(R+k-2)//k)]+=1
        digits_checks+=decode_trial(F,k,plan,rng)
    # Deliberately cover all branches and both deficits at large complement.
    for k in [3,4,6,9,10,12,15,18,25,30,36,45,49,60,72,77,125,225]:
        for even in [False,True]:
            f=fac(k)
            if not even:f.pop(2,None)
            elif 2 not in f:f[2]=2
            for p in [11,13,17,19,23]:f[p]=max(f.get(p,0),3)
            R=prod(p**b for p,b in f.items())
            for reduce in [False,True]:
                F=f.copy()
                if reduce:
                    p=next(iter(fac(k)));F[p]=max(0,F.get(p,0)-1)
                    if not F[p]:del F[p]
                R=prod(p**b for p,b in F.items())
                top=sorted((p**b for p,b in F.items()),reverse=True)
                assert R//(top[0]*top[1])>12*k*(max(fac(k).values())+3)
                plan=rich_plan(R,k);rich_cases+=1;mode_counts[(plan[1],plan[0]-(R+k-2)//k)]+=1
                digits_checks+=decode_trial(F,k,plan,rng)
    print('PASS',cases,'grid formulas;',literal_checks,'literal cut counts;',rich_cases,'rich constructions;',digits_checks,'exact-order digit terms;',repairs,'repair insertions;',dict(mode_counts))

if __name__=='__main__':main()
