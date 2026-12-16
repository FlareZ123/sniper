"""All-width rectangle minima for 15/16 rows, Agent60.
Literal exact seed certificates; standard-library Python only.
Each four-hex-digit word is a column, low bit = row 0.
"""
from math import comb
from itertools import combinations

HEX16 = {
    16: "c9a51cae13d6b607c7381d59cec2a5ccf90a2b63807fbab074746a1d52e96593",
    17: "17992f617cd006eeb332b487e3c84b87527560bbaa1dde0a752c98e9195e8db4c553",
    18: "0f747a4658bce3c865a5dd902b93c273269e572a11ebba2996c5ace2cc0f7459b136895d",
    19: "97a145bcf08e5267ebc09e1af470a51782dd5b9438b94cd315cb6e0dc92b8d6c3955237a2ea6",
    20: "2c579356163b47b1b2789d0da38b08efe8d15ec2d0b51dd8a5e4c93a6b1cee2271633ba4748ec64d",
    21: "5d8ab361883f66d4e9b0d60712fa2d4d879958e5bc52632ed1c92ea31f34e05e74394b5385e6ba8cce68",
    22: "7a1ac5270df8b2c56ba41c97b54ac279cec2313d61d39e2c93b20b4f7c61e49ca876d989575426ab50eeaf11",
    23: "686ec7a133d89c171b55d0baad8a6665570ee153aab41ce97a83ce58b12d05f6499d9b62263bf4c47d3082cfd23c",
    24: "d915347389eaf24c55a91e9c42f6b28bbc641b5a682feab05ae1434f399684ddd43a8f256dc8e5863743a1f1ce13273c",
    25: "0d73363a5ae8394ebaa256d424fc4f9291b9a1d668a775259d8cc4cbcb3473c1bc91581fe8782f49d5629257e60e8e6503af",
    26: "17a39a270f6962cd95d46b467d24f60964b5511f19cdad8aa13bb44e38d326763ab8c8ae5c78e1e18e95fb10479acc53d2e2837c",
    27: "17e4baa22b5a60f993d14df05987d24b6617513e3b1c8d1ba58e94ba3c5322b71ccdca9c7e28c7628e35f9216789e8c6f454a16d0a6f",
    33: "a7a458bc82dd6af0315e37a1f434cc4d45e9f20de986166ec27357079dc4cd1a296d10bf2e8bb8c34e955b8a3c536758d4e29b6883d6a4ba0d379b3171d1e12b6a66",
    34: "25bc94d96c535f603a95d8b4cf05c9d17e883b49e06db82bbd0618f68a5e963a1756ade0c3aa71e2635a0d2f9365d68366355479518fa6cc4ccef11ca5930bb9ea3222e7",
    35: "b9517591de053e681b9a32d69d466c8e4b65545da9ccd8952c738ea396c3f2b0635358cb871dd9327a64e30e572a25a7aa1bc0f6b43c91e90fb4312fe7c04dd8c47a02fde8a9",
    36: "91f10afccb927a61f10d993a5792689b06bd25b9436be495cd2c6de036a65a1d6956f22af470a3c398a73e58c636b8cc31aeb354ac1b6b25c2f82f4a9f815cc38c67864f55cc1557",
    37: "a96af2c4ee28c85e19b546e9da9253634f526476cc87553ab4277cc8395c7a3175c492bc8774d1aa2af2d4591e65b84be30726ae0c9f8de1692dc9b403cf1f0ea719bf806399a0f33593",
    38: "4c9e86e5a19b41db73c2686e6f4154d9ca5c741736715da2253dbd48f22a6b294bb4e0f493ccd067570d8f529d34ce89984ffc9083b3a987f314197a16ae25eca63a1af12ec63a17b8a9c563",
    39: "d1658cb5eaa27915e70c6c9c72a59b98706ec647097d82deb50b36f0959657d09d68da51a9e13c366b13f0c92679a3c6a27c58ea1a8fcb2c6dc4b13621dbbe0907ad45abcc5a533a2f62c4b31e47",
    40: "c35c20bf36697a464c759b4a29ea7c324f31a93cc61e1fd0589e578c546db895e54594eae1f043e6f283271bb5a427a585d3caa3519bd929943e714792f1ba54e2723b19ac4b6cd81f26ee888d870aed",
    41: "3ab48eaa91b97558960f167987d22937cda82e8bdc25a0dd4bc9033fc85e493b1dc5ae435347f2b0ab2cc2d55ad2cc7174a329e3fb02b8cc6e15671c9b64f10b546ee5851c9eb26960ee3d58a572959647e4",
    42: "929bd235bc528d63946e9d948be873645e51be1406f3594beb186746d133f9a0a327d0d90df4d3c4255d0abec4b6578aaa8762f274ac681f3a7836a9c64e65b1ec2aa71938c71d2d499ea1cd4a6d317aecc11f83",
    43: "b1c69d4c2be15333165dbb21cf14e4652adac1ba05afd362625d2d7280f785f14ac7195b92f831970fac7cb0654b74391e36f06c6ccaaf41b80fa8b9ca2be316c95c7994366663ac5789dc838c3ea695d6d058e5b68a",
    44: "132f42d7c9e48f25495b0e6d099fd2e13aa9b4966d6295cc23f8ad9157a20eda639c79349b437c83e84ef24c5e8c1f546237c63ad459847726e674693978eb05a8ab5cb4350fe589ba52913ed8aa51d3a7c2a0f5c738be11",
    45: "e4a39ccc790b07ade52ce26652ad259b46dab6850aeed58639e80c3f815f9b2315f4506faa1d38b63e07d631a1e699b1c955533a3179d8c35c1e23576b947554e8b86cc96f2242f5db0cb2d24fc18f68f298b6493e70cc72879a",
}

def decode(h):
    assert len(h)%4 == 0
    return [int(h[i:i+4],16) for i in range(0,len(h),4)]

def bound(a,b):
    v=a*(a-1)
    t=comb(a//2,2)+comb((a+1)//2,2)
    q,R=divmod(b*t,v)
    return v*comb(q,2)+q*R+(max(0,t-R,R-(v-t))//2 if b%2 else 0)

def count(a,w):
    return sum(comb(sum((u>>i&1)==(u>>j&1)==c for u in w),2)
               for i,j in combinations(range(a),2) for c in (0,1))

def check(a,b,w):
    assert len(w)==b
    assert all(0<=u<1<<a and abs(2*u.bit_count()-a)<=1 for u in w)
    assert count(a,w)==bound(a,b), (a,b,count(a,w),bound(a,b))

def period():
    return [sum(1<<x for x in range(16) if (x&t).bit_count()%2==c)
            for t in range(1,16) for c in (0,1)]

def delete(w,i):
    return [(u&((1<<i)-1))|((u>>(i+1))<<i) for u in w]

def seeds():
    P=period()
    w={b:decode(h) for b,h in HEX16.items()}
    w.update({b:P[:b] for b in (28,29,30)})
    w[31]=P+P[:1]
    w[32]=P+P[:2]
    return w

def main():
    P=period()
    assert len(P)==30 and all(u.bit_count()==8 for u in P)
    assert all(sum((u>>i&1)==(u>>j&1)==c for u in P)==7
               for i,j in combinations(range(16),2) for c in (0,1))
    w=seeds()
    assert sorted(w)==list(range(16,46))
    for b,Z in sorted(w.items()):
        check(16,b,Z)
        check(16,b+30,Z+P)
        for i in range(16):
            check(15,b,delete(Z,i))
        check(15,b+30,delete(Z+P,15))
    print("PASS: 30 exact seeds, 480 exact deletions, 60 period shifts, all residues.")

if __name__=="__main__":
    main()
