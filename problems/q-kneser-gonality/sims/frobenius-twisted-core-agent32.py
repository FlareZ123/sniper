#!/usr/bin/env python3
"""Exhaustive binary d=3 Frobenius-twisted core noncompletion."""
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&8:a^=11
    return c
def tr(a):return a^mul(a,a)^mul(mul(a,a),mul(a,a))
for a in range(1,8):assert len({mul(a,b) for b in range(8)})==8
W=[a for a in range(8) if tr(a)==0]
w1,w2=W[1:3]
assert (w1,w2)==(2,4)
for power in [2,4]:
    def R(a,v):
        x=(w1 if v&1 else 0)^(w2 if v&2 else 0);y=v>>2
        b=mul(a,a)
        if power==4:b=mul(b,b)
        return (mul(a,x)^mul(mul(a,b),y))|((mul(b,y)>>1)<<3)
    F=[0]*32
    for v in range(1,32):
        for a in range(8):F[v]|=1<<R(a,v)
        assert F[v].bit_count()==8
    opts={v:[sum(1<<z for z in range(32) if not (F[v]>>(z^s))&1) for s in range(32)] for v in range(1,32)}
    res=[];counts=[0]*6
    def rec(c,vals):
        j=len(c);counts[j]+=1
        if j==5:res.append((tuple(c),tuple(vals)));return
        m=(1<<32)-1
        for v in range(1<<j):m&=opts[(1<<j)|v][vals[v]]
        while m:
            bit=m&-m;m-=bit;z=bit.bit_length()-1
            rec(c+[z],vals+[s^z for s in vals])
    rec([], [0])
    assert counts==[1,24,384,3912,10890 if power==2 else 10842,1848]
    G=[[] for _ in range(32)]
    for i,(a,b) in enumerate(res):G[a[0]].append(i)
    adj=[0]*len(res)
    for i,(a,v) in enumerate(res):
        for j in range(i):
            if all(x!=y for x,y in zip(v[1:],res[j][1][1:])):adj[i]|=1<<j;adj[j]|=1<<i
    assert sum(x.bit_count() for x in adj)//2==388248
    groups=[sum(1<<i for i in g) for g in G if g]
    assert len(groups)==24
    nodes=0
    def go(groups):
        global nodes
        nodes+=1
        if not groups:return True
        k=min(range(len(groups)),key=lambda i:groups[i].bit_count());g=groups[k];rest=groups[:k]+groups[k+1:]
        while g:
            bit=g&-g;g-=bit;i=bit.bit_length()-1
            nxt=[h&adj[i] for h in rest]
            if all(nxt) and go(nxt):return True
        return False
    assert not go(groups)
    assert nodes==(29 if power==2 else 30)
    print(power, counts, "edges", 388248, "nodes", nodes, "no completion")
