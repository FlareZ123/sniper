#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using U=uint32_t; using V=uint64_t;
constexpr U anchor=1000000000, lo=999000001;
constexpr V anchor_pi=50847534;
std::vector<U> base;
std::vector<U> base_primes(U hi){
    U r=std::sqrt((long double)hi); while(V(r+1)*(r+1)<=hi)++r;while(V(r)*r>hi)--r;
    std::vector<bool> comp(r+1);std::vector<U> p;
    for(U q=2;q<=r;++q)if(!comp[q]){p.push_back(q);if(V(q)*q<=r)for(U j=q*q;j<=r;j+=q)comp[j]=true;}
    return p;
}
std::vector<U> segmented_primes(U hi){
    std::vector<U> p;constexpr V step=4000000;
    for(V a=lo;a<=hi;a+=step){V b=std::min<V>(hi,a+step-1);std::vector<bool> comp((b-a)/2+1);
        for(U q:base)if(q!=2){V j=std::max<V>(V(q)*q,((a+q-1)/q)*q);if(!(j&1))j+=q;for(;j<=b;j+=2*V(q))comp[(j-a)/2]=true;}
        for(size_t i=0;i<comp.size();++i)if(!comp[i])p.push_back(U(a+2*i));
    }return p;
}
U pow2(U e,U p){V a=2,r=1;while(e){if(e&1)r=r*a%p;a=a*a%p;e>>=1;}return U(r);}
struct Factors{U rem;std::array<U,12> prime{},power{};int k=0;
    void add(U q){if(rem%q)return;U z=1;do{rem/=q;z*=q;}while(rem%q==0);assert(k<12);prime[k]=q;power[k++]=z;}
    U small_order(U p,U w)const{U d=p-1,g=1;std::array<int,12> idx{};for(int i=0;i<k;++i)idx[i]=i;std::sort(idx.begin(),idx.begin()+k,[&](int i,int j){return power[i]>power[j];});
        for(int t=0;t<k;++t){int i=idx[t];U q=prime[i], z=power[i];while(z>1&&pow2(d/q,p)==1){d/=q;z/=q;}g*=z;if(g>w)return 0;}assert(g==d);return d;
    }
};
struct Result{int active=0,arcs=0,cyclic=0;std::vector<U> p,h;};
Result check(const U* p,int n){
    U a=p[0],b=p[n-1],w=b-a;std::vector<int> index(w/2+1,-1);std::vector<Factors> f(n);
    for(int i=0;i<n;++i){index[(p[i]-a)/2]=i;f[i].rem=p[i]-1;f[i].add(2);}
    // Factor p-1 by visiting only odd primes p in each residue class 1 mod q.
    for(U q:base){if(q==2)continue;if(V(q)*q>b-1)break;V j=1+((V(a)-1+q-1)/q)*q;if(!(j&1))j+=q;for(;j<=b;j+=2*V(q)){int i=index[(j-a)/2];if(i>=0)f[i].add(q);}}
    Result r;
    for(int i=0;i<n;++i){if(f[i].rem>1)f[i].add(f[i].rem);assert(f[i].rem==1);U d=f[i].small_order(p[i],w);if(d){V h=(d&1)?2*V(d):d;if(h<=w){r.p.push_back(p[i]);r.h.push_back(U(h));}}}
    int k=r.active=r.p.size();std::vector<std::vector<int>> adj(k);std::vector<int> indeg(k),stack;
    for(int i=0;i<k;++i)for(int j=0;j<k;++j)if(i!=j&&(r.p[i]-1)%r.h[j]==0){adj[i].push_back(j);++indeg[j];++r.arcs;}
    for(int i=0;i<k;++i)if(!indeg[i])stack.push_back(i);int peeled=0;while(!stack.empty()){int i=stack.back();stack.pop_back();++peeled;for(int j:adj[i])if(!--indeg[j])stack.push_back(j);}r.cyclic=k-peeled;return r;
}
int main(int argc,char**argv){
    V input=argc>1?std::strtoull(argv[1],nullptr,10):1100000000ULL;if(input<anchor||input>std::numeric_limits<U>::max()-1)return 2;U hi=input;
    base=base_primes(hi);auto p=segmented_primes(hi);
    V offset=anchor_pi-(std::upper_bound(p.begin(),p.end(),anchor)-p.begin());
    constexpr int start=10084;int last=start-1;while(V(last+1)*(last+2)/2-1<=offset+p.size())++last;
    V first_index=V(start)*(start-1)/2;assert(first_index>offset);
    if(last<start){std::cout<<"No complete new block\n";return 0;}
    std::cerr<<"anchor_pi="<<anchor_pi<<" offset="<<offset<<" segment_primes="<<p.size()<<" first_test_prime="<<p[first_index-offset-1]<<" last="<<last<<" last_test_prime="<<p[V(last)*(last+1)/2-2-offset]<<"\n";
    long long act=0,arcs=0,cycles=0;int maxact=0;
    #pragma omp parallel for schedule(dynamic,4) reduction(+:act,arcs,cycles) reduction(max:maxact)
    for(int n=start;n<=last;++n){V l=V(n)*(n-1)/2-1-offset;auto r=check(p.data()+l,n);act+=r.active;arcs+=r.arcs;cycles+=r.cyclic>0;maxact=std::max(maxact,r.active);if(r.cyclic){
        #pragma omp critical
        {std::cout<<"CYCLE n="<<n<<" low="<<p[l]<<" high="<<p[l+n-1]<<"\n";for(int j=0;j<r.active;++j)std::cout<<r.p[j]<<":"<<r.h[j]<<" ";std::cout<<"\n";}}}
    std::cout<<"SUMMARY start="<<start<<" last="<<last<<" active="<<act<<" arcs="<<arcs<<" cycle_blocks="<<cycles<<" max_active="<<maxact<<"\n";return cycles?1:0;
}
