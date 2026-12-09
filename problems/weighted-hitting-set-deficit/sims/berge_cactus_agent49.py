from fractions import Fraction as F
from random import Random
from functools import lru_cache

@lru_cache(None)
def calc(rows,s):
    if not rows:return F(1),0
    rows=tuple(map(set,rows)); found=set(); visited=set()
    def walk(T):
        if T in visited:return
        visited.add(T)
        miss=[a for a in rows if not a&T]
        if not miss:
            if all(any(a&T=={c} for a in rows) for c in T):found.add(T)
            return
        for c in min(miss,key=len):walk(T|{c})
    walk(frozenset())
    return sum((F(1,s**len(T)) for T in found),F(0)),min(map(len,found))
def get(rows,s):return calc(tuple(sorted(tuple(sorted(a)) for a in rows)),s)
def critical(rows,s):
    t=get(rows,s)[1];rows=list(rows);i=0
    while i<len(rows):
        if get(rows[:i]+rows[i+1:],s)[1]==t:rows.pop(i)
        else:i+=1
    return rows

def check_cut(rows):
    for c in set.union(*rows):
        I={i for i,a in enumerate(rows) if c in a}
        if len(I)<2:continue
        seen={next(iter(I))}; old=set()
        while seen!=old:
            old=set(seen);cols=set.union(*(rows[i] for i in seen))-{c}
            seen|={i for i,a in enumerate(rows) if a&cols}
        assert I<=seen

def make_cactus(rng,s):
    rows=[set()];n=0
    for _ in range(rng.randrange(1,5)):
        if len(rows)>=7:break
        available=[i for i,a in enumerate(rows) if len(a)<=s-2]
        if available and rng.randrange(2):
            i=rng.choice(available);k=min(rng.randrange(2,5),8-len(rows))
            if k<2:continue
            cs=list(range(n,n+k));n+=k
            rows[i]|={cs[0],cs[-1]}
            for j in range(k-1):rows.append({cs[j],cs[j+1]})
        else:
            colors=list(set.union(*rows));avail=[i for i,a in enumerate(rows) if len(a)<s]
            if colors and rng.randrange(2):c=rng.choice(colors)
            elif avail:c=n;n+=1;rows[rng.choice(avail)].add(c)
            else:continue
            k=min(rng.randrange(1,4),8-len(rows))
            rows.extend([{c} for _ in range(k)])
    for a in rows:
        while len(a)<s:a.add(n);n+=1
    return rows

def main():
    rng=Random(491803);P=F(632121,10**6);glue=crit=cactus=0
    for _ in range(1200):
        s=rng.randrange(2,6);q=s+rng.randrange(0,4);A=[set(rng.sample(range(q),s)) for _ in range(rng.randrange(1,5))];B=[set(rng.sample(range(q,q+q),s)) for _ in range(rng.randrange(1,5))];D=set(rng.sample(range(2*q+2),s));W,t=get(A+B+[D],s);W1,t1=get(A+[D],s);W2,t2=get(B+[D],s);assert W>=W1*W2;glue+=1
        C=critical(A+B+[D],s);check_cut(C);crit+=1
        if len(C)==len(A+B+[D]):assert t==t1+t2-1
    calc.cache_clear()
    for _ in range(900):
        s=rng.randrange(2,5);A=make_cactus(rng,s);W,t=get(A,s);assert W>=P**(len(A)-t);check_cut(critical(A,s));cactus+=1;calc.cache_clear()
    print(f'PASS articulation={glue} critical={crit} incidence-cactus={cactus}')
if __name__=='__main__':main()
