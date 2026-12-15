"""Exact small-field row-triple terminal at mass p+1, Agent57.

Prerequisites: row-mass-p1-purity-and-moment-agent57.md, sections 1,2,4.
At p=7 all pure mass/ratio patterns are enumerated; at p=11 only the
two patterns surviving the analytic count interpolation. p=5 is reported
separately as an exploratory relaxation, not a closed branch.
"""
from itertools import product
from math import prod
from collections import defaultdict
E=(4,5,6)
Q=(7,8,15)

def parity(a):return a.bit_count()%2

def profile():
    U=tuple(t for t in range(4,16) if t not in E)
    G=tuple(sum(parity(w&t)*(1-2*(t in Q)) for t in U) for w in range(16))
    assert min(G)>=0
    deg={}
    for w in range(16):
        h=sum(parity(w&t)<<i for i,t in enumerate(E))
        deg[h]=max(deg.get(h,-1),2-G[w])
    return tuple(sorted((h,d) for h,d in deg.items() if d>=0))

def patterns(p):
    if p==11:
        return [((9,1,2),(1,7,3)),((8,1,3),(1,8,2))]
    assert p in (5,7)
    out=[]
    for a in range(p+1,-1,-1):
        for b in range(min(a,p+1-a),-1,-1):
            c=p+1-a-b
            if c<0 or c>b or (p>=7 and a>p-2):continue
            for x in range(p):
                y=(-1-x)%p
                if b and not x or c and not y:continue
                if (a+b*x+c*y)%p:continue
                out.append(((a,b,c),(1,x,y)))
    assert len(out)=={5:6,7:4}[p]
    return out

def exponents(n,d):
    if n==0:
        yield ()
    else:
        for i in range(d+1):
            for v in exponents(n-1,d-i):
                yield (i,*v)

def rows_cols(p,m,t):
    # All actual positions occur in disjoint chunks of size <=p-1.
    sizes=[];types=[]
    for i,mi in enumerate(m):
        N=2*mi+1
        while N:
            n=min(p-1,N);sizes.append(n);types.append(i);N-=n
    sizes=tuple(sizes);types=tuple(types)
    a=tuple(t[i] for i in types)
    k=next(i for i,v in enumerate(a) if v)
    others=tuple(i for i in range(len(sizes)) if i!=k)
    rows=[]
    for v in product(*(range(sizes[i]+1) for i in others)):
        x=[0]*len(sizes)
        for i,w in zip(others,v):x[i]=w
        x[k]=-sum(a[i]*x[i] for i in others)*pow(a[k],-1,p)%p
        if x[k]<=sizes[k]:rows.append(tuple(x))
    cols=[(h,e) for h,d in profile() for e in exponents(len(others),d)]
    assert sum(m)==p+1 and sum(t)%p==0 and sum(x*y for x,y in zip(m,t))%p==0
    assert sizes in rows and (0,)*len(sizes) in rows
    def column(x,h,e):
        mask=sum((sum(x[j] for j,i0 in enumerate(types) if i0==i)%2)<<i
                 for i in range(3))
        return (-1)**parity(mask&h)*prod(x[i]**r for i,r in zip(others,e))%p
    def rhs(x):return int(x==sizes or not any(x))
    M=[tuple(column(x,h,e) for h,e in cols) for x in rows]
    b=[rhs(x) for x in rows]
    return M,b,rows,sizes

def dual(M,b,p):
    piv={}
    for i,(base,rhs) in enumerate(zip(M,b)):
        row=list(base)+[rhs];w={i:1}
        for j in range(len(base)):
            a=row[j]
            if not a:continue
            if j not in piv:
                inv=pow(a,-1,p)
                piv[j]=([v*inv%p for v in row],{k:v*inv%p for k,v in w.items()})
                break
            v,other=piv[j]
            row=[(x-a*y)%p for x,y in zip(row,v)]
            for k,c in other.items():
                z=(w.get(k,0)-a*c)%p
                if z:w[k]=z
                elif k in w:del w[k]
        else:
            if row[-1]:
                assert all(sum(w[i]*M[i][j] for i in w)%p==0 for j in range(len(base)))
                assert sum(w[i]*b[i] for i in w)%p!=0
                return w
    return None

def main():
    print('PROFILE',Q,profile())
    for p in (5,7,11):
        cases=patterns(p);closed=0;open_cases=[]
        for m,t in cases:
            M,b,rows,sizes=rows_cols(p,m,t)
            w=dual(M,b,p)
            if w:
                closed+=1
                print('DUAL',p,m,t,'chunks',sizes,'rows',len(rows),'cols',len(M[0]),
                      'witness',[(rows[i],c) for i,c in sorted(w.items())],
                      'rhs',sum(w[i]*b[i] for i in w)%p,flush=True)
            else:
                print('OPEN',p,m,t,flush=True);open_cases.append((m,t))
        print('SUMMARY',p,'cases',len(cases),'closed',closed,'open',open_cases,flush=True)
        if p>=7:assert closed==len(cases)
        else:assert closed>=1
if __name__=='__main__':main()
