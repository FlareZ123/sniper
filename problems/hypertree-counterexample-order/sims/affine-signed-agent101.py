"""Literal signed concurrent-line check, including nonprime fields."""
from itertools import product

def field(q):
    if q in (4,8):
        def mul(a,b):
            c=0
            while b:
                if b&1:c^=a
                b>>=1; a<<=1
                if a&q:a^=7 if q==4 else 11
            return c
        return lambda a,b:a^b,mul
    if q==9:
        return (lambda a,b:(a%3+b%3)%3+3*((a//3+b//3)%3),
                lambda a,b:(a%3*(b%3)+2*(a//3)*(b//3))%3+3*((a%3*(b//3)+a//3*(b%3))%3))
    return lambda a,b:(a+b)%q,lambda a,b:a*b%q

for q in (2,3,4,5,7,8,9,11,13,17,19):
    add,mul=field(q)
    P=list(product(range(q),repeat=2))
    L=[{(x,add(mul(m,x),b)) for x in range(q)} for m,b in P]
    L += [{(b,y) for y in range(q)} for b in range(q)]
    assert len({frozenset(l) for l in L})==q*(q+1)
    assert all(len(l)==q for l in L)
    O=(0,0)
    through=[l for l in L if O in l]
    assert len(through)==q+1
    for s in range(q):
        chosen=through[:q-s+1]
        w={p:1-sum(p in l for l in chosen)+(p==O) for p in P}
        assert sum(w.values())==q*(s-1)+1
        assert min(w.values())>=1-q
        assert max(sum(w[p] for p in l) for l in L)<=s
    print(q,'all residues PASS')
for q in range(2,501):
    K={2:6,3:12}.get(q,(2*q**3+4*q*q+q-4)//(2*q+1)+1)
    def margin(k):return (k-2*q*q-q+2)*((k+q-1)//q)+(q-1)*(k+q)
    assert margin(K-1)<=0 and margin(K)>0
    for k in range(K,min(2*q*q+q-1,K+2*q+3)):
        assert margin(k)>0 and k//q>=q-1
print('PASS: closed-form threshold for q=2..500')
