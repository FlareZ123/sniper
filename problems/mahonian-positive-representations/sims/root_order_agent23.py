"""Independent exact diagnostic for sequential MAK root order (A23)."""
from itertools import permutations

def k(a,b,u,v):
    return int(a>b and a>v)+int(u>v and a<v)
def g(s,x,u,v):
    return 0 if x==s else k(s,x,u,v)
def left(a,b,u,v,s):
    return k(a,b,u,v)+g(s,a,u,v)-g(s,b,u,v)
def d0(a,b,x,t):
    return 0 if x==t else int(a>b)*(int(t<a)+int(a<t<x))
def right(a,b,u,v,t):
    return k(a,b,u,v)+d0(a,b,v,t)-d0(a,b,u,t)
def ds(a,b,x,s,t):
    if a==s or x==t: return 0
    if a<s<b: return int(t<s)+int(x>t and a<t)
    if b<s<a: return int(s<t<a)
    if a>b: return int(t<a)+int(a<t<x)
    return 0
def gr(s,x,u,v,t):
    if x==s:return 0
    return right(s,x,u,v,t)-int(x<s<t<v and u<t)
def lr(a,b,u,v,s,t):
    return left(a,b,u,v,s)+ds(a,b,v,s,t)-ds(a,b,u,s,t)
def rl(a,b,u,v,s,t):
    return right(a,b,u,v,t)+gr(s,a,u,v,t)-gr(s,b,u,v,t)
def alphabet(fixed,keep):
    return sorted(set(keep) | set(range(min(fixed)-3,max(fixed)+4))-set(fixed))
def distances(V,source,weight):
    D={v:10000 for v in V};D[source]=0
    for _ in V:
        for a in V:
            for b in V:
                if a!=b:
                    w=weight(a,b);assert w>=0
                    D[b]=min(D[b],D[a]+w)
    return D
def local_checks():
    checked=0
    for s,x,u,v,t in permutations(range(0,15,3)):
        V=alphabet((s,x,u,v,t),(s,x))
        D=distances(V,s,lambda a,b:right(a,b,u,v,t))
        assert D[x]==gr(s,x,u,v,t)
        checked+=1
    for s,x,u,t in permutations(range(0,12,3)):
        V=alphabet((s,x,u,t),(s,x))
        D=distances(V,s,lambda a,b:right(a,b,u,t,t))
        assert D[x]==gr(s,x,u,t,t)
        checked+=1
    for s,t,a,b,x in permutations(range(0,15,3)):
        V=alphabet((s,t,a,b,x),(t,x))
        D=distances(V,t,lambda u,v:left(a,b,v,u,s))
        assert D[x]==ds(a,b,x,s,t)
        D=distances(V,t,lambda u,v:k(a,b,v,u))
        assert D[x]==d0(a,b,x,t)
        checked+=2
    for s,t,b,x in permutations(range(0,12,3)):
        V=alphabet((s,t,b,x),(t,x))
        D=distances(V,t,lambda u,v:left(s,b,v,u,s))
        assert D[x]==ds(s,b,x,s,t)==0
        checked+=1
    print('independent exact shortest-distance checks',checked)
def total(w,L,f):
    return sum(f(w[i],w[i+1],w[j-1],w[j],w[0],w[-1])
               for i in range(len(w)) for j in range(i+L,len(w)))
def correction(w,L):
    s,t=w[0],w[-1]
    return sum(int(a<t<s<b and y>t)+int(b<s<t<a and y>t)+int(b<s<t<v and y<t)
               for i in range(len(w)-L) for a,b,y,v in [(w[i],w[i+1],w[i+L-1],w[i+L])])
def main():
    local_checks()
    count=strict=0
    for n in range(2,8):
        for w in permutations(range(n)):
            for L in range(3,n+2):
                x,y=total(w,L,lr),total(w,L,rl)
                assert 0<=x<=y and y-x==correction(w,L),(w,L,x,y,correction(w,L))
                count+=1;strict+=x<y
    w=(1,0,2,4,3)
    assert (total(w,3,lr),total(w,3,rl))==(0,1)
    print('exact word/span comparisons',count,'strict',strict,'strict witness',w)
if __name__=='__main__':main()
