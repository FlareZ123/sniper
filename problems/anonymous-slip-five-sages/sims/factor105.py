#!/usr/bin/env python3
"""Factored exact anchor-table SAT model of the ordered five-sage problem."""
from itertools import permutations, combinations, product
from collections import Counter
import argparse, hashlib
P=list(permutations(range(5)))
W=[tuple(((-1,)+p+(-1,))[i:i+3] for i in range(5)) for p in P]
V=sorted({v for row in W for v in row}); vi={v:i for i,v in enumerate(V)}
SV=[tuple(vi[v] for v in w) for w in W]
VS=[[i for i,w in enumerate(SV) if v in w] for v in range(100)]
TV=[vi[t] for t in permutations(range(5),3)]
FF=sorted({(s,t) for ss in VS for s,t in combinations(ss,2)})
ACT=[tuple(vi[tuple(g[i] if i>=0 else -1 for i in (v[::-1] if rev else v))] for v in V) for g in P for rev in (0,1)]
COL=list(permutations(range(3)))
HIST={n:[(i,j,n-i-j) for i in range(n+1) for j in range(n-i+1)] for n in range(6)}
assert (len(P),len(V),len(FF),len(ACT))==(120,100,1260,240)
assert all(len(x)==6 for x in VS)

def pair_rows(pairs,kind):
    vs=sorted({v for p in pairs for v in p}); ix={v:i for i,v in enumerate(vs)}
    pp=[tuple(ix[v] for v in p) for p in pairs]
    rows=[]
    for t in product(range(3),repeat=len(vs)):
        h={tuple(sorted((t[a],t[b]))) for a,b in pp}
        if len(h)==kind: rows.append(dict(zip(vs,t)))
    assert len(rows)==(24 if kind==6 else 51)
    return rows

def join(rows):
    out=[{}]
    for block in rows:
        out=[a|b for a in out for b in block if all(v not in a or a[v]==c for v,c in b.items())]
    return out

def raw_tables(mask):
    marks=[v for j,v in enumerate(TV) if mask>>j&1]
    assert marks
    interior=[]; endpoint=[]
    for v in marks:
        interior.append(pair_rows([tuple(w for w in SV[s][1:4] if w!=v) for s in VS[v]],6))
        endpoint.append(pair_rows([(SV[s][0],SV[s][4]) for s in VS[v]],1))
    I=join(interior); E=join(endpoint)
    stab=[a for a in ACT if {a[v] for v in marks}==set(marks)]
    return marks,I,E,stab

def anchor_tables(mask):
    marks,I,E,stab=raw_tables(mask)
    if not I or not E: return marks,[],E,stab
    Iv=sorted(I[0]); Ev=sorted(E[0]); assert not set(Iv)&set(Ev)
    assert all({a[v] for v in Iv}==set(Iv) and {a[v] for v in Ev}==set(Ev) for a in stab)
    raw=len(I)
    I=[d for d in I if all(tuple(d[v] for v in Iv)<=tuple(p[d[a[v]]] for v in Iv) for a in stab for p in COL)]
    I.sort(key=lambda d:tuple(d[v] for v in Iv))
    print('TABLE',mask,'marks',marks,'Iraw',raw,'Icanon',len(I),'E',len(E),'Iv',len(Iv),'Ev',len(Ev),'stab',len(stab),flush=True)
    return marks,I,E,stab

def private(s,t):
    a,b=SV[s],SV[t];shared=set(a)&set(b)
    return tuple(v for v in a if v not in shared),tuple(v for v in b if v not in shared)
PR=[private(s,t) for s,t in FF]

def orbitcode(d,stab):
    vs=sorted(d)
    def norm(a):
        ren={}; code=0
        for v in vs:
            c=d[a[v]]
            if c not in ren:ren[c]=len(ren)
            code=3*code+ren[c]
        return code
    return min(norm(a) for a in stab)

def anchor_rows(marks,fix,E,stab,exclude=frozenset()):
    rest=[v for v in marks if v not in fix]
    raw=coll=noncanon=prior=0;rows=[]
    stab2=[(a,p) for a in stab for p in COL if all(fix[v]==p[fix[a[v]]] for v in fix)]
    domain=set(fix)|set(E[0])|set(rest)
    edges=[(a,b) for a,b in PR if all(v in domain for v in a+b)]
    for e in E:
        for w in product(range(3),repeat=len(rest)):
            d=e|dict(zip(rest,w));raw+=1; q=fix|d
            if any(sorted(q[v] for v in a)==sorted(q[v] for v in b) for a,b in edges):
                coll+=1;continue
            dv=sorted(d); word=tuple(d[v] for v in dv)
            if any(word>tuple(p[d[a[v]]] for v in dv) for a,p in stab2):
                noncanon+=1;continue
            if exclude and orbitcode(q,stab) in exclude:
                prior+=1;continue
            rows.append(d)
    return rows,(raw,coll,noncanon,prior)

class CNF:
    def __init__(self):
        self.n=0;self.cl=[];self.X=[[self.var() for _ in range(3)] for v in V];self.hcache={};self.ecache={};self.tcache={};self.true=self.var();self.add(self.true)
    def var(self):self.n+=1;return self.n
    def add(self,*l):self.cl.append(tuple(l))
    def one(self,x):
        self.add(*x)
        for a,b in combinations(x,2):self.add(-a,-b)
    def table(self,rows):
        if not rows:self.add();return []
        vs=sorted(rows[0]);assert all(set(r)==set(vs) for r in rows)
        z=[self.var() for _ in rows];self.add(*z)
        for q,r in zip(z,rows):
            for v in vs:self.add(-q,self.X[v][r[v]])
        for v in vs:
            for c in range(3):self.add(-self.X[v][c],*(q for q,r in zip(z,rows) if r[v]==c))
        return z
    def hist(self,vs,channel=True,threshold=False):
        key=tuple(sorted(vs))
        if key in self.hcache:return self.hcache[key]
        n=len(key);hs=HIST[n];zz=[self.var() for _ in hs];self.one(zz);H=dict(zip(hs,zz));self.hcache[key]=H
        for c in range(3):
            x=[self.X[v][c] for v in key]
            for k in range(1,n+1):
                yes=[z for h,z in H.items() if h[c]>=k];no=[z for h,z in H.items() if h[c]<k]
                if threshold:
                    t=self.var()
                    for sub in combinations(x,k):self.add(t,*(-z for z in sub))
                    for sub in combinations(x,n-k+1):self.add(-t,*sub)
                    self.add(-t,*yes);self.add(t,*no)
                    for z in yes:self.add(-z,t)
                    for z in no:self.add(-z,-t)
                else:
                    for sub in combinations(x,k):self.add(*(-z for z in sub),*yes)
                    for sub in combinations(x,n-k+1):self.add(*sub,*no)
        if channel:
            for t in product(range(3),repeat=n):
                h=tuple(t.count(c) for c in range(3))
                self.add(*(-self.X[v][c] for v,c in zip(key,t)),H[h])
        return H
    def eq(self,a,b):
        if a==b:return self.true
        key=tuple(sorted((a,b)))
        if key not in self.ecache:
            z=self.var();self.ecache[key]=z
            for c in range(3):
                x,y=self.X[a][c],self.X[b][c]
                self.add(-x,-y,z);self.add(-z,-x,y);self.add(-z,-y,x)
        return self.ecache[key]
    def neqhist(self,a,b):
        for p in permutations(b):self.add(*(-self.eq(x,y) for x,y in zip(a,p)))
    def direct(self,a,b,fix):
        cnt=[0,0,0];vs=[];sgn=[]
        for s,xx in ((1,a),(-1,b)):
            for v in xx:
                if v in fix:cnt[fix[v]]+=s
                else:vs.append(v);sgn.append(s)
        key=(tuple(sgn),tuple(cnt))
        if key not in self.tcache:
            bad=[]
            for w in product(range(3),repeat=len(vs)):
                d=list(cnt)
                for c,s in zip(w,sgn):d[c]+=s
                if d==[0,0,0]:bad.append(w)
            self.tcache[key]=bad
        for w in self.tcache[key]:self.add(*(-self.X[v][c] for v,c in zip(vs,w)))
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            for l in self.cl:f.write(' '.join(map(str,l))+' 0\n')

def gen(mask,fix,rows,mode='hybrid',limit_free=8):
    q=CNF()
    for x in q.X:q.one(x)
    for v,c in fix.items():q.add(q.X[v][c])
    q.table(rows)
    H=[q.hist(v,True,mode=='threshold') for v in SV]
    for (s,t),(a,b) in zip(FF,PR):
        for h,z in H[s].items():q.add(-z,-H[t][h])
        if mode in ('hybrid','direct','threshold') and sum(v not in fix for v in a+b)<=limit_free:q.direct(a,b,fix)
        if mode in ('hybrid','matching'):q.neqhist(a,b)
    # Exact unmarked condition. Marked equality and the six residual pair
    # types are already imposed by the two anchor tables.
    EP=[q.hist((v[0],v[4]),True) for v in SV]
    for j,v in enumerate(TV):
        if mask>>j&1:continue
        for h in EP[0]:q.add(*(-EP[s][h] for s in VS[v]))
    return q

def validate(mask,values):
    c=[next(j for j in range(3) if 3*i+j+1 in values) for i in range(100)]
    H=[tuple(Counter(c[v] for v in w)[i] for i in range(3)) for w in SV]
    assert all(H[s]!=H[t] for s,t in FF)
    got=sum(1<<j for j,v in enumerate(TV) if len({tuple(sorted((c[SV[s][0]],c[SV[s][4]]))) for s in VS[v]})==1)
    assert got==mask
    print('WITNESS',''.join(map(str,c)),got)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('mask',type=int);p.add_argument('cube',type=int);p.add_argument('out')
    p.add_argument('--mode',choices=['hybrid','direct','matching','threshold','hist'],default='hybrid')
    p.add_argument('--limit-free',type=int,default=8)
    p.add_argument('--extra',type=int,default=1);p.add_argument('--sub',type=int,default=0)
    p.add_argument('--complement',action='store_true');p.add_argument('--audit',action='store_true')
    a=p.parse_args()
    marks,I,E,stab=anchor_tables(a.mask)
    exclude=frozenset();expected=None
    if a.complement:
        assert a.mask==20
        from selected105 import selected
        exclude,expected=selected()
    if a.audit:
        assert expected is not None
        seen=set();counts=[]
        for i,fix in enumerate(I):
            rows,stats=anchor_rows(marks,fix,E,stab,exclude)
            codes={orbitcode(fix|r,stab) for r in rows}
            assert len(codes)==len(rows) and not seen&codes
            seen.update(codes);counts.append(len(rows))
            print('COVERAGE_CUBE',i,len(rows),flush=True)
        assert seen==expected
        print('EXACT_COMPLEMENT_COVERAGE',len(seen),'cubes',len(I),'counts',','.join(map(str,counts)),flush=True)
    assert 0<=a.cube<len(I) and 0<=a.sub<a.extra
    fix=I[a.cube];rows,stats=anchor_rows(marks,fix,E,stab,exclude)
    rows=rows[a.sub::a.extra]
    codes=[orbitcode(fix|r,stab) for r in rows]
    if expected is not None:assert set(codes)<=expected and len(codes)==len(set(codes))
    digest=hashlib.sha256(''.join(f'{c}\n' for c in sorted(codes)).encode()).hexdigest()
    q=gen(a.mask,fix,rows,a.mode,a.limit_free)
    print('FORMULA',a.mask,'cube',a.cube,'part',a.sub,'of',a.extra,'fix',len(fix),'raw',stats[0],'collision',stats[1],'noncanon',stats[2],'prior',stats[3],'selectors',len(rows),'vars',q.n,'clauses',len(q.cl),'code_sha256',digest,flush=True)
    q.write(a.out)
if __name__=='__main__':main()
