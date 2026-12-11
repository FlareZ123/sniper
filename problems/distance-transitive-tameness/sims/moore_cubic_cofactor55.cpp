// Exact cubic cofactor census: s=h*P, z=m*P, arbitrary P>=1.
// Compile: g++ -O3 -std=c++17 moore_cubic_cofactor55.cpp -o cubic
// ./cubic 10000. All integer arithmetic fits uint128 for H<=10000.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using u64=uint64_t; using u128=__uint128_t;
std::string str(u128 n){if(!n)return "0";std::string s;while(n){s+=char('0'+n%10);n/=10;}std::reverse(s.begin(),s.end());return s;}
u128 isqrt(u128 x){u128 r=(u128)sqrtl((long double)x);while(r*r>x)--r;while((r+1)*(r+1)<=x)++r;return r;}
struct Census {
    u64 h,m,c,minD,divs=0,large=0,tcount=0,splits=0,maxs=0;
    std::vector<std::pair<u64,unsigned>> f;
    std::vector<u64> suffix;
    void check(u64 D){
        ++divs;
        if(D<minD || (D+1)%c)return;
        u64 p=(D+1)/c,s=h*p;
        if(s<=1000000)return;
        ++large;
        // t = m(h-m)p(mp+1)/(hD); here p denotes arbitrary factor P.
        u128 num=(u128)m*(h-m)*p*(m*p+1),den=(u128)h*D;
        if(num%den)return;
        u128 t=num/den;
        if(t<s)return;
        ++tcount;maxs=std::max(maxs,s);
        u64 a=s-1,z=m*p;
        // Remaining roots sum -(a-z), product -aB/z=-ah*t/m.
        u64 ahmod=(u128)a*h%m,g=std::gcd(m,ahmod),q=m/g;
        if(t%q)return;
        u128 prod=((u128)a*h/g)*(t/q);
        u128 delta=(u128)(a-z)*(a-z)+4*prod,r=isqrt(delta);
        if(r*r!=delta || (r+a-z)%2)return;
        ++splits;
        std::cout<<"SPLIT h="<<h<<" m="<<m<<" p="<<p<<" s="<<s<<" t="<<str(t)<<" z="<<z<<"\n";
    }
    void rec(size_t i,u64 D){
        if(D*suffix[i]<minD)return;
        if(i==f.size()){check(D);return;}
        auto [p,e]=f[i];
        for(unsigned j=0;j<=e;++j){rec(i+1,D);D*=p;}
    }
};
int main(int argc,char**argv){
    unsigned H=argc>1?std::stoul(argv[1]):10000;assert(H>=1 && H<=10000);
    std::vector<unsigned> spf(H+1);for(unsigned p=2;p<=H;++p)if(!spf[p])for(unsigned j=p;j<=H;j+=p)if(!spf[j])spf[j]=p;
    std::vector<std::vector<std::pair<u64,unsigned>>> fac(H+1);
    for(unsigned n=2;n<=H;++n){unsigned k=n;while(k>1){unsigned p=spf[k],e=0;while(k%p==0){++e;k/=p;}fac[n].push_back({p,e});}}
    Census C;
    for(unsigned h=1;h<=H;++h){
        C.h=h;
        for(unsigned m=1;2*m<h;++m){
            C.m=m;C.c=h-2*m;C.minD=C.c*(1000000ULL/h+1)-1;
            if((u64)m*(h-m)*(h-m)<C.minD)continue;
            C.f=fac[m];for(auto [p,e]:fac[h-m]){auto it=std::find_if(C.f.begin(),C.f.end(),[&](auto x){return x.first==p;});if(it==C.f.end())C.f.push_back({p,2*e});else it->second+=2*e;}
            C.suffix.assign(C.f.size()+1,1);for(size_t i=C.f.size();i--;){auto [p,e]=C.f[i];u64 v=1;for(unsigned j=0;j<e;++j)v*=p;C.suffix[i]=v*C.suffix[i+1];}
            C.rec(0,1);
        }
        if(h%1000==0 || h==H)std::cout<<"H="<<h<<" divisors="<<C.divs<<" candidates="<<C.large<<" integral_t="<<C.tcount<<" split="<<C.splits<<" max_s="<<C.maxs<<std::endl;
    }
    return C.splits?2:0;
}
