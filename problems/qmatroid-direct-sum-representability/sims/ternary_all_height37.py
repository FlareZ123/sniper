"""Exact certificates for all ternary height-four first-odd degrees.
Uses polynomial bit-pair arithmetic and RREF enumeration in ternary_first_odd37.py.
No random search, floating-point inequalities, or external dependencies.
"""
from fractions import Fraction
from math import isqrt
from pathlib import Path
from itertools import product
from ternary_first_odd37 import Z, ONE, X, poly, add, sub, scale, deg, lc, sh, mul, rem, gcd, irreducible, rref_pairs, lin, verify

def st(a):
    return ''.join(str(((a[0]>>j)&1)+2*((a[1]>>j)&1)) for j in range(deg(a),-1,-1)) or '0'

def divexact(a,b):
    q=Z
    while deg(a)>=deg(b):
        s=deg(a)-deg(b); k=lc(a)*lc(b)%3
        q=add(q,sh(scale(ONE,k),s)); a=sub(a,sh(scale(b,k),s))
    assert a==Z
    return q

def split(p):
    a=[0,0]; b=[0,0]
    for k in range(2):
        for j in range(deg(p)+1):
            if p[k]>>j&1: (a if j%2==0 else b)[k]|=1<<(j//2)
    return tuple(a),tuple(b)

def mons(d):
    for j in range(d+1):
        for a in product('012',repeat=j): yield poly('1'+''.join(a))

def allpol(d):
    for a in product('012',repeat=d): yield poly(''.join(a))

def powp(p,n):
    a=ONE
    for _ in range(n): a=mul(a,p)
    return a

def factors(p):
    orig=scale(p,lc(p)); p=orig; out={}
    for f in mons(deg(p)):
        if deg(f)<=0: continue
        if deg(f)>deg(p): break
        while rem(p,f)==Z:
            out[f]=out.get(f,0)+1; p=divexact(p,f)
        if p==ONE: break
    assert p==ONE and all(irreducible(f) for f in out)
    check=ONE
    for f,a in out.items(): check=mul(check,powp(f,a))
    assert check==orig
    return out

def unitnorm(E,O,f):
    return rem(sub(mul(E,E),mul(X,mul(O,O))),f)!=Z

def tail_certificate():
    p0=poly('1122222011'); B=list(map(poly,['10001','120010','200100','1000']))
    assert verify(4,p0,B,2)==130
    n0=4; rows=[]; full={}; ell=0
    for u,v in rref_pairs():
        b,c=lin(B,u),lin(B,v); U,V=split(b); W,Zz=split(c)
        D=sub(mul(U,Zz),mul(V,W)); delta=deg(D); assert D!=Z
        H=max(deg(b),deg(c))-3
        if H<0: continue
        ell=max(ell,H+2*max(deg(V),deg(Zz))-2*delta+1,H+2*max(deg(U),deg(W))-2*delta)
        fs=factors(D)
        for f,a in fs.items(): full[f]=max(full.get(f,0),a)
        for h in mons(H):
            E,O=split(mul(p0,h)); N1=sub(mul(Zz,E),mul(W,O)); N2=sub(mul(U,O),mul(V,E))
            if max(deg(N1),deg(N2))>=n0+delta: continue
            assert rem(N1,D)!=Z or rem(N2,D)!=Z
            he,ho=split(h)
            r1=(sub(mul(Zz,he),mul(W,ho)),sub(mul(Zz,mul(X,ho)),mul(W,he)))
            r2=(sub(mul(U,ho),mul(V,he)),sub(mul(U,he),mul(V,mul(X,ho))))
            rows.append((fs,r1,r2,N1,N2))
    assert ell==5 and len(rows)==1208 and sum(deg(f)*a for f,a in full.items())==75
    valid={}; counts={}; byrow={i:[] for i in range(len(rows))}; E0,O0=split(p0)
    for f,a in full.items():
        g=powp(f,a); vals=[]
        for z in allpol(deg(g)):
            if unitnorm(ONE,z,f): vals.append((ONE,z))
            if rem(z,f)==Z and unitnorm(z,ONE,f): vals.append((z,ONE))
        counts[f]=len(vals); valid[f]=(1<<len(vals))-1
        bases=[i for i,(E,O) in enumerate(vals) if rem(sub(mul(E,O0),mul(O,E0)),g)==Z]
        assert len(bases)==1
        for i,(fs,r1,r2,N1,N2) in enumerate(rows):
            if f not in fs: continue
            gg=powp(f,fs[f])
            if rem(N1,gg)==Z and rem(N2,gg)==Z: continue
            mask=0
            for j,(E,O) in enumerate(vals):
                if rem(add(mul(r1[0],E),mul(r1[1],O)),gg)==Z and rem(add(mul(r2[0],E),mul(r2[1],O)),gg)==Z:
                    mask|=1<<j
            assert not (mask>>bases[0]&1)
            byrow[i].append((f,mask))
    assert all(byrow.values())
    for i in sorted(byrow,key=lambda i:len(byrow[i])):
        f,mask=min(byrow[i],key=lambda t:Fraction((valid[t[0]]&t[1]).bit_count(),valid[t[0]].bit_count()))
        valid[f]&=~mask
    # Verify the full Cartesian product excludes every leading-allowed collision.
    assert all(any(valid[f]&mask==0 for f,mask in choices) for choices in byrow.values())
    table=[(st(f),full[f],counts[f],valid[f].bit_count()) for f in full]
    expected=[('101',2,72,15),('12',3,18,7),('11',4,108,13),('122',2,90,16),('112',2,90,32),('1021',1,28,19),('1102',1,26,22),('1022',1,26,20),('1112',1,26,15),('11222',1,82,72),('1201',1,28,21),('1121',1,28,18),('12112',1,82,68),('1211',1,28,18),('12121',1,80,66),('1222',1,26,16),('11021',1,80,70),('12101',1,80,66),('10202',1,82,72),('10022',1,82,72),('10',4,81,12)]
    assert table==expected,table
    R=Fraction(3**ell)
    for _,_,g,a in table:
        v=(g-1)*(g-a); k=isqrt(v*10**6//a)
        if k*k*a<v*10**6: k+=1
        assert k*k*a>=v*10**6
        R*=Fraction(1000+k,1000)
    C=2*75+ell+1
    assert (2+C*(R-1))**2<3**91
    print('PASS 1208 local constraints, 21 quotient factors, exact odd-degree 91 tail')

NEW = '''
18 12002121111212022200001122101211110211 1 1002210222121221220 12210022012010201220 121202220222200212210
20 121011120212012111001112112011102021222012 1 101001101012022212022 1212202101201121211000 11220022101010022022101
21 12202201120101001022220111122211221202211022 1 1020022121201001012221 11200121002102101020002 110211220200200002121211
23 111211212112122202121100120022021021110210210002 1 120101120110112011200120 1101201202121110211211222 12002121021212100222120012
24 11022211012211012001212102202221011201200102020012 1 1012201222222000110011121 11211000021101020022020202 121202221220212001012221001
26 101010022110112001211200120002000000000111120012222112 1 100202002020211001210002102 1202110122110102020212211011 11200002110112021010210001020
29 100220200012011002102121012221020120101002010022111020102112 1 110221202221012220010212220212 1110210000200122020220011200001 11212122222010100112120200002011
30 11110022021001220202100120122101212201020121002101222112011001 1 1021222012200000010101222022212 12221202120221021211100112112221 120220001000202022121101100202002
33 12120220002102222101020010000100001000210121002110211010221022011202 1 1200000222210200000011211012022120 12200122100210122111201111021200022 110200120101100101020022221212020121
35 112000211122021100122112101011221112010022110121021122002000002112222221 1 112012201200021001022012201110020200 1121012212211012020210102120112002022 10202210100002111000101221212020120111
36 11202112202200022201202020000010212122222200202101112201121100110210100022 1 1101001211101212010022000011221101022 11212202111112201102212020122211112021 110020210221222002022111112010112010110
39 10112211221120211120122211001101210122102102002120200010001211121112111002100222 1 1211201002112220020210202222110012001211 11111111102011221110122000222001102201202 110000001202001122222212010002110002111211
41 100110110002110101122101010001002002011220201220222102211201211111202000021200000211 1 102002222121220002201200200212021200221100 1011112121001120220000120200002022211202111 12012000021000022200122111210022111002011111
44 112100002010121200112020200202010212120020001101012000121101120200020122020221211101201212 1 101011002000120010000222121200012221100121022 1222202220100202122012211111002101211001121010 10110211112020021000100120202201101201200001221
17 110102201210210102020122112011211201 1 120000212012012222 1100220222202211212 10001002021110210222
'''

def finite_certificate():
    old=Path(__file__).with_name('ternary-first-odd37-data.txt').read_text()
    ns={4}; count=0
    for line in (old+'\n'+NEW).splitlines():
        if not line.strip(): continue
        n,*r=line.split(); n=int(n); assert n not in ns; ns.add(n)
        count+=verify(n,poly(r[0]),list(map(poly,r[1:])))
    assert len(ns)==28 and count==3510
    ds={2*n+1 for n in ns}
    assert all(any(m%d==0 for d in ds) for m in range(9,91,2))
    print('PASS 27 progression witnesses, 3510 exact ranks, all odd degrees 9..89 covered by odd lifting')

if __name__=='__main__':
    tail_certificate(); finite_certificate()
