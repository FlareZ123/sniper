#!/usr/bin/env python3
"""Proof-producing exclusion of singleton layers for rotation + three shifts.
Uses rotation1_certificate.CNF and the same Lean LRAT checker.
"""
import argparse, concurrent.futures, itertools, json, pathlib, subprocess, tempfile
from rotation1_certificate import CNF as BaseCNF, hd, rot, sha
X=range(27);Y=range(9);T=(0,5,7);F=(1<<27)-1
O=[];seen=set()
for x in X:
    if x not in seen:
        o=tuple(sorted({x,rot(x),rot(rot(x))}));O.append(o);seen.update(o)
B=[sum(1<<j for j in X if hd(x,j,3)<=1) for x in X]

def g(w):
    return rot(w%27)+sum(((w//3**i%3+1)%3)*3**i for i in range(3,6))
def gauge(w):
    while w//27%3:w=g(w)
    return w%27+27*(w//81)
def graph():
    adj=[]
    for u in range(243):
        x=u%27+81*(u//27)
        adj.append(sorted({gauge(x+(a-x//3**i%3)*3**i) for i in range(6) for a in range(3)}))
    assert all(len(cl)==13 for cl in adj)
    assert all(u in adj[v] for u in range(243) for v in adj[u])
    for y in Y:
        for z in Y:
            count=sum(v//27==z for v in adj[27*y])
            assert count==(7 if y==z else int((y%3+y//3-z%3-z//3)%3!=0))
    return adj
A=graph();outside=[z for z in Y if z not in T]
S=[]
for a in itertools.permutations(range(3)):
    for b in ((0,1,2),(1,2,0),(2,0,1)):
        q=tuple(sum(a[x//3**b[i]%3]*3**i for i in range(3)) for x in X);S.append(q)
assert len(set(S))==18
assert all({27*(u//27)+q[u%27] for u in A[v]}==set(A[27*(v//27)+q[v%27]]) for q in S for v in range(243))

def mincover():
    """For each cyclic orbit, exact minimum number of outside centers needed
    for every possible demand subset of that orbit in the three target layers.
    Quotas per source layer are relaxed, making this a necessary bound."""
    ret=[]
    for o in O:
        M=len(o);H=(1<<(3*M))-1;cl=[]
        for y in outside:
            for x in o:
                c=0
                for v in A[27*y+x]:
                    z,w=divmod(v,27)
                    if z in T:c|=1<<(T.index(z)*M+o.index(w))
                cl.append(c)
        dp=[999]*(H+1);dp[0]=0
        for c in sorted(set(cl)):
            old=dp[:]
            for b in range(H+1):dp[b|c]=min(dp[b|c],old[b]+1)
        for i in range(3*M):
            for b in range(H+1):
                if not b>>i&1:dp[b]=min(dp[b],dp[b|1<<i])
        ret.append((o,dp))
    return ret
DP=mincover()

def transform(M,q):return sum(1<<q[x] for x in X if M>>x&1)
def masks(m):
    for a in itertools.combinations(X,m):
        I=0
        for x in a:I|=B[x]
        yield sum(1<<x for x in a),F^I

def cases(m):
    D=[list(masks(k)) for k in m]
    D[0]=[(c,u) for c,u in D[0] if c==min(transform(c,p) for p in S)]
    assert len(D[0])==3
    Z=[]
    for i,d in enumerate(D):
        Z.append([(c,tuple(sum(1<<(i*len(o)+j) for j,x in enumerate(o) if u>>x&1) for o,_ in DP)) for c,u in d])
    result=[]
    for (a,A),(b,B),(c,C) in itertools.product(*Z):
        need=sum(d[x|y|z] for x,y,z,(_,d) in zip(A,B,C,DP))
        if need<=24-sum(m):result.append((a,b,c))
    assert len(result)==(46 if sum(m)==3 else 671)
    return result

class CNF(BaseCNF):
    def atmost(self,xs,k):
        if k>=len(xs):return
        if k<0:self.add();return
        if k==0:
            for x in xs:self.add(-x)
            return
        prev=[None]+[False]*k
        def neg(x):return not x if isinstance(x,bool) else -x
        for x in xs:
            cur=[None]
            for j in range(1,k+1):
                self.nv+=1;v=self.nv;cur.append(v)
                self.add(neg(prev[j]),v)
                if j==1:self.add(-x,v)
                else:self.add(-x,neg(prev[j-1]),v)
            self.add(-x,neg(prev[k]));prev=cur

def make(case,path,extra=()):
    m,i,C=case;cnf=CNF();v=lambda z,x:z*27+x+1
    for z,c in zip(T,C):
        for x in X:cnf.add(v(z,x) if c>>x&1 else -v(z,x))
    k=24-sum(m);xs=[v(z,x) for z in outside for x in X];cnf.exact(xs,k)
    for z in outside:cnf.add(*(v(z,x) for x in X))
    for u,cl in enumerate(A):cnf.add(*(x+1 for x in cl))
    for z,c,ms in zip(T,C,m):
        if ms!=1:continue
        U=F^B[c.bit_length()-1];bad=[]
        for u in outside:
            for x in X:
                q=[w%27 for w in A[u*27+x] if w//27==z];assert len(q)==1
                if not U>>q[0]&1:bad.append(v(u,x))
        cnf.atmost(bad,k-20)
        if k==20:
            for x in X:
                if U>>x&1:
                    q=[w+1 for w in A[z*27+x] if w//27 in outside];cnf.atmost(q,1)
    dem=[]
    for o,d in DP:
        q=0
        for j,c in enumerate(C):
            I=0
            for x in X:
                if c>>x&1:I|=B[x]
            q|=sum(1<<(j*len(o)+r) for r,x in enumerate(o) if not I>>x&1)
        dem.append(d[q])
    mn=sum(dem)
    for (o,d),mi in zip(DP,dem):
        xs=[v(z,x) for z in outside for x in o];cnf.atmost(xs,k-mn+mi);cnf.atmost([-x for x in xs],len(xs)-mi)
    for x in extra:cnf.add(x)
    cnf.dump(path);return cnf.nv,len(cnf.clauses)

def verify_sat(stdout):
    lits=[int(a) for line in stdout.splitlines() if line.startswith('v ') for a in line[2:].split()]
    S={a-1 for a in lits if 1<=a<=243};assert len(S)==24
    assert all(any(v in S for v in cl) for cl in A)
    R=[u%27+81*(u//27) for u in S];C={w for r in R for w in [r,g(r),g(g(r))]}
    assert len(C)==72 and {g(w) for w in C}==C
    assert all(min(hd(w,c,6) for c in C)<=1 for w in range(729))
    return sorted(C)

def solve(case,args):
    m,i,C=case;r={'m':m,'case':i,'masks':C}
    with tempfile.TemporaryDirectory(prefix='rot3-',dir=args.tmp) as t:
        p=pathlib.Path(t);cnf=p/'input.cnf';lrat=p/'proof.lrat';nv,nc=make(case,cnf);r.update(nv=nv,nc=nc,cnf_sha256=sha(cnf))
        cmd=[args.cadical,'--lrat','-t',str(args.seconds),str(cnf),str(lrat)]
        rr=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        if rr.returncode==10:r.update(status='SAT',code=verify_sat(rr.stdout));return r
        if rr.returncode!=20:r.update(status='UNKNOWN',exit=rr.returncode);return r
        r.update(proof_bytes=lrat.stat().st_size,proof_sha256=sha(lrat))
        a=subprocess.run([args.lean,'--run',str(args.checker),str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        r['status']='UNSAT_LRAT' if a.returncode==0 and 'LRAT VERIFIED' in a.stdout else 'CHECK_FAILED';r['check']=a.stdout[-500:]
        return r
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--seconds',type=int,default=120);p.add_argument('--jobs',type=int,default=1);p.add_argument('--sum',type=int,default=0);p.add_argument('--cases');p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean');p.add_argument('--checker',type=pathlib.Path,default=pathlib.Path(__file__).with_name('rotation_lrat.lean'));p.add_argument('--tmp');args=p.parse_args()
    C=[(m,i,c) for m in ((1,1,1),(1,1,2)) if not args.sum or sum(m)==args.sum for i,c in enumerate(cases(m)) if not args.cases or str(i) in args.cases.split(',')];print(json.dumps({'cases':len(C)}),flush=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
        for f in concurrent.futures.as_completed([ex.submit(solve,c,args) for c in C]):
            r=f.result();print(json.dumps(r,sort_keys=True),flush=True)
