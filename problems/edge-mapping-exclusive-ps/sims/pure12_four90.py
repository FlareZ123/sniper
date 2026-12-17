#!/usr/bin/env python3
"""Necessary pure-cycle obstruction at a q12 center, up to 3 deficient leaves.
Independent symbolic-deficiency projection of A122's cycle geometry.
All flags refer to actual host edges; unrepresented images are allowed.
"""
from itertools import combinations
from pathlib import Path
import argparse, hashlib, json, subprocess

class CNF:
    def __init__(self):
        self.ids={}; self.cs=[]; self.T=self.var(('T',)); self.cs.append((self.T,))
    def var(self,k):
        if k not in self.ids:self.ids[k]=len(self.ids)+1
        return self.ids[k]
    def add(self,*l):
        if self.T in l:return
        l=tuple(dict.fromkeys(x for x in l if x!=-self.T))
        if any(-x in l for x in l):return
        self.cs.append(l)
    def conj(self,*l):
        l=tuple(sorted(set(x for x in l if x!=self.T)))
        if -self.T in l or any(-x in l for x in l):return -self.T
        if not l:return self.T
        if len(l)==1:return l[0]
        k=('and',l)
        if k in self.ids:return self.ids[k]
        t=self.var(k)
        for x in l:self.add(-t,x)
        self.add(t,*(-x for x in l));return t
    def disj(self,*l):return -self.conj(*(-x for x in l))
    def eq(self,a,b):self.add(-a,b);self.add(a,-b)
    def thresholds(self,l,k):
        v=[self.T]+[-self.T]*k
        for x in l:v=[self.T]+[self.disj(v[j],self.conj(x,v[j-1])) for j in range(1,k+1)]
        return v
    def max(self,l,k):
        if len(l)>k:self.add(-self.thresholds(l,k+1)[k+1])
    def dimacs(self):
        return (f'p cnf {len(self.ids)} {len(self.cs)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in self.cs)).encode()

def build(shape,defcap=3,mutcap=0):
    assert sum(shape)==12 and all(m>=6 for m in shape)
    q=CNF(); T=q.T; Z=-T; N=12; y=N; R=tuple(range(N)); V=R+(y,)
    succ={}; off=0
    for m in shape:
        for i in range(m):succ[off+i]=off+(i+1)%m
        off+=m
    prev={v:u for u,v in succ.items()}; red={i:succ[succ[i]] for i in R}
    D={i:q.var(('D',i)) for i in R}; q.max(list(D.values()),defcap)
    def E(i,j):return Z if i==j else T if y in (i,j) else q.var(('E',*sorted((i,j))))
    def Q(i,j):
        if i==j or i==y:return Z
        if j==y:return T
        return q.var(('Q',i,j))
    def F(i,j,k):return Z if len({i,j,k})<3 else q.var(('F',*sorted((i,j)),k))
    def G(i,j,k):return Z if len({i,j,k})<3 or i==y else q.var(('G',i,*sorted((j,k))))
    mutual=[]
    for i,j in combinations(V,2):
        e=E(i,j); a,b=Q(i,j),Q(j,i)
        q.add(-a,e);q.add(-b,e)
        if i!=y:q.add(-e,a,D[i])
        if j!=y:q.add(-e,b,D[j])
        if y not in (i,j):mutual.append(q.conj(e,-a,-b))
        fs=[F(i,j,k) for k in V if k not in (i,j)]
        for f in fs:q.add(-f,e)
        q.max(fs,2)
    q.max(mutual,mutcap)
    for i in R:
        vs=tuple(j for j in V if j!=i)
        for j,k in combinations(vs,2):
            g=G(i,j,k);f=F(i,j,k);h=F(i,k,j)
            q.add(-g,Q(i,j));q.add(-g,Q(i,k));q.add(-g,f,h);q.add(-g,-f,-h)
            q.add(-Q(i,j),-f,g);q.add(-Q(i,k),-h,g)
        for j,k,l in combinations(vs,3):
            a,b,c=G(i,j,k),G(i,j,l),G(i,k,l)
            q.add(-a,-b,c);q.add(-a,-c,b);q.add(-b,-c,a)
        for j in vs:
            others=tuple(k for k in vs if k!=j)
            gs=[G(i,j,k) for k in others]
            inc=[q.conj(G(i,j,k),F(i,k,j)) for k in others]
            out=[F(i,j,k) for k in others]
            q.max(gs,4);q.max(inc,2)
            gt=q.thresholds(gs,4);it=q.thresholds(inc,2);ot=q.thresholds(out,2)
            for k in (3,4):q.add(-gt[k],it[k-2]);q.add(-gt[k],ot[k-2])
    for i in R:
        s,p,r=succ[i],prev[i],red[i]
        q.add(F(y,i,r));q.add(F(i,s,y));q.add(F(i,s,r));q.add(F(i,r,p))
        for j in (s,p,prev[p]):q.add(-F(y,i,j))
        for j in R:
            if j==i:continue
            if j in (p,s,r):q.add(G(i,y,j))
            else:q.eq(G(i,y,j),F(y,i,j))
        for j in R:
            if j in (i,r,p):continue
            x=F(y,i,j)
            q.eq(F(i,r,j),x)
            q.add(-x,F(i,j,p));q.add(-x,F(i,j,s))
    for i,j in combinations(R,2):
        if succ[i]==j or succ[j]==i:
            q.add(F(i,j,y));q.add(Q(i,j));q.add(Q(j,i))
        else:
            # A noncycle hit at y cannot be paired or an actual tag at y;
            # it is allowed only on a mutually residual edge.
            q.add(-F(i,j,y),-Q(i,j));q.add(-F(i,j,y),-Q(j,i))
    # Any independent four residual leaves have <=4 cross slots; each
    # of their edges at y has its compulsory internal step-two image.
    for U in combinations(R,4):
        if any(red[i]==j or red[j]==i for i,j in combinations(U,2)):continue
        q.add(*(F(y,i,j) for i in U for j in U if i!=j))
    # Residual conflict graph contains no K5 after regular-group removal.
    for U in combinations(R,5):q.add(*[-q.disj(F(y,i,j),F(y,j,i)) for i,j in combinations(U,2)])
    return q

def run(shape,defcap,mutcap,root,cadical,checker,limit):
    q=build(shape,defcap,mutcap); data=q.dimacs();root=Path(root);root.mkdir(parents=True,exist_ok=True)
    tag='pure'+ '-'.join(map(str,shape))+f'-d{defcap}-m{mutcap}'; p=root/(tag+'.cnf');p.write_bytes(data); proof=p.with_suffix('.lrat')
    rec=dict(shape=shape,defcap=defcap,mutcap=mutcap,vars=len(q.ids),clauses=len(q.cs),cnf_sha256=hashlib.sha256(data).hexdigest()); print('BUILT',json.dumps(rec),flush=True)
    cmd=[cadical,'-q',str(p)] if not checker else [cadical,'-q','--lrat','--no-binary',str(p),str(proof)]
    try:r=subprocess.run(cmd,capture_output=True,text=True,timeout=limit)
    except subprocess.TimeoutExpired:rec['status']='TIMEOUT';return rec
    if r.returncode==20:
        rec['status']='UNSAT'
        if checker:
            ck=subprocess.run([checker,str(p),str(proof)],capture_output=True,text=True,timeout=limit)
            if ck.returncode or 'PASS Lean Std.LRAT' not in ck.stdout:raise RuntimeError(ck.stdout+ck.stderr)
            rec.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
    elif r.returncode==10:
        rec['status']='SAT_RELAXATION'
        vals={int(t) for l in r.stdout.splitlines() if l.startswith('v ') for t in l[2:].split() if int(t)>0}
        p.with_suffix('.model.json').write_text(json.dumps([k for k,x in q.ids.items() if x in vals],indent=2))
    else:rec.update(status='ERROR',code=r.returncode,output=r.stdout[-500:]+r.stderr[-500:])
    return rec

def main():
    a=argparse.ArgumentParser();a.add_argument('--shape',required=True,choices=['12','6+6']);a.add_argument('--defcap',type=int,default=3);a.add_argument('--mutcap',type=int,default=0);a.add_argument('--root',required=True);a.add_argument('--cadical',default='cadical');a.add_argument('--checker');a.add_argument('--limit',type=int,default=600);x=a.parse_args()
    r=run(tuple(map(int,x.shape.split('+'))),x.defcap,x.mutcap,x.root,x.cadical,x.checker,x.limit)
    print(json.dumps(r,sort_keys=True),flush=True);Path(x.root,'manifest.json').write_text(json.dumps(r,indent=2)+'\n')
    if r['status']!='LEAN_UNSAT' and x.checker:raise SystemExit(1)
if __name__=='__main__':main()
