#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <chrono>
#include <omp.h>
using u32=uint32_t;using u64=uint64_t;
std::vector<uint16_t> spf;
u32 pow2(u32 e,u32 p){u64 a=2,r=1;while(e){if(e&1)r=r*a%p;a=a*a%p;e>>=1;}return r;}
u32 small_order(u32 p,u32 w){
    u32 order=p-1, guaranteed=1, rem=p-1;
    std::vector<std::pair<u32,u32>> fac;
    while(rem>1){u32 q=(rem%2==0?2:spf[rem/2]);if(!q)q=rem;u32 power=1;do{rem/=q;power*=q;}while(rem%q==0);fac.emplace_back(q,power);}
    std::sort(fac.begin(),fac.end(),[](auto a,auto b){return a.second>b.second;});
    for(auto [q,power]:fac){while(power>1&&pow2(order/q,p)==1){order/=q;power/=q;}guaranteed*=power;if(guaranteed>w)return 0;}
    assert(order==guaranteed);return order;
}
struct Result{int n=0,active=0,edges=0,cyclic=0;u32 low=0,high=0;std::vector<u32> primes,orders;};
Result check(const std::vector<u32>&p,size_t l,size_t r,int n){
    Result out;out.n=n;out.low=p[l];out.high=p[r-1];u32 w=out.high-out.low;
    for(size_t i=l;i<r;i++){u32 d=small_order(p[i],w);if(d){out.primes.push_back(p[i]);out.orders.push_back(d);}}
    int k=out.active=out.primes.size();std::vector<std::vector<int>> adj(k);std::vector<int> indeg(k);
    for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(i!=j&&(out.primes[i]-1)%out.orders[j]==0){adj[i].push_back(j);++indeg[j];++out.edges;}
    std::vector<int> stack;for(int i=0;i<k;i++)if(!indeg[i])stack.push_back(i);int peeled=0;
    while(!stack.empty()){int i=stack.back();stack.pop_back();++peeled;for(int j:adj[i])if(!--indeg[j])stack.push_back(j);}
    out.cyclic=k-peeled;return out;
}
int main(int argc,char**argv){
    u64 input=argc>1?std::strtoull(argv[1],nullptr,10):100000000;int start=argc>2?atoi(argv[2]):3;
    if(input<5||input>UINT32_MAX-1||start<3)return 2;u32 lim=input;
    auto t=std::chrono::steady_clock::now();spf.resize((size_t)lim/2+1);
    for(u32 p=3;(u64)p*p<=lim;p+=2)if(!spf[p/2])for(u64 q=(u64)p*p;q<=lim;q+=2*p)if(!spf[q/2])spf[q/2]=p;
    std::vector<u32> p{2};for(u64 q=3;q<=lim;q+=2)if(!spf[q/2])p.push_back(q);
    int last=1;while((u64)(last+1)*(last+2)/2-1<=p.size())++last;
    std::cerr<<"sieved "<<p.size()<<" primes; complete through block "<<last<<"\n";
    long long act=0,edges=0,cycles=0;int maxact=0;
    #pragma omp parallel for schedule(dynamic,8) reduction(+:act,edges,cycles) reduction(max:maxact)
    for(int n=start;n<=last;n++){size_t l=(u64)(n-1)*n/2-1,r=l+n;auto out=check(p,l,r,n);act+=out.active;edges+=out.edges;maxact=std::max(maxact,out.active);cycles+=out.cyclic>0;if(out.cyclic){
        #pragma omp critical
        {std::cout<<"CYCLE n="<<n<<" low="<<out.low<<" high="<<out.high<<" k="<<out.active<<" peeled remainder="<<out.cyclic<<"\n";for(int i=0;i<out.active;i++)std::cout<<out.primes[i]<<":"<<out.orders[i]<<" ";std::cout<<"\n"<<std::flush;}
    }}
    std::cout<<"SUMMARY start="<<start<<" last="<<last<<" active="<<act<<" edges="<<edges<<" cycle_blocks="<<cycles<<" max_active="<<maxact<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";
    return cycles?1:0;
}
