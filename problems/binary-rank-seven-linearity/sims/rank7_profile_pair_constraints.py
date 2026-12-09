"""Necessary profile containment for a progression/Sidon heavy pair.

Exact bit-polynomial arithmetic only; all six potentially Sidon candidates
force the polynomial 1+t+...+t^30 after removing degree<=4 guards.
"""

def mul(a,b):
    out=0
    while b:
        z=b&-b;out^=a<<(z.bit_length()-1);b^=z
    return out
def rem(a,b):
    while a and a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
    return a
def div(a,b):
    out=0
    while a and a.bit_length()>=b.bit_length():
        k=a.bit_length()-b.bit_length();out^=1<<k;a^=b<<k
    assert not a
    return out
def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a
guards=[2,3,7,11,13,19,25,31]
def strip(p):
    if not p:return p
    for h in guards:
        while rem(p,h)==0:p=div(p,h)
    return p
def pretty(p):
    return '+'.join('1' if j==0 else 't' if j==1 else f't^{j}'
                    for j in range(p.bit_length()-1,-1,-1) if p>>j&1) or '0'
lines=[(1,2),(1,4),(1,6),(2,4),(2,5),(4,3),(3,6)]
def planes(basis):
    vals=[0]*8
    for mask in range(1,8):
        for i in range(3):
            if mask>>i&1:vals[mask]^=basis[i]
    return [{vals[u],vals[v],vals[u^v]} for u,v in lines]
def eq(S,T):
    return any({mul(s,v) for s in S}=={mul(t,u) for t in T}
               for u in S for v in T)
def profile(P):
    classes=[]
    for i,S in enumerate(P):
        for C in classes:
            if eq(S,P[C[0]]):C.append(i);break
        else:classes.append([i])
    return sorted(map(len,classes))

A=planes([1,2,4])
types=[A[i] for i in [0,1,2,4,5]]
tested=0
for u in [1,2,3]:
    for v in [1,4,5]:
        N=mul(u,4) if v==1 else u
        B=planes([v,v<<1,N])
        prof=profile(B)
        print('u',pretty(u),'v',pretty(v),'N',pretty(N),'profile',prof)
        if prof!=[1]*7:continue  # a permanent repetition forbids a Sidon specialization
        G=0
        for S in types:
            x,y=sorted(S)[:2]
            E=1
            for R in B:
                for r in R:
                    for s in R:
                        if r!=s:E=mul(E,mul(y,r)^mul(x,s))
            G=gcd(G,E)
        G=strip(G)
        assert G==(1<<31)-1
        tested+=1
        print('guard_stripped=1+t+...+t^30')
assert tested==6
