#!/usr/bin/env python3
"""Standalone standard-library proof checker for the uniform 1051/200 representation bound.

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
    base=bundle['factor5'];new=bundle['bounded_extension']
    assert tuple(map(tuple,base['P']))==P and base['factor']==5
    assert base.get('allowance',0)==0 and base['scale']==100000000
    assert all(type(v)is int for v in base['x'])
    base_faces=faces(P,base['over'],base['maps']);E=edges(P);assert len(E)==25
    left=[sum(1<<j for i,j in E if i==a)for a in range(10)]
    right=[sum(1<<i for i,j in E if j==d)for d in range(10)]
    center=P.index((0,0));records=[];tight=0
    for a in range(1024):
        allowed=sum(1<<j for j in range(10)if(a&right[j]).bit_count()<=1);d=allowed
        while True:
            if all(not(a>>i&1)or(d&left[i]).bit_count()<=1 for i in range(10)):
                w=sum(((a>>i&1)+2*(d>>i&1))<<(2*i)for i in range(10))
                c=(w>>(2*center))&3;q=(c&1)+(c>>1)-1
                B=base['scale']*(int(c==3)-5*q)-divergence(w,base_faces,base['x'])
                assert B>=0,(w,B)
                records.append((w,B));tight+=B==0
            if d==0:break
            d=(d-1)&allowed
    assert len(records)==109536 and tight==869
    T=new['threshold'];K=new['scale'];W=new['anchor_weight']
    assert type(T)is int and T==200000000 and K==1 and W==51000000
    P1=tuple((a+1,b)for a,b in P);Q=tuple(sorted(set(P)|set(P1)));pos={a:i for i,a in enumerate(Q)}
    assert len(Q)==13 and new['shape']==[list(v)for v in Q] and new['origins']==[[0,0],[1,0]]
    new_faces=faces(Q,new['faces'],new['maps']);values=new['potentials']
    assert all(type(v)is int for v in values)
    for lo,hi,M in new_faces:assert all(type(j)is int and 0<=j<len(values)for j in M.values())
    ranges=[(min([0]+[values[j]for j in M.values()]),max([0]+[values[j]for j in M.values()]))for lo,hi,M in new_faces]
    upper=W+sum(b-a for a,b in ranges);assert upper<=K*(T+1)
    eligible=[(w,B)for w,B in records if B<=T]
    common=sorted(set(P)&set(P1));I0=[P.index(a)for a in common];I1=[P1.index(a)for a in common]
    table=defaultdict(list)
    for w,B in eligible:table[pack(w,I1)].append((B,w))
    for row in table.values():row.sort()
    oldmap=[pos[a]for a in P];fresh=[(P1.index(a),pos[a])for a in P1 if a not in P]
    E2=edges(Q);assert len(E2)==34
    neighbors=[sum(1<<j for i,j in E2 if i==a)for a in range(13)]
    reverse=[sum(1<<i for i,j in E2 if j==d)for d in range(13)]
    joined=count=0;minimum=None;maximum=None;center=pos[(0,0)]
    for w,B in eligible:
        pre=sum(((w>>(2*i))&3)<<(2*j)for i,j in enumerate(oldmap))
        prea=sum(((w>>(2*i))&1)<<j for i,j in enumerate(oldmap))
        pred=sum(((w>>(2*i+1))&1)<<j for i,j in enumerate(oldmap))
        for C,t in table[pack(w,I0)]:
            if B+C>T:break
            u=pre+sum(((t>>(2*i))&3)<<(2*j)for i,j in fresh);joined+=1
            a=prea+sum(((t>>(2*i))&1)<<j for i,j in fresh)
            d=pred+sum(((t>>(2*i+1))&1)<<j for i,j in fresh)
            if not all(not(a>>i&1)or(d&neighbors[i]).bit_count()<=1 for i in range(13)):continue
            if not all(not(d>>j&1)or(a&reverse[j]).bit_count()<=1 for j in range(13)):continue
            c=(u>>(2*center))&3;q=(c&1)+(c>>1)-1
            R=W*q+divergence(u,new_faces,values)
            slack=K*(B+C)-R;assert slack>=0,(w,t,B,C,R)
            count+=1;minimum=slack if minimum is None else min(minimum,slack);maximum=slack if maximum is None else max(maximum,slack)
    assert count==new['expected_low_words']==537698
    ratio=Fraction(5)+Fraction(W,2*K*base['scale'])
    assert ratio==Fraction(new['factor_numerator'],new['factor_denominator'])==Fraction(1051,200)
    return {'status':'PASS','bundle_sha256':hashlib.sha256(raw).hexdigest(),'decoded_bundle_sha256':hashlib.sha256(decoded).hexdigest(),'legal_ten_site_words':len(records),'tight_ten_site_words':tight,'eligible_ten_site_words':len(eligible),'compatible_low_slack_pairs':joined,'legal_thirteen_site_low_words':count,'thirteen_site_edges':len(E2),'threshold':T,'scale':K,'anchor_weight':W,'minimum_selected_integer_slack':minimum,'maximum_selected_integer_slack':maximum,'potential_ranges_including_default_zero':ranges,'global_R_upper':upper,'unselected_B_lower':K*(T+1),'uniform_factor_numerator':ratio.numerator,'uniform_factor_denominator':ratio.denominator,'uniform_all_finite_abelian_groups':True}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('packet',type=Path);ap.add_argument('--report',type=Path);args=ap.parse_args();tick=time.time()
    report=check(args.packet);report['seconds']=time.time()-tick
    if args.report:args.report.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
