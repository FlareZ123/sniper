#!/usr/bin/env python3
"""Exact rank upper bound for square rook graphs via weighted energy.
Run with C++ source beside this script (Python 3, C++20 compiler).
Default certificate width 12, lambda=1/300. Other widths are exploratory
unless the final exact assertion passes. No divisor class enumeration.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
import subprocess, tempfile, sys


def certify(n, den, exe):
    # Scaled row-tail slack S is integral. Weighted minimization implies
    # S >= -(n-1)s(n-s)/den, hence S >= -extra.
    maxallow=(n-1)*(n*n//4)
    extra=maxallow//den
    assert extra<n+1
    tables={}
    def row_table(E):
        if E not in tables:
            out=subprocess.check_output([exe,'row',str(n),str(E)],text=True)
            tab={}
            for line in out.splitlines():
                w,g,c,*a=map(int,line.split());assert len(a)==4*c
                tab[w]=(g,tuple(tuple(a[i:i+4]) for i in range(0,len(a),4)))
            tables[E]=tab
        return tables[E]
    anomalies=row_table(extra)
    # For composition, every anomalous donor suffix must be nonnegative;
    # all positive-cost anomalies have the same maximum gain one.
    assert all(g==1 and all(m>=0 for k,s,t,m in sh) for g,sh in anomalies.values())
    @lru_cache(None)
    def U(w,E=extra):
        T,b=divmod(w,n);T+=1
        return sum(max(0,T-i+(i>=n-b)) for i in range(n))+row_table(E).get(w,(0,()))[0]
    def C(g):
        a,b=divmod(g,n)
        t=[max(0,a+(i>=n-b)+1-i) for i in range(n)]
        return sum(x*(x+1)//2 for x in t)
    def B(d):
        g=(d+n-1)//n
        return max(C(g-1),C(g)-(n*g-d))
    NEG=-10**6
    @lru_cache(None)
    def suffix(i,z,d):
        if i==n:return 0 if d==0 else NEG
        r=n-i
        if d<r*z or d>r*z+n*r*(r+1)//2:return NEG
        return max(U(zz-n*i)+suffix(i+1,zz,d-zz) for zz in range(z,z+n+1))
    def rec(i,z,d,bound,p):
        if i==n:
            if d==0 and bound<0:yield p,-bound
            return
        for zz in range(z,z+n+1):
            f=U(zz-n*i)
            if f+suffix(i+1,zz,d-zz)>bound:
                yield from rec(i+1,zz,d-zz,bound-f,p+[zz])
    multisets=defaultdict(list);count=0;affected=set();maxe=0
    for d in range(n*n*(n-2)+1):
        for z in range(-n*(n-1)//2,d//n+1):
            f=U(z)
            if f+suffix(1,z,d-z)>B(d):
                for p,e in rec(1,z,d-z,B(d)-f,[z]):
                    w=tuple(x-n*i for i,x in enumerate(p));a=tuple(x for x in w if x>=0)
                    assert sum(x<n for x in a)==1
                    multisets[a,e].append((d,w));count+=1;affected.add(d);maxe=max(maxe,e)
    print(f'n={n}, denominator={den}: {len(anomalies)} anomaly types, {count} excessive multisets, '
          f'{len(affected)} affected degrees, {len(multisets)} active types, max excess {maxe}',flush=True)
    # The unique nonnegative residual below n forces one nonnegative run.
    orders=set()
    def run_orders(a):
        c=Counter(a);last=next(x for x in a if x<n);c[last]-=1
        def go(p):
            if len(p)==len(a)-1:
                if not p or last>=p[-1]-n:yield tuple(p)+(last,)
                return
            for x in c:
                if c[x] and (not p or x>=p[-1]-n):
                    c[x]-=1;yield from go(p+[x]);c[x]+=1
        yield from go([])
    for a,e in multisets:orders.update((p,e) for p in run_orders(a))
    def S(x,s,total):return (2*n-1)*s*(n-s)+2*s*(x%n)-2*n*total
    queries={(y,k,s,S(x,s,t)) for p,e in orders for x,y in zip(p,p[1:]) if x in anomalies
             for k,s,t,m in anomalies[x][1]}
    inp=''.join(' '.join(map(str,q))+'\n' for q in sorted(queries))
    out=subprocess.check_output([exe,'pair',str(n),str(den),str(maxe-1)],input=inp,text=True)
    bad={}
    for line in out.splitlines():
        w,k,s,slack,v,*a=map(int,line.split());assert v<=U(w)
        # Pair DP loss is relative to its sharper single-row bound v.
        # Our global losses are relative to the possibly larger U(w).
        diff=U(w)-v
        bad[w,k,s,slack]=[0 if l<diff else a[l-diff] for l in range(maxe)]
    assert set(bad)==queries
    @lru_cache(None)
    def good(x,y,l):
        return x in anomalies and all(not bad[y,k,s,S(x,s,t)][l] for k,s,t,m in anomalies[x][1])
    fails=defaultdict(list)
    for p,e in orders:
        def lossrec(i,path,cost):
            if cost>=e:return
            if i==len(p):fails[p,e].append(path);return
            for l in range(e-cost):
                lossrec(i+1,path+(l,),cost+l+(good(p[i-1],p[i],l) if i and path[-1]==0 else 0))
        lossrec(0,(),0)
    print(f'{len(orders)} active orders, {len(queries)} pair queries, {len(fails)} exceptional orders, '
          f'{sum(map(len,fails.values()))} exceptional loss assignments',flush=True)
    # Complete cyclic orders extending exceptional active runs.
    def negorders(p,neg):
        c=Counter(neg)
        def go(prev,r,q):
            if not r:
                if p[0]>=prev-n:yield p+q
                return
            for x in c:
                if c[x] and x>=prev-n:
                    c[x]-=1;yield from go(x,r-1,q+(x,));c[x]+=1
        yield from go(p[-1],len(neg),())
    @lru_cache(None)
    def fire_ub(p,i,s,E):
        # Fire a size-s subset in row i. A full-row gauge is then chosen
        # to get range <=n^2; centered entries (and their bounds) unchanged.
        ds=[x+n*j+s-(n*s if i==j else 0) for j,x in enumerate(p)]
        while max(ds)-min(ds)>n*n:
            j=ds.index(min(ds));ds=[x-n+(n*n if k==j else 0) for k,x in enumerate(ds)]
        ds.sort();w=[x-n*j for j,x in enumerate(ds)]
        assert max(w)<=sum(ds)//n
        return sum(U(x,E) for x in w)
    remain=[];cases=0;used_E=set();excluded=0;fired=0
    for (p,e),losses in fails.items():
        for d,ws in multisets[tuple(sorted(p,reverse=True)),e]:
            for full in negorders(p,[x for x in ws if x<0]):
                # Weighted minimizer minimizes row-degree variance among
                # every cyclic rotation of the sorted gauge.
                rots=[(sum((x+n*j)**2 for j,x in enumerate(full[r:]+full[:r])),r) for r in range(n)]
                best=min(z for z,r in rots)
                for _,r in (q for q in rots if q[0]==best):
                    for loss in losses:
                        cases+=1;repairs=0;solved=False
                        for i,x in enumerate(p):
                            if x not in anomalies or loss[i]:continue
                            pos=(i-r)%n;delta_num=n*(x+n*pos)-d
                            shapes=[]
                            for k,s,total,m in anomalies[x][1]:
                                slack=S(x,s,total)
                                # n * Delta Q, multiplied by n, for firing X
                                # or inverse firing the complement of X.
                                mn=min(-2*s*delta_num+n*(n-1)*s*s,
                                       2*(n-s)*delta_num+n*(n-1)*(n-s)**2)
                                # G=n*(weighted energy change) = slack + (n*Delta Q)/den.
                                # Gnum=G*n*den is integral.
                                Gnum=slack*n*den+mn
                                if Gnum<0:excluded+=1;continue
                                E=(Gnum+n*maxallow)//(n*den)
                                if E<n+1:
                                    used_E.add(E)
                                    if fire_ub(full,i,s,E)<=B(d):fired+=1;continue
                                shapes.append((k,s,slack))
                            if not shapes:solved=True;break
                            if all(not bad[p[i+1],k,s,slack][loss[i+1]] for k,s,slack in shapes):repairs+=1
                        if not solved and repairs+sum(loss)<e:remain.append((d,full,e,loss,r))
    print(f'{cases} weighted exceptional cases; {excluded} shape exclusions, {fired} shape firing bounds; '
          f'gap allowances {sorted(used_E)}; unresolved {len(remain)}',flush=True)
    if remain:print('Unresolved degrees:',sorted({d for d,*_ in remain}),flush=True)
    return remain


if __name__=='__main__':
    n=int(sys.argv[1]) if len(sys.argv)>1 else 12
    den=int(sys.argv[2]) if len(sys.argv)>2 else 300
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'certificate')
        subprocess.run(['g++','-std=c++20','-O3',str(Path(__file__).with_suffix('.cpp')),'-o',exe],check=True)
        assert not certify(n,den,exe)
    print('PASS: every degree in the lower half certified; Riemann-Roch supplies the rest.')
