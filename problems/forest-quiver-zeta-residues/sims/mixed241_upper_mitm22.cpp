#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;
U mod, logs[241];
std::array<U,8> targets;
std::vector<int> u,pref;
struct First{int sum,last; U packed;};
std::unordered_multimap<U,First> table;
constexpr unsigned BB=25;
constexpr U BM=(1ULL<<BB)-1;
std::vector<U> bloom(1ULL<<(BB-6));
U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
void mark(U key){U h=hash(key),i=h&BM,j=(h>>32)&BM;bloom[i>>6]|=1ULL<<(i&63);bloom[j>>6]|=1ULL<<(j&63);}
bool maybe(U key){U h=hash(key),i=h&BM,j=(h>>32)&BM;return (bloom[i>>6]>>(i&63)&1)&&(bloom[j>>6]>>(j&63)&1);}
U add(U a,U b){U s=a+b;return s>=mod?s-mod:s;}
U sub(U a,U b){return a>=b?a-b:mod-(b-a);}
int lim,low,a,b,k;
uint64_t lefts,rights,hits;
int minsum(int i,int n){return pref[i+n]-pref[i];}
void left(int next,int remain,int sum,U key,U packed){
    int n=remain+b;
    if(next+n>(int)u.size()||sum+minsum(next,n)>lim)return;
    if(!remain){table.emplace(key,First{sum,u[next-1],packed});mark(key);++lefts;return;}
    for(int i=next;i+n<=(int)u.size()&&sum+minsum(i,n)<=lim;++i)
        left(i+1,remain-1,sum+u[i],add(key,logs[u[i]]),(packed<<8)|u[i]);
}
void query(int sum,U key,int first,U packed){
    ++rights;
    for(int row:{0,1,4}){
        U comp=sub(targets[row],key);
        if(!maybe(comp))continue;
        auto range=table.equal_range(comp);
        for(auto it=range.first;it!=range.second;++it){
            const auto &v=it->second;
            if(v.last>=first||v.sum+sum>lim||v.sum+sum<low)continue;
            ++hits;std::cout<<"MATCH target row "<<row<<" X="<<121*k+v.sum+sum<<" left "<<v.packed<<" right "<<packed<<'\n';
        }
    }
}
void right(int next,int remain,int sum,U key,int first,U packed){
    if(!remain){query(sum,key,first,packed);return;}
    if(next+remain>(int)u.size()||sum+minsum(next,remain)+pref[a]>lim)return;
    for(int i=next;i+remain<=(int)u.size()&&sum+minsum(i,remain)+pref[a]<=lim;++i)
        right(i+1,remain-1,sum+u[i],add(key,logs[u[i]]),first,(packed<<8)|u[i]);
}
int main(int argc,char**argv){
    std::cin>>mod;for(auto&t:targets)std::cin>>t;for(int s=1;s<=240;++s)std::cin>>logs[s];
    assert(std::cin&&mod==4266187969066276661ULL);
    for(auto t:targets)assert(t<mod);
    pref.push_back(0);for(int s=1;s<=240;++s){assert(logs[s]<mod);if(s%11){u.push_back(s);pref.push_back(pref.back()+s);}else assert(logs[s]==0);}
    assert(targets[1]==targets[2]&&targets[1]==targets[3]&&targets[4]==targets[6]);
    int cap=1570;
    k=argc>1?std::stoi(argv[1]):7;
    int lo=argc>2?std::stoi(argv[2]):1,hi=argc>3?std::stoi(argv[3]):240;
    assert(k>=7&&k<=12&&lo>=1&&lo<=hi&&hi<=240&&13*121+pref[13]>cap);
    lim=cap-121*k;low=1301-121*k;a=k/2;b=k-a;
    table.reserve(2000000);left(0,a,0,0,0);
    for(int i=a;i+b<=(int)u.size()&&pref[a]+minsum(i,b)<=lim;++i){
        if(u[i]<lo||u[i]>hi)continue;
        right(i+1,b-1,u[i],logs[u[i]],u[i],u[i]);
    }
    std::cout<<"k="<<k<<" first-right range="<<lo<<".."<<hi<<" lim="<<lim<<" left="<<lefts<<" right="<<rights<<" hits="<<hits<<std::endl;
    return hits?1:0;
}
