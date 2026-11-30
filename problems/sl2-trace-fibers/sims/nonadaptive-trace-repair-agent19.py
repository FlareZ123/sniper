"""Exact finite-field checks for nonadaptive fourth-trace repair."""
from itertools import product
MOD={2:0b111,3:0b1011,4:0b10011,5:0b100101,6:0b1000011}
def field(n):
    h=1<<n; f=MOD[n]
    def mul(a,b):
        c=0
        while b:
            if b&1: c^=a
            b>>=1; a<<=1
            if a&h: a^=f
        return c
    def power(a,k):
        b=1
        while k:
            if k&1: b=mul(b,a)
            a=mul(a,a); k>>=1
        return b
    assert all(power(a,h-1)==1 for a in range(1,h))
    return h,mul,power

def xor(xs):
    out=0
    for x in xs: out^=x
    return out
def check_extension(r,m):
    q=1<<r; h,mul,powr=field(r*m)
    K=[a for a in range(h) if powr(a,q)==a]
    e=[powr(2,i) for i in range(m)]
    enc=lambda a,b:xor(mul(x,y) for x,y in zip(a,b))
    E={enc(w,e):w for w in product(K,repeat=m)}
    assert len(E)==h and len(K)==q
    assert len({enc(w,[mul(x,x) for x in e]) for w in E.values()})==h
    count=0; small=set()
    for W,w in E.items():
        if not W: continue
        line={mul(W,a) for a in K}
        for V,v in E.items():
            if V in line: continue
            B=[[mul(w[i],v[j])^mul(v[i],w[j]) for j in range(m)] for i in range(m)]
            beta=xor(mul(mul(e[i],powr(e[j],q)),B[i][j]) for i in range(m) for j in range(m))
            assert beta and beta==mul(W,powr(V,q))^mul(V,powr(W,q))
            S=xor(mul(mul(mul(e[l],e[l]),mul(e[i],powr(e[j],q))),mul(mul(w[l],w[l]),B[i][j])) for l in range(m) for i in range(m) for j in range(m))
            assert S==mul(mul(W,W),beta) and S
            if (r,m)==(1,3):
                S2=mul(powr(W,4),beta)
                assert S2 and (S2^powr(S2,2)^powr(S2,4))==0
                small.add(S2)
            count+=1
    if (r,m)==(1,3): assert len(small)==3
    print(f'q={q} m={m} independent ordered rows={count} PASS',flush=True)

def check_word_differences():
    def mm(A,B):
        a,b,c,d=A; e,f,g,h=B
        return ((a&e)^(b&g),(a&f)^(b&h),(c&e)^(d&g),(c&f)^(d&h))
    def trace(word):
        p=(1,0,0,1)
        for A in word: p=mm(p,A)
        return p[0]^p[3]
    m=4; count=0
    for w in product(range(2),repeat=m):
        if not any(w): continue
        for v in product(range(2),repeat=m):
            if v==w or not any(v): continue
            A=[(0,b,c,0) for b,c in zip(w,v)]
            C=[(b,b,c,b) for b,c in zip(w,v)]
            for k in (1,2,3,4):
                for word in product(range(m),repeat=k):
                    delta=trace([A[i] for i in word])^trace([C[i] for i in word])
                    expected=0
                    if k==4:
                        for p in range(4):
                            t=v[word[p]]
                            for j in range(4):
                                if j!=p: t&=w[word[j]]
                            expected^=t
                    assert delta==expected
                    count+=1
    print(f'F2 m=4 direct word comparisons={count} PASS')

if __name__=='__main__':
    for r,m in [(1,2),(1,3),(1,4),(1,5),(2,2),(2,3),(3,2)]: check_extension(r,m)
    check_word_differences()
