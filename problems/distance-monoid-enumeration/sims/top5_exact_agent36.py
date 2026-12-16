#!/usr/bin/env python3
"""Exact endpoint-vertex certificate for every nonsaturating size-five top class.
No external libraries. Every candidate is found and checked on a finite integer grid.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import lcm

M = 5
I = tuple(range(M))
S = (M-1,)*M
EXTRA = {
    ('455555555555555', '14445'): 2,
    ('455555555555555', '22555'): 2,
    ('455555555555555', '33355'): 2,
    ('355555555555555', '22555'): 2,
    ('255555555555555', '12555'): 2,
    ('445555555555555', '33355'): 2,
    ('445554555555555', '33355'): 3,
    ('444554455455555', '33345'): 2,
}

def fmt(f):
    return ''.join(str(v+1) for v in f)

def mul(f,g):
    return tuple(f[g[i]] for i in range(len(f)))

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def unit(d,i):
    return tuple(int(i==j) for j in range(d))

def lin(*terms):
    return tuple(sum(c*v[j] for c,v in terms) for j in range(len(terms[0][1])))

def monoids():
    a=[[0]*M for _ in range(M)]
    cells=[(i,j) for i in range(M) for j in range(i,M)]
    def rec(k):
        if k==len(cells):
            if all(a[a[i][j]][k]==a[i][a[j][k]] for i in range(M) for j in range(M) for k in range(M)):
                yield ''.join(str(a[i][j]+1) for i,j in cells), tuple(map(tuple,a))
            return
        i,j=cells[k]
        lo=max(j, a[i-1][j] if i else 0, a[i][j-1] if j else 0,
               i+1 if i==j and i<M-1 else 0)
        for v in range(lo,M):
            a[i][j]=a[j][i]=v
            yield from rec(k+1)
    yield from rec(0)

def chains(a):
    maps=[f for f in combinations_with_replacement(range(M),M)
          if all(f[i]>=i for i in range(M)) and f!=S
          and all(f[a[i][j]]==a[f[i]][j] for i in range(M) for j in range(M))]
    assert maps[0]==I
    def rec(C,start):
        if all(mul(f,g) in C for f in C for g in C):
            yield C
        for k in range(start,len(maps)):
            f=maps[k]
            if all(x<=y for x,y in zip(C[-1],f)) and all(mul(f,g)==mul(g,f) for g in C):
                yield from rec(C+(f,),k+1)
    yield from rec((I,),1)

def gauss(A,b):
    n=len(A)
    a=[list(map(F,row))+[F(x)] for row,x in zip(A,b)]
    for i in range(n):
        p=next((p for p in range(i,n) if a[p][i]),None)
        if p is None:return None
        a[i],a[p]=a[p],a[i]
        d=a[i][i];a[i]=[x/d for x in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:
                d=a[j][i];a[j]=[x-d*y for x,y in zip(a[j],a[i])]
    return tuple(row[-1] for row in a)

def endpoint_vertices(C,scale):
    h=len(C)-1;d=2*h+1;E=[unit(d+1,i) for i in range(d+1)]
    c=E[0];L=[c]+[E[2*t] for t in range(1,h+1)]
    U=[E[2*t+1] if t<h else E[-1] for t in range(h+1)]
    raw=[c]+[lin((1,U[t]),(-1,L[t])) for t in range(h+1)]
    raw += [lin((1,L[t+1]),(-1,U[t]),(-1,c)) for t in range(h)]
    for i in range(h+1):
        for j in range(i,h+1):
            k=C.index(mul(C[i],C[j]))
            raw.append(lin((1,L[i]),(1,L[j]),(-1,L[k]),(-1,c)))
            if k<h:raw.append(lin((1,L[k+1]),(-1,U[i]),(-1,U[j])))
    if scale>1:
        assert h==1
        raw.append(lin((1,L[1]),(-2,U[0]),(-(scale-1),c)))
    rows=sorted(set((a[:-1],-a[-1]) for a in raw if any(a)))
    ans=set()
    for indices in combinations(range(len(rows)),d):
        z=gauss([rows[i][0] for i in indices],[rows[i][1] for i in indices])
        if z is None or any(dot(a,z)<b for a,b in rows):continue
        zz=z+(F(1),)
        ans.add((dot(c,zz),tuple(dot(l,zz) for l in L),tuple(dot(u,zz) for u in U)))
    assert ans
    return tuple(sorted(ans))

def top_rows(a,C,c,L,U,cap):
    E=[unit(M,i) for i in range(M)]
    rows=[(E[0],F(2)),(lin((-1,E[-1])), -cap)]
    for i in range(M-1):rows.append((lin((1,E[i+1]),(-1,E[i])),c))
    for i in range(M):
        for j in range(i,M):
            k=a[i][j]
            rows.append((lin((1,E[i]),(1,E[j]),(-1,E[k])),c))
            if k<M-1:rows.append((lin((1,E[k+1]),(-1,E[i]),(-1,E[j])),F(0)))
    for t,f in enumerate(C):
        for i,k in enumerate(f):
            rows.append((lin((1,E[i]),(-1,E[k])),c-L[t]))
            if k<M-1:rows.append((lin((1,E[k+1]),(-1,E[i])),U[t]))
    return tuple(sorted(set(rows)))

def grid_witness(rows,cap):
    D=lcm(cap.denominator,*(b.denominator for _,b in rows))
    R=[(a,int(b*D)) for a,b in rows]
    B=int(cap*D)
    def search(lo,hi):
        while True:
            changed=False
            for a,b in R:
                vals=[v*(hi[i] if v>=0 else lo[i]) for i,v in enumerate(a)]
                total=sum(vals)
                if total<b:return None
                for i,v in enumerate(a):
                    if v==0:continue
                    t=b-total+vals[i]
                    if v>0:
                        x=-((-t)//v)
                        if x>lo[i]:lo[i]=x;changed=True
                    else:
                        x=t//v
                        if x<hi[i]:hi[i]=x;changed=True
                    if lo[i]>hi[i]:return None
            if not changed:break
        if lo==hi:return lo if all(dot(a,lo)>=b for a,b in R) else None
        i=min((i for i in range(M) if lo[i]<hi[i]),key=lambda i:(hi[i]-lo[i],-i))
        for v in range(lo[i],hi[i]+1):
            l=lo[:];h=hi[:];l[i]=h[i]=v
            ans=search(l,h)
            if ans is not None:return ans
        return None
    z=search([0]*M,[B]*M)
    if z is None:return None
    z=tuple(F(v,D) for v in z)
    assert all(dot(a,z)>=b for a,b in rows)
    return z

def main():
    count_tables=count_chains=count_vertices=0
    cache={};found=set();max_top=F(0)
    for s,a in monoids():
        if a[0][0]==M-1:continue # handled analytically
        count_tables+=1
        for C in chains(a):
            count_chains+=1
            key=(s,fmt(C[1])) if len(C)==2 else None
            scale=EXTRA.get(key,1)
            if scale>1:found.add(key)
            typ=tuple(C.index(mul(f,g)) for f in C for g in C),scale
            if typ not in cache:cache[typ]=endpoint_vertices(C,scale)
            cap=F(16,scale)
            for c,L,U in cache[typ]:
                R=top_rows(a,C,c,L,U,cap)
                z=grid_witness(R,cap)
                assert z is not None,(s,tuple(map(fmt,C)),c,L,U,cap)
                max_top=max(max_top,scale*z[-1]);count_vertices+=1
    assert found==set(EXTRA)
    assert (count_tables,count_chains,count_vertices)==(21,77,322),(count_tables,count_chains,count_vertices)
    print('PASS nonsaturating top tables',count_tables,'action chains',count_chains,
          'exact endpoint witnesses',count_vertices,'cone types',len(cache),'max scaled top',max_top)

if __name__=='__main__':main()
