#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;
U mod, logs[241];
std::array<U,8> targets;
struct First {int sum,last,upper; U packed;};
std::unordered_multimap<U,First> table;
U add(U a,U b){U s=a+b;return s>=mod?s-mod:s;}
U sub(U a,U b){return a>=b?a-b:mod-(b-a);}
int lim,a,b;
uint64_t lefts,rights,hits;
void left(int next,int remain,int sum,U key,U packed,int upper){
    int n=remain+b;
    if(next+n-1>240 || sum+n*next+n*(n-1)/2>lim)return;
    if(!remain){table.emplace(key,First{sum,next-1,upper,packed});++lefts;return;}
    for(int s=next;s<=240-n+1 && sum+n*s+n*(n-1)/2<=lim;++s)
        left(s+1,remain-1,sum+s,add(key,logs[s]),(packed<<8)|s,upper+(s%11!=0));
}
void right(int next,int remain,int sum,U key,int first,U packed,int upper){
    if(next+remain-1>240 || sum+remain*next+remain*(remain-1)/2+a*(a+1)/2>lim)return;
    if(!remain){
        ++rights;
        for(int row:{0,1,4}){
            auto range=table.equal_range(sub(targets[row],key));
            for(auto it=range.first;it!=range.second;++it){
                const auto &v=it->second;
                if(v.last>=first || v.sum+sum>lim || v.upper+upper<7)continue;
                ++hits;std::cout<<"MATCH target row "<<row<<" sum "<<v.sum+sum<<" left "<<v.packed<<" right "<<packed<<'\n';
            }
        }
        return;
    }
    for(int s=next;s<=240-remain+1 && sum+remain*s+remain*(remain-1)/2+a*(a+1)/2<=lim;++s)
        right(s+1,remain-1,sum+s,add(key,logs[s]),first?first:s,(packed<<8)|s,upper+(s%11!=0));
}
int main(int argc,char**argv){
    std::cin>>mod;for(auto &t:targets)std::cin>>t;for(int s=1;s<=240;++s)std::cin>>logs[s];
    assert(std::cin && mod==4266187969066276661ULL);
    for(auto t:targets)assert(t<mod);for(int s=1;s<=240;++s)assert(logs[s]<mod);
    assert(targets[1]==targets[2]&&targets[1]==targets[3]&&targets[4]==targets[6]);
    int cap=argc>1?std::stoi(argv[1]):1300;
    int begin=argc>2?std::stoi(argv[2]):7,end=argc>3?std::stoi(argv[3]):10;
    assert(cap==1300 && begin>=7 && end<=10 && begin<=end);
    assert(11*121+11*12/2>cap);
    bool ok=true;
    for(int k=begin;k<=end;++k){
        lim=cap-121*k;a=k/2;b=k-a;lefts=rights=hits=0;
        table.clear();left(1,a,0,0,0,0);right(a+1,b,0,0,0,0,0);
        std::cout<<"k="<<k<<" lim="<<lim<<" left="<<lefts<<" right="<<rights<<" hits="<<hits<<std::endl;
        ok &= hits==0;
    }
    return ok?0:1;
}
