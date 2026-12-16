#!/usr/bin/env python3
"""Exact 49/15 two-ended MAK minimum-length certificate; no numerical solver."""
import base64
import hashlib
import itertools as it
import pathlib
import subprocess
import tempfile
import zlib

HERE = pathlib.Path(__file__).resolve().parent
DIGEST = "6d877d6285ab0b95f96700db518c72b17c804779ed51cb508336b60295279536"
LENGTH5 = {10,11,14,26,27,30,34,35,38,42,43,46,50,51,54}

def read_packet():
    raw = zlib.decompress(base64.b64decode(
        (HERE / "two_endpoint_min_lengths86.b64").read_text().strip(),
        validate=True))
    assert hashlib.sha256(raw).hexdigest() == DIGEST
    assert raw.startswith(b"MAK86v1")
    pos = 7
    def u():
        nonlocal pos
        shift = ans = 0
        while True:
            x = raw[pos]; pos += 1
            ans |= (x & 127) << shift
            if x < 128:
                return ans
            shift += 7
    result = []
    for _ in range(3):
        records = {}
        for _ in range(u()):
            mode, count = u(), u()
            assert 0 <= mode < 64 and mode not in records and count > 0
            pairs = []
            j = 0
            for _ in range(count):
                j += u()
                zz = u()
                value = zz // 2 if zz % 2 == 0 else -(zz // 2) - 1
                assert value != 0 and (not pairs or j > pairs[-1][0])
                pairs.append((j,value))
            records[mode] = pairs
        result.append(records)
    assert pos == len(raw)
    return result

def digit(x, v, c, mode):
    m = len(v)
    t = sum(y < x for y in v)
    k = 1 + sum(y < c for y in v)
    s,l,h = mode//4, mode//2%2, mode%2
    if t < k:
        return s*(m+1-k) + (k-1-t if l else t)
    return (1-s)*k + (m-t if h else t-k)

def F(w, mode):
    n = len(w)
    if n <= 1:
        return 0
    left = digit(w[0],w[1:],w[1],mode//8)
    if n == 2:
        return left
    v = w[1:-1]
    core = sum(1+sum(x<v[i] for x in v[i+2:])+sum(x<v[i+1] for x in v[:i])
               for i in range(len(v)-1) if v[i]>v[i+1])
    return left + core + digit(w[-1],v,w[-2],mode%8)

PAT = [(p,mask) for k in range(1,5)
       for p in it.permutations(range(1,k+1))
       for mask in range(1<<(k+1))]
INDEX = {p:j for j,p in enumerate(PAT)}
ALLOWED = {j for j,(p,mask) in enumerate(PAT) if len(p)-mask.bit_count()<=2}
assert len(PAT)==884 and len(ALLOWED)==734
WORDS = [w for n in range(1,8) for w in it.permutations(range(1,n+1))]

def counts(w):
    a = [0]*len(PAT)
    n = len(w)
    for k in range(1,min(4,n)+1):
        for inds in it.combinations(range(n),k):
            x = tuple(w[i] for i in inds)
            p = tuple(1+sum(y<z for y in x) for z in x)
            mask = int(inds[0]==0) | (int(inds[-1]==n-1)<<k)
            for i in range(1,k):
                mask |= int(inds[i]==inds[i-1]+1)<<i
            s = mask
            while True:
                a[INDEX[p,s]] += 1
                if s==0:
                    break
                s=(s-1)&mask
    return a

def check_duals(duals, columns, targets):
    covered=set()
    dots=0
    for label, rows in duals.items():
        a=[0]*len(PAT)
        fs=[0]*64
        for j,c in rows:
            assert 0<=j<len(WORDS)
            w=WORDS[j]
            for k,v in enumerate(counts(w)):
                a[k]+=c*v
            for m in targets:
                fs[m]+=c*F(w,m)
        assert all(a[k]>=0 for k in columns)
        assert fs[label]<0 or label not in targets
        covered.update(m for m in targets if fs[m]<0)
        dots+=len(columns)
    assert covered==targets, sorted(targets-covered)
    return dots

def main():
    positive,d3,d4=read_packet()
    assert set(positive)==set(range(64))-LENGTH5
    assert all(j in ALLOWED and c>0 for ls in positive.values() for j,c in ls)
    # D3 is tested against all 116 columns (not merely growth-allowed columns).
    d3checks=check_duals(d3,range(116),set(positive))
    d4checks=check_duals(d4,sorted(ALLOWED),LENGTH5)
    print("PASS exact lower separators:",len(d3),len(d4),"functionals;",
          d3checks+d4checks,"column inequalities; 49 lower-4 and 15 lower-5")
    payload=[str(len(positive))]
    for m,ls in sorted(positive.items()):
        payload.append(f"{m} {len(ls)}")
        payload.extend(f"{j} {v}" for j,v in ls)
    with tempfile.TemporaryDirectory() as d:
        exe=pathlib.Path(d)/"check"
        subprocess.run(["g++","-O3","-std=c++17",
                        str(HERE/"two_endpoint_min_lengths86.cpp"),"-o",str(exe)],
                       check=True)
        subprocess.run([str(exe)],input="\n".join(payload)+"\n",text=True,check=True)
    print("PASS exact minimum positive lengths: 49 of length 4, 15 of length 5")

if __name__=="__main__":
    main()
