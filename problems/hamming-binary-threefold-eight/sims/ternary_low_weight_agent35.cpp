// Exact enumeration; C++20. No time limits or randomized steps.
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
    array<array<uint8_t,16>,16> a{}; Mask piv=0;
    bool add(Mask m,int n) {
        array<uint8_t,16>x{};
        for(int i=0;i<n;i++)x[i]=(m>>i&1)?2:1;
        for(int i=0;i<n;i++)if(x[i]) {
            if(piv>>i&1) {
                int v=x[i];for(int j=i;j<n;j++)x[j]=(x[j]+(3-v)*a[i][j])%3;
            } else {
                if(x[i]==2)for(int j=i;j<n;j++)x[j]=(2*x[j])%3;
                a[i]=x;piv|=1u<<i;return true;
            }
        }
        return false;
    }
};
int idx(int i,int j){if(i>j)swap(i,j);int k=0;for(int a=0;a<i;a++)k+=9-a;return k+j-i-1;}
using Blocks=vector<pair<int,int>>;
bool canonical(Mask c,Blocks const& b){for(auto [l,r]:b){Mask x=(c>>l)&((1u<<(r-l))-1);int k=popcount(x);if(x!=(((1u<<k)-1)<<(r-l-k)))return false;}return true;}
Blocks split(Mask c,Blocks const& b){Blocks v;for(auto[l,r]:b){int t=r-popcount((c>>l)&((1u<<(r-l))-1));if(t>l)v.push_back({l,t});if(r>t)v.push_back({t,r});}return v;}
struct Search {
    int m,h,cap;
    array<Mask,9> cols{};array<uint64_t,10> nodes{};
    vector<Mask> valid[2];vector<uint8_t> good;
    vector<U> intern;vector<int> ints;
    U full=(1ull<<45)-1,sk=0,snz=0;
    vector<vector<int>> solutions;
    int res(Mask x)const{return ((m-2*popcount(x))%3+3)%3;}
    int minV(U nz,U known)const {
        int v=10000;
        for(size_t i=0;i<intern.size();i++) {
            U I=intern[i];v=min(v,ints[i]+8*popcount(I&known&~nz)+4*popcount((full^I)&known&nz));
        }
        return v;
    }
    void dfs(int k,int lower,vector<Mask> const& c0,vector<Mask> const& c1,Blocks const& b,Basis const& basis,Mask parity) {
        nodes[k]++;
        if(k==9) {
            if(b.size()!=size_t(m)||(cap>=0&&res(parity)!=0))return;
            array<bool,512> seen{};vector<int> rows;
            for(int i=0;i<m;i++) {
                int x=0;for(int j=0;j<9;j++)x|=((cols[j]>>i)&1)<<j;
                if(seen[x]||seen[x^511])return;
                seen[x]=true;rows.push_back(x);
            }
            if(cap>=0) {
                U F=snz;for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)if(res(parity^cols[i]^cols[j]))F|=1ull<<idx(i+1,j+1);
                if(minV(F,full)>cap)return;
            }
            solutions.push_back(rows);return;
        }
        int n1=max(h-k,0),n0=9-k-n1,t=(k<h);
        if(c0.size()<size_t(n0)||c1.size()<size_t(n1))return;
        for(auto[l,r]:b)if(r-l>(1<<(9-k)))return;
        if(cap>=0&&k>=7) {
            U known=sk,nz=snz;
            if(k==7){U bit=1ull<<idx(8,9);known|=bit;if(res(parity))nz|=bit;}
            else for(int j=0;j<8;j++){U bit=1ull<<idx(j+1,9);known|=bit;if(res(parity^cols[j]))nz|=bit;}
            if(minV(nz,known)>cap)return;
        }
        auto const& cand=t?c1:c0;
        for(Mask c:cand) {
            int n=popcount(c);if(n<lower||!canonical(c,b))continue;
            Basis d=basis;if(!d.add(c,m))continue;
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
            dfs(k+1,nl,a[0],a[1],nextb,d,parity^c);
        }
    }
    void run() {
        good.resize(1u<<m);
        for(Mask x=0;x<(1u<<m);x++){int r=res(x);if(r<2)valid[r].push_back(x);good[x]=(r==0);}
        for(auto&v:valid)sort(v.begin(),v.end(),[](Mask a,Mask b){int x=popcount(a),y=popcount(b);return x==y?a<b:x<y;});
        for(int i=0;i<9;i++){U bit=1ull<<idx(0,i+1);sk|=bit;if(i<h)snz|=bit;}
        for(int p=0;p<512;p++)if(popcount((unsigned)p)%2==0){U x=0;for(int i=0;i<10;i++)for(int j=i+1;j<10;j++){int a=i?((p>>(i-1))&1):0,b=j?((p>>(j-1))&1):0;if(a==b)x|=1ull<<idx(i,j);}intern.push_back(x);ints.push_back(popcount(x));}
        dfs(0,0,valid[0],valid[1],{{0,m}},Basis{},0);
        cout<<"m="<<m<<" h="<<h<<" cap="<<cap<<" solutions="<<solutions.size()<<" nodes";for(auto n:nodes)cout<<' '<<n;cout<<'\n';
    }
};
int main() {
    for(int m=12;m<=15;m++){Search s{m,9,-1};s.run();assert(s.solutions.empty());}
    vector<vector<int>> expected={{0,384,382,254,381,253,379,251,375,247,367,239,351,223,319,191},{256,128,126,510,125,509,123,507,119,503,111,495,95,479,63,447}};
    for(int h=1;h<=9;h++){Search s{16,h,53};s.run();if(h==7)assert(s.solutions==expected);else assert(s.solutions.empty());}
    cout<<"PASS\n";
}
