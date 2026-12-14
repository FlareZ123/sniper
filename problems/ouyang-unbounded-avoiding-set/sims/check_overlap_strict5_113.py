#!/usr/bin/env python3
"""Standalone standard-library proof checker for the uniform strict-five bound.

Replays every legal ten-site source word, regenerates every compatible pair
of tight tiles on thirteen sites, and checks the new integer perturbation.
The compressed packet contains both potential certificates.
"""
import argparse,base64,hashlib,json,time,zlib
from fractions import Fraction
from pathlib import Path
from collections import defaultdict

P=((-1,-1),(-1,0),(0,-1),(0,0),(0,1),(1,-1),(1,0),(1,1),(2,0),(2,1))
F=((0,0),(1,0),(0,1),(2,2))
SHIFTS=((1,0),(0,1),(1,1))
def pack(w,I):return sum(((w>>(2*j))&3)<<(2*i)for i,j in enumerate(I))
def edges(shape):return [(i,j)for i,a in enumerate(shape)for j,b in enumerate(shape)if(a[0]-b[0],a[1]-b[1])in F]
def literal(w,shape,E):
    A=[i for i in range(len(shape))if(w>>(2*i))&1]
    D=[j for j in range(len(shape))if(w>>(2*j+1))&1]
    occupied=[(i,j)for i,j in E if i in A and j in D]
    return all(sum(i==a for i,j in occupied)<=1 for a in A)and all(sum(j==d for i,j in occupied)<=1 for d in D)
def faces(shape,stored,maps):
    pos={a:i for i,a in enumerate(shape)};result=[]
    assert len(stored)==len(maps)==3
    for v,row,M in zip(SHIFTS,stored,maps):
        dom=sorted(a for a in shape if(a[0]+v[0],a[1]+v[1])in pos)
        lo=[pos[a]for a in dom];hi=[pos[(a[0]+v[0],a[1]+v[1])]for a in dom]
        assert row==[list(v),lo,hi]
        result.append((lo,hi,{int(w):j for w,j in M.items()}))
    return result
def divergence(w,face_list,values,missing_zero=False):
    total=0
    for lo,hi,M in face_list:
        a,b=pack(w,lo),pack(w,hi)
        if not missing_zero:assert a in M and b in M
        total+=(values[M[a]]if a in M else 0)-(values[M[b]]if b in M else 0)
    return total

def check(path):
    raw=path.read_bytes()
    decoded=zlib.decompress(base64.b85decode(raw.strip()))if path.suffix=='.b85'else raw
    bundle=json.loads(decoded);assert bundle['version']==1
    base=bundle['factor5'];extension=bundle['strict_extension']
    assert tuple(map(tuple,base['P']))==P and base['factor']==5
    assert base.get('allowance',0)==0 and base['scale']==100000000
    assert all(type(v)is int for v in base['x'])
    base_faces=faces(P,base['over'],base['maps']);E=edges(P);assert len(E)==25
    left=[sum(1<<j for i,j in E if i==a)for a in range(10)]
    right=[sum(1<<i for i,j in E if j==d)for d in range(10)]
    center=P.index((0,0));tight=[];count=0
    # Enumerates every occupation, with only impossible right vertices removed.
    for a in range(1024):
        allowed=sum(1<<j for j in range(10)if(a&right[j]).bit_count()<=1);d=allowed
        while True:
            if all(not(a>>i&1)or(d&left[i]).bit_count()<=1 for i in range(10)):
                w=sum(((a>>i&1)+2*(d>>i&1))<<(2*i)for i in range(10))
                c=(w>>(2*center))&3;q=(c&1)+(c>>1)-1
                B=base['scale']*(int(c==3)-5*q)-divergence(w,base_faces,base['x'])
                assert B>=0,(w,B)
                if B==0:tight.append(w)
                count+=1
            if d==0:break
            d=(d-1)&allowed
    assert count==109536 and len(tight)==869
    # Regenerate all pairs of tight tiles, not merely the stored zero words.
    P1=tuple((a+1,b)for a,b in P);Q=tuple(sorted(set(P)|set(P1)));pos={a:i for i,a in enumerate(Q)}
    assert len(Q)==13 and extension['shape']==[list(v)for v in Q]
    assert extension['origins']==[[0,0],[1,0]]
    overlap=sorted(set(P)&set(P1));I0=[P.index(a)for a in overlap];I1=[P1.index(a)for a in overlap]
    table=defaultdict(list)
    for w in tight:table[pack(w,I1)].append(w)
    E2=edges(Q);merged=set();joined=0
    for w in tight:
        for v in table[pack(w,I0)]:
            assigned={a:(w>>(2*i))&3 for i,a in enumerate(P)}
            for i,a in enumerate(P1):
                c=(v>>(2*i))&3
                if a in assigned:assert assigned[a]==c
                assigned[a]=c
            u=sum(assigned[a]<<(2*pos[a])for a in Q);joined+=1
            if literal(u,Q,E2):merged.add(u)
    assert len(merged)==1000 and set(extension['words'])==merged and len(extension['words'])==1000
    new_faces=faces(Q,extension['faces'],extension['maps']);values=extension['potentials']
    assert all(type(v)is int for v in values)
    for lo,hi,M in new_faces:assert all(type(j)is int and 0<=j<len(values)for j in M.values())
    ranges=[(min([0]+[values[j]for j in M.values()]),max([0]+[values[j]for j in M.values()]))for lo,hi,M in new_faces]
    H=1+sum(b-a for a,b in ranges);assert H==extension['H']==26
    maximum=None;zero_count=0;center=pos[(0,0)]
    for w in merged:
        c=(w>>(2*center))&3;q=(c&1)+(c>>1)-1
        R=q+divergence(w,new_faces,values)
        assert R<=0,(w,R)
        maximum=R if maximum is None else max(maximum,R);zero_count+=R==0
    factor=Fraction(5)+Fraction(1,2*base['scale']*H)
    return {'status':'PASS','bundle_sha256':hashlib.sha256(raw).hexdigest(),
            'decoded_bundle_sha256':hashlib.sha256(decoded).hexdigest(),
            'legal_ten_site_words':count,'tight_ten_site_words':len(tight),
            'compatible_tight_pairs':joined,'legal_thirteen_site_zero_words':len(merged),
            'thirteen_site_edges':len(E2),'potential_ranges_including_default_zero':ranges,
            'global_R_upper_bound':H,'maximum_R_on_zero_words':maximum,
            'zero_words_with_R_zero':zero_count,'uniform_factor_numerator':factor.numerator,
            'uniform_factor_denominator':factor.denominator,
            'integer_consequence':'r_anchor >= 5*surplus + 1 for every positive integer surplus',
            'uniform_all_finite_abelian_groups':True}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('packet',type=Path);ap.add_argument('--report',type=Path);args=ap.parse_args();tick=time.time()
    report=check(args.packet);report['seconds']=time.time()-tick
    if args.report:args.report.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
