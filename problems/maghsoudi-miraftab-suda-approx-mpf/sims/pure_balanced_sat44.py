"""Literal integer-product SAT encoding of pure balanced saturated MPF pairs.

No numerical optimizer is used. SAT witnesses are checked by fresh integer
matrix multiplication. Solver UNSAT is reported only as solver evidence unless
the emitted LRAT is independently checked. Normalized m=3 R cases ('empty',
'one', 'two') exhaust both induced witness matchings up to relabeling and a
simultaneous color/endpoint swap.
"""
import argparse, hashlib, json, os, shutil, subprocess, time
from pathlib import Path


class CNF:
    def __init__(self):self.variables=0;self.clauses=[]
    def fresh(self):self.variables+=1;return self.variables
    def add(self,*lits):self.clauses.append(list(lits))
    def atmost(self,xs,k):
        # Forward sequential threshold counter, standard existential encoding.
        if k<0:self.add();return
        if k>=len(xs):return
        if k==0:
            for x in xs:self.add(-x)
            return
        prev=[]
        for i,x in enumerate(xs):
            if len(prev)>=k:self.add(-x,-prev[k-1])
            if i==len(xs)-1:break
            cur=[self.fresh() for _ in range(min(i+1,k))]
            self.add(-x,cur[0])
            for j,s in enumerate(prev):
                if j<len(cur):self.add(-s,cur[j])
                if j+1<len(cur):self.add(-x,-s,cur[j+1])
            prev=cur
    def exactly(self,xs,k):
        self.atmost(xs,k);self.atmost([-x for x in xs],len(xs)-k)
    def text(self):
        return f'p cnf {self.variables} {len(self.clauses)}\n'+''.join(
            ' '.join(map(str,c))+' 0\n' for c in self.clauses)


def build(m,n,rcase=None):
    assert m>=3 and n>=3*m
    u,v=0,1;R=list(range(2,m+2));S=list(range(m+2,2*m+1));T=list(range(2*m+1,3*m))
    fixed={}
    def key(c,i,j):return (c,min(i,j),max(i,j))
    def setf(c,i,j,z):
        e=key(c,i,j)
        assert e not in fixed or fixed[e]==z
        fixed[e]=z
        if z:
            f=key(1-c,i,j)
            assert fixed.get(f,0)==0
            fixed[f]=0
    for c,r,ns in [(0,u,R),(1,v,R),(1,u,S),(0,v,T)]:
        for j in range(n):
            if j!=r:setf(c,r,j,int(j in ns))
    if rcase is not None:
        assert m==3 and rcase in ('empty','one','two')
        red={(2,3)} if rcase in ('one','two') else set()
        blue={(2,4)} if rcase=='two' else set()
        for i in R:
            for j in R:
                if i<j:
                    setf(0,i,j,int((i,j) in red));setf(1,i,j,int((i,j) in blue))
    f=CNF();edgevars={}
    for c in (0,1):
        for i in range(n):
            for j in range(i+1,n):
                if key(c,i,j) not in fixed:edgevars[key(c,i,j)]=f.fresh()
    def term(c,i,j):
        if i==j:return (None,0)
        e=key(c,i,j)
        return (None,fixed[e]) if e in fixed else (edgevars[e],0)
    for c in (0,1):
        for i in range(n):
            terms=[term(c,i,j) for j in range(n)]
            xs=[x for x,z in terms if x is not None]
            count=sum(z for x,z in terms if x is None)
            deg=m-int((c==0 and i==v) or (c==1 and i==u))
            f.exactly(xs,deg-count)
    for i in range(n):
        for j in range(i+1,n):
            x,xc=term(0,i,j);y,yc=term(1,i,j)
            if x is not None and y is not None:f.add(-x,-y)
            elif x is not None and yc:f.add(-x)
            elif y is not None and xc:f.add(-y)
            elif xc and yc:f.add()
    avars={(i,j):f.fresh() for i in range(n) for j in range(i+1,n) if (i,j)!=(u,v)}
    for i in range(n):
        for j in range(n):
            if i==j:continue
            xs=[];const=0
            for h in range(n):
                if h in (i,j):continue
                x,xc=term(0,i,h);y,yc=term(1,h,j)
                if (x is None and not xc) or (y is None and not yc):continue
                if x is None and y is None:const+=1
                elif x is None:xs.append(y)
                elif y is None:xs.append(x)
                else:
                    w=f.fresh();f.add(-w,x);f.add(-w,y);f.add(w,-x,-y);xs.append(w)
            assert len(xs)==len(set(xs))
            if {i,j}=={u,v}:f.exactly(xs,(m if i==u else 0)-const)
            else:
                a=avars[min(i,j),max(i,j)]
                if const>1:f.add()
                elif const==1:
                    f.add(a)
                    for x in xs:f.add(-x)
                else:
                    f.atmost(xs,1)
                    for x in xs:f.add(-x,a)
                    f.add(-a,*xs)
    for i in range(n):
        xs=[avars[min(i,j),max(i,j)] for j in range(n) if i!=j and {i,j}!={u,v}]
        deg=m*(m-1) if i in (u,v) else m*m-int(i in R)
        f.exactly(xs,deg)
    data=dict(m=m,n=n,u=u,v=v,R=R,S=S,T=T,rcase=rcase,
              fixed=fixed,edgevars=edgevars)
    return f,data


def check(data,assignment):
    m,n,u,v=[data[k] for k in ('m','n','u','v')]
    colors=[]
    for c in (0,1):
        X=[[0]*n for _ in range(n)]
        for i in range(n):
            for j in range(i+1,n):
                e=(c,i,j)
                z=data['fixed'][e] if e in data['fixed'] else int(assignment[data['edgevars'][e]])
                assert z in (0,1);X[i][j]=X[j][i]=z
        colors.append(X)
    B,C=colors
    assert all(not(B[i][j] and C[i][j]) for i in range(n) for j in range(n))
    assert list(map(sum,B))==[m-int(i==v) for i in range(n)]
    assert list(map(sum,C))==[m-int(i==u) for i in range(n)]
    P=[[sum(B[i][h]*C[h][j] for h in range(n)) for j in range(n)] for i in range(n)]
    assert P[u][v]==m and P[v][u]==0
    A=[row[:] for row in P];A[u][v]=0
    assert all(A[i][i]==0 for i in range(n))
    assert all(A[i][j]==A[j][i] and A[i][j] in (0,1) for i in range(n) for j in range(n))
    errors=[(i,j,P[i][j],A[i][j]) for i in range(n) for j in range(n) if P[i][j]!=A[i][j]]
    assert errors==[(u,v,m,0)]
    out={k:data[k] for k in ('m','n','u','v','R','S','T','rcase')}
    for name,X in [('B',B),('C',C),('A',A)]:
        out[name+'_edges']=[(i,j) for i in range(n) for j in range(i+1,n) if X[i][j]]
        out[name+'_degrees']=list(map(sum,X))
    out['D']=n-1-min(map(sum,A));out['errors']=errors
    out['distance_one_status']='Requires separate nonfactorability proof.'
    return out


def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--m',type=int,default=3);ap.add_argument('--n',type=int,default=17)
    ap.add_argument('--r-case',choices=['empty','one','two'])
    ap.add_argument('--out',type=Path,
                    default=Path(os.environ.get('SNIPER_REPLAY_OUT', 'pure_sat_output')))
    ap.add_argument('--solve',action='store_true');ap.add_argument('--solver',default='cadical')
    ap.add_argument('--seconds',type=int,default=180)
    args=ap.parse_args();args.out.mkdir(parents=True,exist_ok=True)
    cnf,data=build(args.m,args.n,args.r_case)
    stem=args.out/f'm{args.m}-n{args.n}-{args.r_case or "all"}'
    cp=stem.with_suffix('.cnf');cp.write_text(cnf.text())
    report={'m':args.m,'n':args.n,'r_case':args.r_case,'variables':cnf.variables,
            'clauses':len(cnf.clauses),'cnf_sha256':digest(cp),'status':'GENERATED'}
    if args.solve:
        solver=shutil.which(args.solver) or args.solver
        lp=stem.with_suffix('.lrat');log=stem.with_suffix('.log')
        started=time.monotonic()
        try:
            p=subprocess.run([solver,'--lrat','--no-binary',str(cp),str(lp)],
                             capture_output=True,text=True,timeout=args.seconds)
            log.write_text(p.stdout+'\n'+p.stderr)
            report.update(returncode=p.returncode,seconds=time.monotonic()-started)
            if p.returncode==10:
                model={abs(k):k>0 for line in p.stdout.splitlines() if line.startswith('v ')
                       for k in map(int,line.split()[1:]) if k}
                candidate=check(data,model)
                vp=stem.with_suffix('.witness.json');vp.write_text(json.dumps(candidate,indent=2)+'\n')
                report.update(status='SAT_EXACT_WITNESS_CHECKED',witness_sha256=digest(vp),witness=candidate)
            elif p.returncode==20:
                report.update(status='UNSAT_SOLVER_ONLY',lrat_sha256=digest(lp),
                              lrat_actions=sum(1 for _ in lp.open()),
                              proof_check='PENDING independent LRAT replay and model fidelity review')
            else:report['status']='SOLVER_ERROR_OR_UNKNOWN'
        except subprocess.TimeoutExpired as e:
            output=e.stdout or b''
            log.write_bytes(output if isinstance(output,bytes) else output.encode())
            report.update(status='TIMEOUT_NO_VERDICT',seconds=time.monotonic()-started)
    stem.with_suffix('.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report),flush=True)

if __name__=='__main__':main()
