from collections import Counter

def hist(L,typ,enter=0):
    rows={}
    if enter:
        assert typ==0 and 2<=enter<L
        for k in range(2,enter):rows[k]=(1,1,0,0)
        rows[enter]=(1,0,0,0)
        for k in range(enter+1,L):rows[k]=(1,1,1,0)
        rows[L]=(0,1,1,0)
    elif typ==0:
        for k in range(2,L):rows[k]=(1,1,0,0)
        rows[L]=(0,0,0,0)
    else:
        for k in range(2,L-1):rows[k]=(1,1,0,0)
        rows[L-1]=(0,1,0,0);rows[L]=(int(typ==1),1,0,0)
    rows[L+1]=(6 if typ<2 else 7,int(typ==2),1,0)
    rows[L+2]=(0,0,1,0);rows[L+3]=(0,0,0,1)
    H=[[0]*5 for _ in range(L+1)]
    for k,row in rows.items():
        for r,v in enumerate(row,1):
            if v:H[k-r][r]+=v
    return H

def residual(H):
    R=[[0]*4 for _ in H]
    for d in range(len(H)):
        R[d][3]=H[d][4]
        for j in (2,1,0):R[d][j]=H[d][j+1]+R[d][j+1]-(R[d-1][j+1] if d else 0)
    return R
if __name__=='__main__':
 for t,e in [(0,0),(1,0),(2,0),(0,3),(0,6),(0,2)]:
  H=hist(12,t,e);R=residual(H)
  print('type',t,e)
  for d,(h,r) in enumerate(zip(H,R)):print(d,h[1:],r)
