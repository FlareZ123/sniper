"""Exact finite diagnostic for A78's binary pointwise local classification."""
from itertools import product

def test(b,t):
    m=b-1
    nodes=[(h,s) for h in range(t+m+1) for s in range(max(0,h-m),min(t,h)+1)]
    universe=set(nodes)
    common={}
    for a in range(3):
        for j in range(a+1):
            for q in range(t-a+1):
                r=q+a-j
                e=t-a-q
                u=m-2+j-q
                if u<0 or a==j and q==0:
                    continue
                typ=(a,j,q)
                parent={x:x for x in nodes}
                def root(x):
                    while parent[x]!=x:
                        x=parent[x]
                    return x
                for x,y,k,l,z in product(range(q+1),range(r+1),range(e+1),range(u+1),range(2)):
                    h=x+y+k+l+2*z
                    s=x+k+a*z
                    v=y+k+j*z
                    assert (h,s) in universe and (h,v) in universe
                    parent[root((h,s))]=root((h,v))
                gaps={(h,s) for h,s in nodes if (h,s+1) in universe and root((h,s))!=root((h,s+1))}
                if typ==(0,0,t) and m==t+2:
                    label='E'
                elif b==4 and t==2 and typ==(0,0,1):
                    assert gaps=={(2,0),(3,1)}
                    label='J'
                elif t==3 and typ==(2,2,1):
                    label='H'
                elif a==j==1:
                    assert gaps=={(t,t-1),(m,0)},(b,t,typ,gaps)
                    label='A'
                else:
                    assert not gaps,(b,t,typ,gaps)
                    label='full'
                common[label]=common.get(label,0)+1
    return common

if __name__=="__main__":
    out={}
    for b in range(4,20):
        for t in range(2,b-1):
            for x,y in test(b,t).items():
                out[x]=out.get(x,0)+y
    assert out=={'J':1,'full':4169,'A':816,'E':15,'H':15},out
    print(out)
