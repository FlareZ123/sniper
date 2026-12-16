import random,functools,collections,itertools,time
rng=random.Random(281226)
def feasible(B,col,r):return len(B)==r and len({col[x] for x in B})>1
def cheap_chord(rows,a,col,r):
    n=len(a)
    @functools.lru_cache(None)
    def go(rows,a):
        n=len(a)
        if n==2:return True
        for i in range(n):
            b=rows[i:]+rows[:i]; x=a[i:]+a[:i]; B=b[0]
            for j in range(1,n-1):
                c=x[j]; p=x[0]; z=x[-1]
                if c not in B and feasible(B-{p}|{c},col,r):
                    if go(b[:j+1],x[:j+1]) and go((B-{p}|{c},)+b[j+1:],(c,)+x[j+1:]):return True
                if c in B and feasible(B-{c}|{z},col,r):
                    if go(b[:1]+b[j+1:],(c,)+x[j+1:]) and go((B-{c}|{z},)+b[1:j+1],x[:j+1]):return True
        return False
    return go(tuple(map(frozenset,rows)),tuple(a))
def generate(r,s,c):
    a=tuple(range(s)); col={x:rng.randrange(c) for x in a}; rows=[]; l=s
    for i in range(s):
        for _ in range(1000):
            b={i}; options=[x for x in a if x not in (i,(i-1)%s)]; rng.shuffle(options)
            b.update(options[:rng.randint(0,min(r-1,len(options)))])
            for j in range(r-len(b)):col[l+j]=rng.randrange(c);b.add(l+j)
            l+=r
            if feasible(b,col,r) and feasible(b-{i}|{(i-1)%s},col,r):rows.append(b);break
        else:return generate(r,s,c)
    return rows,a,col
if __name__=='__main__':
 for r in range(3,8):
    for s in range(3,9):
        stats=collections.Counter(); examples={};
        for _ in range(3000):
            B,a,col=generate(r,s,rng.randint(3,5)); universal=[i for i in range(s) if len({col[x] for x in B[i]-{i}})>1]; cheap=cheap_chord(B,a,col,r)
            stats[cheap,bool(universal)]+=1
            if not cheap and universal:
                examples.setdefault('marked',(B,col,universal)); break
        print(r,s,stats,examples,flush=True)
