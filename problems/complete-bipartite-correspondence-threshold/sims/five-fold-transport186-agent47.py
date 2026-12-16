#!/usr/bin/env python3
"""Exact rational feasible witness for strengthened t=186 transport relaxation.
Standard-library replay, with optional --audit-bounds (SciPy only suggests duals).
The support data stores no rational solution: solve its active subsystem exactly.
"""
import argparse, base64, json, zlib, heapq
from collections import defaultdict
from fractions import Fraction
from itertools import permutations, combinations
from math import lcm
from pathlib import Path


def group():
    P=list(permutations(range(5))); N=len(P); G=N*N; ix={p:i for i,p in enumerate(P)}
    M=[[ix[tuple(p[q[j]] for j in range(5))] for q in P] for p in P]; I=[r.index(0) for r in M]
    def mul(x,y):
        a,b=divmod(x,N);c,d=divmod(y,N);return M[a][c]*N+M[b][d]
    def inv(x):
        a,b=divmod(x,N);return I[a]*N+I[b]
    def anchor(x):
        a,b=divmod(x,N);return I[a]*N+M[I[a]][b]
    B=[]
    for tri in combinations(range(5),3):
        tail=sorted(set(range(5))-set(tri));z=list(range(5));z[tail[0]],z[tail[1]]=z[tail[1]],z[tail[0]];z=ix[tuple(z)]
        for eps in (1,2):
            u=list(range(5))
            for j in range(3):u[tri[j]]=tri[(j+eps)%3]
            u=ix[tuple(u)];v=I[u]
            B.extend(a*N+b for a in (u,M[u][z]) for b in (v,M[v][z]))
    B=sorted(set(B));assert len(B)==80 and set(map(inv,B))==set(B)
    adj=[]
    for j in range(4):
        p=list(range(5));p[j],p[j+1]=p[j+1],p[j];g=ix[tuple(p)];adj.append(g*N+g)
    O=[];oi=[-1]*G
    for x in range(G):
        if oi[x]>=0:continue
        q=[x];oi[x]=len(O)
        for y in q:
            a,b=divmod(y,N)
            for z in [b*N+a,anchor(y)]+[mul(mul(g,y),inv(g)) for g in adj]:
                if oi[z]<0:oi[z]=len(O);q.append(z)
                else:assert oi[z]==len(O)
        O.append(sorted(q))
    s=list(map(len,O));assert len(s)==44
    # Marginal row cap: every translate contributes equally in each parity.
    D={a//N for a in B};assert len(D)==40
    par=[sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))%2 for p in P]
    for g in D:assert sorted(par[b%N] for b in B if b//N==g)==[0,1]
    mw=[10 if a==0 else 3 if sum(p[i]!=i for i in range(5))==2 else 1 if a in D and par[a] else 0 for a,p in enumerate(P)]
    assert sum(mw)==60 and all(sum(mw[M[d][g]] for d in D)==20 for g in range(N))
    return P,G,mul,inv,B,O,oi,s,par


def build(data,audit=False):
    P,G,mul,inv,B,O1,oi1,s1,par=group();K1=44;Bset=set(B);t=186;C=9;mass=480;emax=8
    O=[];oi=[-1]*G
    for d in range(G):
        if oi[d]>=0:continue
        q=sorted(set(O1[oi1[d]])|set(O1[oi1[inv(d)]]))
        for v in q:oi[v]=len(O)
        O.append(q)
    s=list(map(len,O));K=len(s);assert K==43
    def row(d,ind,K,two=False):
        out=[0]*K
        for b in B:
            x=mul(inv(b),d)
            if two:
                for c in B:out[ind[mul(x,c)]]+=1
            else:out[ind[x]]+=1
        return out
    L1=[row(o[0],oi1,K1) for o in O1]
    L43=[row(o[0],oi,K) for o in O1];LX=[L43[oi1[inv(o[0])]] for o in O1]
    TT=[row(o[0],oi,K,True) for o in O]
    assert all(row(o[0],oi,K,True)==TT[oi[o[0]]] for o in O1)
    Qmat=[[0]*K for _ in O];cj=[0]*K
    for d in range(1,G):
        J=Bset.intersection(mul(b,d) for b in B);i=oi[d]
        if cj[i]:assert cj[i]==len(J)
        cj[i]=len(J)
        for u in J:
            for v in J:Qmat[oi[mul(u,inv(v))]][i]+=1
    cj[0]=80;assert all(TT[0][i]==s[i]*cj[i] for i in range(K))
    assert all(s1[i]*L1[i][j]%s1[j]==0 for i in range(K1) for j in range(K1))
    A=[[s1[i]*L1[i][j]//s1[j] for j in range(K1)] for i in range(K1)]
    # Direct center columns, to certify the aggregate integer constraints.
    for j,o in enumerate(O1):
        for a in o:
            hist=[0]*K1
            for b in B:hist[oi1[mul(b,a)]]+=1
            assert all(hist[i]==A[i][j] for i in range(K1))
    w=[0,0,16870295,9463168,0,77154,15337106,13266233,7058883,18998014,10148175,12039534,2720486,26036132,28159477,0,7171486,6256921,4675725,0,396434,12182789,4942316,0,3298675,13154975,2366740,4921774,2904941,0,0,0,2044063,0,0,887910,5510562,0,50292,3964978,0,2850032,0,0]
    Q=10**6;lam=1332668;scale=lcm(*s1);assert scale==720
    ep=[w[i]*(scale//s1[i]) for i in range(K1)]
    pen=[lam*scale-Q*scale*A[0][j]-sum(ep[i]*A[i][j] for i in range(K1)) for j in range(K1)]
    cap=lam*t-sum(w);assert cap==10120978 and min(pen)>=0
    cond=data['cond'];assert len(cond)==C
    for r,(lo,hi) in enumerate(cond,1):
        slack=(cap-r*Q)*scale
        ub=[min(s1[j],slack//p) if p else s1[j] for j,p in enumerate(pen)]+[min(emax*s1[i],slack//p) if p else emax*s1[i] for i,p in enumerate(ep)]
        assert len(lo)==len(hi)==88 and all(0<=a<=b<=c for a,b,c in zip(lo,hi,ub))
        if audit:audit_bounds(A,s1,t,r,ub,lo,hi)
    # Variables are normalized X and Y, integer-count h, and unnormalized shared transport U.
    V=[];bounds=[]
    def var(name,lo=0,hi=None):
        V.append(name);bounds.append((lo,hi));return len(V)-1
    x=[var(('x',i),0,t) for i in range(K)];h=[var(('h',r),0,G) for r in range(1,C+1)]
    y=[[var(('y',r,j),0,G) for j in range(K1)] for r in range(1,C+1)]
    U={};urow=defaultdict(list)
    def same_row_par(d):
        a,b=divmod(d,120)
        return (a==0 and par[b]==0) or (b==0 and par[a]==0) or (a==b and par[a]==0)
    for j in range(1,K):
        d=O[j][0];assert all(same_row_par(v)==same_row_par(d) for v in O[j]);i1=oi1[d];i2=oi1[inv(d)]
        for r in range(1,C+1):
            for z in range(r,C+1):
                if same_row_par(d) and r+z>14:continue
                if z-1>max(cond[r-1][1][44+i1],cond[r-1][1][44+i2]):continue
                if r-1>max(cond[z-1][1][44+i1],cond[z-1][1][44+i2]):continue
                for k in range(min(r,z,cj[j])+1):
                    u=var(('u',j,r,z,k),0,G*s[j]);U[j,r,z,k]=u
                    urow[j,r].append((z,k,u))
                    if z!=r:urow[j,z].append((r,k,u))
    nbase=len(V);assert nbase==3516
    eqs=[];les=[]
    def add(target,terms,b):
        row=defaultdict(int)
        for j,v in terms:row[j]+=v
        target.append(({j:v for j,v in row.items() if v},b))
    def eq(terms,b=0):add(eqs,terms,b)
    def le(terms,b=0):add(les,terms,b)
    def xx(v):return list(zip(x,v))
    def neg(v):return [-a for a in v]
    eq(xx(s),t*t);eq([(x[0],1)],t);eq([(i,1) for i in h],G);eq([(i,r+1) for r,i in enumerate(h)],80*t)
    for r in range(C):
        eq(list(zip(y[r],s1))+[(h[r],-t)])
        for j in range(K1):
            l,u=cond[r][0][j],cond[r][1][j]
            le([(y[r][j],s1[j]),(h[r],-u)]);le([(y[r][j],-s1[j]),(h[r],l)])
            l,u=cond[r][0][44+j],cond[r][1][44+j]
            le(list(zip(y[r],[s1[j]*a for a in L1[j]]))+[(h[r],-s1[j]-u)])
            le(list(zip(y[r],[-s1[j]*a for a in L1[j]]))+[(h[r],s1[j]+l)])
        eq(list(zip(y[r],L1[0]))+[(h[r],-(r+1))])
    for j in range(K1):
        eq([(y[r][j],1) for r in range(C)],t)
        eq([(y[r][j],r+1) for r in range(C)]+xx(neg(LX[j])))
    eq([(h[r],r*r) for r in range(C)]+xx(neg(TT[0])),-(160*t-G))
    for rr in TT:
        le(xx(neg(rr)),-(160*t-G));le(xx(rr),160*t-G+mass*emax);le(xx([a-b for a,b in zip(rr,TT[0])]),0)
    for rr in L43:le(xx(neg(rr)),-t);le(xx(rr),t+mass)
    for j in range(1,K):
        js=sorted({oi1[O[j][0]],oi1[inv(O[j][0])]});assert sum(s1[i] for i in js)==s[j]
        for r in range(1,C+1):
            rr=urow[j,r];eq([(u,1) for z,k,u in rr]+[(h[r-1],-s[j])])
            coeff=[sum(s1[i]*L1[i][a] for i in js) for a in range(K1)]
            eq([(u,z) for z,k,u in rr]+list(zip(y[r-1],neg(coeff))))
            coeff=[-s1[a]*sum(A[i][a] for i in js) if O1[a][0] in Bset else 0 for a in range(K1)]
            eq([(u,k) for z,k,u in rr]+list(zip(y[r-1],coeff)))
        vv=[(r,z,k,u) for (jj,r,z,k),u in U.items() if jj==j]
        eq([(u,(2 if r!=z else 1)*(r-1)*(z-1)) for r,z,k,u in vv]+xx([-s[j]*a for a in TT[j]]),-s[j]*(160*t-G))
        if cj[j]>=2:eq([(u,(2 if r!=z else 1)*k*(k-1)) for r,z,k,u in vv]+xx(neg(Qmat[j])))
    assert len(eqs)==1295 and len(les)==1801
    fr={};vr={};pr={};ar={}
    for r in range(1,C+1):fr[r]=len(eqs);eq([(h[r-1],-1)])
    btypes=[j for j in range(K1) if O1[j][0] in Bset];assert btypes==[15,20]
    for j in btypes:
        for r in range(1,C+1):vr[r,j]=len(eqs);eq([(y[r-1][j],-s1[j])])
    for i in range(1,K):
        if TT[0][i]:assert TT[0][i]%2==0;pr[i]=len(eqs);eq([(x[i],-TT[0][i]//2)])
    for j in range(1,K):
        if cj[j]<2:continue
        for r in range(2,C+1):
            for k in range(2,min(r,cj[j])+1):ar[r,j,k]=len(eqs);eq([(u,-1) for z,kk,u in urow[j,r] if kk>=k])
    assert len(eqs)==1479
    # Add only the 22 selected shape columns; all other shape weights are zero.
    for S in data['shapes']:
        assert S==sorted(set(S)) and all(0<=a<80 for a in S);r=len(S);assert 1<=r<=C
        idx=var(('shape',S));eqs[fr[r]][0][idx]=1
        vcounts=[sum(oi1[B[a]]==j for a in S) for j in btypes]
        lo,hi=cond[r-1]
        for j,v in zip(btypes,vcounts):
            assert lo[j]<=v<=hi[j]
            if v:eqs[vr[r,j]][0][idx]=v
        for a,b in combinations(S,2):
            i=oi[mul(B[a],inv(B[b]))];row0=eqs[pr[i]][0];row0[idx]=row0.get(idx,0)+1
        occ=defaultdict(int)
        for a in S:
            for b in B:occ[mul(b,B[a])]+=1
        shadow=[0]*K1
        for d,k in occ.items():
            if d==0 or k<2:continue
            shadow[oi1[d]]+=k-1
            for q in range(2,k+1):
                row0=eqs[ar[r,oi[d],q]][0];row0[idx]=row0.get(idx,0)+1
        assert all(v<=hi[44+j] for j,v in enumerate(shadow))
        assert sum(a*b for a,b in zip(ep,shadow))<=(cap-r*Q)*scale
    support=data['support_base']+list(range(nbase,len(V)))
    assert support==sorted(set(support)) and len(support)==1039
    return eqs,les,bounds,support,h


def audit_bounds(A,s,t,r,ub,goal_lo,goal_hi):
    """Re-discover valid integer coordinate bounds. Each step is EXACTLY checked."""
    import numpy as np
    from scipy.optimize import linprog
    mat=np.vstack([np.hstack([np.array(A,dtype=int),-np.eye(44,dtype=int)]),np.r_[np.ones(44,dtype=int),np.zeros(44,dtype=int)],np.r_[np.zeros(44,dtype=int),np.eye(44,dtype=int)[0]]]);b=np.array(s+[t,r-1]);D=10**10
    lo=[0]*88;hi=ub.copy()
    for _ in range(2):
        changed=0
        for j in range(88):
            if lo[j]==hi[j]:continue
            for sign in (1,-1):
                if lo[j]==hi[j]:break
                c=np.zeros(88,dtype=int);c[j]=sign
                z=linprog(c,A_eq=mat,b_eq=b,bounds=list(zip(lo,hi)),method='highs');assert z.success
                y=[int(round(v*D)) for v in z.eqlin.marginals]
                exact=sum(int(v)*a for v,a in zip(b,y))
                for k in range(88):
                    p=(D*sign if k==j else 0)-sum(y[i]*int(mat[i,k]) for i in range(46))
                    exact+=p*(lo[k] if p>=0 else hi[k])
                lb=-((-exact)//D)
                if sign==1 and lb>lo[j]:lo[j]=lb;changed+=1
                if sign==-1 and -lb<hi[j]:hi[j]=-lb;changed+=1
            assert lo[j]<=hi[j]
        if not changed:break
    assert all(a>=b and c<=d for a,b,c,d in zip(lo,goal_lo,hi,goal_hi)),r


def reconstruct(eqs,les,bounds,J,tight):
    """Exact sparse Markowitz elimination; no external linear algebra."""
    loc={j:i for i,j in enumerate(J)};n=len(J);rows={};bb={};cols=[set() for _ in J]
    for i,(row,b) in enumerate(eqs+[les[i] for i in tight]):
        rr={loc[j]:Fraction(v) for j,v in row.items() if j in loc and v}
        if not rr:assert b==0;continue
        rows[i]=rr;bb[i]=Fraction(b)
        for j in rr:cols[j].add(i)
    heap=[(len(v),i) for i,v in rows.items()];heapq.heapify(heap);piv=[]
    for _ in range(n):
        cands=[];tmp=[]
        for _ in range(40):
            while heap and (heap[0][1] not in rows or heap[0][0]!=len(rows[heap[0][1]])):heapq.heappop(heap)
            if not heap:break
            sz,i=heapq.heappop(heap)
            if i in tmp:continue
            tmp.append(i)
            for j,v in rows[i].items():cands.append(((sz-1)*(len(cols[j])-1),0 if abs(v)==1 else 1,sz,len(cols[j]),i,j))
            if sz==1:break
        assert cands;_,_,_,_,i,j=min(cands)
        for i0 in tmp:
            if i0!=i:heapq.heappush(heap,(len(rows[i0]),i0))
        row=rows.pop(i);b=bb.pop(i);p=row.pop(j);piv.append((j,{k:v/p for k,v in row.items()},b/p))
        for k in row:cols[k].remove(i)
        cols[j].remove(i)
        for ii in list(cols[j]):
            rr=rows[ii];v=rr.pop(j)/p;bb[ii]-=v*b;cols[j].remove(ii)
            for k,w in row.items():
                if k in rr:
                    x=rr[k]-v*w
                    if x:rr[k]=x
                    else:del rr[k];cols[k].remove(ii)
                else:rr[k]=-v*w;cols[k].add(ii)
            if not rr:assert bb[ii]==0;del rows[ii];del bb[ii]
            else:heapq.heappush(heap,(len(rr),ii))
    assert not rows;sol=[None]*n
    for j,row,b in reversed(piv):sol[j]=b-sum(v*sol[k] for k,v in row.items())
    assert all(v>0 for v in sol);den=lcm(*(v.denominator for v in sol));x={j:int(v*den) for j,v in zip(J,sol)}
    # Full exact verification, not just active subsystem.
    assert all(sum(a*x.get(j,0) for j,a in row.items())==b*den for row,b in eqs)
    assert all(sum(a*x.get(j,0) for j,a in row.items())<=b*den for row,b in les)
    assert all(lo*den<=x.get(j,0) and (hi is None or x.get(j,0)<=hi*den) for j,(lo,hi) in enumerate(bounds))
    return den,x


def main():
    p=argparse.ArgumentParser();p.add_argument('--audit-bounds',action='store_true');p.add_argument('--support',type=Path,default=Path(__file__).with_name('five-fold-transport186-support-agent47.b64'));args=p.parse_args()
    data=json.loads(zlib.decompress(base64.b64decode(args.support.read_text())))
    eqs,les,bounds,J,h=build(data,args.audit_bounds);den,x=reconstruct(eqs,les,bounds,J,data['tight_ineq'])
    assert str(den)==data['den']
    print('PASS exact t=186 relaxed witness:',len(J),'positive variables;',len(data['shapes']),'shape types;',len(str(den)),'denominator digits')
    print('multiplicity histogram:',[round(x.get(j,0)/den,6) for j in h])
    print('Not a covering construction. No exclusion of 186 centers.')

if __name__=='__main__':main()
