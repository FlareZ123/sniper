#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using U=uint64_t;using W=__uint128_t;
std::vector<uint32_t> base;
std::vector<uint32_t> base_primes(U hi){
    U r=std::sqrt((long double)hi);while(W(r+1)*(r+1)<=hi)++r;while(W(r)*r>hi)--r;
    std::vector<bool> comp(r+1);std::vector<uint32_t> p;
    for(U q=2;q<=r;++q)if(!comp[q]){p.push_back(q);if(q*q<=r)for(U j=q*q;j<=r;j+=q)comp[j]=true;}return p;
}
void append_primes(U a,U b,std::vector<U>&p){
    assert(a&1);std::vector<bool> comp((b-a)/2+1);
    for(U q:base)if(q!=2){if(q*q>b)break;U j=std::max<U>(q*q,((a+q-1)/q)*q);if(!(j&1))j+=q;for(;j<=b;j+=2*q)comp[(j-a)/2]=true;}
    for(size_t i=0;i<comp.size();++i)if(!comp[i])p.push_back(a+2*i);
}
// Modular powers use exact 128-bit products and remainders.
U pow2(U e,U p){U a=2,r=1;while(e){if(e&1)r=W(r)*a%p;a=W(a)*a%p;e>>=1;}return r;}
struct Factors{U rem;std::array<U,16> prime{},power{};int k=0;
    void add(U q){if(rem%q)return;U z=1;do{rem/=q;z*=q;}while(rem%q==0);assert(k<16);prime[k]=q;power[k++]=z;}
    U small_order(U p,U w)const{U d=p-1,g=1;std::array<int,16> idx{};for(int i=0;i<k;++i)idx[i]=i;std::sort(idx.begin(),idx.begin()+k,[&](int i,int j){return power[i]>power[j];});
        for(int t=0;t<k;++t){int i=idx[t];U q=prime[i],z=power[i];while(z>1&&pow2(d/q,p)==1){d/=q;z/=q;}g*=z;if(g>w)return 0;}assert(g==d);return d;}
};
struct Result{int active=0,arcs=0,cyclic=0;std::vector<U> p,h;};
Result check(const U* p,int n){
    U a=p[0],b=p[n-1],w=b-a;std::vector<int> index(w/2+1,-1);std::vector<Factors> f(n);
    for(int i=0;i<n;++i){index[(p[i]-a)/2]=i;f[i].rem=p[i]-1;f[i].add(2);}
    for(U q:base){if(q==2)continue;if(q*q>b-1)break;U j=1+((a-1+q-1)/q)*q;if(!(j&1))j+=q;for(;j<=b;j+=2*q){int i=index[(j-a)/2];if(i>=0)f[i].add(q);}}
    Result r;
    for(int i=0;i<n;++i){if(f[i].rem>1)f[i].add(f[i].rem);assert(f[i].rem==1);U d=f[i].small_order(p[i],w);if(d){U h=(d&1)?2*d:d;if(h<=w){r.p.push_back(p[i]);r.h.push_back(h);}}}
    int k=r.active=r.p.size();std::vector<std::vector<int>> adj(k);std::vector<int> indeg(k),stack;
    for(int i=0;i<k;++i)for(int j=0;j<k;++j)if(i!=j&&(r.p[i]-1)%r.h[j]==0){adj[i].push_back(j);++indeg[j];++r.arcs;}
    for(int i=0;i<k;++i)if(!indeg[i])stack.push_back(i);int peeled=0;while(!stack.empty()){int i=stack.back();stack.pop_back();++peeled;for(int j:adj[i])if(!--indeg[j])stack.push_back(j);}r.cyclic=k-peeled;return r;
}
int main(int argc,char**argv){
    if(argc!=4){std::cerr<<"usage: stream64 next_block last_complete_prime upper_limit\n";return 2;}int start=atoi(argv[1]);U prev=strtoull(argv[2],nullptr,10),hi=strtoull(argv[3],nullptr,10);
    if(start<3||!(prev&1)||prev>=hi||hi>1000000000000ULL)return 2; // bounded arithmetic and memory domain
    base=base_primes(hi);constexpr U step=50000000;std::vector<U> p;p.reserve(5000000);
    U totalp=0,lastp=prev;long long act=0,arcs=0,cycles=0;int maxact=0,n=start;
    for(U a=prev+2;a<=hi;a+=step){U b=std::min<U>(hi,a+step-1);size_t old=p.size();append_primes(a,b,p);totalp+=p.size()-old;
        size_t pos=0;std::vector<size_t> starts;int first=n;
        while(pos+size_t(n)<=p.size()){starts.push_back(pos);pos+=n++;}
        #pragma omp parallel for schedule(dynamic,4) reduction(+:act,arcs,cycles) reduction(max:maxact)
        for(int k=0;k<int(starts.size());++k){int block=first+k;size_t l=starts[k];auto r=check(p.data()+l,block);act+=r.active;arcs+=r.arcs;cycles+=r.cyclic>0;maxact=std::max(maxact,r.active);
            if(r.cyclic){
            #pragma omp critical
            {std::cout<<"CYCLE n="<<block<<" low="<<p[l]<<" high="<<p[l+block-1]<<"\n";for(int j=0;j<r.active;++j)std::cout<<r.p[j]<<":"<<r.h[j]<<" ";std::cout<<"\n"<<std::flush;}}}
        if(pos){lastp=p[pos-1];p.erase(p.begin(),p.begin()+pos);} // preserve incomplete block across segment boundaries
    }
    std::cout<<"SUMMARY start="<<start<<" last="<<n-1<<" previous_prime="<<prev<<" last_test_prime="<<lastp<<" primes_seen="<<totalp<<" tail="<<p.size()<<" active="<<act<<" arcs="<<arcs<<" cycle_blocks="<<cycles<<" max_active="<<maxact<<"\n";return cycles?1:0;
}
