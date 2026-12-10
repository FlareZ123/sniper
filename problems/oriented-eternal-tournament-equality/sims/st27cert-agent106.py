from itertools import combinations
from collections import Counter
from pathlib import Path

def digits(a): return (a%3, a//3%3,a//9%3)
def encode(d): return sum((x%3)*3**i for i,x in enumerate(d))
def sub(a,b): return encode([x-y for x,y in zip(digits(a),digits(b))])
def mul(a,b):
    p=[0]*5
    for i,x in enumerate(digits(a)):
        for j,y in enumerate(digits(b)): p[i+j]+=x*y
    return encode([p[0]+p[3],p[1]+p[3]+p[4],p[2]+p[4]])
V=range(27)
S={mul(x,x) for x in range(1,27)}
assert len(S)==13 and all((sub(y,x) in S)!=(sub(x,y) in S) for x,y in combinations(V,2))
inv={x:next(y for y in range(1,27) if mul(x,y)==1) for x in range(1,27)}
arc=lambda x,y: sub(y,x) in S
out=[sum(1<<y for y in V if arc(x,y)) for x in V]
inmask=[sum(1<<x for x in V if arc(x,y)) for y in V]
full=(1<<27)-1

def mask(C): return sum(1<<x for x in C)

def allwins(active,g,certificate=False):
    verts=[x for x in V if active>>x&1]
    current={mask(C) for C in combinations(verts,g)}
    profile=[]; losing={}; rank=0
    while current:
        nxt=set(); rank+=1
        for C in current:
            attacks=active&~C
            while attacks:
                ubit=attacks&-attacks; attacks^=ubit; u=ubit.bit_length()-1
                sources=C&inmask[u]
                while sources:
                    vbit=sources&-sources; sources^=vbit
                    if C^vbit^ubit in current: break
                else:
                    if certificate: losing[C]=(rank,u)
                    break
            else: nxt.add(C)
        profile.append(len(nxt))
        if nxt==current: break
        current=nxt
    return profile,losing

def norm(C):
    a,b,*rest=C
    if not arc(a,b): a,b=b,a
    k=inv[sub(b,a)]
    return [0,1]+sorted(mul(k,sub(x,a)) for x in rest)

def tt(C,k):
    if k==0:return []
    for x in C:
        ans=tt([y for y in C if arc(x,y)],k-1)
        if ans is not None:return [x]+ans
    return None

if __name__=='__main__':
    import sys
    profile,losing=allwins(full,5,True)
    print('full ST27 horizon survivors',profile,flush=True)
    assert profile[-1]==0
    print('all-state losing ranks',Counter(r for r,u in losing.values()))
    rows={}; counts=Counter()
    for c in range(4,27):
        data=0
        for a,b in combinations(range(2,c),2):
            C=[0,1,a,b,c]; rank,u=losing[mask(C)]; counts[rank]+=1
            assert u not in C and 1<=rank<=3
            for v in C:
                if arc(v,u):
                    C2=[u if x==v else x for x in C]
                    N=norm(C2)
                    assert losing[mask(N)][0]<rank,(C,v,u,N)
            idx=(a-2)+(b-2)*(b-3)//2
            data|=((rank-1)*32+u)<<(7*idx)
        rows[c]=data
    print('normalized ranks',counts,'squares',sorted(S),'squaremask',sum(1<<x for x in S))
    print('inv squares',[(x,inv[x]) for x in sorted(S)])
    print('TT5',tt(list(V),5),'TT6',tt(list(V),6)); assert tt(list(V),6) is None
    text='def certRow : Nat → Nat\n'+''.join(f'  | {c} => {data}\n' for c,data in rows.items())+'  | _ => 0\n'
    Path('/tmp/ST27Rows106.lean').write_text(text)
    if '--all' in sys.argv:
        for deleted in [(0,),(0,1)]+[(0,1,z) for z in range(2,27)]:
            active=full^mask(deleted)
            prof,_=allwins(active,5)
            print('deleted',deleted,prof,flush=True)
            assert prof[-1]==0
