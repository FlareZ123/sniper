"""Construct an exact maximum-length comb cover for T >= 32*n*n."""
from collections import defaultdict
from random import Random

def bound(n,T):
    return T*T+(n-2)*T+1-(n*n//4)

def partition(n,T):
    assert n>=2 and T>=32*n*n
    L=T-1; S=(n-1)//2; D=n*n//4
    m=bound(n,T)//n
    residual=[m-T+abs(i-S) for i in range(n)]
    slack=L*L-sum(residual)
    assert 0<=slack<n
    target=residual.copy(); target[-1]+=slack
    odd=[i for i in range(n) if target[i]%2]
    O=len(odd)
    q=O+(L-O)%(2*n)
    assert O<=q<=3*n-2 and (q-O)%2==0
    groups=[[] for _ in range(n)]
    for j,i in enumerate(odd): groups[i].append(2*j+1)
    for j in range((q-O)//2):
        groups[j].extend([2*(O+2*j)+1,2*(O+2*j+1)+1])
    E=(L*L-q*q)//n
    assert E%2==0
    delta=[a-E-sum(g) for a,g in zip(target,groups)]
    assert sum(delta)==0 and all(d%2==0 and abs(d)<15*n for d in delta)
    donor=[i for i,d in enumerate(delta) for _ in range(-d//2) if d<0]
    receiver=[i for i,d in enumerate(delta) for _ in range(d//2) if d>0]
    assert len(donor)==len(receiver)
    # Greedy edge coloring of the transfer multigraph; each color is a matching.
    used=[set() for _ in range(n)]; matchings=defaultdict(list)
    for i,j in zip(donor,receiver):
        c=0
        while c in used[i] or c in used[j]: c+=1
        used[i].add(c);used[j].add(c);matchings[c].append((i,j))
    K=(L-q)//(2*n)
    assert len(matchings)<=K and max(matchings,default=-1)<K
    for k in range(K):
        w=2*(q+2*n*(k+1))-1
        pairs=matchings[k]
        order=[i for pair in pairs for i in pair]
        order += [i for i in range(n) if i not in order]
        high=[w-2*j for j in range(n)]
        low=[w-2*(2*n-1-j) for j in range(n)]
        for j in range(0,2*len(pairs),2): high[j],high[j+1]=high[j+1],high[j]
        for j,i in enumerate(order): groups[i].extend([high[j],low[j]])
    assert [sum(g) for g in groups]==target
    assert sorted(x for g in groups for x in g)==list(range(1,2*L,2))
    return m,groups,S

# Exact 4-tooth base assignments (owners of odd weights in descending order).
BASE={8:[1,2,3,4,4,3,4],9:[2,1,3,4,4,3,1,4],10:[1,2,3,4,4,3,2,1,4],11:[1,2,4,3,4,3,2,1,3,1],12:[1,2,3,4,3,2,1,4,4,4,4],13:[1,2,3,3,4,1,2,4,4,4,2,4],14:[1,2,3,2,1,3,4,4,4,4,3,4,3],15:[1,2,2,1,3,3,4,3,4,4,4,4,4,1]}
def four(T):
    assert T>=8
    B=8+(T-8)%8
    g=[[] for _ in range(4)]
    for w,i in zip(range(2*B-3,0,-2),BASE[B]):g[i-1].append(w)
    for w in range(2*T-3,2*B-3,-16):
        for i in range(4):g[i].extend([w-2*i,w-2*(7-i)])
    m=bound(4,T)//4
    assert all(T-abs(i-1)+sum(g[i])>=m for i in range(4))
    assert sorted(x for a in g for x in a)==list(range(1,2*T-2,2))
    return m,g,1

def three(T):
    assert T>=5
    B=5+(T-5)%6
    g=[[] for _ in range(3)]
    if B==10:
        g=[[17,9,1],[15,11],[13,7,5,3]]
    else:
        cap=[B-abs(i-1) for i in range(3)]
        for w in range(2*B-3,0,-2):
            i=min(range(3),key=cap.__getitem__); cap[i]+=w;g[i].append(w)
    for w in range(2*T-3,2*B-3,-12):
        for i in range(3):g[i].extend([w-2*i,w-2*(5-i)])
    m=bound(3,T)//3
    assert all(T-abs(i-1)+sum(g[i])>=m for i in range(3))
    assert sorted(x for a in g for x in a)==list(range(1,2*T-2,2))
    return m,g,1

def centers(n,T,m,groups,S):
    owners={w:i for i,g in enumerate(groups) for w in g}
    prefix=[min(m,T-abs(i-S)) for i in range(n)]
    cs=[(S,0)]
    for w in range(2*T-3,0,-2):
        i=owners[w]; r=(w-1)//2
        depth=min(m-1,prefix[i]+r)
        cs.append((i,depth))
        prefix[i]=min(m,prefix[i]+w)
    assert prefix==[m]*n
    return cs

def dist(a,b):
    i,d=a;j,e=b
    return abs(d-e) if i==j else d+e+abs(i-j)

def check_cover(n,T,m,cs):
    # Efficient exact interval-union check in each tooth (O(n*T log T)).
    for i in range(n):
        iv=[]
        for j,(p,d) in enumerate(cs):
            r=T-1-j
            if p==i:a,b=max(0,d-r),min(m-1,d+r)
            else:a,b=0,min(m-1,r-d-abs(p-i))
            if a<=b:iv.append((a,b))
        end=-1
        for a,b in sorted(iv):
            assert a<=end+1
            end=max(end,b)
        assert end==m-1

if __name__=='__main__':
    for T in range(8,201):
        m,g,S=four(T); check_cover(4,T,m,centers(4,T,m,g,S))
    for T in range(5,201):
        m,g,S=three(T); check_cover(3,T,m,centers(3,T,m,g,S))
    rng=Random(20261201)
    count=0
    for n in range(2,31):
        for z in [0,1,2*n-1,2*n,rng.randrange(100)]:
            T=32*n*n+z
            m,g,S=partition(n,T);check_cover(n,T,m,centers(n,T,m,g,S));count+=1
    print('PASS: 193 four-tooth, 196 three-tooth, and',count,'large-T general covers')
