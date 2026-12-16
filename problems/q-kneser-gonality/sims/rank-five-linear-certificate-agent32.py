#!/usr/bin/env python3
"""Independent exact certificates for rank-five linear low cores, Agent 32.
Run: python3 rank-five-linear-certificate-agent32.py
No external libraries. Matrix witness search was heuristic; these checks are exhaustive.
"""

MATRIX_CASES = {
    7: ([0,0,4,1,0,0,0,1,6], [1,3,5,6,2,2,4,5,0], [0,4,6,4,2,4,1,0,1,6,0,4,2,3,4,3,4,5,0,1,3,2,0,5,5,2,6]),
    11: ([0,0,6,1,0,3,0,1,2], [8,10,4,3,0,6,6,8,2], [9,8,6,3,8,6,5,6,0,8,5,2,8,5,9,3,9,9,0,2,10,1,3,5,5,2,0]),
    13: ([0,0,6,1,0,6,0,1,11], [0,2,2,12,2,3,6,9,11], [1,4,3,5,2,9,10,1,3,11,9,2,8,10,9,3,3,3,8,5,10,10,11,6,7,8,2]),
    19: ([0,0,7,1,0,14,0,1,14], [16,5,8,15,6,10,14,8,3], [10,11,8,10,10,13,15,8,7,7,6,12,1,11,3,6,1,17,12,9,16,10,14,5,11,1,15]),
    17: ([0,0,11,1,0,0,0,1,6], [15,14,7,12,0,10,15,11,6], [15,5,16,10,7,14,11,7,15,16,16,16,6,11,15,2,15,13,9,1,10,13,7,8,15,10,15]),
}

def matvec(T,a,p):
    return [sum(T[3*i+j]*a[j] for j in range(3))%p for i in range(3)]

def determinant(M,p):
    M = [row[:] for row in M]
    out = 1
    for j in range(len(M)):
        i = next((i for i in range(j,len(M)) if M[i][j]%p),None)
        if i is None: return 0
        if i != j: M[i],M[j] = M[j],M[i]; out = -out
        pivot = M[j][j]%p; out = out*pivot%p
        inv = pow(pivot,-1,p)
        for i in range(j+1,len(M)):
            c = M[i][j]*inv%p
            M[i] = [(x-c*y)%p for x,y in zip(M[i],M[j])]
    return out%p

def check_matrix(p,T,D,B):
    directions = [(1,i,j) for i in range(p) for j in range(p)] + [(0,1,i) for i in range(p)] + [(0,0,1)]
    for a in directions:
        ta,da = matvec(T,a,p),matvec(D,a,p)
        M = [[a[i],ta[i]] + [sum(B[9*i+3*j+l]*a[l] for l in range(3))%p for j in range(3)] for i in range(3)]
        M += [[0,0]+list(a), [0,0]+da]
        assert determinant(M,p), (p,a,M)
    print('matrix p=%d projective=%d nonzero=%d PASS' % (p,len(directions),p**3-1))

# q: characteristic p, extension degree e of q, coefficients of modulus
# X^(3e)+sum c_i X^i (ascending), packed primitive element, Frobenius index i, trace-zero projective counts.
MONOMIAL_CASES = {
    2: (2,1,[1,1,0],2,1,[0,1,1,0,1,0,0]),
    4: (2,2,[1,1,0,0,0,0],2,2,[2,0,0,1,0,1,1]),
    9: (3,2,[2,1,0,0,0,0],3,1,[4,1,1,1,1,1,1]),
    11: (11,1,[4,1,0],11,2,[0,3,3,1,3,1,1]),
    16: (2,4,[1,0,0,1,0,0,0,0,0,0,0,0],3,1,[2,4,4,1,4,1,1]),
    23: (23,1,[3,1,0],23,1,[0,5,5,3,5,3,3]),
    25: (5,2,[2,1,0,0,0,0],5,2,[8,3,3,3,3,3,3]),
    32: (2,5,[1,1,0,0,0,0,0,0,0,0,0,0,0,0,0],2,2,[0,5,5,6,5,6,6]),
}

def check_monomial(q,p,e,co,g,i,expected):
    n=3*e; Q=q**3; assert q==p**e and len(co)==n
    def digs(a):
        z=[]
        for _ in range(n): z.append(a%p); a//=p
        return z
    def pack(a): return sum(x*p**i for i,x in enumerate(a))
    def add(a,b): return pack([(x+y)%p for x,y in zip(digs(a),digs(b))])
    def mul(a,b):
        aa,bb=digs(a),digs(b); z=[0]*(2*n-1)
        for j,x in enumerate(aa):
            for k,y in enumerate(bb): z[j+k]+=x*y
        for j in range(2*n-2,n-1,-1):
            x=z[j]%p
            for k,c in enumerate(co): z[j-n+k]-=x*c
        return pack([v%p for v in z[:n]])
    # Full nonzero multiplicative cycle certifies that the quotient ring is a field.
    powers=[]; x=1
    for j in range(Q-1): powers.append(x); x=mul(x,g)
    assert x==1 and len(set(powers))==Q-1 and 0 not in powers
    trzero=[]; cnt=[0]*7
    for j,x in enumerate(powers):
        z=add(add(x,powers[q*j%(Q-1)]),powers[q*q*j%(Q-1)])==0
        trzero.append(z)
        if z: cnt[j%7]+=1
    assert sum(cnt)==q*q-1 and all(c%(q-1)==0 for c in cnt)
    counts=[c//(q-1) for c in cnt]
    assert counts==expected
    missing=[j for j,c in enumerate(counts) if c==0]
    for j in missing:
        assert all(not trzero[(j+(q**i-2)*a)%(Q-1)] for a in range(Q-1))
    print('monomial q=%d counts=%s missing=%s PASS' % (q,counts,missing))

if __name__ == '__main__':
    for p,args in MATRIX_CASES.items(): check_matrix(p,*args)
    for q,args in MONOMIAL_CASES.items(): check_monomial(q,*args)
