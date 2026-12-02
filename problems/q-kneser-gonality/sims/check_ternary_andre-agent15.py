from collections import Counter
Q=243
def digits(a): return [(a//3**j)%3 for j in range(5)]
def encode(d): return sum((c%3)*3**j for j,c in enumerate(d))
def add(a,b): return encode([x+y for x,y in zip(digits(a),digits(b))])
def mul(a,b):
    c=[0]*9
    for i,x in enumerate(digits(a)):
        for j,y in enumerate(digits(b)): c[i+j]+=x*y
    for i in range(8,4,-1): c[i-5]+=c[i]; c[i-4]+=c[i]
    return encode(c[:5])
def power(a,n):
    p=1
    while n:
        if n&1:p=mul(p,a)
        n//=2; a=mul(a,a)
    return p
def span2(basis):
    S={(0,0)}
    for x,y in basis:
        S={(add(a,mul(c,x)),add(b,mul(c,y))) for a,b in S for c in range(3)}
    return S
for r,H,X,F,expected in [(1,[1,3,9],[73,192],[54,189],73),(2,[1,3,9],[193,144],[189,135],76)]:
    basis=[(h,h) for h in H]+[(f,add(f,x)) for x,f in zip(X,F)]
    D=span2(basis); assert len(D)==243
    sizes=[]
    for a in range(Q):
        e=0 if a==0 or power(a,121)==1 else r
        sizes.append(sum(y==mul(a,power(x,3**e)) for x,y in D))
    sizes.append(sum(x==0 for x,y in D))
    assert all(n in (1,3,9,27,81,243) for n in sizes)
    t=sum(n>1 for n in sizes); assert t==expected
    assert sum(n-1 for n in sizes)==242
    print(r,basis,{j:sizes.count(3**j) for j in range(6)},t)
