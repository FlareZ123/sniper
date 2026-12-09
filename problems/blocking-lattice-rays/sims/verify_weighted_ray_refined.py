"""Exact replay of improved directed and unoriented geometric weights."""
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path
import os, subprocess, tempfile, sys

WEIGHTS = {
 'directed': [[206,201,220,250,344,303],[201,210,235,249,317,322],
 [220,235,258,244,286,295],[250,249,244,241,265,210],
 [344,317,286,265,222,66],[303,322,295,210,66,0]],
 'unoriented': [[438,473,563,670,923,652],[473,516,616,724,923,652],
 [563,616,692,785,849,574],[670,724,785,839,700,412],
 [923,923,849,700,500,194],[652,652,574,412,194,0]]}
PARAMS = {
 'directed': (1560,5040,[252,300,380,500,660,1000,1680],
  {'x':8280,'y':8280,'s':5640,'t':5640},F(9301,37500),
  F(807837325769,51209625600000), F(40806894756601,163840000000000),
  F(22258295956618210247,819354009600000000000),48,F(1159,10000)),
 'unoriented': (3060,2520,[126,200,450,1260],
  {'x':23400,'y':23400,'s':8960,'t':8960},F(6212,9375),
  F(14906299627,114307200000),F(10782206834963,16384000000000),
  F(1901855969791073323,11705057280000000000),24,F(2675,10000))}

def variation_and_mean(W,L,expected):
    Q,K,N=1000,5,10
    assert all(0<=W[i][j]<=Q and W[i][j]==W[j][i] for i in range(K+1) for j in range(K+1))
    E=defaultdict(list); total=0
    for i in range(N):
        for j in range(N):
            v=[(i,j),(i+1,j),(i,j+1),(i+1,j+1)]
            tris=[(0,1,3),(0,2,3)] if (i<K)==(j<K) else [(0,1,2),(1,2,3)]
            for tri in tris:
                p=[v[z] for z in tri]
                vals=[W[abs(x-K)][abs(y-K)] for x,y in p]
                total+=sum(vals)
                (x0,y0),(x1,y1),(x2,y2)=p
                a,b,c,d=x1-x0,y1-y0,x2-x0,y2-y0
                e,f=vals[1]-vals[0],vals[2]-vals[0]
                det=a*d-b*c
                assert abs(det)==1
                gx,gy=N*(d*e-b*f)//det,N*(a*f-c*e)//det
                assert max(abs(gx),abs(gy))<=L
                for r,s in [(0,1),(1,2),(2,0)]:
                    E[tuple(sorted((p[r],p[s])))].append((gx,gy))
    maxima=defaultdict(int)
    for (p,q),gs in E.items():
        if len(gs)==1: continue
        assert len(gs)==2
        gx,gy=[a-b for a,b in zip(*gs)]
        if p[0]==q[0]: key=('x',p[0]); assert gy==0
        elif p[1]==q[1]: key=('y',p[1]); assert gx==0; gx=gy
        elif p[0]-p[1]==q[0]-q[1]: key=('t',p[0]-p[1]); assert gx==-gy
        else: key=('s',p[0]+p[1]); assert gx==gy and p[0]+p[1]==q[0]+q[1]
        maxima[key]=max(maxima[key],abs(gx))
    S={k:sum(v for (kk,_),v in maxima.items() if kk==k) for k in 'xyst'}
    assert S==expected and S['s']==S['t']
    V=F(sum(S.values()),Q)
    Vclip=F(S['x']+S['y']+2*S['s']+S['t']+2*L,Q)
    return F(total,6*N*N*Q), V,Vclip

def replay(kind):
    L,N,cuts,S,mean0,Zlarge0,Jsample0,Z0,C,goal=PARAMS[kind]
    mean,V,Vclip=variation_and_mean(WEIGHTS[kind],L,S)
    assert mean==mean0
    root=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'weighted_ray_refined')
        flags=['-DDIRECTED'] if kind=='directed' else []
        subprocess.run(['g++','-O3','-std=c++17','-fopenmp',*flags,str(root/'weighted_ray_refined.cpp'),'-o',exe],check=True)
        env=dict(os.environ);env.setdefault('OMP_NUM_THREADS','4')
        def run(*args):
            p=subprocess.check_output([exe,*map(str,args)],env=env,text=True)
            n,d=map(int,p.split());return F(n,d)
        Zlarge=sum(run('large',N,a,b) for a,b in zip(cuts,cuts[1:]))
        Jsample=run('tail',1600)
    assert Zlarge==Zlarge0 and Jsample==Jsample0
    M,X=1600,200
    J=Jsample+F(3*L,4*1000*M)+Vclip/(8*X*X)
    d=F(1,20)
    Z=Zlarge+d*J-d*d/2+V*d**3/24
    assert Z==Z0
    bound=mean-C*Z/F(314159,100000)**2
    assert bound>goal
    print('PASS',kind,'mean',mean,'V',V,'Vclip',Vclip,'Zlarge',Zlarge,'J bound',J,'Z',Z,'lower bound',float(bound))

if __name__=='__main__':
    for kind in sys.argv[1:] or list(PARAMS): replay(kind)
