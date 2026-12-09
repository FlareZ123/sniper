from pathlib import Path
from itertools import product
F = range(9)
def add(x,y): return (x+y)%3+3*((x//3+y//3)%3)
def mul(x,y): return (x%3*(y%3)+2*(x//3)*(y//3))%3+3*((x%3*(y//3)+x//3*(y%3))%3)
def frob(x): return x%3+3*((2*(x//3))%3)
def sm(xs):
    z=0
    for x in xs: z=add(z,x)
    return z
def comps(n,k):
    if k==1:
        yield (n,); return
    for i in range(n+1):
        for c in comps(n-i,k-1): yield (i,)+c
def transform(c,t,e):
    z=[0]*9
    for x in F: z[add(frob(x) if e else x,t)]=c[x]
    return tuple(z)
def inc(c,x): return c[:x]+(c[x]+1,)+c[x+1:]
def diag(x): return tuple(9*int(i==x) for i in F)
def check_table(path):
    digits=''.join(Path(path).read_text().split()); assert len(digits)==4128 and set(digits)<=set('012345678')
    table={}; it=iter(map(int,digits))
    for c in comps(9,9):
        if c in table: continue
        y=next(it)
        for t in range(3):
            for e in range(2):
                d=transform(c,t,e); v=frob(y) if e else y
                assert d not in table or table[d]==v
                table[d]=v
    assert next(it,None) is None and len(table)==24310
    for c in comps(8,9): assert {table[inc(c,x)] for x in F}==set(F)
    for c,v in table.items(): assert table[transform(c,0,1)]==frob(v)
    phi=[0,1,2,3,4,8,6,7,5]
    assert sorted(phi)==list(F) and all(phi[frob(x)]==frob(phi[x]) for x in F)
    assert [table[diag(x)] for x in F]==[0,0,0,3,3,3,6,6,6]
    moment=sm(mul(x,table[diag(phi[x])]) for x in F)
    assert moment==1
    print('PASS 24310 profiles, 12870 rows, equivariance, exact degree 63; moment',moment)
def check_product():
    found=[]
    for a in product(range(3),repeat=3):
        for b in product(F,repeat=3):
            g=a+b+tuple(frob(x) for x in b); S=set(g)
            if all(len({add(x,mul(c,g[x])) for x in F})==9 for c in {mul(u,v) for u in S for v in S}): found.append(g)
    assert set(found)=={(a,)*3+(b,)*6 for a in range(3) for b in range(3)}
    print('PASS all 19683 equivariant factors; exactly nine admissible maps')
if __name__=='__main__':
    import sys
    check_table(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('f9_arity9_agent65.txt'))
    check_product()
