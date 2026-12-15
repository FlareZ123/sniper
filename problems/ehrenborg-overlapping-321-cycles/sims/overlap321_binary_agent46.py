#!/usr/bin/env python3
"""Independent exact regressions for the binary local quotient and pending queue.

Uses stdlib only. The older source-cutoff DP is a separate implementation.
No floating-point ranks, approximate eigenvalues or extrapolated formulas.
"""
from collections import Counter
from fractions import Fraction
from math import comb, gcd
from count321_agent46 import avoiders, std, cat, graph_traces, global_dp, global_diagonal, diagonal, slope


def quotient(n):
    full = (1 << n)-1
    excluded = {(1 << j)-1 for j in range(n)}
    states = [m for m in range(1 << n) if m not in excluded]
    def canon(m):
        return full if m in excluded else m
    rows = {}
    for m in states:
        opts = [canon(((m << 1)|1)&full)]
        keep, bits = 0, m
        while bits:
            bit = bits&-bits
            bits ^= bit
            keep |= bit
            opts.append(canon((keep << 1)&full))
        rows[m] = Counter(opts)
    return rows


def highword(p):
    threshold = max((p[j] for i in range(len(p)) for j in range(i+1,len(p))
                     if p[i]>p[j]), default=0)
    return sum((x>threshold) << (len(p)-1-i) for i,x in enumerate(p))


def direct_avoids(p):
    return not any(p[i]>p[j]>p[k] for i in range(len(p))
                   for j in range(i+1,len(p)) for k in range(j+1,len(p)))


def pending(s):
    if s==0:
        return {0:Counter({0:1})}
    h = 1 << (s-1)
    rows = {}
    for m in range(1 << s):
        low = m&(h-1)
        opts = [2*low]
        while low:
            low ^= 1 << (low.bit_length()-1)
            opts.append(2*low)
        if m<h:
            opts.append(2*m+1)
        assert len(opts)==len(set(opts))
        rows[m] = Counter(opts)
    return rows


def trace_powers(rows, limit):
    out = [len(rows)]+[0]*limit
    for start in rows:
        dp = {start:1}
        for k in range(1,limit+1):
            nxt = Counter()
            for i,a in dp.items():
                for j,b in rows[i].items():
                    nxt[j] += a*b
            dp = nxt
            out[k] += dp.get(start,0)
    return out


def empty_paths(rows, limit):
    dp = {0:1}
    out = [1]
    for _ in range(limit):
        nxt = Counter()
        for i,a in dp.items():
            for j,b in rows[i].items():
                nxt[j] += a*b
        dp = nxt
        out.append(dp.get(0,0))
    return out


def determinant_coefficients(tr, limit):
    # Newton trace identity k*d_k = -sum_{j=1}^k tr(P^j)*d_{k-j}.
    coeff = [1]
    for k in range(1,limit+1):
        a = -sum(tr[j]*coeff[k-j] for j in range(1,k+1))
        assert a%k==0
        coeff.append(a//k)
    return coeff


def log_derivative(f):
    # Output n*[x^n]log(f), for a formal series f with f(0)=1.
    assert f[0]==1
    out = [0]
    for k in range(1,len(f)):
        out.append(k*f[k]-sum(f[j]*out[k-j] for j in range(1,k)))
    return out


def multiply(a,b,limit):
    return [sum(a[j]*b[k-j] for j in range(k+1)
                if j<len(a) and k-j<len(b)) for k in range(limit+1)]


def residual(s, limit):
    rows = pending(s)
    minor = {i:Counter({j:a for j,a in row.items() if j!=0})
             for i,row in rows.items() if i!=0}
    tr = trace_powers(rows,limit)
    tr_minor = trace_powers(minor,limit)
    D = determinant_coefficients(tr,limit)
    N = determinant_coefficients(tr_minor,limit)
    C = empty_paths(rows,limit)
    assert multiply(D,C,limit)==N
    I = [0]+[cat(k-1) for k in range(1,limit+1)]
    num = [1]+[-x for x in I[1:]]
    den = [a-b for a,b in zip(D,multiply(I,N,limit))]
    delta = [2*a-b for a,b in zip(log_derivative(num),log_derivative(den))]
    return delta,tr,C,D,N


def global_bits(s,d):
    # Direct periodic inversion-layer census, independent of both queue and
    # source-cutoff DP. Prune globally mixed source/sink residues.
    full = (1 << d)-1
    def right(x,k):
        k %= d
        return ((x >> k)|(x << (d-k)))&full
    def visit(layers,src,snk):
        k = len(layers)
        if k>s:
            return 1
        free = full
        for j in range(1,k):
            x,y = layers[j],right(layers[k-j],j)
            if x&y:
                return 0
            free &= x|y
        ans = 0
        sub = free
        while True:
            ns,nt = src|sub,snk|right(sub,-k)
            if not(ns&nt):
                ans += visit(layers+[sub],ns,nt)
            if not sub:
                return ans
            sub = (sub-1)&free
    return visit([0],0,0)


def bareiss(a):
    # Exact fraction-free determinant with row swaps.
    a = [row[:] for row in a]
    n = len(a)
    if n==0:
        return 1
    previous,sgn = 1,1
    for k in range(n-1):
        pivot = next((i for i in range(k,n) if a[i][k]),None)
        if pivot is None:
            return 0
        if pivot!=k:
            a[k],a[pivot] = a[pivot],a[k]
            sgn = -sgn
        x = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z = x*a[i][j]-a[i][k]*a[k][j]
                assert z%previous==0
                a[i][j] = z//previous
            a[i][k] = 0
        previous = x
    return sgn*a[-1][-1]


def rank_exact(a):
    # GCD-normalized integer row elimination: all operations invertible over Q.
    a = [row[:] for row in a]
    n,r = len(a[0]),0
    for j in range(n):
        p = next((i for i in range(r,len(a)) if a[i][j]),None)
        if p is None:
            continue
        a[r],a[p] = a[p],a[r]
        x = a[r][j]
        for i in range(r+1,len(a)):
            y = a[i][j]
            if not y:
                continue
            g = gcd(x,y)
            u,v = x//g,y//g
            row = [u*a[i][k]-v*a[r][k] for k in range(j+1,n)]
            common = 0
            for z in row:
                common = gcd(common,z)
                if common==1:
                    break
            if common>1:
                row = [z//common for z in row]
            a[i] = [0]*(j+1)+row
        r += 1
        if r==len(a):
            break
    return r


def permutation_sign(f):
    unseen = set(f)
    cycles = 0
    while unseen:
        x = next(iter(unseen))
        while x in unseen:
            unseen.remove(x)
            x = f[x]
        cycles += 1
    return (-1)**(len(f)-cycles)


def pivot_certificate(n,rows):
    h,F = 1 << (n-1),(1 << n)-1
    E = {(1 << j)-1 for j in range(n)}
    low = set(range(h))-E
    assert set(rows)==low|set(range(h,2*h))
    for u in low:
        keys = set(rows[h+u])|set(rows[u])
        diff = {j:rows[h+u][j]-rows[u][j] for j in keys
                if rows[h+u][j]!=rows[u][j]}
        assert diff=={2*u:1}, (n,u,diff)
        assert {j:a for j,a in rows[u].items() if j&1}=={2*u+1:1}
    for j in range(n):
        u = (1 << j)-1
        expected = Counter({F:2 if j==0 else 1})
        for k in range(1,j+1):
            expected[(1 << (k+1))-2] = 2 if k==j else 1
        assert rows[h+u]==expected
    f = {m:2*m+1 if m<h else (2*(m-h) if m>h else F) for m in rows}
    assert set(f.values())==set(rows)
    sign = permutation_sign(f)
    assert sign==(-1)**n*(-1 if n<=2 else 1)
    return sign*(1 << n)


def graph_rows(n,ps):
    ix = {p:i for i,p in enumerate(ps)}
    rows = [Counter() for _ in ps]
    for p in avoiders(n+1):
        rows[ix[std(p[:-1])]][ix[std(p[1:])]] += 1
    return rows


def right_multiply(a,rows):
    out = []
    for ar in a:
        z = [0]*len(rows)
        for i,c in enumerate(ar):
            if c:
                for j,m in rows[i].items():
                    z[j] += c*m
        out.append(z)
    return out


def delta_one(d):
    return 2*sum(comb(2*d-2*j-1,d-2*j) for j in range(1,d//2+1))


def delta_two(d):
    return sum((Fraction(d,d-j-k)*comb(2*j,k)*comb(2*d-2*j-2*k,d-2*j-k)
                for j in range(1,d//2+1)
                for k in range(min(2*j,d-2*j)+1)),Fraction(0))


def main():
    qchecks = rankchecks = fiberchecks = 0
    for n in range(1,10):
        Q = quotient(n)
        assert len(Q)==2**n-n
        det = pivot_certificate(n,Q)
        if n<=6:
            keys = sorted(Q)
            assert bareiss([[Q[i][j] for j in keys] for i in keys])==det
        ps = avoiders(n)
        for p in ps:
            h = highword(p)
            observed = Counter()
            for j in range(n+1):
                ext = tuple(x+(x>j) for x in p)+(j+1,)
                if direct_avoids(ext):
                    observed[highword(ext[1:])] += 1
            assert observed==Q[h],(n,p,h,observed,Q[h])
            fiberchecks += 1
        for k in range(n+1):
            m = n-k
            pairs = {(highword(p),std(p[k:])) for p in ps}
            predicted = 2**n-n+cat(m)-2**m+m
            assert len(pairs)==predicted,(n,k,len(pairs),predicted)
        if n<=6:
            M = graph_rows(n,ps)
            a = [[int(i==j) for j in range(len(M))] for i in range(len(M))]
            for k in range(n+1):
                m=n-k
                assert rank_exact(a)==2**n-n+cat(m)-2**m+m,(n,k)
                rankchecks += 1
                a = right_multiply(a,M)
        if n<=7:
            t = trace_powers(Q,10)
            assert t[1:]==graph_traces(n,10)[1:],n
            qchecks += 10
        print('local',n,'states',len(Q),'det',det,'fibers',len(ps),flush=True)
    for n in range(10,13):
        pivot_certificate(n,quotient(n))

    res = {}
    stablechecks = globalchecks = finitechecks = 0
    for s in range(7):
        delta,tr,C,D,N = residual(s,16)
        res[s] = delta
        if s<=3:
            expectedD = [[1,-1],[1,-1,-1],[1,-1,-1,-2,-1],
                         [1,-1,-2,-1,-4,-4,-1,2,1]][s]
            expectedN = [1] if s<3 else [1,0,-1]
            assert D==expectedD+[0]*(17-len(expectedD))
            assert N==expectedN+[0]*(17-len(expectedN))
        for d in range(1,11):
            assert delta[d]==global_dp(d+s,d)-global_diagonal(d),(s,d,delta[d])
            stablechecks += 1
            if s<=4 and d<=8:
                assert tr[d]==global_bits(s,d),(s,d,tr[d])
                globalchecks += 1
        for k in range(9):
            count = sum(all(j-i<=s or p[i]<p[j] for i in range(k)
                            for j in range(i+1,k)) for p in avoiders(k))
            assert C[k]==count,(s,k,C[k],count)
            finitechecks += 1
        if s==0:
            assert all(x==0 for x in delta)
        if s==1:
            assert all(delta[d]==delta_one(d) for d in range(1,17))
        if s==2:
            assert all(delta[d]==delta_two(d) for d in range(1,17))
        print('pending',s,'states',1<<s,'residual d<=10',delta[1:11],flush=True)

    for n in range(1,9):
        ts = trace_powers(quotient(n),n)
        for d in range(1,n+1):
            q,s = divmod(n,d)
            expected = (diagonal(d) if n==d else
                        global_diagonal(d)+(q-1)*slope(d)+res[s][d])
            assert ts[d]==expected,(n,d,ts[d],expected)
    print('PASS:',fiberchecks,'vertex-extension quotient checks,',rankchecks,
          'exact rational matrix rank checks,',qchecks,'direct graph traces,',
          stablechecks,'residual DP comparisons,',globalchecks,'global layer counts,',
          finitechecks,'ordinary finite permutation counts; determinant pivots n<=12',
          flush=True)


if __name__=='__main__':
    main()
