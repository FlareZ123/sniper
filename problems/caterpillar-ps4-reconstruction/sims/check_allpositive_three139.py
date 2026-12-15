"""Exact low-degree coefficient identities for all-positive five-spine PS4 (minimum count three).
Python 3 + SymPy. Symbolic in every unrestricted leaf count.
"""
from functools import lru_cache
from itertools import combinations, product
import sympy as s
N=11
I=(0,1,2,3,4)
a,b,c,d,e=syms=s.symbols('a b c d e')
X=a+e; Y=b+d; H=X+c; S=H+Y; P=a*e; Q=b*d; T=a*d+b*e
@lru_cache(None)
def power(i,colors,l,n):
    p=[1]+[0]*n
    if i==0:
        assert isinstance(l,int)
        t=[int(j in colors and j!=0) for j in range(n+1)]
        for _ in range(l):
            p=[sum(p[j]*t[k-j] for j in range(k+1)) for k in range(n+1)]
        return p
    js=[j for j in colors if j!=0 and j!=i]
    for k in range(1,n+1):
        for v in product(range(k+1),repeat=len(js)):
            if sum(vv*j for vv,j in zip(v,js))!=k:continue
            p[k]+=s.prod(l-j for j in range(sum(v)))/s.prod(s.factorial(vv) for vv in v)
        p[k]=s.expand(p[k])
    return p
@lru_cache(None)
def states(Z,K):
    out=[]
    for colors in combinations(range(4),K):
        if 0 not in colors:continue
        for cs in product(colors,repeat=5):
            if any(x==y for x,y in zip(cs,cs[1:])) or any((cs[i]==0)!=(i in Z) for i in I):continue
            sm=sum(cs)
            if sm<=N:out.append((colors,cs,sm))
    return out

def calc(Z,vals,K):
    L=dict(zip(I,syms));L.update(zip(Z,vals));R=[0]*(N+1)
    for colors,cs,sm in states(Z,K):
        if sm+sum(vals)>N:continue
        p=[1]+[0]*(N-sm)
        for i in I:
            pp=power(cs[i],colors,L[i],N-sm)
            p=[s.expand(sum(p[j]*pp[k-j] for j in range(k+1))) for k in range(N-sm+1)]
        for j in range(sm,N+1):R[j]+=p[j-sm]
    return [s.expand(x) for x in R]

# Empty-zero-spine contributions, using symmetric invariants.
f11base=(-4*P-2*Q+2*T+7*X**2/2+5*X*Y+5*X*c+33*X/2+Y**3/3+9*Y**2/2+6*Y*c+79*Y/6+4*c*c+18*c+12)
r10base=H*(H-1)/2+H*Y+Y*(Y-1)*(Y-2)/6+2*Y
# Tuple r7,r8,r9,f9,f10 in no-singleton region with no inner twos.
rows={
    ((),()):(1,Y+1,2*H+Y*(Y-1)/2+1,2*Y+12,10*H+c+Y*Y+8*Y+14),
    ((0,),(2,)):(0,2,S-a+4,6,2*(b+2*c+2*d+e+11)),
    ((0,),(3,)):(0,0,2,0,6),
    ((1,),(3,)):(0,1,d+6,0,14),
    ((1,),(4,)):(0,0,1,0,0),
    ((2,),(2,)):(0,4,2*(a+b+d+e+4),8,4*(a+b+d+e+8)),
    ((2,),(3,)):(0,0,4,0,8),
    ((0,2),(2,2)):(0,2,d+e+12,0,22),
    ((0,2),(2,3)):(0,0,2,0,0),
    ((0,2),(3,2)):(0,0,2,0,0),
    ((0,3),(2,3)):(0,0,2,0,0),
    ((0,4),(2,2)):(0,1,c+6,0,14),
    ((0,4),(2,3)):(0,0,1,0,0),
    ((1,3),(3,3)):(0,0,2,0,0),
    ((0,2,4),(2,2,2)):(0,2,8,0,0),
    ((0,2,4),(2,2,3)):(0,0,2,0,0),
    ((0,2,4),(2,3,2)):(0,0,2,0,0),
}
# For a fixed zero set, expressions must not use the already fixed counts.
rows[((0,),(2,))]=(0,2,b+c+d+e+4,6,2*(b+2*c+2*d+e+11))
rev={a:e,b:d,c:c,d:b,e:a}
for (Z,v),row in list(rows.items()):
    key=tuple(4-i for i in Z[::-1]),v[::-1]
    rr=tuple(s.sympify(x).xreplace(rev) for x in row)
    if key in rows:assert all(s.expand(x-y)==0 for x,y in zip(rows[key],rr)),key
    else:rows[key]=rr
# High-region tuple r10,f11 with endpoints>=4, central>=3, inners>=5.
high={
    ((),()):(r10base,f11base),
    ((0,),(4,)):(2,6),((4,),(4,)):(2,6),
    ((2,),(3,)):(2*(S-c+6),4*(S-c+11)),
    ((2,),(4,)):(4,8),
    ((1,),(5,)):(1,0),((3,),(5,)):(1,0),
}
high[((2,),(3,))]=(2*(a+b+d+e+6),4*(a+b+d+e+11))
mins={0:2,1:3,2:2,3:3,4:2};hi={0:4,1:5,2:3,3:5,4:4}
f8_count=reg_count=high_count=0;seen=set();seenhi=set()
for k in range(4):
    for Z in combinations(I,k):
        ss=states(Z,4)
        if not ss:continue
        m=min(sm for _,_,sm in ss)
        for vals in product(range(1,N-m+1),repeat=k):
            if sum(vals)>N-m:continue
            use8=sum(vals)+m<=8
            use7=all(v>=2 for v in vals) and sum(vals)+m<=7
            use=all(v>=mins[i] for i,v in zip(Z,vals)) and sum(vals)+m<=10
            usehi=all(v>=hi[i] for i,v in zip(Z,vals))
            if not (use8 or use7 or use or usehi):continue
            R2,R3,R4=[calc(Z,vals,K) for K in (2,3,4)]
            F4=[R4[j]-R3[j]+R2[j] for j in range(N+1)];key=Z,vals
            if use8:
                # Contributions to exact F4 count are nonnegative for actual counts.
                if not Z:assert F4[8]==2
                elif all(v>=2 for v in vals):assert F4[8]==0
                elif len(Z)==1 and vals==(1,):assert F4[8]==[6,10,8,10,6][Z[0]]
                f8_count+=1
            if use7:
                want=1 if not Z else 1 if key in [((1,),(2,)),((3,),(2,))] else 2 if key==((1,3),(2,2)) else 0
                assert R3[7]==want,(key,R3[7],want)
            if use:
                got=(R3[7],R3[8],R3[9],F4[9],F4[10]);want=rows.get(key,(0,)*5)
                assert all(s.expand(x-y)==0 for x,y in zip(got,want)),(key,got,want)
                seen.add(key);reg_count+=1
            if usehi:
                got=(R3[10],F4[11]);want=high.get(key,(0,0))
                assert all(s.expand(x-y)==0 for x,y in zip(got,want)),(key,got,want)
                seenhi.add(key);high_count+=1
assert set(rows)<=seen and set(high)<=seenhi
print('PASS all-positive coefficient identities:',f8_count,reg_count,high_count,'cases')

# Exact bounded resultant obstruction from the last swapped-bipartition case.
Y0=a+c+e+6;t=s.symbols('t')
def invariants(v):
    a,b,c,d,e=v;X=a+e
    return c*(X-1)+b*d+X+a*d+b*e,6*(X+a*d+b*e)-5*a*e
J,L=invariants((a,3,c,Y0-3,e));Jp,Lp=invariants((2,t,2,Y0-7-t,Y0-3))
for p in range(3):
    for k in range(2):
        cc=11-2*p-2*k;tt=29-2*p+k
        poly=s.Poly(s.resultant((J-Jp).subs({c:cc,t:tt}),(L-Lp).subs({c:cc,t:tt}),e),a)
        assert poly.degree()==3 and not poly.ground_roots(),(p,k,poly)
        # Independent rational-root theorem: a positive integer root divides constant.
        assert all(poly.eval(z)!=0 for z in s.divisors(abs(poly.TC())))
print('PASS six exact cubic resultant exclusions')
