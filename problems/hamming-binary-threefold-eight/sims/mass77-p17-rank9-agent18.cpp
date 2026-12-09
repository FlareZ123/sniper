// Rank-nine, weight-17, zero-constant ternary triple-annihilator shell.
// Derived from Agent35's complete canonical column search; no spectral pruning.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t; using U=uint64_t;
struct Basis {
    array<array<uint8_t,17>,17> a{}; Mask piv=0;
    bool add(Mask m) {
        array<uint8_t,17>x{};
        for(int i=0;i<17;i++)x[i]=(m>>i&1)?2:1;
        for(int i=0;i<17;i++)if(x[i]) {
            if(piv>>i&1) {
                int v=x[i];for(int j=i;j<17;j++)x[j]=(x[j]+(3-v)*a[i][j])%3;
            } else {
                if(x[i]==2)for(int j=i;j<17;j++)x[j]=(2*x[j])%3;
                a[i]=x;piv|=1u<<i;return true;
            }
        }
        return false;
    }
};
using Blocks=vector<pair<int,int>>;
bool canonical(Mask c,Blocks const& b){for(auto [l,r]:b){Mask x=(c>>l)&((1u<<(r-l))-1);int k=popcount(x);if(x!=(((1u<<k)-1)<<(r-l-k)))return false;}return true;}
Blocks split(Mask c,Blocks const& b){Blocks v;for(auto[l,r]:b){int t=r-popcount((c>>l)&((1u<<(r-l))-1));if(t>l)v.push_back({l,t});if(r>t)v.push_back({t,r});}return v;}
int res(Mask x){return ((17-2*popcount(x))%3+3)%3;}
struct Search {
    int h,shard=0,shards=1,second_n=-1,second_overlap=-1;array<Mask,9> cols{};array<U,10> nodes{};
    vector<Mask> valid[2];vector<uint8_t> good;
    vector<vector<int>> solutions;
    void dfs(int k,int lower,vector<Mask> const& c0,vector<Mask> const& c1,Blocks const& b,Basis const& basis,Mask parity,array<unsigned,17> const& rp) {
        nodes[k]++;
        if(k==9) {
            assert(res(parity)==0);
            if(b.size()!=17)return;
            array<bool,512> seen{};vector<int> rows;
            for(int i=0;i<17;i++) {
                int x=0;for(int j=0;j<9;j++)x|=((cols[j]>>i)&1)<<j;
                if(seen[x]||seen[x^511])return;
                seen[x]=true;rows.push_back(x);
            }
            solutions.push_back(rows);return;
        }
        int n1=max(h-k,0),n0=9-k-n1,t=(k<h);
        if(c0.size()<size_t(n0)||c1.size()<size_t(n1))return;
        for(auto[l,r]:b)if(r-l>(1<<(9-k)))return;
        auto const& cand=t?c1:c0;
        for(Mask c:cand) {
            int n=popcount(c);if(k==0&&n%shards!=shard)continue;if(k==1&&second_n>=0&&(n!=second_n||popcount(c&cols[0])!=second_overlap))continue;if(n<lower||!canonical(c,b))continue;
            Basis d=basis;if(!d.add(c))continue;
            if(k==8&&res(parity^c)!=0)continue;
            array<unsigned,17> next{};
            for(int i=0;i<17;i++)next[i]=(rp[i]<<1)|((c>>i)&1);
            if(k>=4){array<uint8_t,512> counts{};int mx=1<<(8-k);unsigned flip=(1u<<(k+1))-1;bool ok=true;for(unsigned x:next){unsigned y=min(x,x^flip);if(++counts[y]>mx){ok=false;break;}}if(!ok)continue;}
            cols[k]=c;auto nextb=split(c,b);vector<Mask> a[2];
            for(int u=0;u<2;u++) {
                if((u?n1:n0)-(u==t)==0)continue;
                auto const& prev=u?c1:c0;a[u].reserve(prev.size());
                for(Mask v:prev) {
                    if(v==c||(u==t&&popcount(v)<n))continue;
                    bool ok=true;for(int i=0;i<k;i++)if(!good[v^c^cols[i]]){ok=false;break;}
                    if(ok)a[u].push_back(v);
                }
            }
            int nl=(k+1<9&&((k+1<h)==bool(t)))?n:0;
            dfs(k+1,nl,a[0],a[1],nextb,d,parity^c,next);
        }
    }
    void run() {
        good.resize(1u<<17);
        for(Mask x=0;x<(1u<<17);x++){int r=res(x);if(r<2)valid[r].push_back(x);good[x]=(r==0);}
        for(auto&v:valid)sort(v.begin(),v.end(),[](Mask a,Mask b){int x=popcount(a),y=popcount(b);return x==y?a<b:x<y;});
        dfs(0,0,valid[0],valid[1],{{0,17}},Basis{},0,{});
        cout<<"h="<<h<<" accepted="<<solutions.size()<<" nodes";for(U n:nodes)cout<<' '<<n;cout<<'\n';
    }
};
int main(int argc,char**argv){Search s{stoi(argv[1])};if(argc>=4){s.shard=stoi(argv[2]);s.shards=stoi(argv[3]);}if(argc>=6){s.second_n=stoi(argv[4]);s.second_overlap=stoi(argv[5]);}s.run();for(auto& r:s.solutions){cout<<"W";for(int x:r)cout<<' '<<x;cout<<'\n';}}
