from itertools import combinations

def poly(n, edges):
    adj = [0]*n
    for u,v in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    full = (1<<n)-1
    def connected(b):
        if not b: return False
        a=b&-b; seen=a
        while a:
            i=(a&-a).bit_length()-1; a&=a-1
            t=adj[i]&b&~seen; seen|=t; a|=t
        return seen==b
    if not connected(full): return None
    ok=[True]+[False]*full; v=[0]*(n+1)
    for w in range(1,1<<n):
        b=full^w
        while b:
            i=(b&-b).bit_length()-1; b&=b-1; t=adj[i]&w
            if t and not(t&(t-1)) and ok[w^t]:
                ok[w]=True; break
    for w in range(full):
        if ok[w] and connected(full^w): v[w.bit_count()]+=1
    return v

def lollipop(c,L):
    return [(i,(i+1)%c) for i in range(c)]+[(0,c)]+[(i,i+1) for i in range(c,c+L-1)]

def formula(c,L):
    f=[0]*(c+L+1)
    for t in range(L+1):
        f[t]+=1
        for m in range(1,c-1):f[t+m]+=c-m
    for m in range(1,c-1):f[L+m]+=m
    return f

def logcon(v):return all(v[j]**2>=v[j-1]*v[j+1] for j in range(1,len(v)-1))

if __name__=='__main__':
    for n in range(3,7):
        cnt=0
        for e in combinations(combinations(range(n),2),n):
            v=poly(n,e)
            if v is not None:
                cnt+=1;assert logcon(v),(e,v)
        print(n,cnt,'connected labelled unicyclic graphs, all LC')
    assert poly(7,lollipop(5,2))==[1,5,8,10,7,5,0,0]
    for c in range(3,13):
        for L in range(1,13-c):
            v=poly(c+L,lollipop(c,L));assert v==formula(c,L)
            assert logcon(v)==(c<=4 or L==1)
    for c in range(3,200):
        for L in [1,2,3,c,c+2]:
            f=formula(c,L);assert logcon(f)==(c<=4 or L==1)
            if c>=5 and L>=2: assert f[-4]**2<f[-5]*f[-3]
    print('lollipop formula/LC and witness PASS')
