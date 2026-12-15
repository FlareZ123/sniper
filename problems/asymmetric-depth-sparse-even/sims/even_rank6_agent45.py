#!/usr/bin/env python3
"""Exact rank-six even-polynomial exclusion for h=17,21.

No numerical eigenvalues or graph-isomorphism pruning are used.
All matrices are integer; duplicate pivot presentations are retained.
"""
import itertools as it
from collections import defaultdict, Counter


def components(h):
    k=h//4; Fmax=(h*h-1)//16
    out=[]
    for p,q,r in it.combinations_with_replacement(range(1,k+1),3):
        if p*p+q*q+r*r>Fmax:continue
        A=((0,p,q),(p,0,r),(q,r,0))
        adj=((-r*r,q*r,p*r),(q*r,-q*q,p*q),(p*r,p*q,-p*p));det=2*p*q*r
        def dot(v,w):return sum(v[i]*adj[i][j]*w[j] for i in range(3) for j in range(3))
        types=list(A)+[v for v in it.product(range(k+1),repeat=3)
                       if any(v) and v not in A and dot(v,v)==0]
        D=[[dot(v,w) for w in types] for v in types]
        D=[[z//det if z%det==0 and 0<=z<=k*det else -1 for z in row] for row in D]
        assert all(D[i][i]==0 for i in range(len(types)))
        def save(chosen,counts,f):
            s=sum(counts)
            if s+3>h+1:return
            t=2*sum(counts[i]*counts[j]*counts[l]*D[a][b]*D[a][c]*D[b][c]
                    for i,a in enumerate(chosen) for j,b in enumerate(chosen[:i]) for l,c in enumerate(chosen[:j]))
            # Characteristic polynomial of the rank-three restriction is x^3-f*x-t.
            if h**3-16*f*h-64*t<=0:return
            parities={sum(counts[j]*D[a][b] for j,b in enumerate(chosen))%2 for a in chosen}
            if len(parities)!=1:return
            parity=parities.pop()
            expanded=[a for a,m in zip(chosen,counts) for _ in range(m)]
            mat=tuple(tuple(D[a][b] for b in expanded) for a in expanded)
            out.append((mat,f,t,parity))
        def rec(idx,chosen,counts,f):
            if idx==len(types):
                save(chosen,counts,f);return
            if idx>=3:rec(idx+1,chosen,counts,f)
            if any(D[idx][a]<0 for a in chosen):return
            cost=sum(m*D[idx][a]**2 for a,m in zip(chosen,counts))
            hi=h-2-sum(counts)
            if cost:hi=min(hi,(Fmax-f)//cost)
            for m in range(1,hi+1):rec(idx+1,chosen+[idx],counts+[m],f+cost*m)
        rec(0,[],[],0)
    return out


def signkernel(A):
    # Identical columns can be summarized by their total sign, exactly.
    groups=Counter(A)
    rows=list(groups)
    for z in it.product(*(range(-m,m+1,2) for m in groups.values())):
        if all(sum(zj*rj[i] for zj,rj in zip(z,rows))==0 for i in range(len(A))):return True
    return False


def tripartite_sizes(A):
    groups=Counter(A)
    assert len(groups)==3
    cells=[]
    for r in groups:
        cells.append([j for j,s in enumerate(A) if s==r])
    assert all(A[i][j]==int(a!=b) for a,u in enumerate(cells) for b,v in enumerate(cells) for i in u for j in v)
    return tuple(sorted(map(len,cells)))


def profiles(h):
    comp=components(h);by=defaultdict(list)
    for A,f,t,p in comp:by[f,t,p].append(A)
    c=Counter();out=set();spec=Counter()
    for (f,t,p),v in by.items():
        for i,A in enumerate(v):
            for B in v[i:]:
                k=len(A)+len(B)
                if k>h+1 or k*(k-1)<6*h:continue
                if k<h+1 and p:continue
                if sum(map(sum,A))+sum(map(sum,B))>(h+1)*(h-1)//4:continue
                c['pairs']+=1
                if k<h+1 and not (signkernel(A) and signkernel(B)):
                    c['isolated_sign_reject']+=1;continue
                g=tuple(sorted((tripartite_sizes(A),tripartite_sizes(B))))
                out.add(g);spec[g]+=1
    print('h',h,'component_presentations',len(comp),dict(c),'profiles',sorted(spec.items()))
    return out


def quotient_check(h,g):
    """Independent integer check of the four elementary quotient contradictions."""
    n=len(g);pairs=list(it.combinations(range(n),2));Q=[[0]*n for _ in g];need=[h]*n
    T=[[h if i==j else (-4*g[j] if i//3==j//3 else 0) for j in range(n)] for i in range(n)]
    opts={}
    for i,j in pairs:
        opts[i,j]=[(a,b) for a in range(g[j]%2,g[j]+1,2) for b in range(g[i]%2,g[i]+1,2) if g[i]*a==g[j]*b]
    raw=signs=solutions=0
    def rec(k):
        nonlocal raw,signs,solutions
        if k==len(pairs):
            di=[]
            for i,z in enumerate(need):
                di.append([a for a in range(-(g[i]-1),g[i],2) if a*a==z])
                if not di[-1]:return
            raw+=1
            for d in it.product(*di):
                if sum(d)!=0:continue
                for i,z in enumerate(d):Q[i][i]=z
                nz=[(i,j) for i,j in pairs if Q[i][j]]
                for ss in it.product((1,-1),repeat=len(nz)):
                    if ss and ss[0]==-1:continue # overall sign reversal
                    for (i,j),s in zip(nz,ss):Q[i][j]=abs(Q[i][j])*s;Q[j][i]=abs(Q[j][i])*s
                    signs+=1
                    if all(sum(Q[i][l]*Q[l][j] for l in range(n))==T[i][j] for i,j in pairs):
                        assert all(sum(Q[i][l]*Q[l][j] for l in range(n))==T[i][j] for i in range(n) for j in range(n))
                        solutions+=1
            return
        i,j=pairs[k]
        for a,b in opts[i,j]:
            z=a*b
            if z>min(need[i],need[j]):continue
            Q[i][j]=a;Q[j][i]=b;need[i]-=z;need[j]-=z
            if all(any(v in p for p in pairs[k+1:]) or any(t*t==need[v] for t in range(g[v]-1,-1,-2)) for v in (i,j)):
                rec(k+1)
            need[i]+=z;need[j]+=z
        Q[i][j]=Q[j][i]=0
    rec(0)
    print('quotient',h,g,'abs',raw,'signs',signs,'solutions',solutions)
    assert solutions==0


if __name__=='__main__':
    expected={17:{((2,2,2),(2,2,2))},21:{((2,2,2),(2,2,2)),((2,2,4),(2,2,4)),((1,1,9),(1,1,9))}}
    for h in (17,21):
        p=profiles(h);assert p==expected[h]
        for a,b in sorted(p):quotient_check(h,a+b)
    print('PASS even rank-six nonbipartite exclusion at n=18,22')
