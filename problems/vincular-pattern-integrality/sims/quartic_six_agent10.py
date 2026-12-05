"""Exact diagnostics for the length-six asymmetric-XOR obstruction.
No finite tests are premises of the analytic proof.
"""
from itertools import permutations, combinations, product
from collections import Counter
from fractions import Fraction

def cat(A,B,v):
    return 0 if v<A else 2 if v>B else 1

def phi(A,B,e,v):
    a,b=e; ca,cb=cat(A,B,a),cat(A,B,b)
    cv=cat(A,B,v)
    if {ca,cb}!={0,2} or cv not in (0,2): return 0
    return int(v < (a if ca==cv else b))

def q(A,B,p):
    return int(p[0]<A and p[1]>B)

def psi(A,B,p,v):
    return q(A,B,p)*int(v>B and v not in p)

def W(A,B,e,p):
    return phi(A,B,e,p[0])^phi(A,B,e,p[1])^psi(A,B,p,e[0])^psi(A,B,p,e[1])

def twice_span(w):
    if len(w)<2 or w[0]>w[-1]:return 0
    A,B=w[0],w[-1];edges=list(zip(w,w[1:]))
    return sum(W(A,B,edges[i],edges[j]) for i in range(len(edges))for j in range(i+1,len(edges)))

def st(w):
    ranks={x:i for i,x in enumerate(sorted(w))};return tuple(ranks[x]for x in w)

def coeffs():
    C=Counter()
    for n in range(2,7):
        for i,j in combinations(range(n-1),2):
            if {0,n-1,i,i+1,j,j+1}!=set(range(n)):continue
            for p in permutations(range(n)):
                if p[0]>p[-1]:continue
                w=W(p[0],p[-1],p[i:i+2],p[j:j+2])
                if w:C[p,(i,j)]+=w
    return C

def literal(w,C):
    if len(w)<2:return 0
    n=len(w);z=0
    for k in range(2,min(6,n)+1):
        for I in combinations(range(1,n-1),k-2):
            I=(0,)+I+(n-1,);p=st(tuple(w[i]for i in I));adj=[i for i in range(k-1)if I[i+1]==I[i]+1]
            for i,j in combinations(adj,2):z+=C[p,(i,j)]
    return z

# Fine-band centers. A=0, B=10. All sides disjoint.
a=(-9,-7,-5,-3); b=(13,15,19,17)
r=(-10,-8,-6,-4,-2,12,14,16,18,20)
G0=-12; G1=22; F=(3,5,6)
RPATH=(((3,8),(3,5,0,8)),((8,4,5,1),(8,1)),((1,3),(1,9,3)))
def left_zone(x,rev=False):
    p=(G0,a[x],b[x],G1);return p[::-1]if rev else p

def right_zone(j,y):return tuple(r[i]for i in RPATH[j][y])

def cross(l,p):
    return sum(W(0,10,e,f)for e in zip(l,l[1:])for f in zip(p,p[1:]))

def left_period(x,z,H):
    return [G0]*H+[a[x],b[x]]+[G1]*H+[b[z],a[z]]+[G0]*H

def right_period(y,H):
    p=[r[3]]*H
    for j in range(3):
        z=right_zone(j,y[j]);assert p[-1]==z[0]
        p+=list(z[1:-1])+[z[-1]]*H
    return p

def word(x,z,y,H,m,n):
    bands=[G0]*H+left_period(x,z,H)*m+right_period(y,H)*n+[G0]*H
    # Decreasing distinct real values in each band, retaining every inter-band comparison.
    N=len(bands);return [0]+[Fraction(v)-Fraction(i+1,2*(N+1))for i,v in enumerate(bands)]+[10]

def main():
    C=coeffs();print('positive union coefficients',len(C),'max length',max(len(p)for p,J in C));assert any(len(p)==6 and j>i+1 and i>0 and j<4 for p,(i,j) in C)
    cnt=0
    for n in range(1,8):
        for w in permutations(range(n)):
            h=twice_span(w);assert h%2==0,(w,h);assert h==literal(w,C),(w,h,literal(w,C));cnt+=1
    print('exhaustive parity and literal span',cnt)
    c=0
    for rev,x,j,y in product((False,True),range(4),range(3),range(2)):
        h=cross(left_zone(x,rev),right_zone(j,y));assert h==(((F[j]>>x)&1)^y),(rev,x,j,y,h);c+=1
    print('zone pair costs',c)
    for x,z,y in product(range(4),range(4),product(range(2),repeat=3)):
        K=sum(((F[j]>>v)&1)^y[j]for v in (x,z)for j in range(3));assert K%2==0
    # Check exact mixed cross count, using band representatives (not full spans) for speed.
    for H in (1,2,8):
        for x,z,y in product(range(4),range(4),product(range(2),repeat=3)):
            l=left_period(x,z,H);p=right_period(y,H);K=sum(((F[j]>>v)&1)^y[j]for v in (x,z)for j in range(3));assert cross(l,p)==K,(H,x,z,y,cross(l,p),K)
    print('period cross identities',3*4*4*8)
    # Full span parity and linear seam error, with actual distinct ranks.
    count=0
    for x,z,y in product(range(4),range(4),product(range(2),repeat=3)):
        H=2;t=2;K=sum(((F[j]>>v)&1)^y[j]for v in (x,z)for j in range(3))
        vals=[twice_span(word(x,z,y,H,m,n))for m,n in ((t,t),(t,0),(0,t),(0,0))];assert all(v%2==0 for v in vals)
        d=vals[0]-vals[1]-vals[2]+vals[3];assert abs(d-t*t*K)<=20*t*(len(left_period(x,z,H))+len(right_period(y,H)))
        count+=1
    print('full fixture mixed differences',count)
if __name__=='__main__':main()
