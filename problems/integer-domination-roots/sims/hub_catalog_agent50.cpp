// Self-contained complete connected-graph ratio catalog, n <= 8.
// g++ -O3 -std=c++17 hub_catalog_agent50.cpp -o catalog
// ./catalog m max_branch_order single_mark(0/1) > catalog.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;using I=int64_t;
using Ratio=pair<I,I>;
struct Hash { size_t operator()(const Ratio &r) const {
    return uint64_t(r.first)*0x9e3779b97f4a7c15ULL ^ uint64_t(r.second);
}};
int m,limit;bool single;unordered_map<Ratio,int,Hash> catalog;
uint64_t graph_count=0,zeroD=0,zeroT=0,negative=0;
Mask extend(int n,Mask g,Mask R){
    Mask h=0;int k=0,l=0;
    for(int i=0;i<n;++i){
        for(int j=i+1;j<n;++j,++k,++l)if(g>>k&1u)h|=1u<<l;
        if(R>>i&1u)h|=1u<<l;++l;
    }
    return h;
}
vector<Mask> next_reps(int n,const vector<Mask>&prev){
    int e=n*(n-1)/2;
    vector<uint8_t> seen(size_t(1)<<e,0);vector<Mask> out;
    vector<pair<int,int>> pairs;int index[8][8]{};
    for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){index[i][j]=index[j][i]=pairs.size();pairs.push_back({i,j});}
    vector<int> p(n);iota(p.begin(),p.end(),0);
    vector<vector<Mask>> permutations;
    do{vector<Mask> a;for(auto [i,j]:pairs)a.push_back(1u<<index[p[i]][p[j]]);permutations.push_back(move(a));}while(next_permutation(p.begin(),p.end()));
    for(Mask g:prev)for(Mask R=1;R<(1u<<(n-1));++R){
        Mask h=extend(n-1,g,R);if(seen[h])continue;
        out.push_back(h);vector<int> on;for(int k=0;k<e;++k)if(h>>k&1u)on.push_back(k);
        for(auto &a:permutations){Mask u=0;for(int k:on)u|=a[k];seen[u]=1;}
    }
    return out;
}
void eval(int n,Mask g){
    ++graph_count;int F=(1<<n)-1,k=0;array<int,8> nb{};array<int,256> dom{};array<I,256> w{};array<I,9> powers{};
    for(int i=0;i<n;++i)nb[i]=1<<i;
    for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if(g>>k&1u){nb[i]|=1<<j;nb[j]|=1<<i;}
    powers[0]=1;for(int i=1;i<=n;++i)powers[i]=-m*powers[i-1];w[F]=1;
    for(int S=1;S<=F;++S){dom[S]=dom[S&(S-1)]|nb[__builtin_ctz(unsigned(S))];w[F^dom[S]]+=powers[__builtin_popcount(unsigned(S))];}
    I D=w[0];if(!D){++zeroD;return;}
    // T(H,R)=sum_{missing subset R} w[missing].
    for(int i=0;i<n;++i)for(int S=0;S<=F;++S)if(S>>i&1)w[S]+=w[S^(1<<i)];
    for(int R=1;R<=F;++R){if(single&&(R&(R-1)))continue;I T=w[R];if(!T){++zeroT;continue;}
        I h=gcd(D,T),a=D/h,b=T/h;if(b<0){a=-a;b=-b;}if(a<0)++negative;if(a==b)continue;
        Ratio r{a,b};auto it=catalog.find(r);if(it==catalog.end()||n<it->second)catalog[r]=n;
    }
}
int main(int argc,char**argv){
    assert(argc==4);m=stoi(argv[1]);limit=stoi(argv[2]);single=stoi(argv[3]);assert(m>=2&&m<=8&&limit>=1&&limit<=8);
    vector<Mask> reps{0};eval(1,0);cerr<<"connected reps 1 1\n";
    for(int n=2;n<=min(7,limit);++n){reps=next_reps(n,reps);cerr<<"connected reps "<<n<<" "<<reps.size()<<"\n";for(Mask g:reps)eval(n,g);}
    if(limit==8){for(Mask g:reps)for(Mask R=1;R<128;++R)eval(8,extend(7,g,R));}
    vector<pair<Ratio,int>> rows(catalog.begin(),catalog.end());sort(rows.begin(),rows.end());for(auto [r,n]:rows)cout<<r.first<<" "<<r.second<<" "<<n<<"\n";
    cerr<<"graphs "<<graph_count<<" ratios "<<rows.size()<<" Dzero "<<zeroD<<" Tzero "<<zeroT<<" negative "<<negative<<"\n";
    assert(zeroD==0); // checked for the advertised m=6,8 catalogs
    assert(zeroT==0 && negative==0); // required for these particular certificates
}
