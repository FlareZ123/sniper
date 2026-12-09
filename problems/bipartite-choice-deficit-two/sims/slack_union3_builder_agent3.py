#!/usr/bin/env python3
"""Generate the union-three exact C++ verifier from its pinned predecessor."""
from pathlib import Path
import hashlib
import sys
p=Path(sys.argv[1]).read_bytes()
assert hashlib.sha1(f'blob {len(p)}\0'.encode()+p).hexdigest()=='4163f7b17355a1c3a5e648c1bc4a8d2c5f768e54'
s=p.decode()
def change(a,b):
    global s
    assert s.count(a)==1,a
    s=s.replace(a,b)
change('constexpr int n=8,D=5;','constexpr int n=9,D=5;')
change('struct Cert {\n','struct Cert {\n    int slack=-1;\n')
needle='        if(8*tmax<=5*D)return true;'
change(needle,needle+'''
        // Exact mark deletion works with the actual nonmarked row mass.
        if(slack>=0&&all_of(v.begin(),v.end(),[&](const auto& x){return 1024*(x[slack+4]+x[slack+8]+x[12])<=343*D;}))return true;
        if(all_of(v.begin(),v.end(),[](const auto& x){return 256*x[10]<=87*x[2];}))return true;
        // Grouped J bound. For fixed a,b,z,Q,q, J is affine in R,S.
        // If J>=0 for both mixed orientations, the exact remaining groups
        // are nonnegative by the <=3-mark theorem.
        {
            Z al=lo[2]*S/D, bl=lo[3]*S/D, zu=0,zl=S;
            Z qhi=0;array<Z,2> Qhi{};
            for(auto& x:v){
                Z z=x[10]*S/D;
                zl=min(zl,z);zu=max(zu,(x[10]*S+D-1)/D);
                Z m=x[2]+x[3];
                qhi=max(qhi,(1024*m*S+343*D-1)/(343*D)-S);
                for(int i=0;i<2;i++)Qhi[i]=max(Qhi[i],(1024*(m+x[i])*S+343*D-1)/(343*D)-S);
            }
            // Lower bound J = b(a+R+z)+Sraw(a-qR-Qz).
            // R<=1-a-z, Sraw<=1-b. Evaluate pessimistic linear corners.
            Z RU=max(Z(0),S-al-zl), SU=S-bl;
            bool good=true;
            for(int i=0;i<2;i++)for(Z RR:{Z(0),RU})for(Z SS:{Z(0),SU})
                if(bl*(al+RR+zl)*S+SS*(al*S-qhi*RR-Qhi[i]*zu)<0)good=false;
            if(good)return true;
        }''')
change('long double val=scores[p0][q]*len;','long double val=(depth%4==3?1:scores[p0][q])*len;')
change('count!=19','count!=611')
change('int id,typ,sl;cin>>id>>typ>>sl;\n        int wantsl=cc<7?-1:cc<9?0:cc<12?2:3;\n        if(!cin||id!=cc||typ!=0||sl!=wantsl)return 3;', 'int id,full,sl;cin>>id>>full>>sl;\n        int wantfull=cc<120?0:1;\n        int wantsl=cc<46?-1:cc<120?3:cc<249?-1:cc<372?2:3;\n        if(!cin||id!=cc||full!=wantfull||sl!=wantsl)return 3;')
change('as>1||us!=1||vs!=1||','as>1||us>1||vs>1||(full==0&&us!=1)||(full==1&&vs!=1)||')
change('Cert cert;cert.nbase=polys.size();','Cert cert;cert.slack=sl;cert.nbase=polys.size();')
change('polys.push_back(dense(scale(timesp(di,A),5)));','''P M=A;
            for(int h=0;h<4;h++)if(h!=i){
                int j=-1,k=-1;for(int z=0;z<4;z++)if(z!=i&&z!=h){if(j<0)j=z;else k=z;}
                M=plusp(M,prod({a[j],a[k],R[h]}));
            }
            polys.push_back(dense(scale(timesp(di,M),5)));''')
change('prod({a[h],R[h],R[l]}),-6144','prod({a[h],R[h],R[l]}),-3072')
change('cout<<id<<" "<<typ<<" "<<sl','cout<<id<<" "<<full<<" "<<sl')
s=s[s.index('#include'):]
s='// U=2 cross-support union <=3 with optional slack second column.\n// Generated deterministically from the exact pinned predecessor.\n'+s
if '--wide' in sys.argv:
    change('#include <algorithm>','#include <boost/multiprecision/cpp_int.hpp>\n#include <algorithm>')
    change('using Z=__int128_t;\nusing U=__uint128_t;', 'using Z=boost::multiprecision::int256_t;\nusing U=boost::multiprecision::uint256_t;')
    change('int ctz(U x){if(!x)return 128;uint64_t lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}','int ctz(U x){return x?boost::multiprecision::lsb(x):256;}')
    change('int g=128;','int g=256;')
    change('g<128','g<256')
    change('U(1)<<114','U(1)<<240')
    change('U(1)<<119','U(1)<<245')
    expected='018a54e9218b670a397481036b757317793cbf6a2678fde35e479e925f3806ae'
else:
    expected='cb1261f9558fe65ce7cd3c9547a293c903fdc0111a90a5758c85839f85a2e8ad'
assert hashlib.sha256(s.encode()).hexdigest()==expected
print(s,end='')
