// Exact projected-filter variant of the complementary D-lattice scan. C++17.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <algorithm>
#include <unordered_map>
#include <vector>
using namespace std;
using Key = array<uint32_t,7>;
using Mask = array<uint64_t,3>;
struct Hash { size_t operator()(const Key& k) const noexcept {
    uint64_t h=0x9e3779b97f4a7c15ULL;
    for (auto v:k) h ^= uint64_t(v)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);
    return size_t(h);
}};
struct Type { char family; int rank; Key residue; uint32_t projection; };
struct Record { int rank; Mask mask; vector<int> path; };
vector<Type> types;
unordered_map<Key,vector<Record>,Hash> table;
constexpr uint32_t FILTER_BITS=24, FILTER_MASK=(1u<<FILTER_BITS)-1;
vector<uint8_t> filter(1u<<FILTER_BITS,255);
uint64_t mod_value, small_count=0, full_count=0, accepted=0, filter_hits=0, exact_key_hits=0, skipped=0;
uint32_t small_mod=1105920;
vector<vector<uint8_t>> dist;
vector<vector<uint64_t>> ways;
int active_types;
int K,best;
vector<int> path,best_small,best_large;
int best_rsmall=0,best_rlarge=0;
const array<uint32_t,7> projection_weights={1,113,65537,1777,31337,99991,23869};
uint32_t project(const Key& v) {
    uint64_t s=0;
    for (int j=0;j<7;j++) s=(s+uint64_t(v[j])*projection_weights[j])%mod_value;
    return uint32_t(s);
}
uint32_t index_of(uint32_t p) {
    // One deterministic necessary filter; equal projections have equal indices.
    return uint32_t(uint64_t(p)*0x9e3779b1U)&FILTER_MASK;
}
void mark(uint32_t p,int rank) { uint32_t i=index_of(p); if(rank<filter[i])filter[i]=uint8_t(rank); }
bool hit(uint32_t p,int rank) { return rank+filter[index_of(p)]<=K; }
uint32_t add_mod(uint32_t a,uint32_t b) {
    uint64_t x=uint64_t(a)+b; return uint32_t(x>=mod_value ? x-mod_value : x);
}
void exact_path(Key& v,Mask& mask) {
    v={};mask={};
    for (int i:path) {
        for (int j=0;j<7;j++) v[j]=add_mod(v[j],types[i].residue[j]);
        mask[i/64]|=1ULL<<(i%64);
    }
}
bool disjoint(const Mask& a,const Mask& b) {
    for (int i=0;i<3;i++) if (a[i]&b[i]) return false;
    return true;
}
void match(int rank,uint32_t projection) {
    if (!hit(projection,rank)) return;
    ++filter_hits;
    Key v;Mask mask; exact_path(v,mask);
    assert(project(v)==projection);
    auto it=table.find(v);
    if (it==table.end()) return;
    ++exact_key_hits;
    for (const Record& r:it->second) {
        if (r.rank>rank || rank+r.rank>K ||
            (r.rank==rank && !(r.path<path)) || !disjoint(r.mask,mask)) continue;
        ++accepted;
        if (rank+r.rank<best) {
            best=rank+r.rank;best_small=r.path;best_large=path;
            best_rsmall=r.rank;best_rlarge=rank;
        }
    }
}
void close_cycle(vector<uint8_t>& d,uint32_t g,int cost) {
    if(g==0)return;
    uint32_t m=small_mod, h=gcd(m,g), len=m/h;
    for(uint32_t root=0;root<h;++root){
        uint32_t x=root;
        for(uint64_t j=0;j<2ULL*len;++j){
            uint32_t y=x+g; if(y>=m)y-=m;
            int cand=int(d[x])+cost; if(cand<d[y])d[y]=uint8_t(cand);
            x=y;
        }
        assert(x==root);
    }
}
void prepare_dist() {
    assert(mod_value%small_mod==0 && K<254);
    active_types=0; while(active_types<(int)types.size()&&types[active_types].rank<=K)++active_types;
    dist.assign(active_types+1,vector<uint8_t>(small_mod,uint8_t(K+1)));
    auto& d=dist.back();d[0]=0;
    for(int i=0;i<active_types;++i){uint32_t g=types[i].projection%small_mod;close_cycle(d,g?small_mod-g:0,types[i].rank);}
    for(int i=active_types-1;i>=0;--i){dist[i]=dist[i+1];close_cycle(dist[i],types[i].projection%small_mod,types[i].rank);}
    // These local inequalities alone certify the necessary lower bounds.
    for(int i=0;i<=active_types;++i)assert(dist[i][0]==0);
    for(int i=0;i<active_types;++i){uint32_t g=types[i].projection%small_mod;int r=types[i].rank;
        for(uint32_t x=0;x<small_mod;++x){uint32_t y=x+g;if(y>=small_mod)y-=small_mod;
            assert(dist[i][x]<=dist[i+1][x]);assert(int(dist[i][y])<=int(dist[i][x])+r);
            assert(int(d[x])<=int(d[y])+r);
        }
    }
    ways.assign(active_types+1,vector<uint64_t>(K+1,1));
    for(int i=active_types-1;i>=0;--i){int r=types[i].rank;
        for(int b=0;b<=K;++b){ways[i][b]=ways[i+1][b];if(b>=r){uint64_t x=(i==0?ways[i+1][b-r]:ways[i][b-r]);assert(ways[i][b]<=numeric_limits<uint64_t>::max()-x);ways[i][b]+=x;}}
    }
    cerr<<"prepared modular suffix distances m="<<small_mod<<" types="<<active_types<<"\n";
}
void scan(int rank,int start,uint32_t projection,int limit,bool build) {
    if (build) {
        Key v;Mask mask;exact_path(v,mask);
        assert(project(v)==projection);
        table[v].push_back({rank,mask,path});mark(projection,rank);++small_count;
    } else {
        uint32_t g=projection%small_mod,neg=g?small_mod-g:0;
        assert(start<=active_types);
        if(rank+dist[start][neg]>K){skipped+=ways[start][K-rank];return;}
        ++full_count;match(rank,projection);
    }
    for (int i=start;i<(int)types.size();++i) {
        const Type& t=types[i];
        if (rank+t.rank>limit) break;
        path.push_back(i);
        scan(rank+t.rank,i+(i==0),add_mod(projection,t.projection),limit,build);
        path.pop_back();
    }
}
uint64_t expected(int n) {
    vector<uint64_t> dp(n+1);dp[0]=1;
    for (int i=1;i<(int)types.size();++i) {
        int r=types[i].rank;if (r>n) break;
        for (int j=r;j<=n;++j) {
            assert(dp[j]<=numeric_limits<uint64_t>::max()-dp[j-r]);dp[j]+=dp[j-r];
        }
    }
    uint64_t total=0;
    for (int j=0;j<=n;++j) {
        assert(total<=numeric_limits<uint64_t>::max()-dp[j]);total+=dp[j];
        if(j<n){assert(total<=numeric_limits<uint64_t>::max()-dp[j]);total+=dp[j];}
    }
    return total;
}
void print_path(const vector<int>& p) {
    for(int i:p)cout<<' '<<types[i].family<<types[i].rank;
    if(p.empty())cout<<" (empty)";
    cout<<'\n';
}
int main(int argc,char** argv) {
    assert(argc==2||argc==3||argc==5);K=atoi(argv[1]);if(argc>=3)small_mod=uint32_t(strtoul(argv[2],nullptr,10)); int nmod=1,shard=-1; if(argc==5){nmod=atoi(argv[3]);shard=atoi(argv[4]);assert(nmod>=1&&shard>=0&&shard<2*nmod);}assert(K>=1&&K<=149);best=K+1;
    int n;assert(bool(cin>>mod_value>>n));assert(mod_value==4172636160ULL&&n==151&&n<=192);
    for(int i=0;i<n;++i){
        Type t;assert(bool(cin>>t.family>>t.rank));
        for(auto& x:t.residue){uint64_t z;assert(bool(cin>>z));assert(z<mod_value);x=uint32_t(z);}
        assert(t.family=='A'||t.family=='E');assert(!(t.family=='A'&&t.rank==3));
        if(i)assert(types.back().rank<=t.rank);
        t.projection=project(t.residue);types.push_back(t);
    }
    assert(types[0].family=='A'&&types[0].rank==1);
    path.reserve(1+K/2);table.reserve(expected(K/2));
    scan(0,0,0,K/2,true);assert(small_count==expected(K/2));
    prepare_dist();uint64_t universe=0;
    if(shard<0){scan(0,0,0,K,false);universe=expected(K);}
    else {
        assert(types[1].family=='A'&&types[1].rank==2);
        for(int a=0;a<=1;++a)for(int c=0;a+2*c<=K;++c){
            if(a*nmod+c%nmod!=shard)continue;
            path.clear();uint32_t p=0;
            if(a){path.push_back(0);p=types[0].projection;}
            for(int j=0;j<c;++j){path.push_back(1);p=add_mod(p,types[1].projection);}
            universe+=ways[2][K-a-2*c];scan(a+2*c,2,p,K,false);
        }
        path.clear();
    }
    assert(full_count+skipped==universe);assert(ways[0][K]==expected(K));
    cout<<"K="<<K<<" shard="<<shard<<" of "<<2*nmod<<" full_universe="<<expected(K)<<" small="<<small_count<<" total="<<(full_count+skipped)<<" visited="<<full_count<<" skipped="<<skipped<<" projected_hits="<<filter_hits<<" exact_key_hits="<<exact_key_hits<<" disjoint_pairs="<<accepted<<'\n';
    if(accepted){cout<<"minimum_combined_rank="<<best<<" side_ranks="<<best_rsmall<<','<<best_rlarge<<'\n';print_path(best_small);print_path(best_large);}
    else cout<<"No nonempty disjoint equal-residue pair in this scan through combined rank "<<K<<'\n';
}
