"""Exact subfield-torus construction of the 420 x 624 split of PSL2(64)."""
q=64
N=q*(q*q-1)
def field(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&q: a^=67
    return z
m=[[field(a,b) for b in range(q)] for a in range(q)]
assert all(1 in m[a] for a in range(1,q))
inv=[0]+[m[a].index(1) for a in range(1,q)]
def pack(a,b,c,d): return a<<18|b<<12|c<<6|d
def unpack(x): return x>>18,x>>12&63,x>>6&63,x&63
def mul(x,y):
    a,b,c,d=unpack(x);e,f,g,h=unpack(y)
    return pack(m[a][e]^m[b][g],m[a][f]^m[b][h],m[c][e]^m[d][g],m[c][f]^m[d][h])
def det(x):
    a,b,c,d=unpack(x);return m[a][d]^m[b][c]
def U(u): return pack(1,u,0,1)
def D(s): return pack(s,0,0,inv[s])
def power(x,n):
    r=1
    while n:
        if n&1:r=m[r][x]
        x=m[x][x];n>>=1
    return r
def tr(x): return x^power(x,4)^power(x,16)
I=pack(1,0,0,1)
E=[a for a in range(64) if power(a,4)==a]
V=[a for a in range(64) if tr(a)==0]
assert len(E)==4 and len(V)==16
H={pack(a,b,c,d) for a in E for b in E for c in E for d in E if m[a][d]^m[b][c]==1}
assert len(H)==60
T=[power(2,i) for i in range(63)];assert len(set(T))==63 and power(2,63)==1
R=[power(2,7*i) for i in range(3)]
T9=T[::7]
S=[next(s for s in T[i::7] if tr(power(inv[s],2))) for i in range(7)]
assert len({m[s][t] for s in S for t in T9})==63
x=2;assert x not in E
g=pack(x,1,1,0)
X={mul(mul(U(x),D(s)),U(x)) for s in S}
A={mul(h,z) for h in H for z in X}
B1={mul(U(v),D(r)) for v in V for r in R}
B2={mul(g,mul(U(u),D(t))) for u in range(q) for t in T9}
B=B1|B2
assert len(X)==7 and len(A)==420 and len(B1)==48 and len(B2)==576 and len(B)==624
seen=set()
for a in A:
    for b in B:
        z=mul(a,b);assert det(z)==1 and z not in seen;seen.add(z)
assert len(seen)==N
print('E',E,'V',V,'S',S,'R',R,'T9',T9,'g',g)
print(len(A),len(B),len(seen),'exact products verified')
