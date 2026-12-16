#!/usr/bin/env python3
"""Exact finite-translate spectral certificates for both cyclic153 classes."""

from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json

from check_spectral_window129 import cos_interval, minimum_square_sum
import check_transport_spectrum149 as core

N=153
COS_DEN=10**12


def ceil_fraction(value):
    return -((-value.numerator)//value.denominator)


def expand_and_check(cert, cosine):
    assert cert["N"]==N and len(set(cert["labels"]))==6
    labels,den=cert["labels"],cert["denominator"]
    differences=[(s-t)%N for s in labels for t in labels if s!=t]
    assert len(differences)==len(set(differences))==30
    weights={}
    def add(h,b):
        h=min(h%N,(-h)%N)
        assert h and b>0
        weights[h]=weights.get(h,0)+b
    for h,b in cert["single"]:add(h,b)
    for hs,g in cert["triple"]:
        assert len(hs)==3
        assert any(sum(s*h for s,h in zip(signs,hs))%N==0
                   for signs in product([-1,1],repeat=3))
        for h in hs:add(h,g)
    for points,g in cert["blocks"]:
        assert len(points)==len(set(points)) and 3<=len(points)<=9
        assert all(0<=p<N for p in points)
        for i in range(len(points)):
            for k in range(i):add(points[i]-points[k],g)
    squares=[]
    for j in range(1,N):
        upper=6*COS_DEN
        for i in range(6):
            for k in range(i):
                upper+=2*cosine[j*(labels[i]-labels[k])%N]
        assert den*upper+sum(b*cosine[j*h%N]for h,b in weights.items())<cert["alpha"]*COS_DEN
        squares.append(upper)
    return squares,weights


def moment_upper(card,lower,cert):
    den=cert["denominator"]
    value=36*den*card*card+cert["alpha"]*card*(N-card)
    value+=sum(b for h,b in cert["single"])*(card*card-N*lower)
    value+=sum(g for hs,g in cert["triple"])*(3*card*card-N*(3*card-N))
    for points,g in cert["blocks"]:
        p=len(points);t=(p*card)//N
        lower_sum=t*p*card-N*t*(t+1)//2
        value+=g*(p*(p-1)//2*card*card-N*lower_sum)
    return F(value,N*den)


def initial_window(cap):
    rows=[]
    for x in range(1,78):
        y=154-x
        if y>=N:continue
        prod=x*y*(N-x)*(N-y)
        for m in range(x+1):
            gap=6*x*y-N*m
            if gap>0 and gap*gap>cap*cap*prod:continue
            if any(m+minimum_square_sum(N-a,6*d-m)>=
                   (F(36*d*d,N)+cap*cap*F(d*(N-d),N))
                   for a,d in [(x,y),(y,x)]):continue
            rows.append((x,y,m))
    return rows


def main():
    here=Path(__file__).resolve().parent
    cosine=[ceil_fraction(COS_DEN*cos_interval(r,N)[1]) for r in range(N)]
    core.N=N
    lower_cache={}
    results=[]
    for cls,cap in [(1,F(4343,1000)),(2,F(4339,1000))]:
        path=here/f"blocks153_class{cls}_certificate.json"
        cert=json.loads(path.read_text())
        squares,weights=expand_and_check(cert,cosine)
        assert all(F(v,COS_DEN)<cap*cap for v in squares)
        initial=initial_window(cap)
        survivors=[]
        for x,y,m in initial:
            if x not in lower_cache:
                lower_cache[x]=core.correlation_lower_bounds(x,y)
            la,ld=lower_cache[x]
            ua,ud=moment_upper(x,la,cert),moment_upper(y,ld,cert)
            if (m+minimum_square_sum(N-x,6*y-m)>=ud or
                m+minimum_square_sum(N-y,6*x-m)>=ua):continue
            wedges=[]
            for a,d,u in [(x,y,ud),(y,x,ua)]:
                b=(u.numerator-1)//u.denominator
                b-=b%2
                v=b-m+36*(N-a)-12*(6*d-m)
                wedges.append((v-(m-6))//2)
            survivors.append({"x":x,"y":y,"m":m,"complement_edges":m-6,
                "complement_wedges":wedges,
                "strict_moment_upper_left":str(ud),
                "strict_moment_upper_right":str(ua)})
        expected=2 if cls==1 else 0
        assert [(r["x"],r["y"],r["m"],r["complement_wedges"])
                for r in survivors]==[(77,77,77,[expected,expected])]
        results.append({"class":cls,"labels":cert["labels"],
            "spectral_cap":str(cap),"initial_parameter_count":len(initial),
            "certificate_file":path.name,
            "single_terms":len(cert["single"]),"triangle_terms":len(cert["triple"]),
            "finite_translate_terms":len(cert["blocks"]),
            "surplus_one_survivors":survivors})
    print(json.dumps({"status":"PASS","N":N,"classes":results},indent=2))


if __name__=="__main__":main()
