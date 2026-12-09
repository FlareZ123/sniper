"""Exact order/height dynamic program for WOWII 351 and 354.
Standard library only. Run after component_certificate.py is available.
For 354, only bicentral trees are needed (universal corrected bound rules
out unicentral counterexamples). The original coefficients are used here.
"""
from component_certificate import LABELS, STATES, mask, desired, entry, root_entry

def putmin(d,k,v):
    if k not in d or v<d[k]:d[k]=v

def minima(goal,N):
    heights=goal==354
    dp=[{} for _ in range(N)]
    forests={x:[{(0,0,-1):0}]+[{} for _ in range(N-1)] for x in LABELS if x[0]==3}
    childopts={x:[{} for _ in range(N)] for x in LABELS if x[0]!=1}
    ans={}
    for n in range(1,N):
        for p,b,x in STATES:
            t,d,a,h=x; pm=mask(p,b); want=desired(x)
            if pm&~want:continue
            res={}
            if t==1:
                if n==1 and pm==want:res[0]=d
            elif t==2:
                for (zm,ch),co in childopts[x][n-1].items():
                    if (pm|zm)==want:putmin(res,ch+1 if heights else 0,d+co)
            else:
                for (zm,kc,ch),co in forests[x][n-1].items():
                    if kc==2 and (pm|zm)==want:putmin(res,ch+1 if heights else 0,d+co)
            if res:dp[n][(p,b,x)]=res
        if not heights:
            costs=[]
            for d in (0,1):
                for y in LABELS:
                    if y[0]==1 or not y[1]:continue
                    x=(1,d,1,int(y[0]==2));w=dp[n].get((1,d,y),{}).get(0)
                    if w is not None:costs.append(d+w-entry(x,y,goal)-root_entry(x,goal))
        else:
            costs=[]
            for a in range(1,n+1):
                b=n+1-a
                for x in LABELS:
                    for y in LABELS:
                        if x[0]==1 and y[0]==1:continue
                        vx=dp[a].get((y[0],y[1],x),{});vy=dp[b].get((x[0],x[1],y),{})
                        for ht in vx.keys()&vy.keys():
                            costs.append(vx[ht]+vy[ht]-int(x[3] or y[3]))
        ans[n+1]=min(costs) if costs else None
        if n==N-1:break
        for x in childopts:
            t,d,_,_=x;want=desired(x);opts={}
            for y in LABELS:
                z=mask(y[0],y[1])
                if z&~want:continue
                for hh,w in dp[n].get((t,d,y),{}).items():
                    putmin(opts,(z,hh),w-entry(x,y,goal))
            childopts[x][n]=opts
        for x,fs in forests.items():
            out={}
            for j in range(1,n+1):
                for (z,hh),co in childopts[x][j].items():
                    for (zm,kc,ch),c0 in fs[n-j].items():
                        key=(zm|z,min(kc+1,2),max(ch,hh) if heights else 0)
                        putmin(out,key,c0+co)
            fs[n]=out
    return ans

if __name__=='__main__':
    for g,N in ((351,40),(354,36)):
        m=minima(g,N)
        assert all(v is None or v>=0 for n,v in m.items() if n<N)
        assert m[N]==-1
        print(g, 'minimum counterexample order',N,'minimum deficits',m)
