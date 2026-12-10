from collections import defaultdict, Counter
from itertools import product

def parts(n,k,lo=0):
    if k==0:
        if n==0: yield ()
        return
    for a in range(lo,n//k+1):
        for p in parts(n-a,k-1,a):yield (a,)+p

out=defaultdict(list)
for r in range(18):
    for b in range(15):
        n=289-17*r-b
        if n<0 or n%4:continue
        for m0 in [1,5,9,13]:
            d0=r-m0
            if d0<0 or d0>14-b or (14-b-d0)%2:continue
            for ds in parts((14-b-d0)//2,8):
                if any(d>r or r-d>15 for d in ds):continue
                h0=17*d0+b; hs=tuple(17*d+b for d in ds)
                out[(h0,hs)].append((n,r,b,m0,ds))
assert len(out)==90 and sum(map(len,out.values()))==272
qm={sum((a+b*u*u)%17 for u in range(17)) for a in range(17) for b in range(1,17)}
assert qm=={102,119,136,153,170}
# Test center count obstructions exhaustively rather than by case arithmetic.
# Since row zero is selected, all central holes are in the four classes of four rows.
# Four counts w are each <=16, and at least (m0-1)/4 classes have w=0.
def center_ok(h0,m0,L,light):
    if h0%4:return False
    powers=[j for j in (1,2,3) if 4*j<L]
    for w in product(range(17),repeat=4):
        if sum(w)*4!=h0 or w.count(0)<(m0-1)//4:continue
        S=[0]+[0 if j%2 else 2*sum(a*pow(c,j//2,17) for a,c in zip(w,[1,4,13,16]))%17 for j in range(1,8)]
        if any(S[2*j] for j in powers):continue
        good=True
        for K,count in light:
            # Newton's elementary symmetric polynomials from the first K moments;
            # every later identity is global when 2*j<count.
            if K>=7:continue
            es=[1]
            for i in range(1,K+1):
                es.append(sum((-1)**(j-1)*es[i-j]*S[j] for j in range(1,i+1))*pow(i,-1,17)%17)
            if any((S[j]-sum((-1)**(i-1)*es[i]*S[j-i] for i in range(1,K+1)))%17 for j in range(K+1,8) if 2*j<count):good=False;break
        if good:return True
    return False
from functools import lru_cache
center_ok=lru_cache(None)(center_ok)

polys={}
for line in open('negated4rowpoly.out'):
    degree,mass,maxz,maxz0=map(int,line.split(','));polys[degree,mass]=(maxz,maxz0)

def reason(shape,row):
    h0,hs=shape;n,r,b,m0,ds=row
    H=[h0]+[v for h in hs for v in (h,h)]
    C=Counter(H);E=C[0];L=E+C[1] # empty or origin-only slices
    if C[2]>8 or C[3]>8:return 'odd-square'
    if E>=15 and any(H):return 'uniform-row'
    if E>=13 and any(0<h<102 for h in hs):return 'quadratic-row'
    if E>=9 and 17 in hs:return 'isolation-17'
    light=tuple((h//2,C[h]) for h in sorted(set(hs)) if 2<=h<14 and C[h]>2*(h//2+1))
    if not center_ok(h0,m0,L,light):return 'center-moments'
    if h0==20 and max(C[2],C[3])>=6:return 'central20'
    if E>=7:
        deg=2*((16-E)//2)
        for h,m in [(h0,m0)]+[(h,r-d) for h,d in zip(hs,ds)]:
            if not h:continue
            z,z0=polys.get((deg,h),(-1,-1))
            if (z0 if m%2 else z)<m:return 'row-polynomial'
    # For empty slices, all positive moments of degree < E vanish.
    # Any horizontal direction has at most 17-m nonselected rows; Vandermonde
    # isolates a nonempty one if 17-m <= E. Its count is zero modulo 17,
    # contrary to line-freeness. Central and noncentral alike.
    for h,m in [(h0,m0)]+[(h,r-d) for h,d in zip(hs,ds)]:
        if h and E>=17-m:return 'empty-row-isolation'
    return 'open'
counts=Counter();shape_counts=Counter();left=[]
for j,(shape,rows) in enumerate(sorted(out.items())):
    rr=[(row,reason(shape,row)) for row in rows]
    counts.update(why for _,why in rr)
    if all(why!='open' for _,why in rr):shape_counts['closed']+=1
    else:
        shape_counts['open']+=1
        left.append(j)
    print(j,shape,[(row[0],why) for row,why in rr])
print('TOTAL',counts,shape_counts,'remaining ids',left)
