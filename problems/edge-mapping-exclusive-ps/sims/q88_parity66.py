#!/usr/bin/env python3
"""A66 q88 extension: A36/A11 transport, A122 exact group parity.
Both size-eight origins allow companion pairs. Omitted partners permitted.
All pure residual five-cycles excluded by A7 with only three other sites.
"""
from itertools import combinations, permutations
import four6_projection90 as base
import q88_charge66 as charge


def build(profile, B, n, level=3, *, fixed_mask=None):
    if level != 3: raise ValueError('level=3 required')
    q = charge.build(profile,B,n,2,fixed_mask=fixed_mask)
    T=q.true; Z=-T; I=tuple(range(4)); S=tuple(range(4,4+n)); W=I+S
    arcs=tuple((a,b) for a in I for b in I if a!=b)
    def R(a,b):
        if a not in I or a==b:return Z
        if fixed_mask is not None and b in I:return T if fixed_mask>>arcs.index((a,b))&1 else Z
        return q.v(('R',a,b))
    def F(a,b,c):return Z if len({a,b,c})<3 else q.v(('F',*sorted((a,b)),c))
    def G(a,b,c):return Z if len({a,b,c})<3 else q.v(('G',a,*sorted((b,c))))
    def E(a,b):return Z if a==b else q.v(('E',*sorted((a,b))))
    def Q(a,b):return q.conj(E(a,b),-R(a,b))
    def Tag(i,a,v):return q.conj(R(i,a),-R(a,i),F(i,a,v)) if len({i,a,v})==3 else Z
    def Pa(v,a,b):return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
    ts={v:[(i,a,Tag(i,a,v)) for i in I for a in W if len({i,a,v})==3] for v in W}
    odd={v:q.v(('odd',v)) for v in W}
    maxu=max(6,48-4*B-2*(n+1))
    deg={v:q.thresholds([t for i,a,t in ts[v]],maxu+1) for v in W}
    red={};blue={};ordinary={};outward={};dual={};singleton={};companion={};cp={}
    for v in W:
        for i,a,t in ts[v]:
            k=(i,a,v)
            red[k]=r=q.conj(t,q.disj(*[q.conj(F(i,a,b),F(a,v,b)) for b in W if b not in (i,a,v)]))
            blue[k]=q.conj(t,-r)
            singleton[k]=q.conj(r,q.disj(*[tt for j,x,tt in ts[v] if x==a and j!=i]))
            ordinary[k]=q.v(('ordinary',*k));outward[k]=q.v(('outward',*k));dual[k]=q.v(('dual',*k)) if v in I else Z
    # A36 companion pairs may originate in EITHER nonclique row.
    for i in (2,3):
        for v in W:
            if v==i:continue
            for a,p in combinations([x for x in W if x not in (v,i)],2):
                cp[i,a,p,v]=q.conj(red[i,a,v],red[i,p,v],Pa(v,a,p),Pa(i,a,p))
    for k in red:
        i,a,v=k
        companion[k]=q.disj(*[z for (j,b,c,w),z in cp.items() if j==i and w==v and a in (b,c)])
    for v in W:
        for i,a,t in ts[v]:
            k=(i,a,v);r=red[k];bl=blue[k];s=singleton[k];o=ordinary[k];w=outward[k];d=dual[k];cc=companion[k]
            q.eq(r,q.disj(s,o,w,d,cc));q.max([s,o,w,d,cc],1)
            q.add(-o,Q(v,i))
            # A54 correction: good at recipient need not be nonresidual there.
            q.add(-w,E(v,i));q.add(-w,-R(i,v));q.add(-w,-F(v,a,i));q.add(-w,-F(v,i,a))
            if v in I:
                cand=[]
                for p in W:
                    if p in (v,a,i):continue
                    kk=(v,p,i);cand.append(q.conj(R(v,p),Pa(v,a,p),Pa(i,a,p),F(p,v,i),dual[kk],red[kk]))
                q.add(-d,*cand)
            for b in W:
                if b in (i,a,v):continue
                g=q.conj(bl,F(i,a,b));q.add(-g,-R(v,a),red.get((v,a,b),Z));q.add(-g,R(v,a),Pa(b,a,v))
            # A36 red singleton and red reverse-pair normal form.
            for j in I:
                if j in (i,a,v):continue
                both=q.conj(r,Tag(j,a,v));q.add(-both,F(j,a,i));q.add(-both,blue[j,a,v]);q.add(-both,red[j,a,i])
            for p in W:
                if p in (i,a,v):continue
                g=q.conj(r,Pa(v,a,p));q.add(-g,Pa(i,a,p));q.add(-g,F(a,p,i))
                q.add(-g,-o,F(p,v,i));q.add(-g,-o,-R(v,p));q.add(-g,-o,Pa(i,p,v))
                q.add(-g,-d,F(p,v,i));q.add(-g,-d,R(v,p))
                q.add(-g,-w,F(p,i,v));q.add(-g,-w,-R(i,p));q.add(-g,-w,Pa(v,p,i))
                q.add(-g,-cc,R(i,p));q.add(-g,-cc,F(p,i,v))
        cap=[z for k,z in ordinary.items() if k[2]==v]+[z for k,z in dual.items() if k[2]==v]+[z for k,z in singleton.items() if k[2]==v]+[z for k,z in outward.items() if k[0]==v]
        cap += [z for (i,a,p,w),z in cp.items() if w==v or i==v]
        ct=q.thresholds(cap,maxu//2+1);q.add(-ct[maxu//2+1])
        for k in range(1,maxu//2+1):q.eq(ct[k],deg[v][2*k])
    # A128: a good residual leaf has one ordinary step, one anomalous
    # step, or is a sink. At most one residual sink per path for unit rows,
    # at most two for each size-eight residual row.
    for i in I:
        sinks=[]
        for a in W:
            if a==i:continue
            good=q.conj(R(i,a),-R(a,i))
            ords=[z for (j,x,v),z in ordinary.items() if j==i and x==a]
            anoms=[z for (j,x,v),z in outward.items() if v==i and x==a]
            q.max(ords,1);q.max(ords+anoms,1,good)
            sinks.append(q.conj(good,*[-z for z in ords+anoms]))
        kap=1 if i<2 else 2
        for k,s in enumerate(q.thresholds(sinks,len(sinks))[1:],1):
            j=2*((k+kap-1)//kap);q.add(-s,deg[i][j] if j<=maxu else Z)
    # A66 pathless permutations are exactly the actual ordinary steps.
    for i in (2,3):
        for a,b in permutations([x for x in W if x!=i],2):
            q.eq(q.v(('A66pathlessTransport',i,a,b)),ordinary[i,a,b],-deg[i][2])
    # A91 odd one-path unit: no RR, and exactly two incoming residual
    # neighbours force an incoming outward anomaly. Four sites suffice.
    for v in (0,1):
        gate=q.conj(odd[v],deg[v][2],-deg[v][3]);out=[z for k,z in outward.items() if k[0]==v]
        q.max(out,0,gate)
        incoming=q.thresholds([R(i,v) for i in I if i!=v],3)
        q.add(-gate,-incoming[2],incoming[3],q.disj(*[z for k,z in outward.items() if k[2]==v]))
    # A11 paired stub colours, with arbitrary hidden mixed partners.
    pr={}
    for v,a,b in permutations(W,3):
        k=(v,a,b);pr[k]=q.v(('pr',*k));q.add(-pr[k],Pa(v,a,b))
    for v in W:
        for a in W:
            if a==v:continue
            rr=[red[i,a,v] for i,x,t in ts[v] if x==a];bb=[blue[i,a,v] for i,x,t in ts[v] if x==a]
            for b in W:
                if b in (a,v):continue
                p=Pa(v,a,b);rr.append(pr[v,a,b]);bb.append(q.conj(p,-pr[v,a,b]))
                for c in W:
                    if c not in (a,b,v):q.eq(pr[v,a,b],F(a,v,c),q.conj(p,F(a,b,c)))
            q.max(rr,1);q.max(bb,1)
        for a,b in combinations([x for x in W if x!=v],2):
            p=Pa(v,a,b);x,y=pr[v,a,b],pr[v,b,a];rr=q.conj(x,y);bb=q.conj(p,-x,-y)
            q.add(-rr,R(v,a),R(v,b))
            if v not in (2,3):q.add(-rr,-R(v,a),-R(v,b))
            imgs=[F(a,b,c) for c in W if c not in (a,b,v)]
            q.add(-rr,*imgs);q.add(-bb,*imgs)
            for c in W:
                if c in (a,b,v):continue
                g=q.conj(p,F(a,b,c));q.add(-g,Pa(c,a,b));q.eq(pr[c,a,b],-x,g);q.eq(pr[c,b,a],-y,g)
                gr=q.conj(rr,F(a,b,c));gb=q.conj(bb,F(a,b,c))
                q.add(-gr,-R(v,a),R(v,b),outward.get((v,a,c),Z));q.add(-gr,-R(v,b),R(v,a),outward.get((v,b,c),Z))
                q.add(-gr,-R(v,a),-R(v,b),cp.get((v,a,b,c),Z))
                q.add(-gb,R(c,a),R(c,b));q.add(-gb,-R(c,a),R(c,b),outward.get((c,a,v),Z));q.add(-gb,-R(c,b),R(c,a),outward.get((c,b,v),Z))
                q.add(-gb,-R(c,a),-R(c,b),cp.get((c,a,b,v),Z))
    # A122 exact projected parity: all six witness types, and the mixed
    # 10-cycle correction for each q8 row. No pure residual 5-cycle can
    # occur with at most three other deficient sites (A7).
    for v in W:
        V=tuple(x for x in W if x!=v);wit={}
        for x in V:
            ws=[R(x,v)]+[t for i,a,t in ts[v] if a==x]
            ws += [z for (i,a,w),z in ordinary.items() if i==x and w==v]
            ws += [z for (i,a,w),z in outward.items() if i==x and w==v]
            ws += [q.conj(blue[i,a,v],F(i,a,x),Pa(v,a,x)) for i,a,t in ts[v] if x not in (i,a)]
            ws += [z for (i,a,w),z in ordinary.items() if i==v and w==x]
            ws += [z for (i,a,w),z in outward.items() if i==v and w==x]
            wit[x]=q.conj(Q(v,x),q.disj(*ws))
        par=T if v in (0,1) else Z
        for x in V:
            rep=q.conj(wit[x],*[-q.conj(wit[y],G(v,x,y)) for y in V if y<x])
            par=q.xor(par,rep)
        if v in (2,3):
            # Boolean (not mod-2 matrix) diagonal of D_v^5.
            D=[[q.conj(R(v,a),R(v,b),ordinary[v,a,b]) if a!=b else Z for b in V] for a in V]
            N=len(V)
            def mul(A,B):return [[q.disj(*[q.conj(A[i][k],B[k][j]) for k in range(N)]) for j in range(N)] for i in range(N)]
            D2=mul(D,D);D3=mul(D2,D)
            for i in range(N):par=q.xor(par,q.disj(*[q.conj(D2[i][k],D3[k][i]) for k in range(N)]))
        q.eq(odd[v],par)
    return q

if __name__=='__main__':
    base.build=build
    base.main()
