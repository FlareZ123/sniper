"""Literal verifier and constructive Gray code for a path with left steps, right jumps and root shortcuts.
Parent lists at i=1..n: first parent is i-1, subsequent labels target 0 or j>i.
Parallel arcs have distinct labels. Coordinates are zero based in tuples, vertices one based.
"""
import itertools,random

def valid(p,s):
    n=len(p)
    for i in range(1,n+1):
        seen=set();v=i
        while v:
            if v in seen:return False
            seen.add(v);v=p[v-1][s[v-1]]
    return True

def gray(p):
    def go(i):
        if i==len(p):return [()]
        sub=go(i+1)
        out=[(0,)+s for s in sub]
        rows=[]
        for a,j in enumerate(p[i][1:],1):
            good=[k for k,s in enumerate(sub) if j==0 or any(s[:j-i-1])]
            if not good:continue
            assert good==list(range(good[0],len(sub)))
            rows.append((a,len(good)))
        rows.sort(key=lambda t:(-t[1],t[0]))
        if not rows:return out
        if len(rows)==1:
            a,l=rows[0];return out+[(a,)+sub[-d-1] for d in range(l)]
        a,la=rows[0];b,lb=rows[1]
        start=b if lb%2 else a
        for d in range(lb):
            end=b if start==a else a
            mid=[x for x,l in rows if l>d and x not in (start,end)]
            for x in [start]+mid+[end]:out.append((x,)+sub[-d-1])
            start=end
        assert start==a
        for d in range(lb,la):out.append((a,)+sub[-d-1])
        return out
    return go(0)

def check(p):
    g=gray(p);n=len(p)
    assert g[0]==(0,)*n
    z=set(g); assert len(z)==len(g)
    literal={s for s in itertools.product(*(range(len(l)) for l in p)) if valid(p,s)}
    assert z==literal,(p,z,literal)
    assert all(sum(a!=b for a,b in zip(s,t))==1 for s,t in zip(g,g[1:])),p
    for k in range(n+1):
        u=[i for i,s in enumerate(g) if not any(s[:k])]
        assert u==list(range(len(u)))
    return len(g)

def main():
    graphs=states=0
    for n in range(1,5):
        pools=[]
        for i in range(1,n+1):
            cand=[0]+list(range(i+1,n+1));pools.append([(i-1,)+tuple(x for b,x in enumerate(cand) if mask>>b&1) for mask in range(1<<len(cand))])
        for p in itertools.product(*pools):states+=check(p);graphs+=1
    print('exhaustive',graphs,states)
    rng=random.Random(243801);random_graphs=random_states=0
    for _ in range(2000):
        n=rng.randrange(1,9);p=[]
        for i in range(1,n+1):
            cand=[0]+list(range(i+1,n+1));p.append((i-1,)+tuple(rng.choice(cand) for _ in range(rng.randrange(0,3))))
        random_states+=check(p);random_graphs+=1
    print('random',random_graphs,random_states)
if __name__=='__main__':main()
