// Exact bounded reduced-numerator centered scalar certificate, Agent 72.
// g++ -O3 -std=c++17 quotient_norm_cover72.cpp -o quotient_norm_cover72
// ./quotient_norm_cover72 Rmax [dmin dmax]    (2<=Rmax<=1000)
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U64=uint64_t; using U128=__uint128_t;
#ifndef MAX_RANK
#define MAX_RANK 1000
#endif
using Bits=bitset<MAX_RANK+1>;

int F(int R){return 3*R*R+4*R+2;}
int rho(int a,int R){return a==1 ? (R%2?0:2) : (R%4==1||R%4==2?0:2);}
int d0(int a,int R){return rho(a,R)==0?4:2;}
int powmod(int x,int n,int q){int r=1%q;for(;n;n>>=1,x=int(1LL*x*x%q))if(n&1)r=int(1LL*r*x%q);return r;}
cpp_int big(U128 a){cpp_int b=U64(a>>64);b<<=64;b+=U64(a);return b;}
cpp_int ipow(U128 a,int n){cpp_int r=1,b=big(a);for(;n;n>>=1,b*=b)if(n&1)r*=b;return r;}
cpp_int isqrt(cpp_int n){assert(n>=0);if(n==0)return 0;cpp_int x=1;x<<=unsigned((boost::multiprecision::msb(n)+2)/2);while(true){cpp_int y=(x+n/x)/2;if(y>=x)return x;x=y;}}

struct Mod {
    int q;
    vector<int> sq,ord;
};
vector<vector<int>> divs;
vector<int> spf;
vector<vector<Bits>> classes;
vector<Mod> mods;
int Rmax;

void init(int cap){
    spf.assign(cap+1,0);for(int i=2;i<=cap;++i)if(!spf[i])for(int j=i;j<=cap;j+=i)if(!spf[j])spf[j]=i;
    divs.resize(cap+1);for(int i=1;i<=cap;++i)for(int j=i;j<=cap;j+=i)divs[j].push_back(i);
    // Prime powers as well as primes. All are <100000; an actual p>100000 is a unit.
    vector<int> qs={4,8,9,16,25,27,49,81};for(int q=3;q<=127;++q)if(spf[q]==q)qs.push_back(q);
    sort(qs.begin(),qs.end());qs.erase(unique(qs.begin(),qs.end()),qs.end());
    classes.resize(128);for(int t=1;t<=127;++t){classes[t].resize(t);for(int R=2;R<=Rmax;++R)classes[t][(R-1)%t].set(R);}
    for(int q:qs){Mod M{q,vector<int>(q),vector<int>(q)};for(int x=0;x<q;++x)M.sq[x*x%q]=1;
        for(int p=1;p<q;++p)if(gcd(p,q)==1){int r=p,t=1;while(r!=1){r=r*p%q;++t;}M.ord[p]=t;}mods.push_back(move(M));}
}

Bits real_mask(int d,int z,int a){
    Bits b;for(int R=2;R<=Rmax;++R)
        if(1LL*d*d*z<=4LL*R*R || 1LL*d*z*d0(a,R)<F(R))b.set(R);
    return b;
}
Bits local_mask(Bits b,int d,U128 p,U64 c,U64 e0){
    for(const auto& M:mods){int q=M.q,pr=p%q,cr=c%q,er=e0%q,dr=d%q,t=M.ord[pr];
        if(!t)return Bits(); // p composite: q has a prime divisor <=127 < p.
        if(!cr)continue;
        Bits keep;int ph=1;
        for(int h=0;h<t;++h){int m=dr*ph%q,pR=pr*ph%q;
            int x=(1LL*cr*cr*pR*pR+4LL*cr*er*(m+q-2)*(((pr+1)*m+q-2)%q))%q;
            if(M.sq[x])keep|=classes[t][h];ph=ph*pr%q;}
        b&=keep;if(b.none())break;
    }
    return b;
}
int delta_min(int a,int R,int d,U128 p){
    int pr=p%d;assert(pr);
    int k=(d-1-(R%(d-1)))%(d-1);
    int pinvR=powmod(pr,k,d);
    int rd=(R%2?4LL*pinvR:1LL*d*4-4LL*pinvR)%d;
    // d^{-1} mod 4 equals d mod 4.
    int t=((rho(a,R)-rd)%4+4)%4;t=t*(d%4)%4;
    int x=rd+d*t;assert(x>0&&x<4*d);return min(x,4*d-x);
}
bool exact_square(U128 p,int d,U64 c,U64 e0,int R){
    cpp_int ph=ipow(p,R-1),m=d*ph,pR=big(p)*ph;
    cpp_int N=c*pR*pR+4*cpp_int(e0)*(m-2)*((big(p)+1)*m-2);
    if(N%c!=0)return false;N/=c;cpp_int s=isqrt(N);return s*s==N;
}

int main(int argc,char**argv){
    Rmax=argc>1?stoi(argv[1]):100;assert(Rmax>=2&&Rmax<=MAX_RANK&&Rmax<=1000);
    int dcap=max(2*Rmax,(F(Rmax)-1)/2),zcap=max(4*Rmax*Rmax/9,(F(Rmax)-1)/6);
    init(max({dcap,zcap,127}));
    int dmin=argc>2?stoi(argv[2]):3,dmax=argc>3?stoi(argv[3]):dcap;
    dmin=max(3,dmin);dmax=min(dcap,dmax);
    U64 profiles[3]={},local_profiles[3]={},local_pairs[3]={},gap_pairs[3]={},roots[3]={},small[3]={};U64 z_pairs[3]={};
    int maxRtested=0;
    for(int d=dmin;d<=dmax;++d)if(spf[d]==d){
        vector<U64> cs;for(int x:divs[d-1])for(int y:divs[d-2])cs.push_back(U64(x)*y);
        int Z=max(4*Rmax*Rmax/(1LL*d*d),(F(Rmax)-1)/(2*d*1LL));
        for(int z=1;z<=Z;++z){U64 u=U64(d)*d*z;
            for(int a=1;a<=2;++a){
                // For a=2, p odd and denominator odd imply u=1 mod 4.
                if(a==2&&z%4!=1)continue;
                Bits base=real_mask(d,z,a);if(base.none())continue;++z_pairs[a];
                for(int g:divs[z]){int t=z/g;if(gcd(a,t)!=1)continue;U64 a0=U64(a)*g;
                    for(U64 c:cs){if(gcd(c,a0)!=1)continue;
                        U128 p=1+U128(c)*t*((u-1)/a);
                        if(p%2==0||p<u+2||p%d==0)continue;
                        if(p<=100000){++small[a];continue;}
                        if(c*z<=a0)continue;
                        U64 e0=c*z-a0;++profiles[a];
                        Bits b=local_mask(base,d,p,c,e0);if(b.none())continue;
                        ++local_profiles[a];local_pairs[a]+=b.count();
                        for(int R=2;R<=Rmax;++R)if(b[R]){
                            if(1LL*d*d*z>4LL*R*R && 1LL*d*z*delta_min(a,R,d,p)>=F(R))continue;
                            ++gap_pairs[a];maxRtested=max(maxRtested,R);
                            if(exact_square(p,d,c,e0,R)){++roots[a];cout<<"SQUARE "<<d<<' '<<z<<' '<<a0<<' '<<c<<' '<<big(p)<<' '<<R<<'\n';}
                        }
                    }
                }
            }
        }
    }
    for(int a=1;a<=2;++a)cout<<"Rmax="<<Rmax<<" d="<<dmin<<".."<<dmax<<" a="<<a<<" dz="<<z_pairs[a]<<" small="<<small[a]<<" profiles="<<profiles[a]<<" local_profiles="<<local_profiles[a]<<" local_pairs="<<local_pairs[a]<<" gap_pairs="<<gap_pairs[a]<<" square_roots="<<roots[a]<<'\n';
    cout<<"max exact rank="<<maxRtested<<'\n';return roots[1]||roots[2];
}
