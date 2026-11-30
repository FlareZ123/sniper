"""Exact Q8 profile refutations; Agent 32.
Usage: python3 q8-frontier-agent32.py CASE OUTDIR CADICAL LEAN [TIMEOUT]
P3 indicators are a necessary relaxation: isolates may also be marked.
Every genuine P3 center can be marked. Only Lean-checked UNSAT excludes a case.
"""
import hashlib,itertools,json,pathlib,runpy,subprocess,sys,time
HERE=pathlib.Path(__file__).parent
CNF=runpy.run_path(str(HERE/'q8-profile-exclusion-agent17.py'))['CNF']
CASES={
'21-17-i5':(21,17,5,0,11,None),
'21-17-i2':(21,17,2,0,12,None),
'21-17-i4-clean':(21,17,4,0,10,'ends'),
'20-18-i3-ends':(20,18,3,0,9,'ends'),
'20-18-i3-center':(18,20,0,3,9,'center'),
'19-19-i22-ends':(19,19,2,2,10,'ends'),
'19-19-i22-center':(19,19,2,2,10,'center'),
'19-19-i2-center':(19,19,2,0,12,'center'),
'19-19-i2-ends':(19,19,0,2,12,'ends'),
'19-19-i11-ends':(19,19,1,1,8,'ends'),
'19-19-i11-center':(19,19,1,1,8,'center'),
'19-19-i1-center':(19,19,1,0,7,'center'),
'19-19-i1-ends':(19,19,0,1,7,'ends'),
'20-18-i2-ends':(20,18,2,0,4,'ends'),
'20-18-i2-center':(18,20,0,2,4,'center'),
'20-18-i2-exception':(20,18,2,0,2,'ends-triple'),
'20-18-i0-ends':(20,18,0,0,2,'ends'),
'20-18-i0-center':(18,20,0,0,2,'center'),
'20-18-i1-ends':(20,18,1,0,3,'ends'),
'20-18-i1-center':(18,20,0,1,3,'center'),
'19-19-i0-p3':(19,19,0,0,6,'component'),
'19-19-i1-p3-even':(19,19,1,0,3,'component'),
'19-19-i1-p3-odd':(19,19,0,1,3,'component'),
'19-19-i11-p3':(19,19,1,1,4,'component'),
'19-19-i0-p3-two':(19,19,0,0,2,'component'),
'19-19-i0-atmost1':(19,19,0,0,0,'few-p3')}
def generate(path,a,b,ip,iq,p3,clean):
    n,N=8,256
    ne=[[v^(1<<i)for i in range(n)]for v in range(N)]
    f=CNF(N)
    for x in range(N):
        f.add(x+1,*[y+1 for y in ne[x]])
        for y in ne[x]:
            if x<y:f.add(*[z+1 for z in ne[x]if z!=y],*[z+1 for z in ne[y]if z!=x])
    even=[x for x in range(N)if x.bit_count()%2==0]
    odd=[x for x in range(N)if x.bit_count()%2==1]
    f.exact([x+1 for x in even],a);f.exact([x+1 for x in odd],b)
    iv=[]
    for x in range(N):
        z=f.new();iv.append(z);f.add(-z,x+1)
        for y in ne[x]:f.add(-z,-(y+1))
        f.add(-(x+1),*[y+1 for y in ne[x]],z)
    f.exact([iv[x]for x in even],ip);f.exact([iv[x]for x in odd],iq)
    pv=[]
    for x in range(N):
        z=f.new();pv.append(z);f.add(-z,x+1)
        for y in ne[x]:f.add(-z,-(y+1),*[w+1 for w in ne[x]if w!=y])
        for i in range(n):
            for j in range(i+1,n):
                for h in range(j+1,n):f.add(-z,-(ne[x][i]+1),-(ne[x][j]+1),-(ne[x][h]+1))
        for y in ne[x]:
            for w in ne[y]:
                if w!=x:f.add(-z,-(y+1),-(w+1))
    if clean=='few-p3':
        for x in range(N):
            for y,z in itertools.combinations(ne[x],2):
                outside=sorted((set(ne[x])|set(ne[y])|set(ne[z]))-{x,y,z})
                f.add(-(x+1),-(y+1),-(z+1),*[w+1 for w in outside],pv[x])
            for selected in itertools.combinations(ne[x],5):
                f.add(-(x+1),*[-(y+1)for y in selected])
        f.add(-f.totalizer(pv,2)[1])
    else:
        f.add(f.totalizer(pv,p3)[p3-1])
    fixed={0,1,2}
    for x in (0,1,2):f.add(x+1)
    if clean and clean!='few-p3':
        for x in (0,1,2):
            for y in ne[x]:
                if y not in fixed:f.add(-(y+1))
        for x in ([]if clean=='component'else[1,2]if clean.startswith('ends')else[0]):
            for y in ne[x]:
                for z in ne[y]:
                    if z not in fixed:f.add(-(z+1))
    if clean=='ends-triple':f.add(29)
    swaps=[(0,1)]+([(2,3),(3,4),(5,6),(6,7)]if clean=='ends-triple'else[(i,i+1)for i in range(2,n-1)])
    for i,j in swaps:
        perm=[1+(v^((1<<i)|(1<<j))if((v>>i)^(v>>j))&1 else v)for v in range(N)]
        f.lex_min(perm)
    f.write(path)
    return f.n,len(f.clauses)
def sha(path):
    h=hashlib.sha256()
    with path.open('rb')as stream:
        for block in iter(lambda:stream.read(1<<20),b''):h.update(block)
    return h.hexdigest()
def main():
    if len(sys.argv)not in(5,6)or sys.argv[1]not in CASES:raise SystemExit(__doc__)
    case,out,cadical,lean=sys.argv[1:5];limit=int(sys.argv[5])if len(sys.argv)==6 else 300
    out=pathlib.Path(out);out.mkdir(parents=True,exist_ok=True)
    cnf,proof=out/(case+'.cnf'),out/(case+'.lratb')
    m={'case':case,'parameters':CASES[case],'status':'generated','source_sha256':sha(pathlib.Path(__file__)),'helper_sha256':sha(HERE/'q8-profile-exclusion-agent17.py'),'checker_sha256':sha(HERE/'q7-lrat-check-agent17.lean'),'timeout_seconds':limit}
    m['variables'],m['clauses']=generate(cnf,*CASES[case]);m['cnf_sha256']=sha(cnf)
    for label,exe in [('cadical',cadical),('lean',lean)]:
        m[label+'_version']=subprocess.run([exe,'--version'],capture_output=True,text=True,check=True).stdout.strip()
    def save():
        (out/'manifest.json').write_text(json.dumps(m,indent=2)+'\n');print(json.dumps(m,sort_keys=True),flush=True)
    save();start=time.monotonic()
    try:
        with(out/'solver.log').open('w')as log:
            r=subprocess.run([cadical,'-q','--lrat',str(cnf),str(proof)],stdout=log,stderr=subprocess.STDOUT,timeout=limit)
        m['solver_exit']=r.returncode;m['solver_seconds']=round(time.monotonic()-start,3)
        if r.returncode!=20:
            m['status']='SAT'if r.returncode==10 else'solver_error';save();return 1
        m['lrat_bytes']=proof.stat().st_size;m['lrat_sha256']=sha(proof);m['status']='UNSAT_pending_check';save()
        with(out/'lean.log').open('w')as log:
            r=subprocess.run([lean,'--run',str(HERE/'q7-lrat-check-agent17.lean'),str(cnf),str(proof)],stdout=log,stderr=subprocess.STDOUT,timeout=limit)
        m['lean_exit']=r.returncode;m['lean_output']=(out/'lean.log').read_text()
        m['status']='LRAT_checked'if r.returncode==0 else'checker_error';save();return 0 if r.returncode==0 else 1
    except subprocess.TimeoutExpired:
        m['status']='timeout';m['elapsed_seconds']=round(time.monotonic()-start,3);save();return 2
    finally:
        if proof.exists():proof.unlink()
if __name__=='__main__':raise SystemExit(main())
