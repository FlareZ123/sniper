#!/usr/bin/env python3
"""Replay the exact Agent80 B=2,D=3 odd-tilted census.
Usage: python ArchdeaconOddTilt80.py [--decode-only]
No dependencies beyond Python 3 and a C++17 compiler (g++). Run with assertions enabled.
"""
import base64,gzip,hashlib,math,re,subprocess,sys,tempfile
from pathlib import Path
from fractions import Fraction
DIR=Path(__file__).resolve().parent
raw=gzip.decompress(base64.b64decode((DIR/"ArchdeaconOddTilt80.cpp.gz.b64").read_text().strip(),validate=True))
assert hashlib.sha256(raw).hexdigest()=="90fe3a9af5a8b2edff41bde033889fce2f99dc52fc53f5e4c3b5a4222d7be21c"
if "--decode-only" in sys.argv:
    (DIR/"ArchdeaconOddTilt80.cpp").write_bytes(raw)
    print("Decoded and verified source")
    sys.exit(0)
# order, inclusive complete cutoff, minimum (None for empty), class count, output SHA256.
ROWS=[
(5,-1,-12,3,"cb1c7c9ff23abac3e507fa52b056b1fa2c89aa61c01b9262b564895813156e59"),
(6,-13,-72,15,"8b4dedcdbf9de3140a57ff09d02638c868661f1c90f0fb312f4b711328cb2d79"),
(7,-73,-252,29,"50c680d0060ec4db8cb963d8555c8691c1265d0ce4fbc0a3bca3baf850c0e4cc"),
(8,-253,-360,37,"bf0715c9da2c7c3437dad48727bf91ec8e5eded100e5ffe0571c6cf14bd99fdd"),
(9,-595,-756,124,"7d55232566bc6e4a8e2e3187cad44019dcfaeaa1fa6d05ce3ad88282a14f9775"),
(10,-1221,-1440,194,"8889e0cec1feab9063a39156ba22de15bcc7b20b1a47c92feeaaecc26c4b5039"),
(11,-2274,-2600,326,"be6a5375ac6f2e2c089329f3bd6d8e482c7c370e2da4940541e87f2d424e647f"),
(12,-3944,-4288,283,"61558326e2ce2a0bc9e459d1f8fc18888dfc386a9b74c93169272ebb0c63b7ab"),
(13,-6441,-6800,189,"5cb06d0a1b8d1b4fb3d508d25c933dd1a7bb743877e02007a6e1bd6bc9de9ec6"),
(14,-10058,-10440,65,"85db7499d666252010e85b912c6f05c7cc653174afcf2724ac10e74ad830bb04"),
(15,-15123,-15400,16,"fcee2a6c168ff8e0c4c5d07af1fd06def531f1372d01790ea954d32974542566"),
(16,-22021,-22080,1,"807023eaa01e03187c8876f29bfe4a8b8cb10a8c3859ca8eb4c8d97be5603b0c"),
(17,-31201,None,0,"11de54892d9b7d6f03d355cd635cb20f8cb37be6ef2653e109157ecbcfe5fe98"),
]
B,D=2,3
with tempfile.TemporaryDirectory() as tmp:
    wd=Path(tmp);cpp=wd/"engine.cpp";exe=wd/"engine";cpp.write_bytes(raw)
    subprocess.run(["g++","-O3","-std=c++17",str(cpp),"-o",str(exe)],check=True)
    for n,cap,minimum,count,sha in ROWS:
        if n==5:
            args=[str(exe),"seed",str(B),str(D),str(cap)]
        else:
            _,prev,l,_,_=ROWS[n-6]
            g=math.gcd(4*B,(n-5)*math.gcd(B,D))
            h=(prev//g+1)*g
            assert (n-5)*cap<l+(n-1)*h,(n,cap,l,h)
            args=[str(exe),"stage",str(B),str(D),str(n),str(wd/f"{n-1}.txt"),str(prev),str(cap)]
        out=subprocess.check_output(args)
        (wd/f"{n}.txt").write_bytes(out)
        assert hashlib.sha256(out).hexdigest()==sha,(n,"output digest")
        s=out.decode()
        groups=[(int(a),int(b)) for a,b in re.findall(r"^score (-?\d+) classes=(\d+)",s,re.M)]
        assert sum(b for a,b in groups)==count and all(a<=cap for a,b in groups)
        assert (groups[0][0] if groups else None)==minimum
        assert len(re.findall(r"^class ",s,re.M))==count
        if n>=13: assert all(int(o)==0 for _,o,_ in re.findall(r"\((\d+),(\d+),(\d+)\)",s))
        print("PASS",n,cap,minimum,count,flush=True)
l=Fraction(-31200,B*math.comb(17,5))
a=Fraction(5*D,2*B)
coef=Fraction(8,3)*(25+l+a*Fraction(3,8))/(65+a)
assert coef==Fraction(18191,19635)
print("G17 >= -31200; coefficient",coef,float(coef))
