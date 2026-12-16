#!/usr/bin/env python3
"""Literal incidence/orbit/Gram checks for the fixed-field Hodge selector theorem.
All arithmetic is exact. This diagnostic is not the analytic proof for arbitrary d or q.
"""
from itertools import product
from collections import Counter

class Field:
    def __init__(self,q):
        self.q=q
        if q in (4,9):
            self.p=2 if q==4 else 3
            # x^2+x+1 over F2; x^2+1 over F3
            p=self.p
            a1,a0=(1,1) if q==4 else (0,1)
            self.add=[[((a%p+b%p)%p)+p*((a//p+b//p)%p) for b in range(q)] for a in range(q)]
            self.mul=[]
            for a in range(q):
                row=[]
                for b in range(q):
                    c,d=a%p,a//p
                    e,f=b%p,b//p
                    row.append((c*e-a0*d*f)%p+p*((c*f+d*e-a1*d*f)%p))
                self.mul.append(row)
        else:
            self.p=q
            self.add=[[(a+b)%q for b in range(q)] for a in range(q)]
            self.mul=[[(a*b)%q for b in range(q)] for a in range(q)]
        self.neg=[next(b for b in range(q) if self.add[a][b]==0) for a in range(q)]
        self.inv=[0]+[next(b for b in range(1,q) if self.mul[a][b]==1) for a in range(1,q)]
    def dot(self,x,y):
        a=0
        for b,c in zip(x,y):
            a=self.add[a][self.mul[b][c]]
        return a
    def line(self,x):
        a=next(c for c in x if c)
        return tuple(self.mul[self.inv[a]][b] for b in x)
    def elementary(self,x,i,j,c):
        y=list(x)
        y[i]=self.add[y[i]][self.mul[c][y[j]]]
        return tuple(y)

def scalar(x):
    return not any(x[1:])

def orbit_partition(f,vecs,point,dual,proj):
    """Literal DSU orbit traversal under all allowed elementary generators."""
    d=len(vecs[0]); n=len(vecs); loc={x:i for i,x in enumerate(vecs)}
    par=list(range(n))
    def root(i):
        while i!=par[i]:
            par[i]=par[par[i]]
            i=par[i]
        return i
    for i,j in product(range(d),repeat=2):
        if i==j or (point and j==0) or (not point and i==0):
            continue
        for c in range(1,f.q):
            a,b,z=(j,i,f.neg[c]) if dual else (i,j,c)
            for xind,x in enumerate(vecs):
                y=f.elementary(x,a,b,z)
                if proj:
                    y=f.line(y)
                u,v=root(xind),root(loc[y])
                if u!=v:
                    par[u]=v
    # Compare literal partition to the orbit keys used by the argument.
    same_side=point!=dual
    def key(x):
        if proj:
            return 0 if (scalar(x) if same_side else x[0]==0) else 1
        if same_side:
            return x[0] if scalar(x) else 0
        return x[0]
    pairs={(root(i),key(x)) for i,x in enumerate(vecs)}
    expected=2 if proj else f.q
    assert len({a for a,b in pairs})==len({b for a,b in pairs})==len(pairs)==expected
    return key

def orbit_matrix(f,vecs,point,proj):
    xkey=orbit_partition(f,vecs,point,False,proj)
    ykey=orbit_partition(f,vecs,point,True,proj)
    q=f.q; d=len(vecs[0]); dim=2 if proj else q
    cols={}
    for x in vecs:
        counts=Counter(ykey(y) for y in vecs if f.dot(x,y)==(0 if proj else 1))
        v=tuple(counts[i] for i in range(dim))
        k=xkey(x)
        if k in cols:
            assert cols[k]==v
        cols[k]=v
    if proj:
        t=(q**(d-1)-1)//(q-1); u=(q**(d-2)-1)//(q-1); w=q**(d-2)
        exp={0:(t,0),1:(u,w)} if point else {0:(1,t-1),1:(0,t)}
    else:
        high=q**(d-1); low=q**(d-2)
        exp={}
        for c in range(q):
            if point:
                exp[c]=tuple(low if c==0 else high if i==f.inv[c] else 0 for i in range(q))
            else:
                exp[c]=tuple((high-int(c!=0)) if i==0 else int(c!=0 and i==f.inv[c]) for i in range(q))
    assert cols==exp, (q,d,point,proj,cols,exp)
    return [[cols[j][i] for j in range(dim)] for i in range(dim)]

def matvec(a,x):
    return tuple(sum(u*v for u,v in zip(row,x)) for row in a)

def scalar_checks(f,d,h,k):
    q=f.q
    if q==2: return
    # Sum-zero scalar orbit component, using integral differences rather
    # than character theory: row zero is the fixed generic orbit.
    ref=1
    for c in range(2,q):
        v=[0]*q; v[c]=1; v[ref]=-1
        w=[0]*q; w[f.inv[c]]=1; w[f.inv[ref]]=-1
        assert matvec(h,v)==tuple(q**(d-1)*x for x in w)
        assert matvec(k,v)==tuple(w)
    if f.p!=2:
        sq={f.mul[a][a] for a in range(1,q)}
        chi=[0]+[1 if a in sq else -1 for a in range(1,q)]
        assert len(sq)==(q-1)//2 and sum(chi)==0
        assert all(chi[f.inv[a]]==chi[a] for a in range(1,q))
        assert matvec(h,chi)==tuple(q**(d-1)*x for x in chi)
        assert matvec(k,chi)==tuple(chi)

def gram_check(f,vecs,proj):
    q=f.q; d=len(vecs[0]); wanted=0 if proj else 1
    masks=[]
    for x in vecs:
        m=0
        for i,y in enumerate(vecs):
            if f.dot(x,y)==wanted:
                m |= 1<<i
        masks.append(m)
    lines=[f.line(x) for x in vecs]
    count=0
    for i,x in enumerate(vecs):
        for j in range(i+1):
            got=(masks[i]&masks[j]).bit_count()
            if proj:
                exp=(q**(d-1)-1)//(q-1) if i==j else (q**(d-2)-1)//(q-1)
            else:
                exp=q**(d-1) if i==j else 0 if lines[i]==lines[j] else q**(d-2)
            assert got==exp, (q,d,proj,i,j,got,exp)
            count+=1
    return count

def local_smith(a,p,m):
    """Exact diagonal elimination over Z/p^m by unit row/column operations.
    Returns p-valuations of cyclic quotient factors (including 0 for trivial).
    """
    n=p**m
    a=[[x%n for x in row] for row in a]
    nr=len(a); nc=len(a[0]) if nr else 0
    def val(x):
        if x==0: return m
        v=0
        while x%p==0:
            v+=1; x//=p
        return v
    out=[]
    for i in range(min(nr,nc)):
        v,r,c=min((val(a[r][c]),r,c) for r in range(i,nr) for c in range(i,nc))
        if v==m: break
        a[i],a[r]=a[r],a[i]
        for row in a: row[i],row[c]=row[c],row[i]
        power=p**v
        inv=pow(a[i][i]//power,-1,n)
        a[i]=[(x*inv)%n for x in a[i]]
        assert a[i][i]==power
        for r in range(i+1,nr):
            assert a[r][i]%power==0
            c=a[r][i]//power
            a[r]=[(x-c*y)%n for x,y in zip(a[r],a[i])]
        for c in range(i+1,nc):
            assert a[i][c]%power==0
            z=a[i][c]//power
            for r in range(nr):
                a[r][c]=(a[r][c]-z*a[r][i])%n
        out.append(v)
    return sorted(out+[m]*(nr-len(out)))

def tensor_orbit_presentation(mats,p,m):
    """Cokernel relations of a tensor of module presentations, after exact
    Cartesian-product orbit quotient. No flatness assumption.
    """
    k=len(mats); basis=list(product(range(2),repeat=k)); idx={v:i for i,v in enumerate(basis)}
    cols=[]
    for a,M in enumerate(mats):
        for other in product(range(2),repeat=k-1):
            for src in range(2):
                c=[0]*len(basis)
                for target in range(2):
                    v=other[:a]+(target,)+other[a:]
                    c[idx[v]]=M[target][src]
                cols.append(c)
    return local_smith(list(map(list,zip(*cols))),p,m)

def tensor_checks(h,k,p,cap):
    # A and its transpose exchange the roles by inverse transpose. The
    # quotient matrices after that exchange are the same up to orbit labels.
    count=0
    for length in (1,2,3):
        for b in product((0,1),repeat=length):
            for c in product((0,1),repeat=length):
                mats=[h if x==y else k for x,y in zip(b,c)]
                for m in (1,cap,cap+1):
                    vals=tensor_orbit_presentation(mats,p,m)
                    want=[min(m,cap)] if b==c else []
                    assert [x for x in vals if x]==want,(b,c,m,vals,want)
                    count+=1
    return count

def check(q,d):
    f=Field(q)
    vecs=[x for x in product(range(q),repeat=d) if any(x)]
    proj=sorted({f.line(x) for x in vecs})
    assert len(proj)==(q**d-1)//(q-1)
    h=orbit_matrix(f,vecs,True,False)
    k=orbit_matrix(f,vecs,False,False)
    scalar_checks(f,d,h,k)
    ph=orbit_matrix(f,proj,True,True)
    pk=orbit_matrix(f,proj,False,True)
    checks=gram_check(f,vecs,False)+gram_check(f,proj,True)
    cap=0; w=q**(d-2)
    while w%f.p==0:
        cap+=1; w//=f.p
    for m in (1,cap,cap+1):
        assert local_smith(ph,f.p,m)==[0,min(cap,m)]
        assert local_smith(pk,f.p,m)==[0,0]
    tc=tensor_checks(ph,pk,f.p,cap)
    print(f"q={q} d={d} vectors={len(vecs)} lines={len(proj)} Gram entries={checks} tensor quotient cases={tc} PASS")

if __name__=="__main__":
    for q,d in [(2,3),(2,4),(2,6),(3,3),(3,4),(5,3),(7,3),(4,3),(9,3)]:
        check(q,d)
