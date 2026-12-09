#!/usr/bin/env python3
"""Finite transfer certificates for Q6.5, q=4 (all extension degrees).
All matrices and polynomial coefficients are over GF(2).
"""

E=(1,4,13,37,52,148)

def step(mask,b):
    out=0
    for c in range(mask.bit_length()):
        if (mask>>c)&1:
            for d in E if b else (0,):
                if (c+d)&1:out^=1<<((c+d-1)//2)
    return out

def word(mask,s,n):
    for i in range(n):mask=step(mask,(s>>i)&1)
    return mask

# D=4^(e-1)=2^(16+4k), odd e>=9. Lower 4k bits of the
# moment are all 1; each of the ten distinct carry masks admits a top seed.
seeds=(495,486,447,486,447,447,501,489,489,495)

def odd_certificate():
    mask=1;seen=[]
    for s in seeds:
        assert mask not in seen;seen.append(mask)
        assert s%3==0 and 148*s>=65536 and 148*(s+1)<7*65536//4-2
        assert word(mask,s,16)&1
        mask=word(mask,15,4)
    assert mask==seen[1]
    return seen


def xor_add(S,x):
    if x in S:S.remove(x)
    else:S.add(x)


def matrix_nonlinear(n,starts,slack):
    # The last five active bits of every block are (1,0,0,0,0).
    assert tuple(int(i in starts) for i in range(n-5,n))==(1,0,0,0,0)
    bs=[((a,0,0,0,0),k) for a in (1,2) for k in range(slack+1)]
    M=[]
    for initial in bs:
        states={initial}
        for i in range(n):
            nxt=set()
            for prev,k in states:
                for ch in ((1,2) if i in starts else (0,)):
                    c=int(ch!=0)+int(prev[3]!=0)+int(prev[2]==1)+int(prev[0]==2)
                    v=c+k-1
                    if v>=0 and v%2==0 and v//2<=slack:
                        xor_add(nxt,(prev[1:]+(ch,),v//2))
            states=nxt
        M.append(tuple(int(b in states) for b in bs))
    return tuple(M)


def mul(A,B):
    n=len(A)
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(n))%2 for j in range(n)) for i in range(n))

def tr(A):return sum(A[i][i] for i in range(len(A)))%2

# Ring with markers R0,R1,H0,H1; each monomial contains at most one R and one H.
# Monomial (r,h), values 0=absent, 1=even, 2=odd. Encode as bit 3*r+h.
def marker(r,h):return 1<<(3*r+h)

def ring_mul(a,b):
    out=0
    for r in range(3):
        for h in range(3):
            if not (a&marker(r,h)):continue
            for u in range(3):
                for v in range(3):
                    if (r and u) or (h and v) or not (b&marker(u,v)):continue
                    out^=marker(r or u,h or v)
    return out


def mat_ring_mul(A,B):
    n=len(A);out=[]
    for i in range(n):
        row=[]
        for j in range(n):
            v=0
            for k in range(n):v^=ring_mul(A[i][k],B[k][j])
            row.append(v)
        out.append(tuple(row))
    return tuple(out)


def matrix_linear(n,starts):
    assert tuple(int(i in starts) for i in range(n-5,n))==(1,0,0,0,0)
    bs=[(a,0,0,0,0) for a in (0,1,2)]
    M=[]
    for initial in bs:
        states={(initial,0,0)}
        for i in range(n):
            nxt=set();p=1+i%2
            for prev,r,h in states:
                for ch in ((0,1,2) if i in starts else (0,)):
                    rem=i in starts and ch==0
                    c=int(ch!=0)+int(prev[3]!=0)+int(prev[2]==1)+int(prev[0]==2)
                    hole=c==0
                    if c>1 or (rem and (r or hole)) or (hole and h):continue
                    xor_add(nxt,(prev[1:]+(ch,),p if rem else r,p if hole else h))
            states=nxt
        M.append(tuple(sum(marker(r,h) for r in range(3) for h in range(3) if (b,r,h) in states) for b in bs))
    return tuple(M)


def linear_trace(A):
    v=0
    for i in range(len(A)):v^=A[i][i]
    return int(bool(v&marker(1,1)))^int(bool(v&marker(2,2)))


def even_certificate():
    block={0,1,6,7};b20={0,1,4,6,10,14,15};b16={0,4,5,7,10,11}
    for slack,n,base,expected in [(1,20,b20,1),(2,16,b16,0)]:
        A=matrix_nonlinear(n,base,slack);B=matrix_nonlinear(12,block,slack)
        seen=set();C=A;count=0
        while C not in seen:
            assert tr(C)==expected;seen.add(C);C=mul(C,B);count+=1
            assert count<100
        print('nonlinear',n,'distinct matrix states',count,'trace',expected,'A',A,'B',B)
    A=matrix_linear(16,b16);B=matrix_linear(12,block)
    C=A;seen=set();count=0
    while C not in seen:
        assert linear_trace(C)==1;seen.add(C);C=mat_ring_mul(C,B);count+=1
        assert count<100
    print('one-linear', 'distinct matrix states',count,'trace 1','A',A,'B',B)

if __name__=='__main__':
    print('odd carry states', [hex(x) for x in odd_certificate()])
    even_certificate()
    print('Q6.5 q=4 transfer certificates PASS')
