#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;
U mod, logs[241];std::array<U,8> targets;std::vector<int> u;
struct Half{int sum,edge;U packed;};
std::unordered_multimap<U,Half> table;
constexpr unsigned BB=27;constexpr U BM=(1ULL<<BB)-1;
std::vector<U> bloom(1ULL<<(BB-6));
U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
void mark(U key){U h=hash(key),i=h&BM,j=(h>>32)&BM;bloom[i>>6]|=1ULL<<(i&63);bloom[j>>6]|=1ULL<<(j&63);}
bool maybe(U key){U h=hash(key),i=h&BM,j=(h>>32)&BM;return (bloom[i>>6]>>(i&63)&1)&&(bloom[j>>6]>>(j&63)&1);}
U add(U a,U b){U s=a+b;return s>=mod?s-mod:s;}
U sub(U a,U b){return a>=b?a-b:mod-(b-a);}
uint64_t stored,queried,hits;bool reverse_store;int mid;
void insert(U key,int sum,int first,int last,U packed){table.emplace(key,Half{sum,reverse_store?first:last,packed});mark(key);++stored;}
void query(U key,int sum,int first,int last,U packed){
    ++queried;
    for(int row:{0,1,4}){
        U comp=sub(targets[row],key);if(!maybe(comp))continue;
        auto range=table.equal_range(comp);
        for(auto it=range.first;it!=range.second;++it){auto &v=it->second;
            if((reverse_store?last>=v.edge:v.edge>=first)||sum+v.sum+8*121<1571)continue;
            ++hits;std::cout<<"MATCH row="<<row<<" X="<<sum+v.sum+8*121<<" stored="<<v.packed<<" queried="<<packed<<'\n';
        }
    }
}
void rec(int next,int end,int remain,int sum,U key,int first,int last,U packed,bool store){
    if(!remain){if(store)insert(key,sum,first,last,packed);else query(key,sum,first,last,packed);return;}
    for(int i=next;i+remain<=end;++i){
        int s=u[i];rec(i+1,end,remain-1,sum+s,add(key,logs[s]),first?first:s,s,(packed<<8)|s,store);
    }
}
int main(int argc,char**argv){
    std::cin>>mod;for(auto&t:targets)std::cin>>t;for(int s=1;s<=240;++s)std::cin>>logs[s];
    assert(std::cin&&mod==4266187969066276661ULL);
    for(int s=1;s<=240;++s){assert(logs[s]<mod);if(s%11)u.push_back(s);else assert(logs[s]==0);}
    assert(targets[1]==targets[2]&&targets[1]==targets[3]&&targets[4]==targets[6]);
    reverse_store=argc>1&&std::stoi(argv[1]);mid=u.size()/2;int n=u.size();
    table.reserve(6000000);
    if(!reverse_store){
        rec(0,mid,4,0,0,0,0,0,true);
        for(int i=4;i<mid&&i+4<=n;++i){int s=u[i];rec(i+1,n,3,s,logs[s],s,s,s,false);}
    }else{
        rec(mid,n,4,0,0,0,0,0,true);
        rec(0,n-4,4,0,0,0,0,0,false);
    }
    std::cout<<"side="<<reverse_store<<" mid="<<mid<<" stored="<<stored<<" queried="<<queried<<" hits="<<hits<<std::endl;
    return hits?1:0;
}
