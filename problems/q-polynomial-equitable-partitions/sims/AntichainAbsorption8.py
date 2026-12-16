#!/usr/bin/env python3
"""All-type degree-four common-support antichain relaxation.

New extension: every refining coordinate, present OR absent, is absorbed on
the unit slab of a coarser coordinate. All active subsets and all allowable
present/absent assignments of the 14 proper partitions are represented.
Uses only Python's standard library and the system libz3 C interface.
"""
import argparse, ctypes, ctypes.util, hashlib, itertools as it, json, math, time

STATES=((1,1),(1,2),(2,2),(2,3),(3,3),(3,4),(4,4))
PAIRS=tuple(it.combinations_with_replacement(range(4),2))
STATE_IND=tuple(PAIRS.index((i-1,j-1)) for i,j in STATES)
DIAG=tuple(PAIRS.index((i,i)) for i in range(4))

def canonical(v):
    d={};return tuple(d.setdefault(x,len(d)) for x in v)

def partitions():
    out=[]
    def rec(t):
        if len(t)==4:out.append(t);return
        for x in range(max(t)+2):rec(t+(x,))
    rec((0,));return tuple(out[1:])  # remove the universal partition

def refines(a,b):
    return all(a[i]!=a[j] or b[i]==b[j] for i,j in it.combinations(range(4),2))

TYPES=partitions();W=len(TYPES);BITS=tuple(1<<i for i in range(W));ALL=(1<<W)-1
REF=tuple(tuple(refines(a,b) for b in TYPES) for a in TYPES)
DOWN=tuple(sum(BITS[i] for i in range(W) if REF[i][j]) for j in range(W))
def elems(m):return [i for i in range(W) if m&BITS[i]]
def reduce_mask(m):return sum(BITS[i] for i in elems(m) if not any(i!=j and REF[i][j] for j in elems(m)))
ACS=tuple(m for m in range(1<<W) if reduce_mask(m)==m)
NONZERO=ACS[1:]
DOWNSETS={m:sum(BITS[i] for i in range(W) if any(m&BITS[j] and REF[i][j] for j in range(W))) for m in ACS}

def reachable(a,b,m):
    da,db,dm=DOWNSETS[a],DOWNSETS[b],DOWNSETS[m]
    return not(m&~(da|db) or a&~(db|dm) or b&~(da|dm))

def finite_patterns():
    # Distinct states can have equal actual trace only when their label sets
    # are disjoint and they are not both scalar. This exhausts the two step
    # radii used in refinement absorption, independently of the SMT clauses.
    def undecided_pairs(step):
        return tuple((a,b) for a,b in it.combinations(range(7),2)
                     if max(abs(x-y) for x,y in zip(STATES[a],STATES[b]))<=step
                     and not(set(STATES[a])&set(STATES[b]))
                     and not(a%2==0 and b%2==0))
    assert undecided_pairs(1)==()
    assert undecided_pairs(2)==((0,3),(1,4),(1,5),(2,5),(3,6))
    for typ in TYPES:
        if typ[0]==typ[1] or typ[0]==typ[2]:
            pair=lambda a:sorted(typ[x-1] for x in STATES[a])
            assert pair(2)!=pair(5) and pair(3)!=pair(6)
    rows=set()
    for a,b in it.combinations(PAIRS,2):
        c=tuple(a.count(i)-b.count(i) for i in range(4));g=math.gcd(*c)
        v=tuple(x//g for x in c[1:])
        if next(x for x in v if x)<0:v=tuple(-x for x in v)
        rows.add(v)
    rows=sorted(rows)
    minors1={abs(x) for r in rows for x in r}
    minors2={abs(a[i]*b[j]-a[j]*b[i]) for a,b in it.combinations(rows,2) for i,j in it.combinations(range(3),2)}
    def det(a,b,c):return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
    minors3={abs(det(*t)) for t in it.combinations(rows,3)}
    assert len(rows)==21 and minors1==set(range(3)) and minors2==set(range(5)) and minors3==set(range(8))
    tables=[]
    for p in (53,3,5,7):
        table=set()
        for j in range(1,4):
            for tail in it.product(range(p),repeat=3-j):
                z=(0,)*j+(1,)+tail
                table.add(canonical(tuple((z[a]+z[b])%p for a,b in PAIRS)))
        tables.append(table)
    assert [len(x) for x in tables]==[83,13,31,51]
    local={t:set() for t in TYPES}
    for pat in set.union(*tables):
        typ=canonical(tuple(pat[i] for i in DIAG))
        if typ in local:local[typ].add(canonical(tuple(pat[i] for i in STATE_IND)))
    global_patterns=set()
    for pat in tables[0]:
        if len({pat[i] for i in DIAG})!=4:continue
        q=canonical(tuple(pat[i] for i in STATE_IND))
        # 2theta != eta+xi; theta+eta != 2xi; theta+eta != xi+lambda4.
        if q[0]==q[3] or q[1]==q[4] or q[1]==q[5]:continue
        global_patterns.add(q)
    assert len(global_patterns)==8
    return {t:tuple(sorted(v)) for t,v in local.items()},tuple(sorted(global_patterns))

def solve(smt):
    z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p];z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_context.argtypes=[ctypes.c_void_p];z.Z3_del_config.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p];z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    try:return z.Z3_eval_smtlib2_string(ctx,smt.encode()).decode()
    finally:z.Z3_del_context(ctx)

def And(*xs):
    xs=[x for x in xs if x!='true'];return 'false' if 'false' in xs else 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def Or(*xs):
    xs=[x for x in xs if x!='false'];return 'true' if 'true' in xs else 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def Not(x):return '(not '+x+')'
def Eq(a,b):return '(= '+a+' '+b+')'
def Ne(a,b):return Not(Eq(a,b))
def Imp(a,b):return '(=> '+a+' '+b+')'
def Ite(a,b,c):return '(ite '+a+' '+b+' '+c+')'
def B(n):return f'(_ bv{n} 3)'
def table(state,values):
    out=B(values[-1])
    for i in range(len(values)-2,-1,-1):out=Ite(Eq(state,B(i)),B(values[i]),out)
    return out

def edge_pairs(typ,absent):
    p=lambda s:sorted(typ[i-1] for i in STATES[s])
    out=[]
    for a,b in it.product(range(7),repeat=2):
        l,h=STATES[a];ll,hh=STATES[b]
        if p(a)!=p(b):continue
        c=2 if absent else 1
        if abs(l-ll)>c or abs(h-hh)>c:continue
        if l>ll+1:continue # removing a coordinate costs at most one letter
        if absent and b==0:continue # q-on C1 cannot meet an absent axis
        if not absent and l!=ll:
            low,high=(a,b) if l<ll else (b,a)
            if STATES[low][0]==STATES[low][1] and STATES[high][0]!=STATES[high][1]:continue
        if typ[0]==typ[1]:
            t=next(i+1 for i in range(2,4) if typ[i]!=typ[0])
            if (h>=t)!=(hh>=t):continue
        elif not absent:
            failures=[i+1 for i in range(2,4) if typ[i]!=typ[i-2]]
            if failures:
                t=failures[0]
                if (l>=t-1)!=(ll>=t-1):continue
            else:
                if a%2==0 and a!=b:continue
                if b%2==0 and a!=b:continue
        out.append((a,b))
    return tuple(out)

def build(timeout=120000,products=False,fusion=False,connected=False,words=False):
    local,gpat=finite_patterns();lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    names=[]
    def decl(n,sort):lines.append(f'(declare-fun {n} () {sort})');names.append(n);return n
    def define(n,expr,sort='Bool'):lines.append(f'(define-fun {n} () {sort} {expr})');return n
    def ass(x):lines.append('(assert '+x+')')
    on=[decl(f'on{i}','Bool') for i in range(W)];absent=[decl(f'abs{i}','Bool') for i in range(W)]
    s={a:decl(f's{a}','(_ BitVec 3)') for a in NONZERO}
    valid={a:define(f'v{a}',And(*(on[i] for i in elems(a)))) for a in NONZERO}
    first={a:define(f'first{a}',Or(Eq(s[a],B(0)),Eq(s[a],B(1)))) for a in NONZERO}
    low={a:define(f'l{a}',table(s[a],[x[0] for x in STATES]),'(_ BitVec 3)') for a in NONZERO}
    high={a:define(f'h{a}',table(s[a],[x[1] for x in STATES]),'(_ BitVec 3)') for a in NONZERO}
    tc=[decl(f't{i}','(_ BitVec 3)') for i in range(7)]
    trace={a:define(f'trace{a}',table(s[a],list(range(7))),'(_ BitVec 3)') for a in []}
    def sel_vars(st,vs):
        out=vs[-1]
        for i in range(5,-1,-1):out=Ite(Eq(st,B(i)),vs[i],out)
        return out
    trace={a:define(f'trace{a}',sel_vars(s[a],tc),'(_ BitVec 3)') for a in NONZERO}
    row=lambda vs,p:And(*(Eq(v,B(x)) for v,x in zip(vs,p)))
    ass(Or(*(row(tc,p) for p in gpat)))
    rt=[];sl=[]
    for i,t in enumerate(TYPES):
        ass(Imp(absent[i],on[i]))
        if not(t[0]==t[1] or t[0]==t[2]):ass(Not(absent[i]))
        ass(Imp(on[i],Eq(s[BITS[i]],Ite(absent[i],B(3),B(1)))))
        rv=[decl(f'rt{i}_{j}','(_ BitVec 3)') for j in range(7)];rt.append(rv)
        ass(Or(*(row(rv,p) for p in local[t])))
        for j,k in it.combinations(range(7),2):ass(Imp(And(on[i],Eq(tc[j],tc[k])),Eq(rv[j],rv[k])))
        sl.append({a:define(f'sl{i}_{a}',sel_vars(s[a],rv),'(_ BitVec 3)') for a in NONZERO})
    ass(Or(*absent));ass(Or(*(And(on[i],Not(absent[i])) for i in range(W))))
    for a in NONZERO:
        ass(f'(bvule {s[a]} {B(6)})')
        absent_in=Or(*(And(on[i],absent[i]) for i in elems(DOWNSETS[a])))
        ass(Imp(And(valid[a],absent_in),Ne(s[a],B(0))))
        all_covered=And(*(Imp(on[i],'true' if DOWNSETS[a]&BITS[i] else 'false') for i in range(W)))
        ass(Imp(And(valid[a],all_covered),Not(first[a])))
        tops=[absent[i] for i in elems(a) if TYPES[i][0]!=TYPES[i][1] and TYPES[i][3] in TYPES[i][:3]]
        ass(Imp(And(valid[a],f'(bvuge {s[a]} {B(5)})'),Or(*tops)))
    ass(Or(*(And(valid[a],f'(bvuge {s[a]} {B(5)})') for a in NONZERO)))
    ass(Or(*(And(valid[a],Or(*(Eq(s[a],B(j)) for j in (0,2,4,6)))) for a in NONZERO)))
    for i in range(W):
        cover=[And(valid[a],first[a]) for a in NONZERO if DOWNSETS[a]&BITS[i]]
        ass(Imp(on[i],Or(*cover)))
        # Unit-slab trace varies even modulo its own prime.
        ass(Imp(on[i],Or(*(And(valid[a],Ne(sl[i][a],sl[i][BITS[i]])) for a in NONZERO if DOWNSETS[a]&BITS[i]))))
        # No greatest nonprincipal residue partition.
        ass(Imp(on[i],Or(*(on[j] for j in range(W) if not REF[j][i]))))
    edges={}
    for q,t in enumerate(TYPES):
        eqtable=[]
        for role in (False,True):
            eqtable.append(edge_pairs(t,role))
        for a in NONZERO:
            if a&BITS[q]:continue
            b=reduce_mask(a|BITS[q])
            if a==b:continue
            guard=And(on[q],valid[a]);edges[q,a]=b
            pres=Or(*(And(Eq(s[a],B(i)),Eq(s[b],B(j))) for i,j in eqtable[0]))
            ab=Or(*(And(Eq(s[a],B(i)),Eq(s[b],B(j))) for i,j in eqtable[1]))
            ass(Imp(guard,Ite(absent[q],ab,pres)))
    # Full-slab digit contrapositives, after exact antichain compression.
    for p,q in it.permutations(range(W),2):
        ee=[(a,b) for (qq,a),b in edges.items() if qq==q and DOWNSETS[a]&BITS[p]]
        dif=Or(*(And(valid[a],Ne(s[a],s[b])) for a,b in ee))
        mod=Or(*(And(valid[a],Ne(sl[p][a],sl[p][b])) for a,b in ee))
        ass(Imp(And(on[p],on[q],dif),mod))
    # Two equal first orbits, then at most one external present-axis factor.
    for a in NONZERO:
        da=DOWNSETS[a]
        for b in NONZERO:
            outside=elems(b&~da)
            if not outside:
                ass(Imp(And(valid[a],first[a],valid[b]),f'(bvule {high[b]} {B(3)})'))
                ass(Imp(And(valid[a],Eq(s[a],B(0)),valid[b]),f'(bvule {high[b]} {B(2)})'))
            elif len(outside)==1:
                q=outside[0]
                ass(Imp(And(valid[a],first[a],valid[b],Not(absent[q])),f'(bvule {low[b]} {B(3)})'))
                ass(Imp(And(valid[a],Eq(s[a],B(0)),valid[b],Not(absent[q])),f'(bvule {high[b]} {B(3)})'))
    # Optional exact lower-ideal product hyperoperation and shortest words.
    witness={a:[] for a in NONZERO}
    triple_count=0
    if products or words:
        for ia,a in enumerate(NONZERO):
            for b in NONZERO[ia:]:
                for m in NONZERO:
                    if not reachable(a,b,m):continue
                    triple_count+=1
                    if products:
                        guard=And(valid[a],valid[b],valid[m])
                        # W_i W_j subset W_(i+j). Sums can reach 8, so
                        # zero-extend before addition: no three-bit overflow.
                        ext=lambda z:'((_ zero_extend 1) '+z+')'
                        leadd=lambda z,x,y:'(bvule '+ext(z)+' (bvadd '+ext(x)+' '+ext(y)+'))'
                        ass(Imp(guard,And(leadd(low[m],low[a],low[b]),leadd(high[m],high[a],low[b]),leadd(high[m],low[a],high[b]))))
                    if words:
                        witness[m].append(And(valid[a],valid[b],first[a],Eq(low[m],f'(bvadd {low[b]} {B(1)})')))
                        if a!=b:witness[m].append(And(valid[a],valid[b],first[b],Eq(low[m],f'(bvadd {low[a]} {B(1)})')))
        if words:
            for m in NONZERO:ass(Imp(valid[m],Or(first[m],*witness[m])))
    # Exact first-incidence connectivity and necessary arithmetic fusion.
    if connected or fusion:
        he={}
        for i,j in it.combinations(range(W),2):
            he[i,j]=define(f'inc{i}_{j}',Or(*(And(valid[a],first[a]) for a in NONZERO if DOWNSETS[a]&BITS[i] and DOWNSETS[a]&BITS[j])))
        if connected:
            reach={(i,j):('true' if i==j else he[min(i,j),max(i,j)]) for i in range(W) for j in range(W)}
            for k in range(W):
                reach={(i,j):define(f'reach{k}_{i}_{j}',Or(reach[i,j],And(reach[i,k],reach[k,j]))) for i in range(W) for j in range(W)}
            for i,j in it.combinations(range(W),2):ass(Imp(And(on[i],on[j]),reach[i,j]))
        if fusion:
            color=[decl(f'color{i}','Bool') for i in range(W)]
            ass(Or(*(And(on[i],color[i]) for i in range(W))))
            ass(Or(*(And(on[i],Not(color[i])) for i in range(W))))
            for i,j in it.combinations(range(W),2):
                fuse=[And(absent[i],absent[j],he[i,j])]
                for p,q in ((i,j),(j,i)):
                    transfers=[]
                    for (qq,a),b in edges.items():
                        if qq!=q or not(DOWNSETS[a]&BITS[p]):continue
                        transfers.append(And(valid[a],Eq(s[a],B(3)),Eq(s[b],B(1))))
                    fuse.append(And(absent[p],Not(absent[q]),Or(*transfers)))
                ass(Imp(And(on[i],on[j],Or(*fuse)),Eq(color[i],color[j])))
    lines.append('(check-sat)')
    return '\n'.join(lines)+'\n',names,dict(types=W,antichains=len(ACS),cells=len(NONZERO),edge_count=len(edges),product_triples=triple_count,global_trace_patterns=len(gpat))

def main():
    p=argparse.ArgumentParser();p.add_argument('--timeout',type=int,default=120000);p.add_argument('--products',action='store_true');p.add_argument('--words',action='store_true');p.add_argument('--fusion',action='store_true');p.add_argument('--connected',action='store_true');p.add_argument('--dump');p.add_argument('--model',action='store_true');p.add_argument('--certificate-only',action='store_true');a=p.parse_args()
    if a.certificate_only:
        local,gpat=finite_patterns()
        print(json.dumps(dict(types=TYPES,antichains=len(ACS),width=max(x.bit_count() for x in ACS),by_size={i:sum(x.bit_count()==i for x in ACS) for i in range(8)},global_patterns=gpat,local_patterns={str(k):len(v) for k,v in local.items()}),sort_keys=True));return
    t=time.monotonic();s,names,meta=build(a.timeout,a.products,a.fusion,a.connected,a.words);built=time.monotonic()
    if a.dump:open(a.dump,'w').write(s)
    print(json.dumps(dict(stage='built',**meta,bytes=len(s),sha256=hashlib.sha256(s.encode()).hexdigest(),seconds=round(built-t,3))),flush=True)
    ans=solve(s).strip();print(json.dumps(dict(stage='solved',result=ans,seconds=round(time.monotonic()-built,3),total_seconds=round(time.monotonic()-t,3))),flush=True)
    if a.model and ans=='sat':print(solve(s+'(get-value ('+' '.join(names)+'))\n'),flush=True)

if __name__=='__main__':main()
