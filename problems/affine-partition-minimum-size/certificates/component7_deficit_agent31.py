from math import comb
T=[(2,), (3,), (4,), (5,), (2,2), (2,3), (2,4), (3,3), (2,2,2)]
Z=[(2,5),(3,4),(2,2,3)]
W=range(2,6)
P=[(i,j) for i in W for j in W if i<=j]
V=[[t.count(w) for w in W] for t in T+Z]
Q=[[comb(t.count(i),2) if i==j else t.count(i)*t.count(j) for i,j in P] for t in T+Z]
D=[7-sum(t) for t in T]
def cases(m,d):
    out=[]
    for a in range(m//2+1):
      for b in range((m-2*a)//3+1):
       for c in range((m-2*a-3*b)//4+1):
        rem=m-2*a-3*b-4*c
        if rem%5:continue
        e=rem//5
        L=[a,b,c,e]
        if sum(L)<2:continue
        # individual line can require at most M-w (weighted other lines)
        if any(v and 49-6*w-m>7*d for v,w in zip(L,W)):continue
        caps=[comb(L[i-2],2) if i==j else L[i-2]*L[j-2] for i,j in P]
        inc=[7*v for v in L]
        def go(k,df,inc,caps,ct):
          if k==len(T):
            if df:return
            x,y=inc[3],inc[2]
            z=inc[1]-y
            if z<0 or x+2*z!=inc[0]:return
            zz=[x,y,z]
            if any(sum(Q[len(T)+u][j]*zz[u] for u in range(3))>caps[j] for j in range(len(P))):return
            if sum(ct)+sum(zz)!=m+d:return
            out.append((L,ct+zz))
            return
          mx=df//D[k]
          for j,v in enumerate(V[k]):
            if v:mx=min(mx,inc[j]//v)
          for j,v in enumerate(Q[k]):
            if v:mx=min(mx,caps[j]//v)
          for v in range(mx+1):
            go(k+1,df-v*D[k],[inc[j]-v*V[k][j] for j in range(4)], [caps[j]-v*Q[k][j] for j in range(len(P))],ct+[v])
        go(0,7*d,inc,caps,[])
    return out
if __name__ == '__main__':
    found = []
    for d in range(5):
        for n in range(13, 43-6*d):
            for L, counts in cases(n-d,d):
                found.append((d,n,L,counts))
    expected = [
        (1,35,[7,0,0,4],[0,0,0,0,0,0,0,0,7,28,0,0]),
        (4,14,[0,0,0,2],[0,0,0,14,0,0,0,0,0,0,0,0]),
    ]
    assert found == expected, found
    print(found)
