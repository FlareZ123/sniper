"""Replay the exact W=11,12 large-prime run classification."""
import hashlib
import math
import subprocess
import sys
from pathlib import Path

SHARDS = [
(11,257,293,8,'75f56bea5bf48aa44d5f250827af9623b61353d4a62a88c029886866961c525f'),
(11,307,349,8,'f1f5c59fd6f5267de55f946cce429e5a1ccd7c545d6dde21e17c6d9adfb3bace'),
(11,353,397,8,'d94ee0b0206f62e64bae7afe3a5b12e59c6bef10ca65e2d20658267e9b9aef4c'),
(11,401,443,8,'0f597c728b3c3d31bb150e0323ead849940e1fe8df38a44d65140a7197e5fa98'),
(11,449,491,8,'4e2085acb448dcde48258c6c1142d5649c10b6963fed04130e8e0dda525332d0'),
(11,499,557,8,'6030bfd1ec316560011be8989c788e89c2c6fec016e9f4ce36dec46387566a87'),
(11,563,601,8,'47d1b22abc072f3fc7eaf726d254828a86183c470bfaed2d2c28cd573d80a3fa'),
(11,607,647,8,'d3ce0478cc2974061c31aacfbfafdb8f34bf328f9437d58f11697a70d85e0879'),
(11,653,701,8,'defba655d789bd73e1d5aebfbffa6364482d444a0517b03f2fa9f0093e58c994'),
(12,257,293,8,'5881b9db0a7c69bc78ac4ed840151ed4f0b18091ea802f32373a34c4ac017144'),
(12,307,349,8,'deacec0e474100f24eb7d7006349dbf761703e2be426383a9b6bddb6f7cfd63c'),
(12,353,383,6,'5413cae3b67ee2e7bcbbaf22fb05889faf7b2ac4f6a1af174d079b53f76fad3c'),
]
def prime(p):
    return p >= 2 and all(p%d for d in range(2,math.isqrt(p)+1))
def pairs(w,lo,hi):
    return [(p,w) for p in range(lo,hi+1) if prime(p)]
domain = [x for w,lo,hi,n,h in SHARDS for x in pairs(w,lo,hi)]
assert len(domain) == len(set(domain)) == 94
assert set(domain) == set(pairs(11,257,704)+pairs(12,257,384))
root=Path(__file__).resolve().parent
exe=Path("/tmp/a70n17runs")
subprocess.run(["g++","-O3","-std=c++17",str(root/"runs17.cpp"),"-o",str(exe)],check=True)
ids=range(len(SHARDS)) if len(sys.argv)==1 else [int(sys.argv[1])]
for i in ids:
    w,lo,hi,n,h=SHARDS[i]
    got=[]
    for p,w in pairs(w,lo,hi):
        r=subprocess.run([str(exe),str(p),str(w)],capture_output=True,check=True)
        assert not r.stdout, r.stdout
        row=list(map(int,r.stderr.strip().split(b",")))
        assert len(row)==12 and row[:3]==[p,w,23]
        assert row[3]==row[4]==(44 if w==11 else 47)
        assert row[8]==row[9] and row[10:]==[0,0]
        print(r.stderr.decode().strip(),flush=True)
        got.append(r.stderr)
    assert len(got)==n
    assert hashlib.sha256(b"".join(got)).hexdigest()==h
    print("SHARD",i,"PASS",flush=True)
