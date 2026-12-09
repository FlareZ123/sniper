"""Exact direction-sensitive deletion bounds for strict golden eight-cover."""
from pathlib import Path
import tempfile,subprocess,ast,importlib.util
from math import factorial
src=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('tables',src/'golden-eight-quantitative-tables-agent3.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
W=list(v.W)+[w for w in ast.literal_eval((src/'golden-eight-closure-directions-agent3.txt').read_text()) if w not in v.W]
assert len(W)==len(set(W))==106
S=v.S
with tempfile.TemporaryDirectory() as temp:
    p=Path(temp)
    cpp=(src/'golden-eight-quantitative-box-agent3.cpp').read_text()
    for a,b in [('sz[s]});','sz[s]+1});'),('l.fill(1);','l.fill(2);'),('margin*fac[K]*W[j].norm','fac[K]*W[j].norm'),('val/(fac[K]*W[j].norm)','val/fac[K]-W[j].norm')]:
        assert cpp.count(a)==1;cpp=cpp.replace(a,b)
    (p/'strict.cpp').write_text(cpp)
    subprocess.run(['g++','-O3','-std=c++17','-DK=7',str(p/'strict.cpp'),'-o',str(p/'box')],check=True)
    for D,case,mask,expected in [(24,'empty',2097151,181),(21,'endpoint',2097151,183),(19,'isolate',2097150,31)]:
        T=[]
        for t,rho in v.tr:
            a=v.add(v.I(1),t)
            factor=v.powi(a,7) if case=='empty' else v.powi(a,6) if case=='endpoint' else v.mul(v.powi(a,5),v.add(v.I(1),v.times(2,t)))
            T.append(v.mul(v.mul(v.powi(rho,D),t),factor))
        with (p/'weights').open('w') as f:
            print(len(W),file=f)
            for w in W:
                tail=sum((abs(w[2*j])+abs(w[2*j+1]))*T[j][1] for j in range(2))
                upper=(tail*10**6+S-1)//S
                assert upper>0 and factorial(7)*upper<2**63
                print((w[0]+w[2])*10**6,upper,file=f)
                a=v.costs(7,280,w)
                for s in range(1,8):print(*(a[s][d]*10**6//S for d in range(s,s*40+1)),file=f)
        (p/'mask').write_text(str(mask)+'\n')
        q=subprocess.run([str(p/'box'),'40','0',str(p/'weights'),str(p/'mask')],capture_output=True,text=True,check=True)
        assert not q.stdout and q.stderr.endswith(f'total {expected} 0\n'),q
        print(D,case,q.stderr,end='')
print('PASS: independent cap 23; one-edge endpoint cap 20 and other cap 18')
