"""Exact replay of two new 3+/2- four-simplex capacities.
The low radial target is independently derived from the FULL original chart
Jacobian, not the simplified p=2 formula used in certificate discovery.
Only standard-library arithmetic and fixed sparse basis indices are used.
"""
from fractions import Fraction as F
from itertools import combinations
from math import factorial, prod, comb
from pathlib import Path
import json
from verify_stress44 import comps, add, scale, mul, chart

def var(i,n):return {tuple(int(j==i) for j in range(n)):F(1)}
def one(n):return {(0,)*n:F(1)}
def mon(a):return {tuple(a):F(1)}

def system(p,q,dy,dz,cut,slack):
    N=p+q;vol=[y+s for y in comps(dy,p) for s in comps(dz,q)];rows=[('vol',a) for a in vol]
    for k in range(N):
        if k==cut:continue
        rows += [('fac',k,a) for a in (y+s for y in comps(dy+int(k<p),p) for s in comps(dz+int(k>=p),q)) if a[k]==0]
    pos={r:i for i,r in enumerate(rows)};cols=[]
    for i,j in list(combinations(range(p),2))+list(combinations(range(p,N),2)):
        for beta in vol:
            if cut in (i,j) and not beta[cut]:continue
            a=list(beta);a[i]+=1;a[j]+=1;C={}
            for u,v,c in [(i,i,a[i]*(a[i]-1)),(j,j,a[j]*(a[j]-1)),(i,j,-2*a[i]*a[j])]:
                if c:
                    b=a.copy();b[u]-=1;b[v]-=1;C[pos['vol',tuple(b)]]=c
            for u in (i,j):
                if a[u]==1:
                    assert u!=cut;b=a.copy();b[u]=0;C[pos['fac',u,tuple(b)]]=1
            cols.append(C)
    count=len(cols)
    if slack:cols += [{i:1} for i in range(len(rows))]
    return rows,cols,count

def full_charts(a,b):
    p,q=len(a),len(b);N=p+q+1;ys=list(range(p));ss=list(range(p,N));out={}
    for omit in [None]+[i for i in range(N) if i!=p]:
        y=[i for i in ys if i!=omit];s=[i for i in ss if i!=omit]
        aa=[a[i] for i in y];bb=[b[j-p-1] for j in s if j!=p]
        out[omit]=(chart(aa,bb,y,s,N),y,s)
    return out

def high_target(a,b,w,rows):
    C=full_charts(a,b);T={None:scale(C[None][0],-1)}
    for i,(J,y,s) in C.items():
        if i is None:continue
        T[i]=scale(mul(J,add(*(var(j,6) for j in y)),add(*(var(j,6) for j in s))),w[i if i<3 else i-1]/4)
    return [T[None].get(r[1],0) if r[0]=='vol' else T[r[1]].get(r[2],0) for r in rows]

def radial_target(a,b,w,v,rows):
    # Low chart: a has two entries, b three. Original s0 index 2.
    # New exponent vectors (y0,y1,z0,z1,z2,h) also have length six.
    C=full_charts(a,b);M=max(v);T={};N=6
    for i,(J,y,s) in C.items():
        jj=[j-3 for j in s if j!=2];true=[j+2 for j in jj];sy=add(*(var(j,N) for j in y));sz=add(*(var(j,N) for j in true))
        # Substitute s0=1-sum(s_j) in the ORIGINAL chart polynomial.
        ss=add(one(N),*(scale(var(j+3,N),-1) for j in jj));P={}
        for alpha,c in J.items():
            k=alpha[2];aa=list(alpha);aa[2]=0;P=add(P,scale(mul(mon(aa),*[ss]*k),c))
        # J is affine in the independent s variables for two positive vertices,
        # including every reduced true facet. This checks exact cancellation.
        assert all(sum(alpha[3:])<=1 and sum(alpha[:2])==len(jj) and not alpha[2] for alpha in P)
        H={}
        for alpha,c in P.items():
            aa=[alpha[0],alpha[1],*alpha[3:],0];k=next((j for j in jj if alpha[j+3]),None)
            if k is None:H=add(H,scale(mul(mon(aa),sz),c))
            else:aa[-1]=v[k];H=add(H,scale(mon(aa),c))
        gamma=add(*(scale(var(j+2,N),v[j]) for j in jj));is_y=i is not None and i<2;is_z=i is not None and i>2
        factor=[0]*N;factor[-1]=M-(v[i-3] if is_z else 0)
        H=mul(H,gamma,*[sy]*(3+int(is_y)-len(jj)),*[sz]*int(is_z),mon(factor))
        T[None if i is None else i if is_y else i-1]=scale(H,-1 if i is None else w[i if is_y else i-1]/4)
    B=[]
    for k in range(2*M+1):
        R=[]
        for row in rows:
            P,e=(T[None],row[1]) if row[0]=='vol' else (T[row[1]],row[2])
            R.append(sum(P.get(e+(j,),0)*F(comb(k,j),comb(2*M,j)) for j in range(k+1)))
        B.append(R)
    return B

def exact_cert(rows,cols,r,data):
    if data is None:raise AssertionError('missing certificate')
    t=F(data['base']);assert t>0;idx=data['basis'];m=len(idx);N=len(rows)
    assert len(set(idx))==m and all(0<=j<len(cols) for j in idx)
    mat=[{} for _ in rows];rhs=list(map(F,r))
    for C in cols:
        for i,c in C.items():rhs[i]-=t*c
    for j,k in enumerate(idx):
        for i,c in cols[k].items():mat[i][j]=F(c)
    for i,x in enumerate(rhs):
        if x:mat[i][m]=x
    for j in range(m):
        cand=[i for i in range(j,N) if mat[i].get(j)];assert cand
        k=min(cand,key=lambda i:(len(mat[i]),abs(mat[i][j])))
        mat[j],mat[k]=mat[k],mat[j];pivot=mat[j];u=pivot[j]
        for i in range(j+1,N):
            row=mat[i]
            if j not in row:continue
            s=row[j]/u
            for k,c in pivot.items():
                z=row.get(k,0)-s*c
                if z:row[k]=z
                else:row.pop(k,None)
    assert all(not row for row in mat[m:]);ans=[F(0)]*m
    for j in reversed(range(m)):
        row=mat[j];ans[j]=(row.get(m,0)-sum(c*ans[k] for k,c in row.items() if j<k<m))/row[j]
    sol=[t]*len(cols)
    for j,c in zip(idx,ans):sol[j]+=c
    assert all(c>0 for c in sol)
    got=[F(0)]*N
    for C,c in zip(cols,sol):
        for i,z in C.items():got[i]+=c*z
    assert got==r
    return sol

def cut_functional(a,b,w):
    # On s0=0 integrate the nonnegative affine angular test s_3.
    C=full_charts(a,b);out=[]
    for i,(J,y,s) in C.items():
        s=[k for k in s if k!=2];q=F(0)
        if 5 in s:
            for alpha,c in J.items():
                if alpha[2]:continue
                A=list(alpha);A[5]+=1
                q+=c*F(prod(factorial(A[j]) for j in y+s),factorial(sum(A[j] for j in y)+len(y)-1)*factorial(sum(A[j] for j in s)+len(s)-1))
        out.append(q*(-1 if i is None else w[i if i<2 else i-1]/4))
    return out

def verify(path=Path(__file__).with_name('PowerStress44.json')):
    data=json.loads(Path(path).read_text());result=[]
    expected=[F(-6905597,5783904000),F(-125933893,131731142400)]
    for case,expect in zip(data,expected,strict=True):
        a,b,v=case['a'],case['b'],case['exponents'];w=list(map(F,case['weights']));assert all(c>0 for c in w)
        rows,cols,count=system(3,3,2,3,3,False);r=high_target(a,b,w,rows);high=exact_cert(rows,cols,r,case['high'])
        print('HIGH',a,b,len(rows),'equalities',len(cols),'strict terms PASS',flush=True)
        rr,cc,nstress=system(2,3,3,2,None,True);ww=w[3:]+w[:3];B=radial_target(b,a,ww,v,rr);M=max(v);low=[]
        for k,(R,cert) in enumerate(zip(B,case['low'],strict=True)):
            if k<M:
                assert cert is None and all(x>=0 for x in R);sol=[F(0)]*nstress+R
            else:sol=exact_cert(rr,cc,R,cert)
            low.append(sol)
        # All early Bernstein coefficients are pure nonnegative slack.
        assert len(B)==2*M+1
        parts=cut_functional(b,a,ww);assert sum(parts)==expect<0
        k=w.index(max(w));x=w[k];s=sum(w)-x;q=sum(t*t for j,t in enumerate(w) if j!=k);rho=(x*x-q)/(s*s-q);assert -F(1,3)<rho<1
        print('LOW',len(B)*len(rr),'equalities',len(B)*len(cc),'nonnegative terms; cut separator',sum(parts),'Gram',rho,'PASS',flush=True)
        result.append((rows,cols,r,high,rr,cc,B,low,parts,rho))
    return result
if __name__=='__main__':verify()
