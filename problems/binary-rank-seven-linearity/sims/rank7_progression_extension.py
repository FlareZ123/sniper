"""Necessary derivative constraints for a rank7 extension of A x A.

A=<1,t,t^2>, deg(t)>=5.  Two fixed singleton directions are
P=(1,t^2), Q=(t^2,1).  All nonzero quotient cosets repairing both have
c=(N/(1+t^4), Nt^2/(1+t^4)), N in <t,t^2,t^3,t^4> minus zero.
Exact bit-polynomial arithmetic over F2[t], no sampling or field cutoff.
"""

def mul(a,b):
    out=0
    while b:
        bit=b&-b
        out^=a<<(bit.bit_length()-1)
        b^=bit
    return out

def rem(a,b):
    assert b
    d=b.bit_length()
    while a and a.bit_length()>=d:
        a^=b<<(a.bit_length()-d)
    return a

def div(a,b):
    out=0
    d=b.bit_length()
    while a and a.bit_length()>=d:
        e=a.bit_length()-d
        out^=1<<e
        a^=b<<e
    assert not a
    return out

def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a

def pretty(p):
    return '+'.join('1' if j==0 else 't' if j==1 else f't^{j}'
                    for j in range(p.bit_length()-1,-1,-1) if p>>j&1) or '0'

guards=[0b10,0b11,0b111,0b1011,0b1101,0b10011,0b11001,0b11111]
def strip(p):
    if not p:return p
    for h in guards:
        while rem(p,h)==0:p=div(p,h)
    return p

D=(1<<4)|1
A=range(8)  # polynomial coefficients of 1,t,t^2

# The seven two-spaces in <1,t,t^2> have scalar-type profile (3,1,1,1,1).
# Every cross product has degree at most four, so formal inequalities
# remain inequalities after specializing t to any element of degree >=5.
planes=[{u,v,u^v} for u,v in [(1,2),(1,4),(1,6),(2,4),
                              (2,5),(4,3),(3,6)]]
def equivalent(S,T):
    for u in S:
        for v in T:
            if {mul(s,v) for s in S}=={mul(t,u) for t in T}:return True
    return False
classes=[]
for i,S in enumerate(planes):
    for cl in classes:
        if equivalent(S,planes[cl[0]]):
            cl.append(i)
            break
    else:classes.append([i])
assert classes==[[0,3,6],[1],[2],[4],[5]]
for S in planes:
    u,v=sorted(S)[:2]
    assert mul(u,u)^mul(u,v)^mul(v,v)  # no F4 type
print('progression_two_space_profile=',classes,flush=True)

for mask in range(1,16):
    N=mask<<1
    coeff=[1]
    for a in A:
        for b in A:
            constant=(N<<2)^mul(D,b)
            linear=N^mul(D,a)
            next_coeff=[0]*(len(coeff)+1)
            for i,f in enumerate(coeff):
                next_coeff[i]^=mul(f,constant)
                next_coeff[i+1]^=mul(f,linear)
            coeff=next_coeff
    g=0
    for i in range(1,len(coeff),2):g=gcd(g,coeff[i])
    reduced=strip(g)
    assert reduced==(1<<31)-1
    print('N=',pretty(N),'raw_degree=',g.bit_length()-1,
          'guard_stripped_gcd=1+t+...+t^30',flush=True)
