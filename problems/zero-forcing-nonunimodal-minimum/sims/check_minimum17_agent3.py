from math import comb

A = [(0,2),(0,3),(0,4),(0,5),(0,7),(1,2),(1,6),(2,3),(3,8),(4,5),(4,6),(4,7),(5,6),(5,7),(6,7),(6,8)]
B = [(0,1),(0,2),(0,4),(0,5),(0,6),(1,2),(1,3),(1,4),(1,6),(2,3),(2,4),(2,6),(2,7),(3,4),(3,5),(3,7),(4,5),(4,6),(4,7),(5,6),(5,7),(6,7)]
n=17
H=set(A)|{(i+9,j+9) for i,j in B}
full=(1<<n)-1
adj=[sum(1<<j for j in range(n) if i!=j and tuple(sorted((i,j))) not in H) for i in range(n)]
def clear(w):
    while w:
        for i in range(n):
            if w>>i&1: continue
            t=adj[i]&w
            if t and t.bit_count()==1:
                w^=t
                break
        else: return False
    return True
f=[0]*(n+1)
for w in range(1<<n):
    if clear(w): f[w.bit_count()]+=1
assert f==[1,17,133,590,573,598,269,38]+[0]*10, f

def profile(m,e):
    h=[sum(1<<j for j in range(m) if tuple(sorted((i,j))) in e) for i in range(m)]
    ok=[False]*(1<<m); ok[0]=True
    r=[0]*(m+1); s=r.copy(); r[0]=s[0]=1
    for w in range(1,1<<m):
        k=w.bit_count()
        t=[w&~h[i] for i in range(m) if not(w>>i&1)]
        ok[w]=k==1 or any(v and v.bit_count()==1 and ok[w^v] for v in t)
        if ok[w]:
            r[k]+=1
            s[k]+=0 in t
    return r,s
r,s=profile(9,A)
u,v=profile(8,B)
assert r==[1,9,33,50]+[0]*6 and s==[1,9,29]+[0]*7
assert u==[1,8,28,56,69,49,17,2,0] and v==[1,8,28,56,61,28,4,0,0]
def at(a,k): return a[k] if k<len(a) else 0
g=[1,n,r[2]+u[2]+72-(9-s[1])*(8-v[1])]
for k in range(3,n+1):g.append(at(r,k)+at(u,k)+8*at(s,k-1)+9*at(v,k-1))
assert g==f and f[5]>f[4]<f[3]

def kk(m,j):
    ans=0
    for k in range(j,0,-1):
        if not m: break
        a=k
        while comb(a+1,k)<=m:a+=1
        m-=comb(a,k)
        ans+=comb(a,k+1)
    return ans
for j,T in [(2,14),(3,49),(4,175)]:
    assert all(kk(m,j)<=m for m in range(T)) and kk(T,j)>T
print('131072 full masks, 768 side masks, KK thresholds PASS:',f)
