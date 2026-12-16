#!/usr/bin/env python3
"""Deterministic finite constructions in dimensions 16..31, then exhaustive verification."""
import base64, hashlib, subprocess, sys, tempfile, zlib
from pathlib import Path
import radius_one_long_paths_agent11 as old
import radius_one_reoptimized_agent11 as first

HERE = Path(__file__).resolve().parent
HASHES = (
    'a7a0fa7cd8c9f777c762053aedc11983ac96145e6637aec9fc67296a1c8e762e',
    '541921b197c927d0ef47cfdb4091c783b2ac01c781f76af21e3d08b8c78cc8ad',
    'e2bf245d01a6f7749a4cd530f1daf183b25c0c00b4ed2ac55b9f38ad584b4573',
    '2b822385a55884cdcf6f0c5a1133dba1a6903ea3a3cfbe013a467f315218581b',
    'df5a93126a8ba5cb7a11e8402c693eb8fc5ee6b324e97c6d5e8cb3f774d69dfd',
    '02d572dccbc41b410c067455bede912168ad0ef7ab384b59a79286b529f586c7',
    '137d9c092ca73d58b265e2c244259c069fe9c5a9675de0fe65004472b318be0f',
    '2b58e689528aff3c63b77b8b70cc0ad71d738ac3d77c93c96e490d557cd7ebd6',
    '663bf545f91eb2a52fde7bd044b3276bcafe05e0e3a3968e26b74fcac6fcd449',
    'fe5a97a6a40583ac48013dc208da46553abbe4d849bf5f29f82a4c6d8cd916b8',
    '90a9a9fe4508d9eb171e59eaf5b1e603bf5d7a8f0756ecf15fc58b29e2175cd5',
    '514dc187a97031f0b481adc49d69c0407412da93832f44b607de5d5e7348669e',
    '0bf0fdcdb6d750d40fec5f4c6ae338d00d7a45996b89d2a98ceb9c5948406435',
    '7f2634f37c7462bbd38e9fa17ced0b2df984dadb0cb06fb83ebad98ccf5da40d',
    'ea8ade1ebf1177933862da5a70345779fc6af446f38c5aa2a9045cbdaa518cfd',
    '52f96c26a39ed25108a6db43d6e11c6051eba8a498a5baab1891adfa7ac7c262',
)
STEPS = (76152,53127,45613,8433,4793,5766,7184,10305,14538,23206,36730,57187,87242,32564,358,0)


def check_fast(path, q, a, b):
    S = set(path)
    assert len(S)==len(path) and path[0]==a and path[-1]==b
    D = set(S)
    for i, v in enumerate(path):
        assert 0<=v<128
        N = {v^(1<<j) for j in range(7)}
        expected = set(path[max(0,i-1):i]+path[i+1:i+2])
        assert N&S==expected
        D.update(N)
    assert len(D)==128
    assert (set(old.B)|{a}<=S) if q else (S&set(old.C)=={a,b})
    return sum(1<<v for v in S)


def pool_file(out):
    raw=zlib.decompress(base64.b64decode(old.PAYLOAD,validate=True))
    assert hashlib.sha256(raw).hexdigest()=='98ceadb089cb52411de04c659e57bf19a6259aa36065515ec752a60493ee1a99'
    assert tuple(raw[:2])==(111,98)
    pos=2; protos=[[],[]]
    for q,n in enumerate(raw[:2]):
        for _ in range(n):
            k=raw[pos];pos+=1;size=(3*k+7)//8;bits=int.from_bytes(raw[pos:pos+size],'little');pos+=size;p=[0]
            for i in range(k):
                j=(bits>>(3*i))&7;assert j<7;p.append(p[-1]^(1<<j))
            old.check(p,q,0,85);protos[q].append(p)
    F=old.maps();count=0
    for q in (0,1):
        for a in old.A:
            for b in old.B:
                T=F[a,b,q];D={};ids={}
                for i,p in enumerate(protos[q]):
                    for j,(f,rev) in enumerate(T):
                        route=tuple(f[x] for x in (p[::-1] if rev else p));v=sum(1<<x for x in route)
                        if v not in D:
                            assert check_fast(route,q,a,b)==v
                            D[v]=len(D);ids[v]=(i,j)
                count+=len(D);print(len(D),file=out)
                for v in D:print(v&((1<<64)-1),v>>64,*ids[v],file=out)
                start=[]
                for h in range(32):
                    i,j=raw[pos:pos+2];pos+=2;f,rev=T[j];v=sum(1<<f[x] for x in protos[q][i]);start.append(D[v])
                print(*start,file=out)
    assert pos==len(raw) and count==73344
    print('PASS 73,344 distinct validated tag masks',flush=True)


def main():
    bank1=base64.b64decode(first.BANK,validate=True)
    bank22,bank23=(base64.b64decode(s,validate=True) for s in (HERE/'radius_one_finite_banks_agent11.txt').read_text().split())
    for d,h in zip((bank1,bank22,bank23),('0ee49dffba5f3a543d0413d4baed736b51e398b7e6791c104663f57175d81b8e','881568e1e9ce6bf1853369f549d0e9be76caf5e3e7e5eaab309e3e6c7da8357a','eb305b766558c658613b0d96bdf0ff4728459ee938a30ba33ee9268c8d926cd5')):
        assert len(d)==1536 and hashlib.sha256(d).hexdigest()==h
    dims=list(map(int,sys.argv[1:])) or list(range(8,24))
    with tempfile.TemporaryDirectory() as td:
        T=Path(td);pool=T/'pool.txt';binary=T/'construct';patch=T/'patch.txt';bank=T/'bank.txt'
        with pool.open('w') as f:pool_file(f)
        subprocess.run(['g++','-O3','-std=c++17',str(HERE/'radius_one_finite_agent11.cpp'),'-o',str(binary)],check=True)
        for m in dims:
            assert 8<=m<=23
            d=bank1 if m<=20 else bank22 if m<=22 else bank23
            bank.write_text('0\n'+''.join(f'{d[i]} {d[i+1]}\n' for i in range(0,len(d),2)))
            output=subprocess.check_output([str(binary),str(m),str(STEPS[m-8]),str(100+m),str(pool),str(bank),str(patch)],text=True)
            assert f'PASS m={m} vertices={1<<m} ' in output
            assert hashlib.sha256(patch.read_bytes()).hexdigest()==HASHES[m-8]
            print(output,end='',flush=True)
    print('PASS',sum(1<<m for m in dims),'base vertices')

if __name__=='__main__':main()
