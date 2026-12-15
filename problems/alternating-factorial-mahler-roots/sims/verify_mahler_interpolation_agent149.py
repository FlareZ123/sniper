#!/usr/bin/env python3
"""Independent exact arithmetic for all-precision Mahler interpolation.

The path expansion, omitted-term bound, and spectral approximation are proved
in the accompanying manuscript. All arithmetic here is integer or Fraction.
The generated Lean file independently checks the finite ternary Gauss
certificate using integer modular polynomials, with no native_decide.
"""
from argparse import ArgumentParser
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import comb, factorial, prod
from pathlib import Path


@lru_cache(None)
def T(p, k):
    if k == 0:
        return 1
    return (T(p, k-1) * prod(range(p*(k-1)+1, p*k))
            * (-1 if k % p == 0 else 1))


@lru_cache(None)
def adiff(p, i, j):
    return sum((-1)**(i-v+j-w) * comb(i,v) * comb(j,w) * T(p,1+p*v+w)
               for v in range(i+1) for w in range(j+1))


def weight(p, i, j, e):
    w = adiff(p, i, j)
    if e < 0:
        assert w % p**(-e) == 0
        w //= p**(-e)
    else:
        w *= p**e
    return -w if e % 2 else w


def binint(n, k):
    if k < 0:
        return 0
    if n >= 0:
        return comb(n,k) if n >= k else 0
    return (-1)**k * comb(k-n-1,k)


def polymul(a,b,D):
    out = [0]*(min(D,len(a)+len(b)-2)+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:D-i+1]):
                if y:
                    out[i+j] += x*y
    return out


@lru_cache(None)
def path_terms(p,r,s):
    q = p-1
    Dmax = q*(s+1)-1
    H = [0]+[comb(p,d+1)//p for d in range(1,p-1)]
    powers = [[1]]
    for l in range(1,Dmax+1):
        powers.append(polymul(powers[-1],H,Dmax))
    weighted = {}
    for j in range(p):
        hj = H[:max(1,j)]
        weighted[j] = [[0]]+[polymul(powers[l-1],hj,Dmax)
                              for l in range(1,Dmax+1)]
    def at(a,d):
        return a[d] if 0 <= d < len(a) else 0
    M = p**s
    out = defaultdict(int)
    for i in range(6*(s+1)):
        for D in range(Dmax+1):
            for j in range(p):
                num = D-p*i-j+r
                if num % q:
                    continue
                e = num//q
                v = e+(5*i+2)//3
                if v >= s:
                    continue
                assert v >= 0
                W = weight(p,i,j,e) % M
                if W == 0:
                    continue
                C = e+i-1
                for l in range(D+1):
                    S = i+l
                    B = at(powers[l],D)
                    if B:
                        if j >= 1:
                            out[C,S] += W*comb(S,i)*B
                        if i:
                            out[C,S-1] += W*comb(S-1,i-1)*B
                    B2 = at(weighted[j][l],D)
                    if l and B2:
                        out[C,S-1] += W*comb(S-1,i)*B2
    return [(C,k,w%M) for (C,k),w in out.items() if w%M]


def Fmod(p,r,h,s):
    return sum(w*binint(h+C,k) for C,k,w in path_terms(p,r,s)) % p**s


def normalized(p,H,s):
    N = (H+1)*(p-1)
    M = p**(H+s+3)
    t = 1
    row = []
    for k in range(1,N+2):
        t = t*prod(range(p*(k-1)+1,p*k)) % M
        if k%p == 0:
            t = -t % M
        row.append(t)
    out = {}
    for n in range(1,N+1):
        row = [(y-x)%M for x,y in zip(row,row[1:])]
        h,r0 = divmod(n-1,p-1)
        assert row[0] % p**h == 0
        out[h,r0+1] = (row[0]//p**h)*(-1)**h % p**s
    return out


def regression():
    checks = 0
    for p in (3,5,7,11,13,17):
        H = 50
        for s in (1,2,4,6):
            z = normalized(p,H,s)
            for h in range(H+1):
                for r in range(1,p):
                    err = max(0,(2*r-3+h*(2*(p-1)-3)+2)//3)
                    f = Fmod(p,r,h,s)
                    assert (z[h,r]-f)%p**min(s,err) == 0,(p,h,r,s,err)
                    checks += 1
    return checks


def pval(x,p):
    if not x:
        return float("inf")
    if isinstance(x,Fraction):
        return pval(x.numerator,p)-pval(x.denominator,p)
    v = 0
    while x%p == 0:
        x //= p
        v += 1
    return v


@lru_cache(None)
def binpoly(a,b,s):
    out = [1]
    for k in range(s):
        new = [0]*(len(out)+1)
        for j,c in enumerate(out):
            new[j] += c*(a-k)
            new[j+1] += c*b
        out = new
    return tuple(Fraction(c,factorial(s)) for c in out)


M0 = 3**80
M1 = 3**24


def retained():
    rows = []
    for i in range(41):
        for d in range(41-i):
            S = i+d
            for j in range(3):
                z = d-3*i-j+1
                if z%2:
                    continue
                e = z//2
                v = e+(5*i+2)//3
                if v-S//27 >= 4 or not (j>=1 or i>=1):
                    continue
                W = weight(3,i,j,e)
                assert pval(W,3) >= v >= 0
                rows.append((i,d,j,W%M1))
    assert len(rows) == 110
    return rows


def fracmod(x,p,s):
    x = Fraction(x)
    assert x.denominator%p != 0
    return x.numerator*pow(x.denominator,-1,p**s)%p**s


def term_contrib(a,row):
    i,d,j,W = row
    S = i+d
    e = (d-3*i-j+1)//2
    c = a+e+i-1
    out = [0]*41
    def add(k,mul):
        for l,v in enumerate(binpoly(c,9,k)):
            z = v*W*mul
            assert pval(z,3) >= 0
            out[l] = (out[l]+fracmod(z,3,4))%81
    if j >= 1:
        add(S,comb(S,i))
    if i:
        add(S-1,comb(S-1,i-1))
    if d and j >= 2:
        add(S-1,comb(S-1,i))
    return out


def gauss_and_lean(template=None,destination=None):
    rows = retained()
    weight_proofs = "\n".join(
        f"theorem weights_{i} : ((data.drop {10*i}).take 10).all checkWeight = true := by decide"
        for i in range(11))
    class_proofs = {}
    results = {}
    for a in (0,4,5):
        cs = []
        values = [term_contrib(a,t) for t in rows]
        for i in range(11):
            out = [sum(t[k] for t in values[10*i:10*i+10])%81 for k in range(41)]
            cs.append(f"theorem chunk_{a}_{i} : chunk {a} {10*i} 10 = ({out},true) := by decide")
        out = [sum(t[k] for t in values)%81 for k in range(41)]
        names = ",".join(f"chunk_{a}_{i}" for i in range(11))
        cs.append(f"theorem disk_{a} : disk {a} = ({out},true) := by\n"
                  f"  simp only [disk,List.foldl_cons,List.foldl_nil,{names}]\n  decide")
        class_proofs[a] = "\n".join(cs)
        results[a] = out
    assert results == {0:[24,18]+[0]*39,4:[27,54]+[0]*39,5:[36,27]+[0]*39}
    if template is not None:
        names = (["signed_products","all_retained_terms","six_v_ge_special","large_special_gauss","small_excesses","three_pow_gt_linear"]
                 +[f"weights_{i}" for i in range(11)]
                 +[f"chunk_{a}_{i}" for a in (0,4,5) for i in range(11)]
                 +[f"disk_{a}" for a in (0,4,5)])
        proofs = (weight_proofs+"\n"+"\n".join(class_proofs.values())+"\n"
                  +"\n".join("#print axioms "+n for n in names))
        source = template.read_text().replace("__TS__",",".join(str(T(3,k)%M0) for k in range(85)))
        source = source.replace("__ROWS__",",\n".join("⟨%s,%s,%s,%s⟩"%r for r in rows))
        source = source.replace("__PROOFS__",proofs)
        destination.write_text(source)
    return {a:v[:2] for a,v in results.items()}


def ternary_root(digits=10):
    t = 0
    for k in range(1,digits+1):
        q = 3**(k-1)
        candidates = [t+d*q for d in range(3)
                      if Fmod(3,1,4+9*(t+d*q),k+3)==0]
        assert len(candidates)==1,(k,candidates)
        t = candidates[0]
    return t,4+9*t


def exact_ternary_excess(h):
    if h in {0,1,4,13}:
        return {0:0,1:1,4:1,13:7}[h]
    if h%9 == 0:
        return 1
    if h%9 == 5:
        return 2
    if h%9 == 4:
        return 1+pval(2*h+1,3)
    return 0


def check_ternary_formula(H=500):
    z = normalized(3,H,20)
    for h in range(H+1):
        assert pval(z[h,1],3)==exact_ternary_excess(h),(h,z[h,1])
        assert z[h,2]%3 != 0
    return 2*(H+1)


def main():
    parser = ArgumentParser()
    parser.add_argument("--template",type=Path)
    parser.add_argument("--lean",type=Path)
    args = parser.parse_args()
    assert (args.template is None)==(args.lean is None)
    print("All-precision spectral error regression:",regression(),"exact cases PASS")
    print("Ternary Gauss coefficient certificate:",gauss_and_lean(args.template,args.lean))
    t,a = ternary_root()
    assert (2*a+1)%3**12 == 0
    print("Unique root t modulo 3^10 =",t,"; alpha modulo 3^12 =",a)
    print("Exact ternary valuation regression:",check_ternary_formula(),"coefficients PASS")


if __name__ == "__main__":
    main()
