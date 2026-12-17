#!/usr/bin/env python3
"""Restricted configuration master; every candidate is replayed by exact flow.
The LP only proposes mixture/dual weights. The packed oracle independently prices
integer combinations of stored cuts; every reported upper bound is integral.
"""
import sys, subprocess, numpy as np
from scipy.optimize import linprog
from pathlib import Path

def rounded(v,K):
    v=np.maximum(v,0);v=v/v.sum();a=np.floor(K*v+1e-10).astype(int);d=K-a.sum()
    for i in np.argsort(-(K*v-a))[:d]:a[i]+=1
    assert a.sum()==K and min(a)>=0
    return a

def main():
    rank=int(sys.argv[1]);K=int(sys.argv[2]);steps=int(sys.argv[3]);files=sys.argv[4:]
    p=subprocess.Popen(['./ensemble',str(rank),str(K),*files],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    def send(s):p.stdin.write(s+'\n');p.stdin.flush()
    def get():
        s=p.stdout.readline().strip()
        if not s:raise RuntimeError('solver ended: '+str(p.poll()))
        print(s,flush=True);return s
    m=int(get().split()[1]);best=10**30;bestw=None;last=None;seen=set();prices=0
    def mix(w):
        nonlocal best,bestw,last
        w=list(map(int,w));assert len(w)==m and sum(w)==K
        send('mix '+' '.join(map(str,w)));s=get().split();assert s[:2]==['MIX','VERIFIED'];gap=int(s[4]);cuts=int(s[6]);last=gap;seen.add(tuple(w))
        if gap<best:
            best=gap;bestw=w.copy();Path('ensemble-best.txt').write_text(' '.join(map(str,w))+'\n');print('BEST',gap,'/',K,'weights',w,flush=True)
        return cuts
    def matrix():
        send('scores');s=get().split();q,m0=map(int,s[1:]);assert m0==m
        A=np.array([list(map(int,p.stdout.readline().split())) for _ in range(q)],dtype=float);assert p.stdout.readline().strip()=='END';return A
    w=np.zeros(m,dtype=int);w[-1]=K;mix(w)
    # First test evenly weighted recent high-quality snapshots.
    if m>1:mix(rounded(np.ones(m),K))
    for it in range(steps):
        if best==0:break
        A=matrix();q=A.shape[0]
        res=linprog(np.r_[np.zeros(m),1.],A_ub=np.c_[A,-np.ones(q)],b_ub=np.zeros(q),A_eq=np.r_[np.ones(m),0.][None,:],b_eq=[1.],bounds=[(0,None)]*m+[(None,None)],method='highs')
        assert res.success,res.message
        w=rounded(res.x[:m],K);print('MASTER',it,'restricted lower',res.fun,'best',best/K,'proposal',list(w),flush=True)
        if tuple(w) not in seen:
            mix(w)
            # A large step from a good incumbent toward the restricted master
            # may overshoot many unstored cuts. Also test a damped exact mixture.
            if last>best and bestw is not None:
                for factor in (.25,.0625):
                    trial=rounded((1-factor)*np.array(bestw)+factor*w,K)
                    if tuple(trial) not in seen:mix(trial);break
            continue
        # All currently available columns explored at this rounded optimum.
        # Price a genuine integer combination of dual cut weights.
        dual=np.maximum(-res.ineqlin.marginals,0)
        if dual.sum()<1e-8:dual=np.ones(q)
        weights=rounded(dual,8);path=f'priced{rank}_{prices}.txt';prices+=1
        send('price '+' '.join(map(str,weights))+' '+path);s=get();assert s.startswith('PRICE VERIFIED');m+=1;bestw.append(0);seen={x+(0,) for x in seen}
        if int(s.split()[7])>0:print('Positive exact weighted-cut witness; inspect!',flush=True);break
        # Immediate modest step toward new column; next LP iteration optimizes.
        w=rounded(np.array(bestw)*.9375+np.r_[np.zeros(m-1),K*.0625],K)
        if tuple(w) not in seen:mix(w)
    print('FINAL BEST',best,'/',K,'weights',bestw,flush=True);send('quit');p.wait();assert p.returncode==0
if __name__=='__main__':main()
