"""Frozen certificate for all 140 edge deletions of the quadrangle H graph.
Each hex record begins with the deleted point/block indices. It then contains
one determinant vector for every untouched link vertex, followed by coordinates
of missing points and missing blocks in index order. No search is performed.
"""
from itertools import product
from hashlib import sha256

DATA = '''
0000d86e0ea77ae35960cb3cc68efda0f4af6ef7bc4a825bf3716284df0dedc88e3ccf62304c05bcd6365f54fd96
00046a41dee3e0f0706e82f69086b844a60afd0bff68a2575056b147974124dcc18e84065ab0c930514c5faeaaded0f401f8
00056b5f6c8c23e1bc1e9a0ba20e9769b609a3af1e1dd22a1c9ac372807524ca0652015c6552d38e89489ec22da8
000748a3940da004d165f35d77a4f72a4a96d859b3030c9c80acb546e0c69afe3f84c854c50a34048c2831c0238c
00085937391f4d9dedea99676355fc8613c60a382507e103a36fab70f72b834076da0310277ae620a08a65be69f0
000daa26bcb98a002cb30afccdb27988d80cbb95eda8ef954c313395f5aff756f468c4b415b8e31c79f0
0100c4ee6f52947b519fa3a52dca1319a825e4fa40d8c77add7f115b9b21d478b56289406a5e8c00b30c0be4d442
010fd7456ed63574c8d7e4ef9c7ab0d266594aa30a462ef012c0a38d91752515586e2650
0111f931c98a2a106904b419ea649cdc606dce9aa10d838b4eb69294a746e6759be8504c
050438be21914b565853bba934c6bd49e86b2b155ca2f6b644d9a75ecc2e395c4fcc9572221e3512f600cb98def884268388
051b699a64b3abb04afe843550c517536110264d8d799c997cf5d45819c021506a66594e
0521e5344bafcdccaf453711ea15dea09eb7206e6cba5177935ff19b942b08328e140594
060559cba561f96a12bdaf10a6b6737dfa028adc8ce6a882a57b6b612846a63af368cbbea9dace00d94630b21344
061d90ecb4d3ee14d831ddd23d9e228a74531f2625edf5081e58b8486b83485485823422
062259e4dfc9f287cd55e3a39b82ebf74b2924c3169e9cdc3577473265f3d5a47204e5dc
0807a18bc9d043fe5b85fef31cdc4f479e76b488f2f86f087ed4c2d6f4558f307aac8646f9cefd002ff44090826e
080fdab0e9193b9a2bbce5dabba14d437d458f6097f3067b771a8348ec993220bb2c3d2c
081bf0272c507a3aa46da2eff531a11ea64312b511a4f901c3797f7bc678c3e3e546d652
090836d2962e1c2ba337dcf6991ec7b9669af5b85362ddbd1da589e28ddccafefcf84712887418004fe4c1c424d2
0911f465af571719dcff97468c26d81f535cae98681887c89cb59f03148aff7cf4641746
091d4e81e665d4e08409f6ec08255882abecd308b9cf22203c8c9a92d50974db4c88d1f8
0e0df874d1c06edd0c23e58f9fe7553c679809014ee534a74dab503f0115c51efdfcb9b80100fbd21cb0
0e21a1afb50429a6feaf5eae1c64ffaff949fa336200df55795f849273aba3f9faac64fe
0e221ebf759ffa120ec809bdeabddfbd9614ffb373ae3afb7e375ab1ba7ebc0027fec540
10000e5e937b6a119d97d60c85796eb3cdd18b2792c3784867e3f95c5375e46df454fce2
10074c50ec0b39cb78974ff296d03dedafdfac23e9810c6a5e67737e7ff10ec083ac5d04
100f72fd9e22dfcb2b70b371be28327c02a03b9b4966defcc259979c1ffda74e2ea2b88c
12007d747cc8835627fd8836db31dce5aa2db82d8e71d0bfb3457bb4258362a56e989c7a
12087b0f58a0f12a9f91dd074df4d95680b6bf07ea8d4b5bd579f0400852f8ead9d63f3c
121151cc20f6b054b19875c30a57d6dbfe71da524cb1d8f3cefc3150ea2898448d4c4f0e
1c04aea6fad8546cbcbb21687a747a8b1791d3a071053a0faceddb17f72f70bb5a76c0e4
1c074460de6cc53566770b3cadb92f46aaddb901e98819cb26e83174e9666645f014c5fe
1c1b6386762d9cc6ae984e9091a63814826287113f6911196a872e5f758b84568cc2b05e
1e05ffb8e7ee8ec857b89ffbe3d72db846130558a500db02f786fe1930a1eef9a282599c
1e081720ab2b52857b3b4591effc0eedd267ac5bd3727458143bd6b6ec51d5acd65c9aec
1e1db840a971e8423b3f04cb601559b774071f87c99c88a5b30be22df93d10ca68a687b8
2204624f2495b6b1ada350fc9598a0e4a547c354bc8346d05981f9aeed4c68aa05826568
220d2a35c545c639bab312f51c8a3bbcb8fcaf7d4a2034d82b068512028d10425278a6ae
22214769f8519adbbbc59ca62d145ed4690e432ef57394154eb645d9b8abb0884520cc84
2305cdd4192245d4c468be9eb3d48cff4b80c5009b3d2224bd3c2ca70e9c36f4d4524b5e
230dcfe6bb2c8c2ce371f6bf9182482cefe3e80725733000dd09c777a310771eb37029bc
2322ca06b9a528a0cb078842d52974b86b89e06c1b1b548af4c12b6daf7ba7ea7e8a2ccc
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

V=list('ABCDEFG')+['AB','AC','AD','BC','BD','CD','EF','EG']
DI={'E':('AB','CD'),'F':('AC','BD'),'G':('AD','BC')}
E=[(p,l) for l in V[7:13] for p in l]
E += [(p,l) for p,ls in DI.items() for l in ls]
E += [('E','EF'),('F','EF'),('E','EG'),('G','EG')]
assert len(set(V))==15 and len(set(E))==22
n,m=len(V),len(E)
ed=[(V.index(i),V.index(j)) for i,j in E]
H={(0,i) for i in range(n)}|{(i+1,i) for i in range(n)}
for k,(i,j) in enumerate(ed):
    H.update(((i+1,n+k),(j+1,n+k),(n+1+k,n+k),(n+1+k,i),(n+1+k,j)))
assert len(H)==140

def permutations():
    from itertools import permutations as perms
    for perm in perms('ABCD'):
        pi=dict(zip('ABCD',perm))
        pi.update({l:''.join(sorted(pi[x] for x in l)) for l in V[7:13]})
        for p,ls in DI.items():
            pi[p]=next(q for q,ls2 in DI.items() if {pi[l] for l in ls}==set(ls2))
        if pi['E']!='E': continue
        pi.update({l:''.join(sorted(pi[x] for x in l)) for l in V[13:]})
        vp=[V.index(pi[v]) for v in V]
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
    assert len(set(P))==len(P)==38 and len(set(B))==len(B)==37
    assert all(incidence(P[i],B[j]) for i,j in H-{missing})
    assert not incidence(P[missing[0]],B[missing[1]])
    return missing

def main():
    records=[bytes.fromhex(line) for line in DATA.split()]
    assert sha256(b''.join(records)).hexdigest()=='6e58d911b6a775e9f0debd3a7a761fcdbe1cb91eb5d8dc165ba906c253c6ff56'
    acts=list(permutations()); covered=set()
    for r in records:
        i,j=decode(r); orb={(p[i],b[j]) for p,b in acts}
        assert not covered.intersection(orb)
        covered.update(orb)
    assert covered==H and len(records)==42
    print('PASS: 42 exact GF(256) maps, 5838 retained incidences, all 140 deletions covered')

if __name__=='__main__': main()
