// Exact multichain counts of J(B_n), n <= 6, by the ideal-lattice zeta transform.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <string>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=uint64_t;
struct Edge{uint32_t dst,src;};
static U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Big{array<U,7> a{};};
template<int L> inline void add(Big& a,const Big& b){
    unsigned __int128 c=0;
    for(int k=0;k<L;k++){c=(unsigned __int128)a.a[k]+b.a[k]+(c>>64);a.a[k]=(U)c;}
    assert((c>>64)==0);
}
cpp_int as_int(const Big& b){cpp_int x=0;for(int k=6;k>=0;k--){x<<=64;x+=b.a[k];}return x;}
template<int L> void zeta(vector<Big>& dp, const vector<vector<Edge>>& edges){
    for(const auto& v:edges){
        #pragma omp parallel for schedule(static) if(v.size()>100000)
        for(size_t k=0;k<v.size();k++){auto e=v[k];add<L>(dp[e.dst],dp[e.src]);}
    }
}
int main(int argc,char**argv){
    int n=argc>1?atoi(argv[1]):6;assert(0<=n&&n<=6);
    int d=1<<n, max_t=argc>2?atoi(argv[2]):(d-n-1)/2+1;assert(1<=max_t&&max_t<=d+1);
    vector<U> ideals={0};
    for(int i=0;i<d;i++){
        U pre=0;for(int j=0;j<n;j++)if(i>>j&1)pre|=1ULL<<(i^(1<<j));
        size_t m=ideals.size();
        for(size_t j=0;j<m;j++)if((ideals[j]&pre)==pre)ideals.push_back(ideals[j]|(1ULL<<i));
    }
    assert(is_sorted(ideals.begin(),ideals.end()));
    const uint32_t N=ideals.size();assert(N== (uint32_t)ideals.size());
    static const uint32_t dedekind[]={2,3,6,20,168,7581,7828354};
    assert(N==dedekind[n]);
    cerr<<"n="<<n<<" ideals="<<N<<"\n";
    size_t S=1;while(S<2ULL*N)S*=2;
    vector<U> keys(S);vector<uint32_t> vals(S);
    for(uint32_t i=0;i<N;i++){U x=ideals[i];size_t h=mix(x)&(S-1);while(vals[h])h=(h+1)&(S-1);keys[h]=x;vals[h]=i+1;}
    auto index=[&](U x){size_t h=mix(x)&(S-1);while(vals[h]&&keys[h]!=x)h=(h+1)&(S-1);assert(vals[h]);return vals[h]-1;};
    vector<U> has(n);for(int j=0;j<n;j++)for(int i=0;i<d;i++)if(i>>j&1)has[j]|=1ULL<<i;
    vector<vector<Edge>> edges(d);
    size_t num_edges=0;
    for(uint32_t dst=0;dst<N;dst++){
        U x=ideals[dst],blocked=0;
        for(int j=0;j<n;j++)blocked|=(x&has[j])>>(1<<j);
        U top=x&~blocked;
        while(top){int i=__builtin_ctzll(top);top&=top-1;edges[i].push_back({dst,index(x^(1ULL<<i))});num_edges++;}
    }
    cerr<<"cover edges="<<num_edges<<"\n";
    vector<U>().swap(ideals);vector<U>().swap(keys);vector<uint32_t>().swap(vals);
    vector<Big> dp(N);
    for(auto& x:dp)x.a[0]=1;
    cout<<"0 1\n1 "<<N<<endl;
    for(int t=2;t<=max_t+1;t++){
        // Values are <= (t+1)^d. Choose safe limb count by integer bound.
        cpp_int cap=1;for(int j=0;j<d;j++)cap*=t+1;
        int L=(boost::multiprecision::msb(cap)+64)/64;assert(L<=7);
        switch(L){case 1:zeta<1>(dp,edges);break;case 2:zeta<2>(dp,edges);break;case 3:zeta<3>(dp,edges);break;case 4:zeta<4>(dp,edges);break;case 5:zeta<5>(dp,edges);break;case 6:zeta<6>(dp,edges);break;case 7:zeta<7>(dp,edges);break;default:abort();}
        // dp[I] now counts weak chains of t ideals ending at I. Its value
        // at the full ideal counts all weak chains of length t-1.
        if(t==2)assert(as_int(dp.back())==N);
        else cout<<t-1<<" "<<as_int(dp.back())<<endl;
    }
}
