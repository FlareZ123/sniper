from math import gcd,isqrt
from functools import lru_cache
from itertools import product
import sys

# All sorted positive primitive integer vectors with squared norm at most Q.
@lru_cache(None)
def vectors(Q):
    out={}
    def rec(v,lower,rem):
        if v and gcd(*v)==1:
            h=sum(x*x for x in v)
            out.setdefault(h,[]).append(v)
        for a in range(lower,isqrt(rem)+1):
            rec(v+(a,),a,rem-a*a)
    rec((),1,Q)
    return out
@lru_cache(None)
def signs(w):
    a={0}
    for x in w:a={y+s*x for y in a for s in [-1,1]}
    return a
@lru_cache(None)
def diag(w):
    s=sum(w); cand=set(range(-s,s+1))
    for j,x in enumerate(w):cand.intersection_update(y//x for y in signs(w[:j]+w[j+1:]) if y%x==0)
    return tuple(sorted(cand))
@lru_cache(None)
def coef(t,s):
    # target t, source s; H[target,source]
    z=signs(s); x=t[0]
    cand={y//x for y in z if y%x==0}
    for x in t[1:]:cand={v for v in cand if v*x in z}
    ht=sum(x*x for x in t); hs=sum(x*x for x in s)
    zr=signs(t)
    return tuple(sorted(v for v in cand if v*ht%hs==0 and all(v*ht//hs*y in zr for y in s)))

def matmul(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]

def run(n,print_examples=10,emit=False):
    h=n-1; Q=h*h//16
    # c^2*nx*ny = q
    vv=vectors(Q); comp={}
    for c in range(1,isqrt(Q)+1):
        for a, xs in vv.items():
            for b, ys in vv.items():
                q=c*c*a*b
                if q>Q or a>b:continue
                for x,y in product(xs,ys):
                    if a==b and x>y:continue
                    if len(x)+len(y)>n:continue
                    comp.setdefault(q,[]).append((c,x,y))
    stats={}; examples=[]
    for q,cs in sorted(comp.items()):
        cnt=[0,0,0,0]
        for i,(c,x,y) in enumerate(cs):
            for d,z,t in cs[i:]:
                W=(x,y,z,t); sizes=list(map(len,W)); k=sum(sizes)
                if k>n or k*(k-1)<4*h:continue
                if k<n and any(0 not in signs(w) for w in W):continue
                if 2*(c*sum(x)*sum(y)+d*sum(z)*sum(t))>n*(n-2)//4:continue
                cnt[0]+=1
                hs=[sum(a*a for a in w) for w in W]
                K=[[0,c*hs[1],0,0],[c*hs[0],0,0,0],[0,0,0,d*hs[3]],[0,0,d*hs[2],0]]
                target=[[h*(a==b)-4*K[a][b] for b in range(4)] for a in range(4)]
                D=set(diag(x))&set(diag(y))&{-a for a in diag(z)}&{-a for a in diag(t)}
                if not D:continue
                cnt[1]+=1
                co={(a,b):coef(W[a],W[b]) for a in range(4) for b in range(a+1,4)}
                if any(not c0 for c0 in co.values()):continue
                cnt[2]+=1
                for a,b0,b1,u,v in product(D,co[0,1],co[2,3],co[0,2],co[0,3]):
                    num10=v*d*hs[2]; num11=u*d*hs[3]; den=c*hs[1]
                    if num10%den or num11%den:continue
                    m10=num10//den; m11=num11//den
                    if m10 not in co[1,2] or m11 not in co[1,3]:continue
                    H=[[a,b0,u,v],[0,a,m10,m11],[0,0,-a,b1],[0,0,0,-a]]
                    for p in range(4):
                        for r in range(p+1,4):
                            assert H[p][r]*hs[p]%hs[r]==0
                            H[r][p]=H[p][r]*hs[p]//hs[r]
                    if matmul(H,H)!=target:continue
                    assert matmul(H,K)==matmul(K,H)
                    cnt[3]+=1
                    if len(examples)<print_examples or emit:examples.append((q,c,d,W,H))
        if cnt[0]:stats[q]=cnt
    if emit:
        for q,c,d,W,H in examples:
            print(n,c,d,*[len(w) for w in W],*[v for w in W for v in w],*[v for row in H for v in row])
    else:
        print('n',n,'Q',Q,'stats',stats,'totals',[sum(v[j] for v in stats.values()) for j in range(4)],flush=True)
        for z in examples:print('survivor',z)
    return examples

if __name__=='__main__':
    emit='--emit' in sys.argv
    for n in map(int,[a for a in sys.argv[1:] if a!='--emit'] or [18,22]):run(n,emit=emit)
