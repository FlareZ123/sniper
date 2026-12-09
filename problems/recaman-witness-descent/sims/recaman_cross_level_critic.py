from itertools import product
from functools import lru_cache
import sys

@lru_cache(None)
def poss(delta,p):
    return delta==0 or any((delta-m)%2==0 and delta<=2*p*m+m*m for m in range(1,delta//(2*p+1)+1))

# Option: (q,s,t,bs,bt,c,mask); bs,bt count boundary events strictly before s,t.
def options(path, k, z):
    pre=[0]; blocks=[0]; boundary=[]
    for h in path:
        pre.append(pre[-1]+h);blocks.append(blocks[-1]+(h in (0,k)))
        if h in (0,k):boundary.append(h)
    opts=[]
    for t,(q,hn) in enumerate(zip(path,path[1:])):
        if q<2 or hn!=q+1 or z[q]>=2:continue
        r=q-1; o=[]
        for s in range(t):
            if path[s]!=r or min(path[s:t])>=r:continue
            a=pre[t]-pre[s]-r*(t-s); c=-1-a;bs,bt=blocks[s],blocks[t];bd=boundary[bs:bt]
            mask=(1 if 0 in bd else 0)|(2 if k in bd else 0)
            if c==0 or mask==3 or mask==1 and poss(-c,r) or mask==2 and poss(c,k-r):o.append((q,s,t,bs,bt,c,mask))
        opts.append((q,o))
    return sorted(opts,key=lambda x:len(x[1])),boundary

def same_level_consistent(chosen, boundary, k):
    for q in set(o[0] for o in chosen):
        n=len(boundary)+1; edges=[]
        for i,b in enumerate(boundary):
            if b==0:edges.append((i,i+1,0))
            else:edges.append((i+1,i,0))
        for oq,s,t,a,b,c,mask in chosen:
            if oq==q:edges.extend(((a,b,c),(b,a,-c)))
        h=[0]*n
        for i in range(n):
            changed=False
            for u,v,c in edges:
                if h[v]>h[u]+c:h[v]=h[u]+c;changed=True
            if not changed:break
        else:return False
    return True

def joint_consistent(chosen,boundary,k):
    n=len(boundary)+1;adj=[[] for _ in range(n)]
    for q,s,t,a,b,c,mask in chosen:
        adj[a].append((b,c%2));adj[b].append((a,c%2))
    val=[-1]*n
    for i in range(n):
        if val[i]>=0:continue
        val[i]=0;stack=[i]
        while stack:
            u=stack.pop()
            for v,c in adj[u]:
                x=val[u]^c
                if val[v]<0:val[v]=x;stack.append(v)
                elif val[v]!=x:return False
    for i,(q,s,t,a,b,c,mask) in enumerate(chosen):
        for Q,S,T,A,B,C,Mask in chosen[:i]:
            # Compare intervals after deleting their common boundary blocks.
            # At the higher reference height, common corrections can only decrease.
            I=set(range(a,b));J=set(range(A,B))
            if q>=Q and all(boundary[j]==0 for j in I-J) and all(boundary[j]==k for j in J-I) and c>C:return False
            if Q>=q and all(boundary[j]==0 for j in J-I) and all(boundary[j]==k for j in I-J) and C>c:return False
            if (a,b)!=(A,B):continue
            if q==Q:
                if c!=C:return False
                continue
            num=C-c;den=2*(q-Q)
            if num%den or num//den<0:return False
            m=num//den
            if mask in (1,2):
                p=q-1 if mask==1 else k-q+1
                area=abs(c)-2*p*m
                if not(m<=area<=m*m and (area-m)%2==0):return False
    return True

def assignment(opts,boundary,k,z,joint=False):
    if any(sum(not o for q0,o in opts if q0==q)>z[q] for q in range(2,k) if z[q]<2):return False
    chosen=[];miss=[0]*k
    def dfs(i):
        if i==len(opts):return True
        q,o=opts[i]
        for x in o:
            chosen.append(x)
            ok=same_level_consistent(chosen,boundary,k) and (not joint or joint_consistent(chosen,boundary,k))
            if ok and dfs(i+1):return True
            chosen.pop()
        if miss[q]<z[q]:
            miss[q]+=1
            if dfs(i+1):return True
            miss[q]-=1
        return False
    return dfs(0)

def unary(path,q,k):
    r=q-1;t=len(path)-1;area=0;low=high=below=False
    for s in range(t-1,-1,-1):
        h=path[s];area+=h-r;low|=h==0;high|=h==k;below|=h<r
        if h==r and below and (area==-1 or low and high or low and poss(area+1,r) or high and poss(-1-area,k-r)):return True
    return False

def paths(d,z,prune=False):
    k=len(d);up=[x+1 for x in d];down=list(d);path=[0];goal=2*sum(d)+k
    miss=[0]*k
    def dfs(h):
        if len(path)==goal+1:
            if h==k:yield tuple(path)
            return
        if h<k and up[h]:
            bad=int(prune and h>=2 and z[h]<2 and not unary(path,h,k))
            if not bad or miss[h]<z[h]:
                miss[h]+=bad;up[h]-=1;path.append(h+1);yield from dfs(h+1);path.pop();up[h]+=1;miss[h]-=bad
        if h and down[h-1]:
            down[h-1]-=1;path.append(h-1);yield from dfs(h-1);path.pop();down[h-1]+=1
    yield from dfs(0)

def check(d,z,prune=False):
    n=old=new=0;witness=None
    for path in paths(d,z,prune):
        n+=1;opts,bd=options(path,len(d),z)
        if assignment(opts,bd,len(d),z):
            old+=1;witness=path
            if assignment(opts,bd,len(d),z,True):return n,old,1,witness
    return n,old,new,witness

# Literal additional thresholds. First two levels are untested; z=2 means no
# constraint. These 36 do not depend on the discovery cycles.
NEW = """5577 5876 8567 55447 58430 58437 58777 85447 85643 88437
88370 88670 88673 88d6 886g 8e96 b8cc 8e9c b8o 5b39 5e7c6 bbc9c
bb9f b8c6 88dc 8e99 5eac b5c7 b5d3 5ea9 5h3c 5e7f e5o 88j b896 5ea6""".split()

def main():
    # Input is the original exact 819-pattern text; output is union for C++ graph.
    if len(sys.argv)!=3:raise SystemExit("usage: checker original-patterns output-patterns")
    from pathlib import Path
    from hashlib import sha1
    source=Path(sys.argv[1]).read_bytes()
    digest=sha1(b"blob "+str(len(source)).encode()+b"\0"+source).hexdigest()
    assert digest=="06fdf6d9521dadb5a3f56049d05e053fa426deeb",digest
    old=source.decode().split();assert len(old)==len(set(old))==819
    assert len(NEW)==len(set(NEW))==36 and not set(NEW)&set(old)
    nall=oall=0
    for p in NEW:
        a=[int(x,36) for x in p];d=tuple(x//3 for x in a);z=tuple(x%3 for x in a)
        assert len(d)>=3 and max(d)<9 and all(zz<=dd+1 for dd,zz in zip(d,z))
        n,o,j,w=check(d,z,True)
        assert not j,(p,n,o,j)
        nall+=n;oall+=o
        print(p,n,o)
    assert (nall,oall)==(13754,43),(nall,oall)
    Path(sys.argv[2]).write_text("\n".join(old+NEW)+"\n")
    print("PASS",len(NEW),"profiles;",nall,"completed skeletons after unary pruning;",oall,"same-level passing skeletons")
if __name__=='__main__':main()
