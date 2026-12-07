#!/usr/bin/env python3
"""Pareto shortest path on exact algebraic carries for golden chain graphs."""
from heapq import heappush,heappop
import time,sys
INV=(-4,6,-3,1);ZERO=(0,0,0,0)
def div_y_after_digit(r,c):
    a,b,d,e=r
    assert (c-a)%5==0
    k=(c-a)//5
    return (b-10*k,d+9*k,e-4*k,k)
def min_order(m,t,j):
    return m+t+max(0,m-j,m-t)

def solve(L):
    start=time.monotonic()
    labels=[]; fronts={};queue=[];pops=0;dom=0
    def push(state,u,v,parent,digit):
        nonlocal dom
        if max(u,v)>L:return
        F=fronts.setdefault(state,{})
        if any(uu<=u and vv<=v for (uu,vv) in F):dom+=1;return
        for key in list(F):
            if key[0]>=u and key[1]>=v:del F[key]
        i=len(labels);labels.append((state,u,v,parent,digit));F[(u,v)]=i
        heappush(queue,(max(u,v),u+v,i))
    for c in range(5,L//2+1,5):push((0,True,*div_y_after_digit(ZERO,-c)),2*c,2*c,-1,c)
    while queue:
        _,_,i=heappop(queue);state,u,v,parent,d=labels[i]
        if fronts[state].get((u,v))!=i:continue
        pops+=1
        phase,op,*r=state;r=tuple(r)
        if phase and r==ZERO:
            path=[];t=0;j=i
            while j>=0:
                s,uu,vv,par,c=labels[j];path.append(c);j=par
            path.reverse();t=path.index(None);path.remove(None)
            m=sum(path);j=next((k for k,c in enumerate(path) if c==0),len(path))
            assert min_order(m,t,j)==max(u,v)
            print('FOUND',max(u,v),'t',t,'m',m,'j',j,'counts',path,'pops',pops,'labels',len(labels),'states',len(fronts),'sec',round(time.monotonic()-start,3),flush=True)
            return max(u,v),t,path
        if phase==0:
            push((1,op,*(a-b for a,b in zip(INV,r))),u,v,i,None)
            base=(-r[0])%5
            cap=min((L-u)//2,(L-v)//2 if op else (L-v-1)//2)
            for c in range(base,cap+1,5):
                nr=div_y_after_digit(r,-c);newop=op and c>0
                push((0,newop,*nr),u+2*c,v+2*c+1-int(newop),i,c)
        else:
            base=r[0]%5 or 5
            cap=min((L-u)//2,(L-v+int(op))//2)
            for c in range(base,cap+1,5):
                nr=div_y_after_digit(r,c)
                push((1,op,*nr),u+2*c,v+2*c-int(op),i,c)
        if pops%100000==0:print('progress',pops,'score',max(u,v),'labels',len(labels),'states',len(fronts),'heap',len(queue),'sec',round(time.monotonic()-start,2),flush=True)
    print('EXCLUDED',L,'pops',pops,'labels',len(labels),'states',len(fronts),'dom',dom,'sec',round(time.monotonic()-start,3),flush=True)
    return None
if __name__=='__main__':solve(int(sys.argv[1]))
