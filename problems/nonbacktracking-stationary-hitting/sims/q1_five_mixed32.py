#!/usr/bin/env python3
"""Exact mixed-degree independent five-spoke residual certificate."""
from fractions import Fraction as Q
from itertools import product, permutations
from math import gcd, ceil, floor
from collections import Counter
from q1_five_boundary32 import conduct, firstcap, data

N=5
PROFILES=[(10,(3,3,3,3,4)),(10,(3,3,3,3,5)),(10,(3,3,3,4,4)),
          (10,(3,3,4,4,4)),(10,(3,4,4,4,4)),(11,(3,3,3,3,4)),
          (11,(3,3,3,4,4))]

def patterns(d,bs,hs):
    c,maxfs,mincaps=data(d,bs);S=sum(c);R=[1/x for x in c]
    emax=Q(2*N,d*(sum(bs)+N))
    pats=[]
    for r in range(3,d):
        fr=max(firstcap(r,s) for s in range(3,d))
        cs=[conduct(b,r) for b in bs]
        opts=[range(min(h,r if b==r else 1)+1) for h,b in zip(hs,bs)]
        for w in product(*opts):
            a=sum(w)
            if not 1<=a<=r:continue
            hvec=tuple(m*h for m,h in zip(w,cs));C=sum(hvec);capz=C+(r-a)*fr
            contr=tuple(h-h*h/capz for h in hvec)
            if any(contr[i]+(hs[i]-w[i])*maxfs[i]<=mincaps[i] for i in range(N) if w[i]):continue
            # Saturated-star necessary inequality from weighted average of Green entries.
            if a==r:
                theta=[h/C for h in hvec]
                s0=1/C+sum(theta[i]*(R[i]*(1-R[i])-(1-Q(1,bs[i])-Q(1,r))*(Q(1,bs[i])+Q(1,r))) for i in range(N))
                slope=sum(theta[i]*((1-Q(1,bs[i])-Q(1,r))*(2 if bs[i]==r else 1)-R[i]) for i in range(N))
                if s0+max(Q(0),slope)*emax<1/S:continue
            pats.append((w,r,contr,capz,C,fr))
    return pats,c,maxfs,mincaps

def coverings(d,bs):
    hs=tuple(b-1 for b in bs)
    pats,c,maxfs,mincaps=patterns(d,bs,hs)
    # First supported boundary index; then canonical order within each group.
    pats.sort(key=lambda p:(next(i for i,w in enumerate(p[0]) if w),-sum(p[2]),p[0],p[1]))
    groups=[[j for j,p in enumerate(pats) if p[0][i]] for i in range(N)]
    rem=list(hs);cap=[Q(0)]*N;chosen=[]
    def go(last):
        if not any(rem):yield tuple(chosen);return
        i=next(i for i,w in enumerate(rem) if w)
        for k in groups[i]:
            if k<last:continue
            w,r,contr,*_=pats[k]
            if any(wj>rj for wj,rj in zip(w,rem)):continue
            for j in range(N):rem[j]-=w[j];cap[j]+=contr[j]
            if all(cap[j]+rem[j]*maxfs[j]>mincaps[j] for j in range(N)):
                chosen.append(pats[k]);yield from go(k);chosen.pop()
            for j in range(N):rem[j]+=w[j];cap[j]-=contr[j]
    yield from go(0)

def canonical_cover(bs,ws,rs):
    orig=tuple(sorted(zip(rs,ws)))
    for p in permutations(range(N)):
        if tuple(bs[i] for i in p)!=bs:continue
        if orig>tuple(sorted((r,tuple(w[i] for i in p)) for w,r in zip(ws,rs))):return False
    return True

def label_options(bs,ws,rs):
    n=len(ws);cubic_edges=[];partners=[set() for _ in range(n)];cubic=set()
    for i,b in enumerate(bs):
        if b!=3:continue
        ix=[j for j in range(n) if ws[j][i]]
        if len(ix)!=2 or any(ws[j][i]!=1 for j in ix):return
        z,w=ix;cubic_edges.append((i,z,w));partners[z].add(rs[w]);partners[w].add(rs[z]);cubic|={z,w}
    if any(len(s)>1 for s in partners):return
    zs=sorted(cubic);opts=[[1,2] if rs[z]==3 else [1] for z in zs]
    for ll in product(*opts):
        lab=dict(zip(zs,ll));pa=[set() for _ in range(n)]
        for i,z,w in cubic_edges:pa[z].add(lab[w]);pa[w].add(lab[z])
        if any(len(s)>1 for s in pa):continue
        L=[[0]*N for _ in range(n)];free=[]
        for i,z,w in cubic_edges:L[z][i]=lab[z];L[w][i]=lab[w]
        for z in range(n):
            for i,b in enumerate(bs):
                if b==3 or not ws[z][i]:continue
                if ws[z][i]>1:L[z][i]=2
                elif b!=rs[z]:L[z][i]=1
                else:free.append((z,i))
        for f in product((1,2),repeat=len(free)):
            for (z,i),l in zip(free,f):L[z][i]=l
            yield tuple(tuple(l) for l in L)

def affine_known(d,bs,ws,rs,L):
    n=len(rs);R=[1-Q(1,d)-Q(1,b) for b in bs];c=[1/r for r in R];S=sum(c)
    x=[(r*(1-r),-r) for r in R];a=[sum(w) for w in ws]
    known={};eq=[]
    def setk(i,j,co):
        p=tuple(sorted((i,j)));co=tuple(co)
        if p in known and known[p]!=co:eq.append(tuple(u-v for u,v in zip(known[p],co)))
        else:known[p]=co
    for i in range(N):setk(i,i,x[i])
    # Cubic two-neighbor identity and exact row equation.
    for i,b in enumerate(bs):
        if b!=3:continue
        z,w=[j for j in range(n) if ws[j][i]]
        h,k=conduct(3,rs[z]),conduct(3,rs[w]);T,V=1/h,1/k;e,f=L[z][i],L[w][i]
        gz=(x[i][0]+T*(1-R[i]-T),x[i][1]-T*((1+e)+R[i]*(e*h-f*k)))
        gw=(x[i][0]+V*(1-R[i]-V),x[i][1]-V*((1+f)+R[i]*(f*k-e*h)))
        rz=(T*(1-T),-e*T);rw=(V*(1-V),-f*V)
        Giz=tuple((u+v-r)/2 for u,v,r in zip(x[i],gz,rz))
        Giw=tuple((u+v-r)/2 for u,v,r in zip(x[i],gw,rw))
        Gzw=tuple(((c[i]+h+k)*u-h*v)/k for u,v in zip(Giz,gz))
        setk(z+N,z+N,gz);setk(w+N,w+N,gw)
        setk(i,z+N,Giz);setk(i,w+N,Giw);setk(z+N,w+N,Gzw)
    # Grounded row at every saturated hidden vertex fixes its diagonal.
    for z,r in enumerate(rs):
        if a[z]!=r:continue
        C=sum(ws[z][i]*conduct(b,r) for i,b in enumerate(bs) if ws[z][i]);g=[Q(2),Q(0)]
        for i,b in enumerate(bs):
            if not ws[z][i]:continue
            h=conduct(b,r);T=1/h;e=L[z][i]
            for k,q in enumerate((T*(1-T),-e*T)):g[k]+=ws[z][i]*h*(x[i][k]-q)
        setk(z+N,z+N,tuple(v/C for v in g))
    def fill_edges():
        for z,r in enumerate(rs):
            gz=known.get((z+N,z+N))
            if gz is None:continue
            for i,b in enumerate(bs):
                if not ws[z][i]:continue
                T=1-Q(1,b)-Q(1,r);rr=(T*(1-T),-L[z][i]*T)
                setk(i,z+N,tuple((u+v-q)/2 for u,v,q in zip(x[i],gz,rr)))
    fill_edges()
    # Exact weighted sum of hidden diagonals at every independent A vertex.
    diag_eq=[]
    for i,b in enumerate(bs):
        H=[ws[z][i]*conduct(b,rs[z]) if ws[z][i] else Q(0) for z in range(n)]
        p=[sum(ws[z][i]*(Q(1,b)+Q(1,rs[z])) for z in range(n)),-sum(ws[z][i]*L[z][i] for z in range(n))]
        B=((2*c[i]+sum(H))*x[i][0]+p[0]-2,(2*c[i]+sum(H))*x[i][1]+p[1])
        diag_eq.append((H,B))
    for _ in range(n+1):
        for H,B in diag_eq:
            unknown=[z for z in range(n) if H[z] and (z+N,z+N) not in known]
            if len(unknown)>1:continue
            rem=[B[k]-sum(H[z]*known[(z+N,z+N)][k] for z in range(n) if H[z] and (z+N,z+N) in known) for k in range(2)]
            if not unknown:eq.append(tuple(rem))
            else:
                z=unknown[0];setk(z+N,z+N,tuple(v/H[z] for v in rem))
    fill_edges()
    # Propagate the known grounded rows at A (no assumptions on deeper graph).
    for _ in range(2):
        for i,b in enumerate(bs):
            H=[ws[z][i]*conduct(b,rs[z]) if ws[z][i] else Q(0) for z in range(n)]
            D=c[i]+sum(H)
            for j in range(n+N):
                gij=known.get(tuple(sorted((i,j))))
                unk=[z for z in range(n) if H[z] and tuple(sorted((z+N,j))) not in known]
                if gij is not None and len(unk)<=1:
                    rem=[D*gij[k]-(1 if i==j and k==0 else 0)-sum(H[z]*known[tuple(sorted((z+N,j)))][k] for z in range(n) if H[z] and tuple(sorted((z+N,j))) in known) for k in range(2)]
                    if not unk:eq.append(tuple(rem))
                    else:
                        z=unk[0];setk(z+N,j,tuple(v/H[z] for v in rem))
                elif gij is None and not unk:
                    setk(i,j,tuple((sum(H[z]*known[tuple(sorted((z+N,j)))][k] for z in range(n) if H[z])+(1 if i==j and k==0 else 0))/D for k in range(2)))
    ineq=[]
    for i in range(n+N):
        gi=known.get((i,i))
        if gi is not None:ineq.append((gi[0]-1/S,gi[1]))
        s=[sum(c[j]*known[tuple(sorted((i,j)))][k] for j in range(N) if tuple(sorted((i,j))) in known) for k in range(2)]
        if all(tuple(sorted((i,j))) in known for j in range(N)):eq.append((s[0]-1,s[1]))
        else:ineq.append((1-s[0],-s[1]))
    for (i,j),g in known.items():
        if i==j:continue
        ineq.append(g)
        for k in (i,j):
            if (k,k) in known:ineq.append(tuple(u-v for u,v in zip(known[(k,k)],g)))
    return known,eq,ineq,c

def init_interval(d,bs,ws,rs,L,cap,known,eq,ineq,c):
    n=len(rs);a=[sum(w) for w in ws]
    mS=N+sum(ws[z][i]*L[z][i] for z in range(n) for i in range(N))+ceil(Q(sum(rs)-sum(a),2))
    lo=Q(0);hi=Q(N,d*mS);S=sum(c)
    for p,q in eq:
        if q:
            e=-p/q;lo=max(lo,e);hi=min(hi,e)
        elif p:return None
    for p,q in ineq:
        if q>0:lo=max(lo,-p/q)
        elif q<0:hi=min(hi,p/(-q))
        elif p<0:return None
    if hi<=0 or hi<lo:return None
    for i,b in enumerate(bs):
        R=1/c[i];minG=1/S+(1-c[i]/S)**2/(c[i]+cap[i]-c[i]**2/S)
        hi=min(hi,(R*(1-R)-minG)/R)
    if hi<=0 or hi<lo:return None
    if lo>0:
        step=d//gcd(d,N)
        if ceil(1/hi/step)>floor(1/lo/step):return None
    return lo,hi

def hidden_candidates(d,bs):
    cnt=Counter();out=[]
    for cov in coverings(d,bs):
        cnt['cover']+=1
        pp=sorted(cov,key=lambda p:(p[1],p[0]));ws=tuple(p[0] for p in pp);rs=tuple(p[1] for p in pp);n=len(rs)
        psets=[set() for _ in range(n)];ok=True
        for i,b in enumerate(bs):
            if b!=3:continue
            zs=[z for z in range(n) if ws[z][i]]
            if len(zs)!=2:ok=False;break
            z,w=zs;psets[z].add(rs[w]);psets[w].add(rs[z])
        if not ok or any(len(s)>1 for s in psets):cnt['signature']+=1;continue
        if not canonical_cover(bs,ws,rs):cnt['sym']+=1;continue
        cnt['canon']+=1;cap=[sum(p[2][i] for p in pp) for i in range(N)]
        for L in label_options(bs,ws,rs):
            cnt['labels']+=1
            known,eq,ineq,c=affine_known(d,bs,ws,rs,L)
            interval=init_interval(d,bs,ws,rs,L,cap,known,eq,ineq,c)
            if interval is None:cnt['local']+=1;continue
            cnt['survive']+=1;out.append((ws,rs,L,interval))
    print('MIX',d,bs,dict(cnt),flush=True)
    return out

if __name__=='__main__':
    for d,bs in PROFILES:
        assert not hidden_candidates(d,bs), (d,bs)
    print('All mixed independent profiles excluded.')
