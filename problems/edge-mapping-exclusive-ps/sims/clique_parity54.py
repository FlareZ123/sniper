#!/usr/bin/env python3
"""Finite necessary CNFs for clique residual rows and exact projected parity.
See im-results/agent54-parity-witness.md. No hidden vertex bound is imposed.
A SAT model is a relaxation only; UNSAT requires checked LRAT and bridge review.
"""
from functools import lru_cache
from itertools import combinations, permutations, product
from pathlib import Path
import argparse, concurrent.futures, hashlib, json, subprocess, sys
from sparse18 import CNF
from five_unit_ledger54 import feasible, canonical_masks

def arcs_for(s):
    return tuple((i,j) for i in range(s) for j in range(s) if i!=j)

def get_arcs(s,mask):
    return {e for k,e in enumerate(arcs_for(s)) if mask>>k&1}

def general_masks(qs):
    s=len(qs); aa=arcs_for(s); bits={a:1<<k for k,a in enumerate(aa)}
    maps=[tuple(bits[p[i],p[j]] for i,j in aa) for p in permutations(range(s))
          if all(qs[i]==qs[p[i]] for i in range(s))]
    seen=set()
    for m in range(1<<len(aa)):
        if m in seen:continue
        ix=[k for k in range(len(aa)) if m>>k&1]
        orb={sum(p[k] for k in ix) for p in maps}
        seen.update(orb)
        yield min(orb)

def projection_bound(qs,mask):
    s=len(qs); arcs=get_arcs(s,mask)
    bs=[sum((i,j) in arcs and (j,i) in arcs for j in range(s) if j!=i) for i in range(s)]
    B=sum(bs)//2
    if tuple(qs)==(4,)*5 and B==0:
        rows=feasible(mask)
        return max(rows,default=-1)
    # Every active/exposed saturated vertex costs at least 2 in u+2z;
    # every odd saturated vertex costs at least 4. At most 2B extra
    # mutual-image labels are unexposed and tagless. Each row has at most
    # one good zero membership; for a q4 row with b=0 none.
    Hmin=sum(b<q for b,q in zip(bs,qs))
    Zmax=sum(b>0 or q==3 for b,q in zip(bs,qs))
    Smin=7-s
    # All saturated residual leaves and all images: at most Q-e plus
    # unused residual-row image slots, bounded by total external capacity.
    # A sharper A58 image-pair bound is Q + sum(k) - e when all rows q4.
    n=sum(qs)-Hmin-Smin+Zmax
    if tuple(qs)==(4,)*5:n=min(n,25-len(arcs))
    return n

def build(qs,mask,n,level=3):
    q=CNF(); T=q.true; Z=-T
    s=len(qs); S=tuple(range(s)); P=tuple(range(s,s+n)); V=S+P
    arcs=get_arcs(s,mask); mutual={tuple(sorted(e)) for e in arcs if e[::-1] in arcs}; B=len(mutual)
    out={i:[j for j in S if (i,j) in arcs] for i in S}
    inc={i:[j for j in S if (j,i) in arcs] for i in S}
    bc={i:sum((i,j) in arcs for j in inc[i]) for i in S}
    cap={i:2*qs[i]-qs[i]*(qs[i]-1)//2 for i in S}
    @lru_cache(None)
    def R(a,b):
        if a not in S or a==b:return Z
        if b in S:return T if (a,b) in arcs else Z
        return q.v(('R',a,b))
    @lru_cache(None)
    def E(a,b):return Z if a==b else q.v(('E',*sorted((a,b))))
    @lru_cache(None)
    def F(a,b,c):return Z if len({a,b,c})<3 else q.v(('F',*sorted((a,b)),c))
    @lru_cache(None)
    def G(a,b,c):return Z if len({a,b,c})<3 else q.v(('G',a,*sorted((b,c))))
    @lru_cache(None)
    def Q(a,b):return q.conj(E(a,b),-R(a,b))
    @lru_cache(None)
    def Tag(i,a,v):return q.conj(R(i,a),-R(a,i),F(i,a,v))
    @lru_cache(None)
    def Pa(v,a,b):
        if len({v,a,b})<3:return Z
        return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b))
    @lru_cache(None)
    def red(i,a,v):
        t=Tag(i,a,v)
        if t==Z:return Z
        return q.conj(t,q.disj(*[q.conj(F(i,a,b),F(a,v,b)) for b in V if b not in (i,a,v)]))
    @lru_cache(None)
    def blue(i,a,v):return q.conj(Tag(i,a,v),-red(i,a,v))
    tags={v:[Tag(i,a,v) for i in S for a in V if a not in (i,v) and i!=v] for v in V}
    for i in S:
        if len(out[i])>qs[i]:q.add();continue
        q.exact([R(i,a) for a in P],qs[i]-len(out[i]))
    # Residual columns sorted, padded projection labels isolated.
    for a,b in zip(P,P[1:]):
        for i in S:
            same=q.conj(*[q.disj(q.conj(R(j,a),R(j,b)),q.conj(-R(j,a),-R(j,b))) for j in S if j<i])
            q.add(-same,-R(i,a),R(i,b))
    use={}
    for v in P:
        us=[R(i,v) for i in S]+[q.conj(q.disj(R(a,b),R(b,a)),F(a,b,v))
                               for a,b in combinations(V,2) if v not in (a,b) and (a in S or b in S)]
        use[v]=q.disj(*us)
        for a in V:
            if a!=v:q.add(use[v],-E(v,a))
    for a,b in combinations(V,2):
        e=E(a,b);q.add(-R(a,b),e);q.add(-R(b,a),e)
        fs=[F(a,b,c) for c in V if c not in (a,b)]
        for f in fs:q.add(-f,e)
        q.max(fs,2);q.min(fs,2,q.disj(R(a,b),R(b,a)))
    for a in V:
        vs=[b for b in V if b!=a]
        for b,c in combinations(vs,2):
            g=G(a,b,c);f,h=F(a,b,c),F(a,c,b)
            q.add(-g,Q(a,b));q.add(-g,Q(a,c));q.add(-g,f,h);q.add(-g,-f,-h)
            q.add(-Q(a,b),-f,g);q.add(-Q(a,c),-h,g)
            q.add(-R(a,b),-R(a,c),f,h)
            if a in S and qs[a]==4 and not out[a]:q.add(-R(a,b),-R(a,c),-f,-h)
        for b,c,d in combinations(vs,3):
            x,y,z=G(a,b,c),G(a,b,d),G(a,c,d)
            q.add(-x,-y,z);q.add(-x,-z,y);q.add(-y,-z,x)
        for b in vs:
            gs=[G(a,b,c) for c in vs if c!=b];q.max(gs,4)
            ins=[q.conj(G(a,b,c),F(a,c,b)) for c in vs if c!=b]
            outs=[F(a,b,c) for c in vs if c!=b];q.max(ins,2)
            gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
            for k in (3,4):q.add(-gt[k],it[k-2]);q.add(-gt[k],ot[k-2])
    zeros={}
    for i in S:
        vs=[a for a in V if a!=i]
        ext=[q.conj(R(i,a),-R(i,b),F(i,a,b)) for a in vs for b in vs if a!=b]
        rec=[q.conj(R(i,a),R(i,b),F(i,a,b),F(i,b,a)) for a,b in combinations(vs,2)]
        q.exact(ext+rec,cap[i])
        for v in vs:
            zi=zeros[i,v]=q.conj(R(i,v),-q.disj(*[Tag(i,a,v) for a in vs if a!=v]))
            if qs[i]==4:
                q.add(-R(i,v),*[q.conj(R(i,a),F(i,a,v)) for a in vs if a!=v])
                q.add(-zi,*[F(i,a,v) for a in S if a not in (i,v) and (i,a) in arcs and (a,i) in arcs])
        q.max([q.conj(zeros[i,v],-R(v,i)) for v in vs],1 if bc[i] or qs[i]==3 else 0)
    # A127: common residual leaf of a mutually residual pair must occur
    # in the mutual edge image. All such image labels are represented.
    for a,b in mutual:
        for v in V:
            if v not in (a,b):q.add(-R(a,v),-R(b,v),F(a,b,v))
    odd={v:q.v(('odd',v)) for v in V}
    def parity(xs):
        p=Z
        for x in xs:p=q.disj(q.conj(p,-x),q.conj(-p,x))
        return p
    q.min(list(odd.values()),7);q.add(parity(odd.values()))
    deg={}
    for v in V:
        lim=sum(max(qs[i]-1,cap[i]) for i in S if i!=v)
        d=deg[v]=q.thresholds(tags[v],lim+1)
        q.add(-d[lim+1])
        for k in range(1,lim+1,2):q.add(-d[k],d[k+1])
        if v in S:
            if bc[v]<qs[v]:q.add(d[2])
            if B==0 and tuple(qs)==(4,)*5:q.add(-odd[v],d[4])
        else:
            ct=tags[v]+[zeros[i,v] for i in S]
            q.min(ct,4,odd[v]);q.add(-odd[v],use[v])
    if B==0 and tuple(qs)==(4,)*5:
        # Exact necessary row-slot state relaxation, retaining support interval.
        led=feasible(mask); vecs={}
        for m,rs in led.items():
            for u,mark,D in rs:
                if u not in vecs:vecs[u]=[m,m]
                else:vecs[u]=[min(vecs[u][0],m),max(vecs[u][1],m)]
        gates=[]
        for u,(lo,hi) in sorted(vecs.items()):
            g=q.v(('ledger',u));gates.append(g)
            for i,k in enumerate(u):
                q.add(-g,deg[i][k]);q.add(-g,-deg[i][k+1])
            q.min(list(use.values()),lo,g);q.max(list(use.values()),hi,g)
        q.add(*gates)
    # A61/A7 actual clean and eligible near-clean marked bundles.
    marks={}
    for i in S:
        if qs[i]!=4:continue
        if not out[i]:eligible=T
        elif len(out[i])==1 and bc[i]==0:
            j=out[i][0];ts=q.thresholds([q.conj(R(i,a),F(i,a,j)) for a in P],2)
            eligible=q.conj(ts[1],-ts[2])
        else:eligible=Z
        ms=[]
        for v in P:
            m=q.v(('mark',i,v));marks[i,v]=m;ms.append(m)
            q.add(-m,eligible);q.add(-m,R(i,v))
            hs=[]
            for a in V:
                if a in (i,v):continue
                internal=q.thresholds([q.conj(R(i,b),F(i,a,b)) for b in V if b not in (i,a)],2)[2]
                hs.append(q.conj(Tag(i,a,v),internal))
            q.min(hs,2,m)
        q.exact(ms,1,eligible)
    for v in P:
        ms=[m for (i,w),m in marks.items() if w==v]
        mt=q.thresholds(ms,len(ms))
        ct=tags[v]+[zeros[i,v] for i in S]
        for k in range(1,len(mt)):
            q.min(tags[v],2*k,mt[k])
            q.min(ct,4+2*k,q.conj(mt[k],odd[v]))
    # Every good residual source has exactly one red and one blue tag.
    ordinary_source={};anomaly_source={};sink_source={};rds={};bls={}
    for i in S:
        for a in V:
            if i==a:continue
            good=q.conj(R(i,a),-R(a,i))
            if good==Z:continue
            o=q.v(('ordinary_source',i,a));an=q.v(('anomaly_source',i,a));sk=q.v(('sink_source',i,a))
            ordinary_source[i,a]=o;anomaly_source[i,a]=an;sink_source[i,a]=sk
            q.exact([o,an,sk],1,good)
            for t in (o,an,sk):q.add(-t,good)
            for v in V:
                if v not in (i,a):
                    rds[i,a,v]=red(i,a,v);bls[i,a,v]=blue(i,a,v)
            q.exact([x for (j,b,v),x in rds.items() if j==i and b==a],1,good)
            q.exact([x for (j,b,v),x in bls.items() if j==i and b==a],1,good)
    single={}
    for v in V:
        for a in V:
            if a==v:continue
            ts=[Tag(i,a,v) for i in S if i not in (a,v)]
            single[v,a]=q.thresholds(ts,2)[2]
            q.max(ts,2)
            q.exact([red(i,a,v) for i in S if i not in (a,v)],1,single[v,a])
    ordinary={};dual={};outward={};sr={}
    for (i,a,v),rd in rds.items():
        ot=ordinary[i,a,v]=q.conj(rd,ordinary_source[i,a])
        st=sr[i,a,v]=q.conj(rd,single[v,a])
        parts=[q.conj(rd,Pa(v,a,p),R(v,p),F(p,v,i)) for p in V if p not in (i,a,v)]
        dt=dual[i,a,v]=q.disj(*parts)
        q.max([ot,st,dt],1)
        at=outward[i,a,v]=q.conj(rd,-ot,-st,-dt)
        q.add(-rd,-anomaly_source[i,a],single[v,a])
        q.add(-at,sink_source[i,a]);q.add(-dt,sink_source[i,a])
        q.add(-ot,E(i,v));q.add(-ot,-R(v,i));q.add(-ot,-G(v,a,i))
        q.add(-at,E(i,v));q.add(-at,-R(i,v))
        # A11 correction: do NOT forbid R(v,i) for outward anomalies.
        q.add(-at,-F(v,a,i));q.add(-at,-F(v,i,a))
    for (i,a,v),rd in rds.items():
        ot,dt,at=ordinary[i,a,v],dual[i,a,v],outward[i,a,v]
        for b in V:
            if b in (i,a,v):continue
            q.add(-bls[i,a,v],-F(i,a,b),Pa(v,a,b),Tag(b,a,v))
            z=q.conj(rd,Pa(v,a,b))
            q.add(-z,F(a,b,i));q.add(-z,Pa(i,a,b))
            q.add(-z,F(b,v,i),F(b,i,v));q.add(-z,-F(b,v,i),-F(b,i,v))
            g=q.conj(z,F(b,v,i),-R(v,b))
            q.add(-g,ot);q.add(-g,Pa(i,b,v));q.add(-g,F(v,b,i))
            d=q.conj(z,F(b,v,i),R(v,b))
            q.add(-d,dt);q.add(-d,dual.get((v,b,i),Z))
            h=q.conj(z,F(b,i,v))
            q.add(-h,-R(i,b));q.add(-h,at);q.add(-h,Pa(v,b,i));q.add(-h,F(i,b,v))
    for i in S:
        ss=[x for (j,a),x in sink_source.items() if j==i]
        aa=[x for (j,a),x in anomaly_source.items() if j==i]
        for k,t in enumerate(q.thresholds(ss,len(ss))[1:],1):
            q.add(-t,deg[i][2*k] if 2*k<len(deg[i]) else Z)
        for k,t in enumerate(q.thresholds(aa,len(aa))[1:],1):
            need=2*((k+1)//2);q.add(-t,deg[i][need] if need<len(deg[i]) else Z)
    for v in V:
        # A11 exact local path capacity; companions impossible in cliques.
        load=[x for (i,a,w),x in ordinary.items() if w==v]+[x for (i,a,w),x in dual.items() if w==v]+[single[v,a] for a in V if a!=v]
        load += [x for (i,a,w),x in outward.items() if i==v]
        pm=(len(deg[v])-1)//2
        lt=q.thresholds(load,pm+1);q.add(-lt[pm+1])
        for k in range(1,pm+1):q.add(-lt[k],deg[v][2*k]);q.add(lt[k],-deg[v][2*k])
    # Represented paths, exact two-step theorem and source classification.
    for v in V:
        vs=[a for a in V if a!=v]
        for a in vs:
            ps=[Pa(v,a,b) for b in vs if b!=a]
            ts=[Tag(i,a,v) for i in S if i not in (a,v)]
            q.max(ps+ts,2)
            full=q.thresholds([G(a,v,b) for b in vs if b!=a],4)[4]
            q.min(ps+ts,2,full)
        for a,b in combinations(vs,2):
            p=Pa(v,a,b);q.add(-p,-F(v,a,b));q.add(-p,-F(v,b,a))
        for a,b,c in combinations(vs,3):q.add(-Pa(v,a,b),-Pa(v,b,c),-Pa(v,c,a))
        for a,b,c,d in combinations(vs,4):
            for x,y,z in ((b,c,d),(b,d,c),(c,b,d)):
                q.add(-Pa(v,a,x),-Pa(v,x,y),-Pa(v,y,z),-Pa(v,z,a))
        for b in vs:
            for a,c in combinations([x for x in vs if x!=b],2):
                p=q.conj(Pa(v,a,b),Pa(v,b,c));f,h=F(a,b,c),F(b,c,a)
                q.add(-p,f,h);q.add(-p,-f,-h)
                for x,y,fl in ((a,c,f),(c,a,h)):
                    o=F(v,x,y);t=Tag(y,x,v);g=q.conj(p,fl)
                    q.add(-g,o,t);q.add(-g,-o,-t);q.add(-g,-F(v,y,x))
                    for z in vs:
                        if z not in (x,b):q.add(-g,-t,-Pa(v,x,z))
                    if (v,x) in ordinary_source:
                        q.add(-g,-R(v,x),-o,ordinary_source[v,x])
                        q.add(-g,-R(v,x),-t,anomaly_source[v,x])
    if level>=2:
        # Per-stub red/blue colours. A11: omitted other image => mixed
        # edge, with no red residual endpoint; all RR/BB images visible.
        def colour(v,a,b,x):return q.v(('stub_red',v,*sorted((a,b)),x))
        rslots={(v,a):[red(i,a,v) for i in S if i not in (a,v)] for v in V for a in V if a!=v}
        bslots={(v,a):[blue(i,a,v) for i in S if i not in (a,v)] for v in V for a in V if a!=v}
        for v in V:
            vs=[a for a in V if a!=v]
            for a,b in combinations(vs,2):
                p=Pa(v,a,b);ca,cb=colour(v,a,b,a),colour(v,a,b,b)
                rslots[v,a].append(q.conj(p,ca));bslots[v,a].append(q.conj(p,-ca))
                rslots[v,b].append(q.conj(p,cb));bslots[v,b].append(q.conj(p,-cb))
                other=[F(a,b,w) for w in V if w not in (a,b,v)]
                q.add(-p,*other,ca,cb);q.add(-p,*other,-ca,-cb)
                q.add(-p,*other,-R(v,a),-ca);q.add(-p,*other,-R(v,b),-cb)
                q.add(-p,-ca,-cb,R(v,a),R(v,b))
                for w in V:
                    if w in (a,b,v):continue
                    g=q.conj(p,F(a,b,w))
                    q.add(-g,Pa(w,a,b))
                    for x,c in ((a,ca),(b,cb)):
                        f=F(v,x,w);d=colour(w,a,b,x)
                        q.add(-g,-c,f);q.add(-g,c,-f)
                        q.add(-g,c,d);q.add(-g,-c,-d)
                    bb=q.conj(g,-ca,-cb)
                    q.add(-bb,R(w,a),R(w,b))
                    q.add(-bb,-R(w,a),outward.get((w,a,v),Z))
                    q.add(-bb,-R(w,b),outward.get((w,b,v),Z))
        for (v,a),rs in rslots.items():
            bs=bslots[v,a];q.max(rs,1);q.max(bs,1)
            full=q.thresholds([G(a,v,b) for b in V if b not in (a,v)],4)[4]
            q.min(rs,1,full);q.min(bs,1,full)
    if level>=3:
        # A54 exact finite parity witnesses. Only groups that contain a
        # bad leaf or a path vertex are counted. All inactive groups pair.
        for v in V:
            ws={}
            for a in V:
                if a==v:continue
                reasons=[R(a,v)]+[Tag(i,a,v) for i in S if i not in (a,v)]
                reasons += [t for (i,b,w),t in ordinary.items() if i==a and w==v or i==v and w==a]
                reasons += [t for (i,b,w),t in outward.items() if i==a and w==v or i==v and w==a]
                reasons += [q.conj(t,F(i,b,a),Pa(v,b,a)) for (i,b,w),t in bls.items()
                            if w==v and a not in (i,b)]
                ws[a]=q.conj(Q(v,a),q.disj(*reasons))
            reps=[q.conj(ws[a],*[-q.conj(ws[b],G(v,a,b)) for b in ws if b<a]) for a in ws]
            p=parity(reps)
            if v in S:p=-p
            q.add(-odd[v],p);q.add(odd[v],-p)
    if tuple(qs)==(4,)*5 and B==0:
        # A54 saturated two-tag path lemma: exact endpoint labels and holes.
        for v in P:
            one=q.conj(deg[v][2],-deg[v][3])
            ts=[(i,a,Tag(i,a,v)) for i in S for a in V if a not in (i,v) and Tag(i,a,v)!=Z]
            rt=q.thresholds([R(i,v) for i in S],3)
            q.add(-one,-rt[3])
            q.exact([red(i,a,v) for i,a,t in ts],1,one)
            for i,a,t in ts:q.add(-one,-red(i,a,v),ordinary.get((i,a,v),Z))
            for (i,a,t),(j,b,u) in combinations(ts,2):
                g=q.conj(one,t,u)
                if a==b:q.add(-g);continue
                for r in range(3):
                    gate=q.conj(g,rt[r],-rt[r+1])
                    q.add(-gate,G(v,a,b) if r%2 else -G(v,a,b))
                    q.exact([q.conj(R(h,v),G(v,a,h)) for h in S],r//2,gate)
                    if r%2==0:q.exact([q.conj(R(h,v),G(v,b,h)) for h in S],r//2,gate)
    return q

def solve(qs,mask,n,root,cadical,checker,limit,level):
    q=build(qs,mask,n,level);data=q.dimacs();root=Path(root);root.mkdir(exist_ok=True,parents=True)
    name=f'q{"-".join(map(str,qs))}m{mask}n{n}l{level}'
    f=root/(name+'.cnf');p=root/(name+'.lrat');f.write_bytes(data)
    rec={'qs':qs,'mask':mask,'n':n,'level':level,'vars':len(q.ids),'clauses':len(q.cs),'cnf_sha256':hashlib.sha256(data).hexdigest()}
    args=[cadical,'-q',str(f)] if not checker else [cadical,'-q','--lrat','--no-binary',str(f),str(p)]
    try:r=subprocess.run(args,capture_output=True,text=True,timeout=limit)
    except subprocess.TimeoutExpired:
        rec['status']='TIMEOUT';return rec
    if r.returncode==20:
        rec['status']='UNSAT'
        if checker:
            ck=subprocess.run([checker,str(f),str(p)],capture_output=True,text=True,timeout=limit)
            if ck.returncode or 'PASS Lean Std.LRAT' not in ck.stdout:raise RuntimeError(ck.stdout+ck.stderr)
            rec.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(p.read_bytes()).hexdigest())
        f.unlink();p.unlink(missing_ok=True)
    elif r.returncode==10:
        rec['status']='SAT_RELAXATION'
        vals={int(t) for ln in r.stdout.splitlines() if ln.startswith('v ') for t in ln[2:].split() if int(t)>0}
        (root/(name+'.model.json')).write_text(json.dumps([k for k,x in q.ids.items() if x in vals and k[0] in ('R','E','F','G','odd','mark','ledger','ordinary_source','anomaly_source','sink_source','stub_red')]))
        f.unlink();p.unlink(missing_ok=True)
    else:rec.update(status='ERROR',code=r.returncode,output=r.stdout[-1000:]+r.stderr[-1000:])
    return rec

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--qs',default='4,4,4,4,4');p.add_argument('--masks');p.add_argument('--arcs');p.add_argument('--B',type=int,default=0)
    p.add_argument('--root',default='clique54-out');p.add_argument('--cadical',default='cadical');p.add_argument('--checker')
    p.add_argument('--limit',type=int,default=180);p.add_argument('--workers',type=int,default=1);p.add_argument('--level',type=int,default=3)
    p.add_argument('--n',type=int);a=p.parse_args();qs=tuple(map(int,a.qs.split(',')));s=len(qs)
    if a.masks:ms=list(map(int,a.masks.split(',')))
    elif qs==(4,)*5 and a.B==0:ms=canonical_masks()
    else:ms=general_masks(qs)
    jobs=[]
    for mask in ms:
        arcs=get_arcs(s,mask)
        if sum(e[::-1] in arcs for e in arcs)//2!=a.B:continue
        if a.arcs and len(arcs) not in set(map(int,a.arcs.split(','))):continue
        n=projection_bound(qs,mask) if a.n is None else a.n
        if n>=0:jobs.append((mask,n))
    print('CASES',len(jobs),jobs,flush=True)
    def job(z):return solve(qs,*z,a.root,a.cadical,a.checker,a.limit,a.level)
    rs=[]
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as ex:
        for r in ex.map(job,jobs):print(json.dumps(r,sort_keys=True),flush=True);rs.append(r)
    Path(a.root).mkdir(exist_ok=True,parents=True)
    Path(a.root,'manifest.json').write_text(json.dumps(rs,sort_keys=True,separators=(',',':'))+'\n')
    print('STATUS', {k:sum(r['status']==k for r in rs) for k in sorted({r['status'] for r in rs})})
    if a.checker and any(r['status']!='LEAN_UNSAT' for r in rs):sys.exit(1)
if __name__=='__main__':main()
