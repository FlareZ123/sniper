"""Exact replay of the fixed rational unoriented-ray lower-bound certificate."""
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path
import os
import subprocess
import tempfile

W = [[438,473,563,670,923,652], [473,516,616,724,923,652],
     [563,616,692,785,849,574], [670,724,785,839,700,412],
     [923,923,849,700,500,194], [652,652,574,412,194,0]]
Q, K = 1000, 5

def variation_and_mean():
    assert all(0 <= W[i][j] <= Q and W[i][j] == W[j][i]
               for i in range(K+1) for j in range(K+1))
    N = 2*K
    E = defaultdict(list)
    total = 0
    for i in range(N):
        for j in range(N):
            v = [(i,j), (i+1,j), (i,j+1), (i+1,j+1)]
            tris = [(0,1,3),(0,2,3)] if (i<K)==(j<K) else [(0,1,2),(1,2,3)]
            for tri in tris:
                p = [v[z] for z in tri]
                vals = [W[abs(x-K)][abs(y-K)] for x,y in p]
                total += sum(vals)
                (x0,y0),(x1,y1),(x2,y2) = p
                a,b,c,d = x1-x0,y1-y0,x2-x0,y2-y0
                e,f = vals[1]-vals[0],vals[2]-vals[0]
                det = a*d-b*c
                assert abs(det)==1
                gx,gy = N*(d*e-b*f)//det, N*(a*f-c*e)//det
                assert max(abs(gx),abs(gy))<=3060
                for r,s in [(0,1),(1,2),(2,0)]:
                    E[tuple(sorted((p[r],p[s])))].append((gx,gy))
    maxima = defaultdict(int)
    for (p,q), gs in E.items():
        if len(gs)==1: continue
        assert len(gs)==2
        gx,gy = [a-b for a,b in zip(*gs)]
        if p[0]==q[0]: key=('x',p[0]); assert gy==0
        elif p[1]==q[1]: key=('y',p[1]); assert gx==0; gx=gy
        elif p[0]-p[1]==q[0]-q[1]: key=('t',p[0]-p[1]); assert gx==-gy
        else: key=('s',p[0]+p[1]); assert gx==gy and p[0]+p[1]==q[0]+q[1]
        maxima[key]=max(maxima[key],abs(gx))
    S = {k:sum(v for (kk,_),v in maxima.items() if kk==k) for k in 'xyst'}
    assert S == {'x':23400, 'y':23400, 's':8960, 't':8960}
    V = F(S['x']+S['y']+S['s']+S['t'],Q)
    mean = F(total,6*N*N*Q)
    assert V == F(6472,100) and mean == F(6212,9375)
    return V,mean

def replay():
    V,mean = variation_and_mean()
    root=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'weighted_ray_certificate')
        subprocess.run(['g++','-O3','-std=c++17','-fopenmp',str(root/'weighted_ray_certificate.cpp'),'-o',exe],check=True)
        env=dict(os.environ);env.setdefault('OMP_NUM_THREADS','4')
        def run(*args):
            p=subprocess.check_output([exe,*map(str,args)],env=env,text=True)
            n,d=map(int,p.split());return F(n,d)
        Zlarge=run('large',2520)
        Jsample=run('tail',800)
    assert Zlarge==F(33534727641320,256048128000000)
    assert Jsample==F(1078220487757050,1638400000000000)
    J=Jsample+F(5*3060,4*1000*800)
    d=F(1,20)
    Z=Zlarge+d*J-d*d/2+V*d**3/24
    assert Z==F(26743916633819741627,163870801920000000000)
    assert mean-24*Z/F(314,100)**2>F(265,1000)
    assert mean-24*Z/F(314159,100000)**2>F(2657,10000)
    print('PASS: mean',mean,'V',V,'Zlarge',Zlarge,'J bound',J,'Z',Z)
    print('lower bound (pi>3.14159):',float(mean-24*Z/F(314159,100000)**2))

if __name__=='__main__': replay()
