"""Exact singleton and tight-pair exclusions; uses the existing checked interval/chain helpers."""
from pathlib import Path
import tempfile,subprocess,ast,importlib.util
from itertools import permutations
from math import comb,factorial
src=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('tables',src/'golden-eight-quantitative-tables-agent3.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
from_types=ast.literal_eval((src/'golden-eight-closure-directions-agent3.txt').read_text())
W=list(v.W)+[w for w in from_types if w not in v.W]
assert len(W)==len(set(W))==106
S,I,add,sub,neg,mul,div,sqrt,times,cmul,zs=(getattr(v,n) for n in ('S','I','add','sub','neg','mul','div','sqrt','times','cmul','zs'))
one=(I(1),I(0));two=(I(2),I(0))
Cadd=lambda a,b:(add(a[0],b[0]),add(a[1],b[1]))
Csub=lambda a,b:(sub(a[0],b[0]),sub(a[1],b[1]))
def run(*a,**kw):return subprocess.run(list(map(str,a)),check=True,**kw)
def pendant_weights(path):
    assert 3*factorial(7)*2**7*(1+max(map(v.norm,W)))*10**6<2**63
    basis={}
    for j,z in enumerate(zs):
        z1=Csub(one,z);p=one
        for s in range(1,8):
            p=cmul(p,z1);q=p
            for d in range(s,s*40+1):
                basis[j,1,s,d]=q
                basis[j,0,s,d]=cmul(q,Csub(two,z))
                q=cmul(q,z)
    with path.open('w') as f:
        print(len(W),file=f)
        for w in W:
            c=sum(times(w[2*j+b],Csub(two,z)[b])[0] for j,z in enumerate(zs) for b in range(2))
            print(c*10**6//S,file=f)
            for m in range(2):
                for s in range(1,8):
                    print(*(sum(times(w[2*j+b],basis[j,m,s,d][b])[0] for j in range(2) for b in range(2))*10**6//S for d in range(s,s*40+1)),file=f)
with tempfile.TemporaryDirectory() as t:
    p=Path(t)
    raw=(src/'golden-eight-quantitative-box-agent3.cpp').read_text()
    old='l.fill(1);h.fill(cap);'
    assert raw.count(old)==1
    (p/'box.cpp').write_text(raw.replace(old,old+'h[0]=1;'))
    run('g++','-O3','-std=c++17','-DK=8',p/'box.cpp','-o',p/'box')
    v.weights(8,40,p,W)
    (p/'masks').write_text('268435455\n268435454\n')
    q=subprocess.run([str(p/'box'),'40','0',str(p/'weights8'),str(p/'masks')],capture_output=True,text=True)
    assert q.returncode==1 and len(q.stdout.splitlines())==123
    assert '268435455 nodes=1219 residual=123' in q.stderr and '268435454 nodes=135 residual=0' in q.stderr
    (p/'profiles').write_text(q.stdout)
    print(q.stderr)
    run('g++','-O3','-std=c++17',src/'golden-eight-pendant-agent3.cpp','-o',p/'pendant')
    pendant_weights(p/'pendant_weights')
    q=run(p/'pendant',p/'pendant_weights',p/'profiles',capture_output=True,text=True)
    assert not q.stdout and 'cases 356 fail 0 least 2179875600' in q.stderr
    print(q.stderr)
k=6;R=240;vals=[]
for j,z in enumerate(zs):
    u=div(add(I(3),times(2*j-1,sqrt(I(5)))),I(2));x=(I(0),sqrt(u));z2=cmul(z,z)
    M=[Csub(two,z2),Cadd(one,cmul(z,Csub(one,z))),Csub(Cadd(z,z),z2)]
    V=[[[None]*(R+1) for _ in range(k+1)] for _ in range(3)]
    p=one
    for s in range(k+1):
        q=p
        for d in range(R+1):
            for m in range(3):V[m][s][d]=cmul(M[m],q)
            q=cmul(q,z)
        p=cmul(p,x)
    vals.append(V)
for case,w,expected in [('one',(413,82,1000,401),134362730),('distinct',(460,82,1000,468),406019555),('same',(525,121,1000,388),926153310)]:
    marks=[(p,k+1) for p in range(1,k+1)] if case=='one' else list(permutations(range(1,k+1),2)) if case=='distinct' else [(p,p) for p in range(1,k+1)]
    cost=[[[sum(times(w[2*j+b],vals[j][m][s][d][b])[0] for j in range(2) for b in range(2))*comb(k,s) for d in range(R+1)] for s in range(k+1)] for m in range(3)]
    total=len(marks)*cost[0][0][0]
    for p,q in marks:
        dp=[0]*(R+1)
        for s in range(k,0,-1):
            m=int(s>=p)+int(s>=q);lo=s-int(m==2);hi=s*40
            new=[None]*(R+1);best=None
            for d in range(hi,-1,-1):
                if d>=lo and dp[d] is not None:
                    val=cost[m][s][d]+dp[d];best=val if best is None else min(best,val)
                new[d]=best
            dp=new
        total+=dp[0]
    assert total>0 and total*10**6//(len(marks)*S)==expected
    print(case,'margin >',expected,'/1000000')
print('PASS: all singleton and independent-pair Hall inequalities strict')
