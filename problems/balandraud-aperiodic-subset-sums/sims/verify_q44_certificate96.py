#!/usr/bin/env python3
"""Independent exact coverage and contradiction verifier for the Q44 theorem.

No imports from the case writer, C++ search, lift solver or Gaussian elimination.
It regenerates coverage using independent set/span operations, then checks every
literal signed relation and the final F2 contradiction directly.
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import itertools
import json
from pathlib import Path


def point(v):return (v//4,v%4)
def subtract(v,w):
    a,b=point(v);c,d=point(w)
    return 4*((a-c)%4)+(b-d)%4


def normalize(cl):
    return min(tuple(sorted(subtract(v,w) for v in cl)) for w in cl)


def parity_star_colors(cl):
    cells=collections.defaultdict(list)
    for v in cl:
        a,b=point(v);cells[(a%2,b%2)].append(v)
    colors=[]
    for pts in cells.values():
        root=min(pts)
        for v in sorted(pts):
            if v==root:continue
            a,b=point(subtract(v,root))
            assert a%2==0 and b%2==0
            colors.append(2*(a//2)+(b//2))
    return tuple(colors)


def independent(colors):
    span={0}
    for v in colors:
        if v in span:return False
        span|={x^v for x in span}
    return True


def automorphisms():
    out=[]
    # Columns u,v must have independent reductions modulo two. All such
    # matrices lift, with the same entries, to invertible matrices mod eight.
    for u,v in itertools.product(range(16),repeat=2):
        a,c=point(u);b,d=point(v)
        if (a*d-b*c)%2!=1:continue
        image=[]
        for x,y in map(point,range(16)):
            image.append(4*((a*x+b*y)%4)+(c*x+d*y)%4)
        assert len(set(image))==16
        out.append(tuple(image))
    assert len(out)==len(set(out))==96
    return tuple(out)


def partition_fives_or_less(total,largest=5):
    if not total:
        yield ()
    for first in range(min(largest,total),0,-1):
        for rest in partition_fives_or_less(total-first,first):
            yield (first,)+rest


def expected_coverage():
    autos=automorphisms()
    catalog={}
    distinguished={}
    colors={}
    for excess in range(1,6):
        raw=[]
        for tail in itertools.combinations(range(1,16),excess):
            cl=(0,)+tail
            if independent(parity_star_colors(cl)):raw.append(cl)
        cat=sorted({normalize(cl) for cl in raw})
        catalog[excess]=cat
        first=set()
        for cl in cat:
            first.add(min(normalize(tuple(a[v] for v in cl)) for a in autos))
        distinguished[excess]=sorted(first)
        for cl in set(cat)|first:colors[cl]=parity_star_colors(cl)
    expected=set()
    counts=collections.Counter()
    for parts in partition_fives_or_less(7):
        largest=parts[0]
        # Multiset blocks organize only the OTHER classes. No comparison to
        # the distinguished largest class is permitted or performed.
        blocks=[]
        for excess,values in itertools.groupby(parts[1:]):
            multiplicity=len(tuple(values))
            blocks.append(tuple(itertools.combinations_with_replacement(catalog[excess],multiplicity)))
        for first in distinguished[largest]:
            for block_choices in itertools.product(*blocks):
                rest=tuple(cl for block in block_choices for cl in block)
                case=(first,)+rest
                if not independent([v for cl in case for v in colors[cl]]):continue
                assert case not in expected
                expected.add(case)
                counts[",".join(map(str,parts))]+=1
    assert len(expected)==36970
    return expected,dict(sorted(counts.items())),{e:len(c) for e,c in catalog.items()},{e:len(c) for e,c in distinguished.items()}


def parse_case(line):
    values=list(map(int,line.split()));assert values
    classes=[];cursor=1
    for _ in range(values[0]):
        n=values[cursor];cursor+=1
        cl=tuple(values[cursor:cursor+n]);cursor+=n
        assert len(cl)==n and 2<=n<=6 and cl[0]==0
        assert tuple(sorted(set(cl)))==cl and all(0<=v<16 for v in cl)
        classes.append(cl)
    assert cursor==len(values)
    assert sum(len(c)-1 for c in classes)==7
    return tuple(classes)


def row_equation(classes,pos,neg):
    n=sum(map(len,classes))
    assert 0<=pos<(1<<n) and 0<=neg<(1<<n) and pos&neg==0
    actual=pos|neg
    assert 0<actual.bit_count()<=10
    cursor=variable=lhs=0
    sums=[0,0]
    for cl in classes:
        width=len(cl);part=(1<<width)-1
        assert ((pos>>cursor)&part).bit_count()==((neg>>cursor)&part).bit_count()
        for j,v in enumerate(cl):
            coefficient=((pos>>(cursor+j))&1)-((neg>>(cursor+j))&1)
            x,y=point(v)
            sums[0]+=coefficient*x;sums[1]+=coefficient*y
            if j:
                if coefficient:lhs^=1<<variable
                variable+=1
        cursor+=width
    assert variable==7 and sums[0]%4==0 and sums[1]%4==0
    rhs=((sums[0]//4)&1)|(((sums[1]//4)&1)<<1)
    return lhs,rhs,actual.bit_count()


def verify(cases_path,certificate_path):
    cases_raw=cases_path.read_bytes();certificate_raw=certificate_path.read_bytes()
    cases=[parse_case(line) for line in cases_raw.decode().splitlines()]
    certificates=[list(map(int,line.split())) for line in certificate_raw.decode().splitlines()]
    expected,counts,catalog_counts,orbit_counts=expected_coverage()
    assert len(cases)==len(set(cases))==36970
    assert set(cases)==expected
    assert len(certificates)==len(cases)
    rows_histogram=collections.Counter();length_histogram=collections.Counter()
    for case,cert in zip(cases,certificates):
        r=cert[0];assert 1<=r<=8 and len(cert)==1+2*r
        lhs=rhs=0;checked=[]
        for j in range(r):
            a,b,length=row_equation(case,cert[1+2*j],cert[2+2*j])
            lhs^=a;rhs^=b;checked.append((a,b));length_histogram[length]+=1
        assert lhs==0 and rhs!=0
        # Check irredundancy directly; it is not needed for validity.
        for chosen in range(1,(1<<r)-1):
            a=b=0
            for j,(x,y) in enumerate(checked):
                if chosen>>j&1:a^=x;b^=y
            assert a!=0 or b==0
        rows_histogram[r]+=1
    return {"status":"PASS","quotient_moduli":[4,4],"parent_moduli":[8,8],"critical_excess":7,"relation_budget":10,"configurations":len(cases),"partition_counts":counts,"translation_catalog_counts":catalog_counts,"distinguished_affine_orbit_counts":orbit_counts,"certificate_rows_histogram":dict(sorted(rows_histogram.items())),"signed_relation_length_histogram":dict(sorted(length_histogram.items())),"relations_checked":sum(length_histogram.values()),"case_bytes":len(cases_raw),"case_sha256":hashlib.sha256(cases_raw).hexdigest(),"certificate_bytes":len(certificate_raw),"certificate_sha256":hashlib.sha256(certificate_raw).hexdigest(),"scope":"complete exact critical-case coverage and carry contradictions; analytic normalization/internal-star reduction is separate"}


if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("cases",type=Path);p.add_argument("certificate",type=Path);p.add_argument("--output",type=Path);a=p.parse_args()
    result=verify(a.cases,a.certificate)
    if a.output:a.output.write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
    print(json.dumps(result,sort_keys=True))
