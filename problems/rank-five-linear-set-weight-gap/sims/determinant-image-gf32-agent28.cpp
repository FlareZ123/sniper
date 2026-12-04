#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <utility>

// Exhaust all F_2-linear maps F_32 -> F_32 modulo addition of a scalar map.
// F_32 = F_2[z]/(z^5+z^2+1), with the polynomial-basis integer encoding.
// This is a finite diagnostic of the analytic determinant-image theorem.
static int mul(int a, int b) {
    int r=0;
    while (b) {
        if (b&1) r^=a;
        b>>=1; a<<=1;
        if (a&32) a^=37;
    }
    return r;
}
static int rank5(const std::array<int,10>& a) {
    int piv[5]={},r=0;
    for (int x:a) {
        for(int i=4;i>=0;--i) if(x&(1<<i)) {
            if(piv[i]) x^=piv[i];
            else {piv[i]=x;++r;break;}
        }
    }
    return r;
}
int main() {
    int prod[32][32],inv[32]={};
    for(int a=0;a<32;++a)for(int b=0;b<32;++b){
        prod[a][b]=mul(a,b);if(mul(a,b)==1)inv[a]=b;
    }
    for(int a=1;a<32;++a)assert(inv[a]);
    std::map<std::pair<int,int>,long long> hist;
    std::map<std::pair<int,int>,std::array<int,5>> first;
    long long admitted=0;
    for(unsigned code=0;code<(1u<<20);++code){
        int f[32]={},count[32]={};std::array<int,5> images{};
        for(int i=1;i<5;++i)images[i]=(code>>(5*(i-1)))&31;
        for(int x=1;x<32;++x){int j=__builtin_ctz((unsigned)x);f[x]=f[x^(1<<j)]^images[j];++count[prod[f[x]][inv[x]]];}
        int maximum=0,s=0;
        for(int x:count){maximum=std::max(maximum,x);s+=(x==3);}
        if(maximum>3)continue;
        std::array<int,10> determinants{};int k=0;
        for(int i=0;i<5;++i)for(int j=i+1;j<5;++j)determinants[k++]=prod[1<<i][images[j]]^prod[1<<j][images[i]];
        int d=rank5(determinants);assert(d>=4);if(d==4)assert(s==5);
        auto key=std::make_pair(d,s);++hist[key];++admitted;
        if(!first.count(key))first[key]=images;
    }
    std::cout<<"maps_mod_scalar="<<(1u<<20)<<" admitted="<<admitted<<"\n";
    for(auto [key,n]:hist){
        std::cout<<"d="<<key.first<<" s="<<key.second<<" count="<<n<<" first_images=";
        for(int x:first[key])std::cout<<x<<",";std::cout<<"\n";
    }
}
