"""Frozen certificate for all 178 edge deletions of the Pappus H graph.
Each hex record begins with the deleted point/block indices. It then contains
one determinant vector for every untouched link vertex, followed by coordinates
of missing points and missing blocks in index order. No search is performed.
"""
from itertools import product
from hashlib import sha256

DATA = '''
00002fea3a2330df9cf7cd40bce31c93ac2cb4111b19c918c95beef58b5764a60c70192299d15740fe2e4f0cbd802408eca27c9cf394
000257c818f203acee53991c3ee530a2f2121fa1fce6f36e12077efed3091ea20bf68fbf4c34bce4eee61cde17b60f6a0a10f41a454a
0006e0ab18adaf904b35a97fe584d787b701395245e12b7fda73192ca11ce8dc352c3827c1e18f58f7c64e7ae736271a0fccb9e02788fb442992
00076cd4a40c484af99f3452bddb877214d993cf36361f29b7835a794a82219df1d571634cdde8ca348445ae739aabfc368a4c4e23ec
00093f973660e2167428462a19f07ddeb398aae323e02ee72901af0dc8fefe4c02cccaa9955767bcf2bceabc50bc00bc8a2c027242da
000bb3a6f656dd78e3ddbc97b242b9ad797bd8a99a97fe0cbe187e176aeb86fc7c700fa8f2b6c24e58d4e4604d269ee6018c36523a3c
000c01ce205b891b0c2a15aeb4ef9b5357ec2b74eecc090819b1aa52e9fae4f02c768c781570bbb051d084da9402f4b423ecede436c8
0011b74b54134e25b6617dc03c0b8588e80e70b2411dba0ee0f1f9376b999db117021cd8f0eab78e3b9cfbdeebf41c2ebfb8
01005fb2c9e5fd60cddac4cbe3fd66f364af37ae109f31c35a52e1da653e822bd2123d5dcb7fee8cca26087aa87c2c0059a245645b64
01138c292b682447adf53dae0f0c9f2ecb7b9bc5c6b962e878ff715acad5ba08fb5f10a3c386475d24a29324
01191eeb7102f478a9261f6cc0dcd8bc07f41d4a76e566cd88efed8a2afa519759e665a5aab7ea1cd23e34d0
011ba9c0855326dbc51e022b6ca3766cfb4a55e1557bf0714b8575eb82819486d04ff945783f44f09d525aa8
03021a6e6b8963278f08474b99ef8750b4d214e07f8145a8573df0c0ec10e9373bda0fd2a8d5138ce06adeaeba6cee00bc66511803b8
03156ec561fcf98d40af241b1641dd0b13c3cfa975152ec43c44151486e0b14ddfadf157165a4d49bda88bd8
03214b441e949c037cf02e09e86e437a31aa9dc59edaf470055e7dbcb6f84ff46cc0974a7376a53ff7e88aec
0706efb28bb87e3a695c18c7778cb94a0996de089e5d3f95d8c90842cd75e02b30cd7786a38eede21094b5385f1ecba0b60050e28530253240b0
07259819eaf5615c6dc74bde3844e5f7a24f03adee9ee1ceb2f6e96defb1d6aca9fc2e965bcdb9ff01fcf408
072bf387ba0efa81698f3d99867f966b91a4ecc497625509384a9ab0258bb5ac53c9a3c50326412c250ed1d2
08075e9cff46cc86328b639ff106843d961a4a301432913b25c48e8e52e8b825571ef26cec0356d40b5e90bcf5b2be00c472db5a89bc
0827271380c2ed0de03852968d19dd8221727f50baf2a2142c7b67b27e238f7fc14a3c623b9470ead34eb5d2
082c73bd7f5dc59c4882908443e3048b722ddbcb876d83dc442847fcd2a124f2b139623f625fc87eeccccbf6
0a09cc3f9972813c2c6d150e655ca258acc97b4c3d505d15de6b8bcc12bef4ab8928244bf01953a825e0833e68a43200524ed5e2f2ce
0a13afbdcd2164dbd305f875a684e05fb8bf7e56a1bd7eb573a36219f6c67c10d66f0dcba81d2ce13f90464a
0a15ea3082e02393fd84593d21daee372c39d2911c389b9458624c7049825c3c5124fecdc63c53e04890cb82
0c0b25e6f4aa9bb5e4232f9943dfe80319fc41dbfdf67eaeffe346023e7cb80dbb96fde8213d762c8c48fbdef4387000a4beff1c56a6
0c19e41b29408870475b4af1a42916466859075538694154bb4557dc8657ecb443768a6f924174ef1cdab30a
0c253223b84917de0b21dac4bef65a62fdd93c66f290c8648e3a5861675cf774f7ebf37e39fe0be9642eeeec
0d0cb1163a1f8fa6d66e421d6747b695e344ed342a5ba2e54454fc216ad0ec356c6abd5d1bd3695e7530dd3ae8e04100e0de7e16458c
0d1b32e58d8b25a491ed35870e5b33f32282ab527727af1b2d08dd3a9860010f2e1d920716a251c39b4cc1b4
0d1c208e8ba21b4f7f80765a065f589f88cdd1dec03336ea7ff88b6f4f41c25b504729a74ee694b086b0a5c4
0d27a0cc5e83f7151e395dfb41da0228524faa3dccf637f24b66d548b2a6d19c5c4c635dcecceb3e84304440
1211c111d49838c3916c609be7fc6ed8c3476a91e6888020ae98a79a9dda843d10a8a0a0c1c6481e8afc8d841300b92e9f46
122b0e6709d834ff640e0aa8c9346e01d7bcebf38d43b9760fd5c26f181465401b7afad8272125c8fba8d54c
122ceb2ddddd86bb43c639976643189963c2033738c004f9966ada847d8554ac500aa64db21b3bfd5c7aea44
1400dd8ff18da5230422d50d5e7e506fdb572038947e6f24b0d9c17aa92dd8b8277603f3762c7aee2cdc0d3a
1409a3a3cbab157321b5e5ff5fb71927f97f53fba5337c307fbc9c5f61cf8aa2db02160539b5c3d8e3e27592
1413ebc7ae262e23217be4b7f55eeaad726980e350eaa38c573254a3303363717b40d0a35cd9b5b11962bc46
1602f0ed8f87af2c65d18f0ce0888575e98eb7342ee3086d8b41a9c9663997b25a968080d980afc8bdea3626
1609e781b4ef82f4c844c2bc6916d591945a7dba28b3fcc1b656e9a563c74c9b6ecce75580f237431b7a5150
1615a25f07486469e9d4cd0fe24dd1a32b433becf6d9c4a5951fd987081153385cc34f489f8164e470dcf678
1a00ac59caacea6f12bb3bd5b58097bc57882a6e03d8915310707f5f8507c6e5a9ecf0caffc30e351378ef20
1a0b6a1f0f586ce29213953bddd63c70ef3bc8b3ab9648ed89db634aed36a9bb88be1a4646d2b79eaf9edd22
1a19a7c61b08be9a6b0ff18b3e7bdb04ebebb58e704273bcb71bdf3c588819b07b98ee803ddeba7879a47846
1c008b4838afc6da399c596ee1d2b0c4225f561806a60a3243b55ad1c09c5e3eba1d8a3b90f01d5e68c225be
1c0ce54d67b6da1db9fbf43a93b365e0a19e0ec80c96595e0b3184146112e2466c30ff0bc9421693d51aff86
1c1bafdf6915173991ecba0df2bb934f49e20b5dd331fe3587696a1229b85ca79be92b2203a8abe8848e2d28
1d05e269b3c19f089a322c79ff90699a806f3903a1ff69df407570c7123e770b770851c782db6b25365818be
1d0c7567818080e3420a3fe67471064b462c95a8892bcbcf59bcdca966ec142809c86faa571320c6999c75f4
1d1c32fb0ccf4c09871370b31fef398e1040aa2586225ce7c6d8580f7232fdf09f3e857f8146d72436f421bc
260696c2ff48dc5cd9e439f3865513cc790e03f54da53b39dd2761019f66779a40cad21efd7fb162e70215a6
260b56d3d2d3e8d325ae1a812f9da6710e84a50f63005306b5663d67f80bf7645138bab60432365de97a93d8
262537a42305b7661bad8cb345023c587f1dce62747dfb2ac429ec655d88853dcf6c9b1320c3b584a292d61e
28075859096f5948214ae80a3a676c8b5683d98203330a1e1a69997606b7a1b9176f859608d89de10a8eb108
280c18b95fbf410509c3bf83d6006845d0bf792aba268ee2a47a74e2ded364e2dce532394ba9a121c4deef20
2827c167d5090d2bd38f33eea3321562d6b4594fe2746b60fdea144b6d671e0fc2775e9231a1e47aa12c176a
2c06f263749e86ab4e32564e70080265a85c343d87c93799cd4bb952f8313ff07ab1e66c7350b1158b269b90
2c11a2c18f05fee44bf42889f371e875f55f82454126e990553176285302e477d34c8ef4d1b159579ed20502
2c2b500a8448c7c9bafb7157f7d94d3bec2e60334f4ac5c99f500a27e68eadd1b44824edde6d92a21d0a508a
2d0789f094c7b02f0370420abf79f531ecbedbca50346074a8c061b8a2c2aa8b2b6a10535b06ef222f24d2e2
2d11b53fc975a9aeabab867dee2c85ecfb23257138391e5434fd1171feb403b159135c7bc1be9ae70a8273d0
2d2c52fca8639812bf063c31e4bdf8c8aa792c3edac1b2381a7286e8603b94a00377b31c87ea57e5a358e38a
'''

def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&256: a^=0x11b
    return z

INV=[0]+[next(b for b in range(1,256) if mul(a,b)==1) for a in range(1,256)]
def div(a,b):
    assert b
    return mul(a,INV[b])

def pt(a,b): return (a,b&254)
def incidence(p,b): return (p[1]^b[1]^mul(p[0],b[0])) in (0,1)

A=[f'A{i}' for i in range(3)]
B=[f'B{i}' for i in range(3)]
C=[f'C{i}{j}' for i in range(3) for j in range(3) if i!=j]
X=['X01','X02','X12']
V=A+B+X+['l','m']+C+['N01','N02']
E=[(a,'l') for a in A]+[(b,'m') for b in B]
E += [(p,c) for c in C for p in (f'A{c[1]}',f'B{c[2]}')]
E += [(x,c) for x in X for c in ('C'+x[1:],'C'+x[2]+x[1])]
E += [('X01','N01'),('X02','N01'),('X01','N02'),('X12','N02')]
assert len(set(V))==19 and len(set(E))==28
n,m=len(V),len(E)
ed=[(V.index(i),V.index(j)) for i,j in E]
H={(0,i) for i in range(n)}|{(i+1,i) for i in range(n)}
for k,(i,j) in enumerate(ed):
    H.update(((i+1,n+k),(j+1,n+k),(n+1+k,n+k),(n+1+k,i),(n+1+k,j)))
assert len(H)==178

def permutations():
    for flip,sw in product((0,1),repeat=2):
        def pi(x): return str(int(x)^1) if sw and x!='2' else x
        def f(v):
            if v in ('l','m'): return ('m' if v=='l' else 'l') if flip else v
            if v[0] in 'AB': return 'AB'['AB'.index(v[0])^flip]+pi(v[1])
            if v[0]=='C': return 'C'+pi(v[2 if flip else 1])+pi(v[1 if flip else 2])
            if v[0]=='X': return 'X'+''.join(sorted(map(pi,v[1:])))
            if v[0]=='N': return ('N02' if v=='N01' else 'N01') if sw else v
            raise ValueError(v)
        vp=[V.index(f(v)) for v in V]
        ep=[ed.index((vp[i],vp[j])) for i,j in ed]
        pp=[0]+[i+1 for i in vp]+[n+1+k for k in ep]
        bp=vp+[n+k for k in ep]
        assert sorted(pp)==list(range(1+n+m)) and sorted(bp)==list(range(n+m))
        assert {(pp[i],bp[j]) for i,j in H}==H
        yield pp,bp

def decode(record):
    missing=tuple(record[:2]); assert missing in H
    it=iter(record[2:]); pair=lambda: (next(it),next(it))
    i,j=missing
    ov=j if j<n and i in (0,j+1) else None
    oe=None if ov is not None else (j-n if j>=n else i-n-1)
    u=[None if k==ov else pair() for k in range(n)]
    P=[None]*(1+n+m); B=[None]*(n+m); P[0]=(0,0)
    for k,v in enumerate(u):
        if v is None: continue
        r,s=v; P[k+1]=pt(mul(r,r),mul(r,s)); B[k]=(div(s,r),0)
    for k,(a,b) in enumerate(ed):
        if k==oe or ov in (a,b): continue
        r,s=u[a]; t,w=u[b]
        assert mul(r,w)^mul(t,s)==1
        P[n+1+k]=pt(mul(r,t),mul(t,s)); B[n+k]=pt(div(s^w,r^t),div(r,r^t))
    for a in (P,B):
        for k,v in enumerate(a):
            if v is None: a[k]=pair()
    assert next(it,None) is None
    assert all(0<=a<256 and 0<=b<256 and b%2==0 for a,b in P+B)
    assert len(set(P))==len(P)==48 and len(set(B))==len(B)==47
    assert all(incidence(P[i],B[j]) for i,j in H-{missing})
    assert not incidence(P[missing[0]],B[missing[1]])
    return missing

def main():
    records=[bytes.fromhex(line) for line in DATA.split()]
    assert sha256(b''.join(records)).hexdigest()=='8ddf5103343cda760e7434ab0d1ae7b613340a04560a60a0241444369dda6836'
    acts=list(permutations()); covered=set()
    for r in records:
        i,j=decode(r); orb={(p[i],b[j]) for p,b in acts}
        assert not covered.intersection(orb)
        covered.update(orb)
    assert covered==H and len(records)==61
    print('PASS: 61 exact GF(256) maps, 10797 retained incidences, all 178 deletions covered')

if __name__=='__main__': main()
