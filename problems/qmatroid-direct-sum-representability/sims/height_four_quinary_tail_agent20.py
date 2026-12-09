from itertools import product
q=5
A=(1,5,25,125)
B=(215,713,3154,15668)

def digits(a, n=10):
    return tuple(a//q**i%q for i in range(n))

def norm(a):
    c=next(x for x in a if x)
    return tuple(x*pow(c,-1,q)%q for x in a)

def points(basis):
    rows=[digits(b) for b in basis]
    return {norm(tuple(sum(c*r[j] for c,r in zip(coeff,rows))%q for j in range(10)))
            for coeff in product(range(q),repeat=4) if any(coeff)}

def mul(a,b):
    z=[0]*10
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:
                    assert i+j<10
                    z[i+j]=(z[i+j]+x*y)%q
    return norm(z)

P,Q=points(A),points(B)
assert len(P)==len(Q)==156
S={mul(a,b) for a in P for b in Q}
assert len(S)==156**2
assert max(max(i for i,c in enumerate(s) if c) for s in S)==9
print('PASS: 156+156 projective points, 24336 distinct polynomial products, maximum degree 9')
