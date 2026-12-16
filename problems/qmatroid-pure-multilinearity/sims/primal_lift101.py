#!/usr/bin/env python3
"""Exact shared primal lift test for the binary width-eight a=3,b=4 flag.
Matrices packed by columns; four output bits per column.  The J_x input
uses the least-element quotient basis convention of dual_lift99.py.
No external dependencies. A passed test is only a partial-code witness.
"""
import argparse
import json
from functools import reduce
from operator import xor

I = 33825
TYPES = [(4698,9135),(4698,9149),(4698,9644),(4698,10141),
         (4698,10158),(4699,9189),(4699,9686)]
NORMAL_COUNTS = [7840,23520,35280,840,5880,2352,20160]
GRAPH_COUNTS = [1120,3360,5040,15,840,336,2880]


def dot(a,b): return (a&b).bit_count()&1

def combine(xs,m): return reduce(xor,(v for i,v in enumerate(xs) if m>>i&1),0)

def span(xs):
    s=[0]
    for x in xs: s += [x^y for y in s]
    return s

def basis(xs):
    rows={}; out=[]
    for x in xs:
        y=x
        while y:
            h=y.bit_length()-1
            if h in rows: y^=rows[h]
            else: rows[h]=y;out.append(x);break
    return out

def null_basis(rows,n):
    piv={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in piv: x^=piv[j]
            else: piv[j]=x;break
    out=[]
    for j in range(n):
        if j in piv: continue
        v=1<<j
        for k,r in sorted(piv.items()):
            if dot(r,v): v^=1<<k
        out.append(v)
    return out

def cols(a,n=4):return [(a>>(4*i))&15 for i in range(n)]

def mv(a,p,n=4):return combine(cols(a,n),p)

def outer(p,v):return sum((v if p>>i&1 else 0)<<(4*i) for i in range(4))

def rank(a,n=4):return len(basis(cols(a,n)))

def tensor(d,l):return sum(l<<(16*i) for i in range(d.bit_length()) if d>>i&1)

def gltables():
    def rec(b,s):
        if len(b)==4: yield tuple(s);return
        for v in range(1,16):
            if v not in s:yield from rec(b+[v],s+[v^x for x in s])
    yield from rec([],[0])

def pencil_graph(K):
    f=[0]*16
    for p in range(1,16):
        ls=[l for l in range(1,16) if all(not dot(l,mv(k,p)) for k in K)]
        assert len(ls)==1
        f[ls[0]]=p
    assert sorted(f)==list(range(16));return tuple(f)

def normalize(f):
    inv={x:i for i,x in enumerate(span(basis(f)))}
    return tuple(inv[x] for x in f)

def graph_templates():
    G=list(gltables());assert len(G)==20160
    seen=set()
    for i,(a,b) in enumerate(TYPES):
        f=pencil_graph([I,a,b])
        fs={normalize([f[x] for x in v]) for v in G}
        assert len(fs)==GRAPH_COUNTS[i] and not seen.intersection(fs)
        seen.update(fs)
        for g in sorted(fs): yield i,g

def recover_pencils(f):
    """All K in the annihilator of the graph; dimension at most six."""
    N=null_basis([outer(p,l) for l,p in enumerate(f) if l],16)
    S=span(N); inv={i for i,a in enumerate(S) if rank(a)==4}
    for a in sorted(inv):
        for b in sorted(inv):
            if not (a<b<b^a) or b^a not in inv:continue
            for c in sorted(inv):
                if c<=b or any(c>=c^t for t in (a,b,a^b)):continue
                if all(c^t in inv for t in (a,b,a^b)):
                    yield [S[a],S[b],S[c]]

def coherent(J):
    JS=[set(span(j)) for j in J]
    assert len(JS)==7 and all(len(s)==16 for s in JS)
    assert all(JS[i]&JS[j]=={0} for i in range(7) for j in range(i))
    e1=span(J[0]);e2=[];e4=[]
    for z in e1:
        a=[w for w in JS[1] if z^w in JS[2]]
        b=[w for w in JS[3] if z^w in JS[4]]
        assert len(a)==len(b)==1
        e2.append(a[0]);e4.append(b[0])
    E=[e1,e2,e4]
    def ell(x,v):return combine([e[v] for e in E],x)
    assert all({ell(x,v) for v in range(16)}==JS[x-1] for x in range(1,8))
    return ell

def prepare(B,R,J):
    assert len(B)==5 and len(R)==3 and len(basis(B))==5 and len(basis(R))==3
    assert all(rank(r)==4 for r in span(R)[1:])
    assert all(dot(b,r)==0 for b in B for r in R)
    BW=span(B);assert all(rank(b)>=2 for b in BW[1:])
    assert all(len({mv(b,p) for b in BW})==16 for p in range(1,16))
    SB=null_basis(R,16);SW=span(SB);coord={d:i for i,d in enumerate(SW)}
    FB=basis(R+sorted(span(null_basis(B,16))))
    assert FB[:3]==R and len(FB)==11
    ell=coherent(J)
    # tau is exactly the adjoint of ell, paired with F/R.
    forms=[combine(FB[3:],ell(1<<j,1<<i)) for j in range(3) for i in range(4)]
    TB=[sum(dot(d,l)<<i for i,l in enumerate(forms)) for d in SB]
    TW=span(TB)
    assert all(t==0 or rank(t,3)>=2 for t in TW)
    assert {d for d,t in zip(SW,TW) if not t}==set(BW)
    ds=[]; alphas=[]
    for q in range(1,16):
        A=[p for p in range(1,16) if outer(p,q) in coord]
        assert len(A)==1
        alphas.append(A[0]);ds.append(coord[outer(A[0],q)])
    assert len(set(alphas))==15
    if len(set(TW[d] for d in ds))!=15: return None
    bp=[0]*16
    for p in range(1,16):
        bs=[coord[b] for b in BW[1:] if not mv(b,p)];assert len(bs)==1
        bp[p]=bs[0]
    D=[[] for _ in range(16)]; A=[[] for _ in range(16)]
    allowed=[set() for _ in range(16)]
    for l in range(1,16):
        for a,d in zip(alphas,ds):
            if not any(dot(l,t) for t in cols(TW[d],3)):
                D[l].append(d); A[l].append(a)
        for p in range(1,16):
            if any(dot(p,a) for a in A[l]):continue
            rows=D[l]+[bp[p]]
            if len(basis(rows))==len(basis([r|(1<<13) for r in rows])):
                allowed[l].add(p)
    return dict(SW=SW,TW=TW,bp=bp,D=D,A=A,allowed=allowed)

def matching(allowed):
    mt={}
    def aug(l,seen):
        for p in sorted(allowed[l]):
            if p in seen:continue
            seen.add(p)
            if p not in mt or aug(mt[p],seen):mt[p]=l;return True
        return False
    return all(aug(l,set()) for l in range(1,16))

def compatible_graphs(data,templates):
    A=data['A']; allowed=data['allowed']
    for typ,f in templates:
        N=null_basis([outer(f[l],a) for l in range(1,16) for a in basis(A[l])],16)
        for U in span(N):
            if rank(U)!=4:continue
            g=tuple(mv(U,p) for p in f)
            if all(g[l] in allowed[l] for l in range(1,16)):
                yield typ,g

def singleton_clauses(data,g):
    return [[tensor(d,outer(g[l],l))] for l in range(1,16)
            for d in data['D'][l]+[data['bp'][g[l]]]]

def lift_clauses(data,K,g):
    clauses=singleton_clauses(data,g)
    for i,(d,t) in enumerate(zip(data['SW'],data['TW'])):
        if rank(d)!=2 or rank(t,3)!=2:continue
        P=basis(p for p in range(1,16) if not mv(d,p))
        E=null_basis(cols(t,3),4)
        F=span([outer(p,l) for p in P for l in E])
        annih=basis(r for r in F if all(not dot(r,k) for k in K))
        clauses.append([tensor(i,r) for r in annih])
    return clauses

def solve(clauses):
    """Exhaustive OR-of-linear-equations solver. Returns assignment or None."""
    def reduce_row(mask,rhs,rows):
        for p,(m,b) in sorted(rows.items(),reverse=True):
            if mask>>p&1:mask^=m;rhs^=b
        return mask,rhs
    def rec(rows,cs):
        while True:
            best=None; rem=[]; forced=False
            for c in cs:
                rr=[reduce_row(m,1,rows) for m in c]
                if (0,0) in rr:continue
                rr=list(dict.fromkeys((m,b) for m,b in rr if m))
                if not rr:return None
                if len(rr)==1:
                    m,b=rr[0];rows[m.bit_length()-1]=(m,b);forced=True
                    # Restart because later equations need this row.
                    break
                rem.append(c)
                if best is None or len(rr)<len(best):best=rr
            if forced:continue
            if best is None:
                value=0
                for p,(m,b) in sorted(rows.items()):
                    if dot(m,value)!=b:value|=1<<p
                return value
            for m,b in best:
                nxt=rows.copy();nxt[m.bit_length()-1]=(m,b)
                ans=rec(nxt,rem)
                if ans is not None:return ans
            return None
    a=rec({},clauses)
    assert a is None or all(any(dot(a,m) for m in c) for c in clauses)
    return a

def test_instance(instance,templates=None):
    data=prepare(instance['B'],instance['R'],instance['J'])
    if data is None:return {'status':'collision'}
    if not matching(data['allowed']):return {'status':'Hall'}
    if templates is None:templates=list(graph_templates())
    n=n1=n2=0
    for typ,g in compatible_graphs(data,templates):
        n+=1
        if solve(singleton_clauses(data,g)) is None:continue
        n1+=1
        for K in recover_pencils(g):
            n2+=1
            a=solve(lift_clauses(data,K,g))
            if a is not None:
                return {'status':'SAT-partial','type':typ,'K':K,'assignment':hex(a),'graphs':n,'singletons':n1,'pencils':n2}
    return {'status':'UNSAT-partial','graphs':n,'singletons':n1,'pencils':n2}

def selftest():
    import random
    random.seed(101)
    for i,(a,b) in enumerate(TYPES):
        f=pencil_graph([I,a,b]); rec=list(recover_pencils(f));expected=NORMAL_COUNTS[i]//(7*GRAPH_COUNTS[i])
        assert len(rec)==expected and all(pencil_graph(k)==f for k in rec)
        print(i,'graph rank',len(basis([outer(p,l) for l,p in enumerate(f) if l])),'pencils',len(rec))
    assert len(list(graph_templates()))==13591
    for n in range(1,9):
        for _ in range(100):
            cs=[[random.randrange(1<<n) for j in range(random.randrange(5))] for i in range(random.randrange(15))]
            a=solve(cs)
            truth=any(all(any(dot(v,m) for m in c) for c in cs) for v in range(1<<n))
            assert (a is not None)==truth
    print('13591 graph templates and 800 exact solver cross-checks PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('input',nargs='?');p.add_argument('--selftest',action='store_true');a=p.parse_args()
    if a.selftest:selftest()
    if a.input:
        with open(a.input) as f:print(json.dumps(test_instance(json.load(f)),sort_keys=True))
