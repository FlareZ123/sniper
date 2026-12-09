"""Exact certificate for the 140 x 1872 split of PSL2(64)."""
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
A0=[4160,245376,265857,15208187,15212218,15711937,15442042,15474305,499713,15208507,262145,15204411,4218,245377,503482,15212225,15445633,15474427,15208512,15711872]
X=[397313,4984871,12345385,9662520,12705834,13967389,11079728]
G=[7868480,9965632,16241664]
V=[v for v in range(q) if tr(v)==0]
T=[power(2,i) for i in range(63)]
assert len(set(T))==63 and power(2,63)==1
K=T[::7]
assert len(V)==16 and len(K)==9
A={mul(a,x) for a in A0 for x in X}
B1={mul(U(v),D(k)) for v in V for k in K}
B2={mul(g,mul(U(u),D(k))) for g in G for u in range(q) for k in K}
B=B1|B2
assert len(A)==140 and len(B1)==144 and len(B2)==1728 and len(B)==1872
assert all(det(a)==1 for a in A) and all(det(b)==1 for b in B)
seen=set()
for a in A:
    for b in B:
        z=mul(a,b);assert det(z)==1 and z not in seen;seen.add(z)
assert len(seen)==N
print(len(A),len(B),len(seen),'exact products verified')
