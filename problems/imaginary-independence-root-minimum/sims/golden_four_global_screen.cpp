// Exact three-direction screen of all C(27,5)=80730 deletion bases.
// Requires roughly 2.5 GiB RAM. Build with g++ -O3 -march=native -std=c++17.
// Only a necessary-condition screen: surviving cases are unresolved.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;using R=array<int32_t,4>;
constexpr U N=1u<<27,ALL=N-1;
const U A[]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R mulx(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R target(R a){return {-a[1],3*a[0]-a[2],-a[3],a[0]};}
int64_t dot(R a,R b){int64_t d=0;for(int i=0;i<4;i++)d+=int64_t(a[i])*b[i];return d;}
vector<U> bases;
void choose(U s,U rem,int k){if(!k){bases.push_back(ALL^rem);return;}while(s){U b=s&-s;s-=b;if(__builtin_popcount(s)<k-1)break;choose(s,rem|b,k-1);}}
int main(){
    vector<R> f(N);f[0]={1,0,0,0};
    for(U s=1;s<N;s++){int u=__builtin_ctz(s);U t=s&(s-1);f[s]=add(f[t],mulx(f[t&A[u]]));}
    assert(f.back()==R{});
    choose(ALL,0,5);assert(bases.size()==80730);
    vector<int32_t> m(N);
    const R dirs[]={{-508,763,213,-339},{51,920,0,-390},{-103,915,57,-386}};
    for(R w:dirs){
        for(U s=0;s<N;s++){auto d=dot(f[s],w);assert(d>=INT32_MIN&&d<=INT32_MAX);m[s]=int32_t(d);}
        for(U bit=1;bit<N;bit<<=1)for(U s=0;s<N;s+=2*bit)for(U t=s;t<s+bit;t++)m[t+bit]=max(m[t+bit],m[t]);
        size_t before=bases.size();
        bases.erase(remove_if(bases.begin(),bases.end(),[&](U s){return dot(target(f[s]),w)>4LL*m[s];}),bases.end());
        cout<<before<<" -> "<<bases.size()<<"\n";
    }
    assert(bases.size()==80086);
}
