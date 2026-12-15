#!/usr/bin/env python3
"""Exact rational interval coefficients and integer max-plus cycle certificate."""
from pathlib import Path
import subprocess,tempfile
exec(Path(__file__).with_name('half-symmetric-agent16.py').read_text().split("klo=I('4.4880048')")[0])
log2=logpoint(I(2))
def logsmallpoint(x):
    n=0
    while x<Q(1,2):x*=2;n+=1
    return logpoint(I(x))-n*log2
N=200; SCALE=10**12
KS=list(map(Q,['4.000001','4.1','4.2','4.3','4.4','4.488004848','4.6','4.7','4.8','5','5.5','6','7','8','8.5']))
logs=[None]+[logsmallpoint(Q(i,N)) for i in range(1,N+1)]
def table(q):
    k=I(q);v=nu(k);u=[];C=[];c=[];j=[]
    for i,lt in enumerate(logs):
        t=I(Q(i,N));c.append((1-t)/2-t*t/(2*k))
        if i==0: u.append(v);C.append(I(0))
        elif i==N:u.append(I(0));C.append(I(1))
        else:z=-v*lt;u.append(v*sinh(z)/cosh(z));C.append(t.sqrt()/cosh(z))
        j.append(k/8+(Q(1,2)-k/8)*t+t*t/4+t**3/(6*k)-k*t*u[-1]/2)
    node=[ceilq(max(j[i].hi(),j[i+1].hi())*SCALE) for i in range(N)]
    A=[];D=[];qn,qd=q.numerator,q.denominator
    for i in range(N):
        for h in range(N):
            x,y=min(i,h),max(i,h)
            if x+1>=y: A.append(0);D.append(0);continue
            da=max(0,c[x+1].l-c[y].u);dd=max(0,C[y].l-C[x+1].u)
            A.append(qn*da*da*N*SCALE//(2*qd*S*S*(x+y+2)))
            D.append((qn-4*qd)*dd*dd*SCALE//(8*qd*S*(u[x].u+u[y].u)))
    return '\n'.join([str(N),' '.join(map(str,node)),' '.join(map(str,A)),' '.join(map(str,D))])+'\n'
def check():
    neg=-10**18; best=[[None]*(8*(N-1)+1) for _ in range(2)]
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'dp')
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('sector-cycle-dp-agent16.cpp')),'-o',exe],check=True)
        for q in KS:
            data=table(q)
            for mi,(mode,thr) in enumerate([(1,24),(2,55)]):
                out=subprocess.check_output([exe,str(mode),str(thr)],input=data,text=True)
                vals=list(map(int,out.split()));assert len(vals)==len(best[mi])
                for s,val in enumerate(vals):
                    if val==neg:continue
                    b=Q(val,6*SCALE)-q/12
                    if best[mi][s] is None or b<best[mi][s]:best[mi][s]=b
            print('multiplier complete',q,flush=True)
    for mode,a in enumerate(best,1):
        upper=max(x for x in a if x is not None)
        assert upper<Q('0.3458649'),(mode,upper)
        expected=[Q(345586989983,10**12),Q(1036745083219,3*10**12)][mode-1]
        assert upper==expected,(mode,upper,expected)
        print('PASS outside-box mode',mode,'upper',upper,'=',float(upper),flush=True)
if __name__=='__main__':check()
