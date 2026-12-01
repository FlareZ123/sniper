#!/usr/bin/env python3
"""Independent exact census and strengthened one-center defect-four theorem.
No external dependencies. Enumerate labeled 7-vertex graphs of degrees 2..3.
For all stable rank-three graphs, check every extension via prefix neighborhoods;
label symmetry supplies every neighborhood. Check real-rootedness of the cubic
and all residues of the quartic/cubic ratio by exact trace-matrix PSD.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter, defaultdict

N = 7
FULL = (1 << N) - 1

def graphs():
    """All labeled graphs with every degree in [2,3], exactly once."""
    adj = [0] * N
    deg = [0] * N
    def visit(i):
        if i == N:
            yield tuple(adj)
            return
        later = [j for j in range(i+1,N) if deg[j] < 3]
        for k in range(max(0,2-deg[i]), min(3-deg[i],len(later))+1):
            for js in combinations(later,k):
                adj[i] |= sum(1<<j for j in js)
                for j in js:
                    adj[j] |= 1<<i
                    deg[j] += 1
                if all(deg[j] + N-i-2 >= 2 for j in range(i+1,N)):
                    yield from visit(i+1)
                for j in js:
                    adj[j] ^= 1<<i
                    deg[j] -= 1
                adj[i] ^= sum(1<<j for j in js)
    yield from visit(0)


def connected(adj):
    seen=1
    while True:
        new=seen
        for i in range(N):
            if seen>>i&1: new |= adj[i]
        if new==seen: return seen==FULL
        seen=new


def clique_polynomials(adj):
    cl=[True]*(1<<N)
    for s in range(1,1<<N):
        b=s&-s; i=b.bit_length()-1; t=s^b
        cl[s]=cl[t] and t&~adj[i]==0
    @lru_cache(None)
    def R(s):
        if not s: return (1,)
        b=s&-s; t=s^b; u=t; out=[0]*N
        while True:
            if cl[u|b]:
                d=u.bit_count()
                for k,v in enumerate(R(t^u)): out[k+d]+=v
            if not u: break
            u=(u-1)&t
        while out[-1]==0: out.pop()
        return tuple(out)
    return cl,R


def extension(cl,R,nb):
    """R_B via clique containing the newly added center."""
    out=[0]*5
    s=nb
    while True:
        if cl[s]:
            for j,c in enumerate(R(FULL^s)):
                out[j+s.bit_count()]+=c
        if not s: break
        s=(s-1)&nb
    return tuple(out)


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out


def remainder(a,b):
    a=list(a)
    assert b[-1]==1
    for i in range(len(a)-1,len(b)-2,-1):
        k=a[i]
        for j,x in enumerate(b):a[i-len(b)+1+j]-=k*x
    return a[:len(b)-1]


def det3(T):
    a,b,c=T[0];d,e,f=T[1];g,h,i=T[2]
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)


def cubic_discriminant(q):
    _,a,b,c=q
    return a*a*b*b-4*b**3-4*a**3*c-27*c*c+18*a*b*c


def residue_certificate(q,p):
    """q,p are monic reciprocal polynomials in descending coefficient order.
    D(q)>0 gives distinct real roots; positive coefficients imply negative roots.
    For each root r, require -p(r)*q'(r)>=0, equivalent to nonpositive residue.
    PSD of the trace matrix is equivalent by invertible Vandermonde congruence.
    """
    assert cubic_discriminant(q)>0 and all(x>0 for x in q)
    q=q[::-1];p=p[::-1]
    der=[i*q[i] for i in range(1,4)]
    R=remainder([-v for v in mul(p,der)],q)
    ps=[3]
    for k in range(1,7):
        if k<=3:
            ps.append(-sum(q[3-j]*ps[k-j] for j in range(1,k))-k*q[3-k])
        else:
            ps.append(-sum(q[3-j]*ps[k-j] for j in range(1,4)))
    T=[[sum(v*ps[i+j+k] for k,v in enumerate(R)) for j in range(3)] for i in range(3)]
    minors=[T[i][i] for i in range(3)]
    minors += [T[i][i]*T[j][j]-T[i][j]**2 for i,j in combinations(range(3),2)]
    minors.append(det3(T))
    assert min(minors)>=0, (q,p,minors)
    return min(minors)


def main():
    graphs_total=0;connected_total=0;stable=Counter();pairs=defaultdict(set)
    for adj in graphs():
        graphs_total+=1
        if not connected(adj):continue
        connected_total+=1
        cl,R=clique_polynomials(adj)
        q=R(FULL)
        if len(q)!=4 or any(len(R(FULL^(1<<i)))!=4 for i in range(N)):continue
        stable[q]+=1
        for k in range(N+1):
            pairs[q].add(extension(cl,R,(1<<k)-1))
    print('degree-restricted labeled graphs:',graphs_total,'connected:',connected_total)
    print('stable labeled graphs:',sum(stable.values()),'cubic types:',len(stable))
    for q in sorted(stable):
        vals=[residue_certificate(q,p) for p in pairs[q]]
        print(q,'labeled:',stable[q],'quartics:',len(vals),'discriminant:',cubic_discriminant(q),'minimum principal minor:',min(vals))
    print('exact distinct cubic/quartic pairs:',sum(map(len,pairs.values())))
    assert len(stable)==7 and sum(map(len,pairs.values()))==260
    print('PASS: all nonpositive residues; real-rooted for every real leaf weight')

if __name__=='__main__':main()
