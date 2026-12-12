// Exact orbit-compressed multichain DP for Boolean-lattice order polytopes.
// C++17; Boost multiprecision (header only). n<=6 (64 elements).
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <chrono>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=uint64_t;
struct Orbit { U rep; unsigned size; unsigned rank; U maxmask; };
int n,N; U all,lower[64],upper[64];
using Table=array<array<U,256>,8>;
vector<Table> tables;
unordered_map<U,unsigned> id;
vector<Orbit> orbits;
uint64_t nideals=0;
U permute(U x,const Table&t){U y=0;for(int j=0;j<8;j++){y|=t[j][x&255];x>>=8;}return y;}
void handle(U m){
    nideals++;
    if(id.find(m)!=id.end())return;
    unsigned a=orbits.size(), sz=0;
    for(auto&t:tables){U y=permute(m,t);auto [it,fresh]=id.emplace(y,a);if(!fresh&&it->second!=a){cerr<<"orbit collision\n";abort();}sz+=fresh;}
    U mm=0;for(U x=m;x;x&=x-1){int k=__builtin_ctzll(x);if(!(m&upper[k]))mm|=U(1)<<k;}
    orbits.push_back({m,sz,unsigned(__builtin_popcountll(m)),mm});
}
void enumerate(int k,U m){
    if(k==N){handle(m);return;}
    enumerate(k+1,m);
    if((m&lower[k])==lower[k])enumerate(k+1,m|(U(1)<<k));
}
cpp_int choose(int a,int b){if(b<0||b>a)return 0;cpp_int c=1;for(int i=1;i<=b;i++){c*=a+1-i;c/=i;}return c;}
int main(int argc,char**argv){
    n=argc>1?atoi(argv[1]):6;if(n<0||n>6)return 1; N=1<<n;all=N==64?~U(0):(U(1)<<N)-1;
    vector<int> p(n);for(int i=0;i<n;i++)p[i]=i;
    do {Table t{};int map[64]{};for(int x=0;x<N;x++){for(int i=0;i<n;i++)if(x>>i&1)map[x]|=1<<p[i];}
        for(int j=0;j<8;j++)for(int x=1;x<256;x++){int b=__builtin_ctz(x),k=j*8+b;t[j][x]=t[j][x&(x-1)]|(k<N?(U(1)<<map[k]):0);}
        tables.push_back(t);
    }while(next_permutation(p.begin(),p.end()));
    for(int k=0;k<N;k++)for(int i=0;i<n;i++)if(k>>i&1)lower[k]|=U(1)<<(k^(1<<i));else upper[k]|=U(1)<<(k|(1<<i));
    size_t sizes[]={2,3,6,20,168,7581,7828354};id.reserve(sizes[n]);
    enumerate(0,0);
    if(nideals!=id.size()||nideals!=sizes[n]){cerr<<"bad count\n";return 2;}
    cerr<<"ideals "<<nideals<<", orbits "<<orbits.size()<<"\n";
    unsigned M=orbits.size();vector<unsigned> order(M);for(unsigned i=0;i<M;i++)order[i]=i;sort(order.begin(),order.end(),[&](unsigned a,unsigned b){return orbits[a].rank<orbits[b].rank;});
    uint64_t subsets=0;for(auto&o:orbits)subsets+=(U(1)<<__builtin_popcountll(o.maxmask))-1;
    cerr<<"Mobius subsets "<<subsets<<"\n";
    vector<vector<pair<unsigned,int>>> pre(M);vector<int> coeff(M);vector<unsigned> stamp(M,0);
    uint64_t nonzero=0;
    for(unsigned a=0;a<M;a++){
        auto&o=orbits[a];vector<unsigned> touched;
        for(U s=o.maxmask;s;s=(s-1)&o.maxmask){auto it=id.find(o.rep^s);if(it==id.end())abort();unsigned b=it->second;if(stamp[b]!=a+1){stamp[b]=a+1;coeff[b]=0;touched.push_back(b);}coeff[b]+=(__builtin_popcountll(s)&1)?1:-1;}
        for(unsigned b:touched)if(coeff[b])pre[a].emplace_back(b,coeff[b]);nonzero+=pre[a].size();
    }
    cerr<<"Mobius nonzero orbit edges "<<nonzero<<"\n";
    // F_t(I) counts t-term multichains in J(B_n) bounded above by I.
    // F_0(I)=1. F_t=Z F_{t-1}; use Mobius inversion to compute in rank order.
    vector<cpp_int> f(M,1),g(M),L(N+1);L[0]=1;const unsigned full=id.at(all);
    // B_n is graded of rank n; codegree n+2; h* degree N-n-1.
    const int d=N-n-1;
    for(int t=1;t<=N;t++){
        for(unsigned a:order){g[a]=f[a];for(auto [b,c]:pre[a])g[a]+=g[b]*c;if(g[a]<0)abort();}
        f.swap(g);L[t]=f[full];cerr<<"t="<<t<<" L="<<L[t]<<"\n";
    }
    vector<cpp_int> h(N+1);for(int k=0;k<=N;k++)for(int j=0;j<=k;j++){cpp_int z=choose(N+1,k-j)*L[j];if((k-j)&1)h[k]-=z;else h[k]+=z;}
    for(int k=d+1;k<=N;k++)if(h[k]!=0)abort();if(h[d]!=1)abort();for(int k=0;k<=d;k++)if(h[k]!=h[d-k]||h[k]<0)abort();
    cout<<"[";for(int k=0;k<=d;k++)cout<<(k?", ":"")<<h[k];cout<<"]\n";
}
