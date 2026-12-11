def states(a,h,d,k,q,r):
    out=[]
    for l in range(1+max(q//d,0)):
        w=r+a*l
        ymin=(w+k-1)//k
        ymax=min(w,(q-d*l)//h)
        if ymin>ymax:break
        for y in range(ymin,ymax+1):
            out.append((w,y,q-d*l-h*y))
    return out

def dist(k,s,t):
    w,y,z=s;W,Y,Z=t
    c=min(y,Y,(W-w+k*y-Y)//(k-1),(w-W+k*Y-y)//(k-1))
    return max(z+y,Z+Y)-min(z,Z)-c

def splits(k,w,y):
    return k>=3 and y>=2 and y+2<=w<=k*y-2

def cat(a,h,d,k,q,r):
    S=states(a,h,d,k,q,r)
    if not S:return None
    if len(S)==1:return 2 if splits(k,*S[0][:2]) else 0
    INF=10**9;D=[INF]*len(S);D[0]=0;done=[False]*len(S);res=0
    for _ in S:
        i=min((i for i in range(len(S)) if not done[i]),key=D.__getitem__);done[i]=True;res=max(res,D[i])
        for j in range(len(S)):
            if not done[j]: D[j]=min(D[j],dist(k,S[i],S[j]))
    return res
