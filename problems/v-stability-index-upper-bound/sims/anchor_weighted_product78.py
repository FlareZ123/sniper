"""Exact finite remainder for the A78 weighted product-scale theorem.
No dependencies outside Python's standard library. Run with Python 3."""
from math import gcd

def data(m, c):
    H=[0]*(m+1); V=[0]*(m+1); F=0
    for j in range(1,m+1):
        r=c*j%(2*m)
        H[j]=H[j-1]+(c+2<=r<=m)
        if c+2<=c*j<=m: F+=1
        if c*j>2*m and c+2<=r<=m: V[r-c+1]+=1
    for t in range(1,m+1): V[t]+=V[t-1]
    return H,V,F

def cells(lo,hi,U,V):
    if hi<lo: return []
    vals={hi}
    for w in [U,V]:
        vals.update(range(((lo+w-1)//w)*w,hi+1,w))
    return [(v,(v+U-1)//U,(v+V-1)//V) for v in sorted(vals)]

def separate(P,Q,a,b):
    g=gcd(P,Q);U=Q//g;V=P//g;M=P*U
    Ha,Va,Fa=data(P,a); Hb,Vb,Fb=data(Q,b)
    X=cells(b*V+1,M-b*V,U,V); Y=cells(a*U+1,M-a*U,U,V)
    X0=[(x,xU,xV) for x,xU,xV in X if a*xU<=P]
    X1=[(x,xU,xV) for x,xU,xV in X if a*xU>P]
    Y0=[(y,yU,yV) for y,yU,yV in Y if b*yV<=Q]
    Y1=[(y,yU,yV) for y,yU,yV in Y if b*yV>Q]
    mins=[]
    if X1 and Y0:
        mins.append(('A',min(2*U*Ha[xU]+2*V*Vb[xV]-x for x,xU,xV in X1)+min(2*V*(yV-1)-y for y,yU,yV in Y0)-U-V+2))
    if X0 and Y1:
        mins.append(('B',min(2*U*(xU-1)-x for x,xU,xV in X0)+min(2*V*Hb[yV]+2*U*Va[yU]-y for y,yU,yV in Y1)-U-V+2))
    if X1 and Y1:
        mins.append(('C',min(2*V*Vb[xV]-x for x,xU,xV in X1)+min(2*U*Va[yU]-y for y,yU,yV in Y1)+2*U*Fa+2*V*Fb-U-V+2))
    return mins

if __name__=='__main__':
    count=0; smallest=10**9; maxQ=0
    for a in range(3,12,2):
      for b in range(3,16-a,2):
       for Q in range((3*a*b+1)//2,4*a*b):
        for P in range(Q+1,2*Q):
         g=gcd(P,Q);U=Q//g;V=P//g;M=P*U;ab=a*b
         LA=ab*(U*(a-5)-V*(b+3)+2)+V*(Q*(b-1)+a)
         LB=ab*(V*(b-5)-U*(a+3)+2)+U*(P*(a-1)+b)
         LC=M*(a+b)-ab*(U*(a+4)+V*(b+4)-2)+b*U+a*V
         if LA>=0 and LB>=0 and LC>0: continue
         count+=1; maxQ=max(maxQ,Q)
         for case,v in separate(P,Q,a,b):
          if case=='A' and LA>=0 or case=='B' and LB>=0 or case=='C' and LC>0: continue
          smallest=min(smallest,v)
          assert v>0,(P,Q,a,b,case,v)
    assert (count,maxQ,smallest)==(3281,75,2),(count,maxQ,smallest)
    print("PASS",count,"finite tuples, max Q",maxQ,"minimum certified margin",smallest)
