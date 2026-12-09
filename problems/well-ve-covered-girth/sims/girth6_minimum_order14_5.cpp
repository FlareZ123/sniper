// Exact all-rank census of connected simple min-degree-two graphs
// of girth exactly 6 on at most 14 vertices. Standard C++17 only.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int MAXN=14;
using Adj=array<Mask,MAXN>;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
Mask bit(int i){return Mask(1)<<i;}
void edge(Adj& g,int a,int b){assert(a!=b&&!(g[a]&bit(b)));g[a]|=bit(b);g[b]|=bit(a);}
void unedge(Adj& g,int a,int b){assert(g[a]&bit(b));g[a]^=bit(b);g[b]^=bit(a);}
Mask neighbors(const Adj&g,Mask s){Mask n=0;while(s){int u=first(s);s&=s-1;n|=g[u];}return n;}
// With no short cycle yet, addition is legal iff no old path of length <=4.
bool legal(const Adj&g,int a,int b){Mask reach=bit(a);for(int i=0;i<4;i++){reach|=neighbors(g,reach);if(reach&bit(b))return false;}return true;}
bool connected(const Adj&g,int n){Mask reach=1;for(int i=0;i<n;i++)reach|=neighbors(g,reach);return reach==(bit(n)-1);}
bool bipartite(const Adj&g,int n){Mask left=1,right=0;for(int i=0;i<n;i++){right|=neighbors(g,left);left|=neighbors(g,right);if(left&right)return false;}return true;}
// Test by literal enumeration, independent of the earlier transversal search.
// A selected vertex is indispensable iff some edge-neighborhood union hits it alone.
struct Census{array<uint64_t,MAXN+1> all{},ind{};int types=0,itypes=0;};
Census isolators(const Adj&g,int n,bool stop_on_nonuniform){
    Census c;vector<Mask> C;
    for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g[u]&bit(v))C.push_back(g[u]|g[v]|bit(u)|bit(v));
    sort(C.begin(),C.end());C.erase(unique(C.begin(),C.end()),C.end());
    // First examine independent masks; ordinary enumeration only needed if uniform.
    for(Mask s=1;s<bit(n);s++){
        if(neighbors(g,s)&s)continue;
        Mask essential=0;bool hit=true;
        for(Mask a:C){Mask x=a&s;if(!x){hit=false;break;}if(!(x&(x-1)))essential|=x;}
        if(hit&&essential==s){int k=pc(s);if(!c.ind[k]++)++c.itypes;
            if(stop_on_nonuniform&&c.itypes>1)return c;}
    }
    for(Mask s=1;s<bit(n);s++){
        Mask essential=0;bool hit=true;
        for(Mask a:C){Mask x=a&s;if(!x){hit=false;break;}if(!(x&(x-1)))essential|=x;}
        if(hit&&essential==s){int k=pc(s);if(!c.all[k]++)++c.types;}
    }
    return c;
}
const vector<pair<int,int>> Hedges={{0,4},{4,1},{0,5},{5,6},{6,7},{7,8},{8,1},{0,2},{1,3},{2,9},{9,3},{2,10},{10,11},{11,12},{12,13},{13,3}};
// Four explicit relabeling certificates; no graph-isomorphism library is needed.
bool isH(const Adj&g){
    const array<array<int,14>,4> perms={{{0,4,1,3,9,2,6,7,5,8,12,11,13,10},
        {0,4,1,3,9,2,6,7,5,8,11,12,10,13},
        {0,2,9,3,1,4,6,7,5,8,11,12,10,13},
        {0,2,9,3,1,4,6,7,5,8,12,11,13,10}}};
    Adj h{};for(auto [u,v]:Hedges)edge(h,u,v);
    for(auto p:perms){
        Mask used=0;for(int u:p){assert(u>=0&&u<14);used|=bit(u);}assert(used==bit(14)-1);
        bool ok=true;for(int u=0;u<14;u++)for(int v=u+1;v<14;v++)
            if(bool(g[u]&bit(v))!=bool(h[p[u]]&bit(p[v])))ok=false;
        if(ok)return true;
    }
    return false;
}
struct Stats{uint64_t exterior=0,assignments=0,connected=0,bip=0,well=0,proper=0;array<uint64_t,20> rank{},wellrank{};};
void examine(const Adj&g,int n,Stats&s){
    ++s.assignments;
    if(!connected(g,n))return;
    ++s.connected;
    int twice=0;for(int i=0;i<n;i++){assert(pc(g[i])>=2);twice+=pc(g[i]);}
    int r=twice/2-n+1;assert(r>=1&&r<(int)s.rank.size());++s.rank[r];
    if(bipartite(g,n))++s.bip;
    auto c=isolators(g,n,true);
    assert(c.itypes>=1);
    if(c.itypes!=1)return;
    ++s.well;++s.wellrank[r];
    if(c.types!=1){++s.proper;
        if(n==14)assert(isH(g));
        cout<<"PROPER n="<<n<<" rank="<<r<<" edges=";
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g[i]&bit(j))cout<<i<<'-'<<j<<',';
        cout<<" all=";for(int k=0;k<=n;k++)if(c.all[k])cout<<k<<':'<<c.all[k]<<',';
        cout<<" ind=";for(int k=0;k<=n;k++)if(c.ind[k])cout<<k<<':'<<c.ind[k]<<',';cout<<'\n';}
}
// The outside graph is fixed. Each outside vertex has at most one cycle edge.
// Degree-one outside vertices must attach. Normalize first attachment to C6 vertex 0.
void attach(Adj&g,int n,int v,bool any,Stats&s){
    if(v==n){if(any||n==6)examine(g,n,s);return;}
    if(pc(g[v])>=2)attach(g,n,v+1,any,s);
    int lim=any?6:1;
    for(int j=0;j<lim;j++)if(legal(g,v,j)){
        edge(g,v,j);attach(g,n,v+1,true,s);unedge(g,v,j);
    }
}
// Generate all short-cycle-free labeled outside graphs, discarding duplicates by marking
// their entire permutation orbit. Only graphs of min degree >=1, girth >=6 matter.
Stats run(int n){
    Stats st;int k=n-6;vector<pair<int,int>> pairs;int idx[8][8]{};
    for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){idx[i][j]=idx[j][i]=pairs.size();pairs.push_back({i,j});}
    Mask M=bit(pairs.size());vector<bool> seen(M);
    Adj g{};
    auto visit=[&](auto&& self,unsigned next,Mask m)->void{
        bool ok=true;for(int i=6;i<n;i++)if(!g[i]){ok=false;break;}
        if(ok&&!seen[m]){
            ++st.exterior;
            vector<int> p(k);iota(p.begin(),p.end(),0);
            do{Mask im=0;for(unsigned b=0;b<pairs.size();b++)if(m&bit(b)){
                auto [i,j]=pairs[b];im|=bit(idx[p[i]][p[j]]);}seen[im]=true;
            }while(next_permutation(p.begin(),p.end()));
            for(int i=0;i<6;i++)edge(g,i,(i+1)%6);
            attach(g,n,6,false,st);
            for(int i=0;i<6;i++)unedge(g,i,(i+1)%6);
        }
        for(unsigned b=next;b<pairs.size();b++){
            auto [i,j]=pairs[b];if(!legal(g,i+6,j+6))continue;
            edge(g,i+6,j+6);self(self,b+1,m|bit(b));unedge(g,i+6,j+6);
        }
    };
    visit(visit,0,0);
    return st;
}
int main(){
    uint64_t proper=0;
    const uint64_t ext[]={1,0,1,1,3,4,11,19,48};
    const uint64_t att[]={1,0,1,3,17,59,417,1692,10109};
    const uint64_t con[]={1,0,1,3,17,59,417,1692,10108};
    const uint64_t well[]={1,0,0,0,2,2,0,0,4};
    for(int n=6;n<=14;n++){
        Stats s=run(n);if(n<14)proper+=s.proper;
        assert(s.exterior==ext[n-6]&&s.assignments==att[n-6]&&s.connected==con[n-6]&&s.well==well[n-6]);
        assert(s.proper==uint64_t(n==14?4:0));
        cout<<"n="<<n<<" exterior="<<s.exterior<<" assignments="<<s.assignments<<" connected="<<s.connected<<" bip="<<s.bip<<" well="<<s.well<<" proper="<<s.proper<<" ranks=";
        for(int r=1;r<20;r++)if(s.rank[r])cout<<r<<':'<<s.rank[r]<<',';
        cout<<" well_ranks=";for(int r=1;r<20;r++)if(s.wellrank[r])cout<<r<<':'<<s.wellrank[r]<<',';cout<<'\n';
    }
    Adj h{};
    for(auto [u,v]:Hedges){assert(legal(h,u,v));edge(h,u,v);}assert(connected(h,14));for(int i=0;i<14;i++)assert(pc(h[i])>=2);
    assert((h[0]&bit(4))&&(h[4]&bit(1))&&(h[1]&bit(3))&&(h[3]&bit(9))&&(h[9]&bit(2))&&(h[2]&bit(0)));
    auto c=isolators(h,14,false);assert(c.itypes==1&&c.ind[4]==67&&c.types==2&&c.all[4]==89&&c.all[5]==8);
    cout<<"H14 independent sizes 4:67; ordinary sizes 4:89,5:8\n";
    assert(proper==0);cout<<"PASS: exact global minimum 14, unique up to isomorphism.\n";
}
