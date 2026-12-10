#!/usr/bin/env python3
"""Complete nested diameter-six certificate at n=20..30."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess,re
HERE=Path(__file__).resolve().parent
def build(tmp,name):
    exe=Path(tmp)/name
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/(name+'.cpp')),'-o',str(exe)],check=True)
    return str(exe)
def run(exe,*args):
    return subprocess.check_output([exe,*map(str,args)],text=True)
def main(tmp):
    d5=build(tmp,'geodesic-diameter-sampling-agent78')
    u5={int(n):int(u) for n,u in re.findall(r'^(\d+) max (\d+) split',run(d5),re.M)}
    assert set(u5)==set(range(16,31))
    d6=build(tmp,'geodesic-sampling-d6-agent78')
    U={};T={}
    for a in range(1,7):
        for line in run(d6,a,6).splitlines():
            n,sp,tag,u,t,*_=line.split()
            assert tag=='D6'
            n,u,t=map(int,(n,u,t));r,s=map(int,sp.split('+'))
            if n>=20:U[n,r,s]=u;T[n]=t
    assert set(U)=={(n,r,n-r) for n in range(20,31) for r in range(1,n//2+1)}
    e=build(tmp,'geodesic-marked-existence6-agent78')
    def census(a,b,low,high,nodes,good):
        out=run(e,a,b,low,high)
        assert f'TOTAL {nodes} {good}' in out
        ans={(int(n),int(r),int(s),int(tr)):int(u) for n,r,s,tr,u in re.findall(r'^(\d+) (\d+) (\d+) tr (\d+) U (\d+) L \d+$',out,re.M)}
        print(a,b,nodes,good,'PASS',flush=True)
        return ans
    A=census(7,7,20,25,8397133,3307786)
    assert set(A)=={(n,r,n-r,tr) for n in range(20,26) for r in range(7,n//2+1) for tr in (0,1)}
    for k in U:
        if k+(0,) in A:U[k]=min(U[k],max(u5[k[0]],A[k+(0,)],A[k+(1,)]))
    residual={k for k,u in U.items() if u>=T[k[0]]}
    assert residual=={(20,9,11),(20,10,10),(21,10,11)}
    B=census(7,8,20,21,85367696,29987599)
    C=census(8,7,20,21,119751098,56242616)
    assert set(B)==set(C)=={k+(tr,) for k in residual for tr in (0,1)}
    for k in residual:
        U[k]=min(U[k],max(u5[k[0]],B[k+(0,)],C[k+(1,)]),max(u5[k[0]],C[k+(0,)],B[k+(1,)]))
    actual=[]
    for n in range(20,31):
        u=max(v for k,v in U.items() if k[0]==n)
        assert u<T[n]
        actual.append(u)
        print(n,u,T[n],'PASS',flush=True)
    assert actual==[5115,7371,10494,14261,19393,25769,42959,55942,72036,92385,116799]
if __name__=='__main__':
    with TemporaryDirectory() as tmp:main(tmp)
