#!/usr/bin/env python3
"""Exact graph compatibility for ten-colour isolated P5 blocks.
A satisfying model of full CNF gives actual legal rules separating all specified pairs.
UNSAT of relaxations suffices for exclusion; exact LRAT replay separately required.
"""
import itertools as I, collections, argparse, subprocess, pathlib, os, time
Q = range(10)
class CNF:
    def __init__(self):self.n=0;self.cl=[]
    def var(self):self.n+=1;return self.n
    def add(self,*lits):self.cl.append(tuple(lits))
    def exactly(self,lits,k):
        if len(lits)<k:self.add();return
        for s in I.combinations(lits,k+1):self.add(*(-v for v in s))
        for s in I.combinations(lits,len(lits)-k+1):self.add(*s)
    def write(self,path):
        with open(path,'w') as w:
            w.write(f'p cnf {self.n} {len(self.cl)}\n')
            w.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)

def graph(edges):
    g=[0]*10
    for h,k in edges:g[h]|=1<<k;g[k]|=1<<h
    return g

def edges(g):return [(h,k) for h,k in I.combinations(Q,2) if g[h]>>k&1]

def table(f,g,degree,saturated):
    X={}
    for h in Q:
        if not g[h]:continue
        for obs in I.product([v for v in Q if v!=h],repeat=degree):
            lits=[]
            for c in Q:
                if c==h or c in obs or (saturated and g[h]>>c&1):continue
                X[h,*obs,c]=f.var();lits.append(X[h,*obs,c])
            f.exactly(lits,1)
    return X

def make_cnf(g,mode='full',legacy=False):
    f=CNF()
    middle=mode in ('center','coupled','full')
    X=table(f,g,2,True) if middle else None
    nends=2 if mode in ('coupled','full') else (1 if mode in ('ends','lehman','left') else 0)
    ends=[table(f,g,1,True) for _ in range(nends)]
    second=[table(f,g,2,False) for _ in range(nends)] if mode in ('left','full') else []
    for h,k in edges(g):
        D=set(Q)-{h,k}; Vlist=[{} for _ in range(2 if middle else nends)]
        for F in ends:
            for a in sorted(D):
                lits=[]
                for b in sorted(D-{a}):
                    x,y=F.get((h,b,a)),F.get((k,b,a))
                    if x:lits.append(x)
                    if y:lits.append(y)
                    if x and y:f.add(-x,-y)
                f.exactly(lits,2)
        if mode=='ends':continue
        for c in sorted(D):
            E=sorted(D-{c})
            Vs=[]
            for V in Vlist:
                R={v:f.var() for v in E};Vs.append(R);V[c]=R;f.exactly(list(R.values()),4)
            if middle:
                A,B=Vs
                for a,b in I.product(E,repeat=2):
                    x,y=X.get((h,a,b,c)),X.get((k,a,b,c))
                    lits=[v for v in (x,y) if v]
                    for v in lits:f.add(-v,A[a]);f.add(-v,B[b])
                    if x and y:f.add(-x,-y)
                    f.add(-A[a],-B[b],*lits)
            for F,V in zip(ends,Vs):
                for bs in I.combinations(E,3):
                    for a in sorted(D-set(bs)):
                        lits=[V[b] for b in bs]
                        for b in bs:lits.extend(v for v in (F.get((h,b,a)),F.get((k,b,a))) if v)
                        f.add(*lits)
            for F,T,V in zip(ends,second,Vs):
                for b in E:
                    for a in sorted(D-{b}):
                        lits=[V[b]]
                        lits.extend(v for v in (F.get((h,b,a)),F.get((k,b,a)),T.get((h,a,c,b)),T.get((k,a,c,b))) if v)
                        f.add(*lits)
        if legacy:continue
        for V in Vlist:
            for b in sorted(D):f.exactly([V[c][b] for c in sorted(D-{b})],4)
        # Distinct blocked triples follow from BU=J+P: each triple has a unique
        # repeated colour, which cannot occur for a second triple. Add as redundant.
        for V in Vlist[:len(ends)]:
            for c,d in I.combinations(sorted(D),2):
                for bs in I.combinations(sorted(D-{c,d}),3):
                    f.add(*[V[c][b] for b in bs],*[V[d][b] for b in bs])
    return f,(X,ends,second)

def decode(v,tab):
    return {k[:-1]:k[-1] for k,n in tab.items() if n in v}

def verify(g,rs):
    F,T,X,U,G=rs
    N=0
    for h,k in edges(g):
        D=set(Q)-{h,k}
        for a,b,c,d,e in I.product(sorted(D),repeat=5):
            if a==b or b==c or c==d or d==e:continue
            N+=1
            assert any(F.get((z,b))==a or T.get((z,a,c))==b or X.get((z,b,d))==c or U.get((z,e,c))==d or G.get((z,d))==e for z in (h,k)),(h,k,a,b,c,d,e)
    return N

def run(g,mode,basename,timeout=60,certificate=False,legacy=False):
    f,(X,ends,second)=make_cnf(g,mode,legacy)
    p=pathlib.Path(basename+'.cnf');f.write(p)
    cad=os.environ.get('CADICAL','/tmp/lean/lean-4.36.0-rc2-linux/bin/cadical')
    cmd=[cad,'-q',str(p)] if not certificate else [cad,'-q','--lrat',str(p),basename+'.lrat']
    t=time.monotonic()
    try:r=subprocess.run(cmd,capture_output=True,text=True,timeout=timeout)
    except subprocess.TimeoutExpired:return 'TIMEOUT',f.n,len(f.cl),time.monotonic()-t
    status={10:'SAT',20:'UNSAT'}.get(r.returncode,str(r.returncode))
    if status=='SAT' and mode=='full':
        v=set(int(x) for l in r.stdout.splitlines() if l.startswith('v ') for x in l.split()[1:] if int(x)>0)
        rs=(decode(v,ends[0]),decode(v,second[0]),decode(v,X),decode(v,second[1]),decode(v,ends[1]))
        N=verify(g,rs)
        import json
        with open(basename+'.json','w') as w:json.dump({'edges':edges(g),'rules':[[[list(k),v] for k,v in sorted(s.items())] for s in rs],'checks':N},w)
    return status,f.n,len(f.cl),round(time.monotonic()-t,3)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('edge_list');ap.add_argument('--mode',choices=['ends','lehman','left','center','coupled','full'],default='full');ap.add_argument('--out',default='/tmp/a110/test');ap.add_argument('--timeout',type=float,default=60);ap.add_argument('--cert',action='store_true');ap.add_argument('--legacy',action='store_true');a=ap.parse_args()
    g=graph([tuple(map(int,e)) for e in a.edge_list.split()]);print(edges(g),run(g,a.mode,a.out,a.timeout,a.cert,a.legacy))
