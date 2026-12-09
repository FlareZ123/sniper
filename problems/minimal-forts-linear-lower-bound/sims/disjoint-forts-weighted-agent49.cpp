// g++ -O3 -std=c++17 disjoint-forts-weighted-agent49.cpp -o check && ./check 6
// Actual local output:
// 1 graphs 1 disjoint 1 equality 0 maximizing transversals 0 reductions 1 0 0 0 PASS
// 2 graphs 3 disjoint 3 equality 0 maximizing transversals 2 reductions 2 2 0 0 PASS
// 3 graphs 27 disjoint 23 equality 3 maximizing transversals 6 reductions 20 0 6 0 PASS
// 4 graphs 729 disjoint 406 equality 0 maximizing transversals 168 reductions 352 96 0 120 PASS
// 5 graphs 59049 disjoint 15234 equality 0 maximizing transversals 2160 reductions 14304 480 1320 600 PASS
// 6 graphs 14348907 disjoint 1156628 equality 7110 maximizing transversals 136320 reductions 1117568 66240 15120 100080 PASS
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Graph { int n; vector<vector<int>> w; explicit Graph(int n):n(n),w(n,vector<int>(n)){} void edge(int a,int b,int z){w[a][b]=w[b][a]=z;} };
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
Mask bit(int i){return Mask(1)<<i;}
vector<Mask> forts(const Graph& g){
    vector<Mask> one(g.n),heavy(g.n);
    for(int i=0;i<g.n;i++)for(int j=0;j<g.n;j++)if(g.w[i][j]==1)one[i]|=bit(j);else if(g.w[i][j]>1)heavy[i]|=bit(j);
    vector<Mask> fs;
    for(int k=1;k<=g.n;k++)for(Mask m=1;m<(bit(g.n));m++)if(pc(m)==k){
        bool ok=true; for(Mask f:fs)if((m&f)==f){ok=false;break;}
        if(!ok)continue;
        for(int i=0;i<g.n;i++)if(!(m&bit(i))&&!(m&heavy[i])&&pc(m&one[i])==1){ok=false;break;}
        if(ok)fs.push_back(m);
    }
    sort(fs.begin(),fs.end());return fs;
}
bool disjoint(const vector<Mask>& fs){Mask u=0;for(auto f:fs){if(u&f)return false;u|=f;}return true;}
int white(const Graph&g,int v,Mask S){int a=0;for(int u=0;u<g.n;u++)if(!(S&bit(u)))a+=g.w[v][u];return a;}
int pot(const Graph&g,Mask S){int a=0;for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(S&(bit(i)|bit(j)))a+=g.w[i][j];return a;}
struct Stats{uint64_t graphs=0, dis=0, maxima=0, reductions[4]={}, equal=0;};
// deletion mask, optionally merge t into u (both retained before quotient)
void compare_reduction(const Graph& g,const vector<Mask>& fs,Mask removed,Mask dropped,int u,int t,int typ,Stats& st){
    vector<int> mp(g.n,-1);int nn=0;
    for(int v=0;v<g.n;v++)if(!(removed&bit(v))&&v!=t)mp[v]=nn++;
    if(t>=0){assert(u>=0&&mp[u]>=0);mp[t]=mp[u];}
    Graph h(nn);
    for(int v=0;v<g.n;v++)for(int w=v+1;w<g.n;w++)if(mp[v]>=0&&mp[w]>=0&&mp[v]!=mp[w]){
        int a=mp[v],b=mp[w];h.edge(a,b,min(2,h.w[a][b]+g.w[v][w]));
    }
    vector<Mask> want;
    for(Mask f:fs)if(f!=dropped){Mask m=0;for(int v=0;v<g.n;v++)if(f&bit(v)){assert(mp[v]>=0);m|=bit(mp[v]);}assert(m);want.push_back(m);}
    sort(want.begin(),want.end());assert(forts(h)==want);assert(disjoint(want));
    assert(g.n-h.n<=3);assert(fs.size()==want.size()+1);
    if(3*fs.size()==(size_t)g.n)assert(g.n-h.n==3);
    st.reductions[typ]++;
}
void check(const Graph&g,Stats&st){
    st.graphs++;auto fs=forts(g);if(!disjoint(fs))return;
    st.dis++;assert(3*fs.size()>=(size_t)g.n);if(3*fs.size()==(size_t)g.n)st.equal++;
    for(auto f:fs)if(pc(f)==1){compare_reduction(g,fs,f,f,-1,-1,0,st);return;}
    int best=-1;vector<Mask> reps;
    function<void(int,Mask)> gen=[&](int i,Mask S){if(i==(int)fs.size()){int p=pot(g,S);if(p>best){best=p;reps.clear();}if(p==best)reps.push_back(S);return;}for(Mask m=fs[i];m;m&=m-1)gen(i+1,S|bit(first(m)));};gen(0,0);
    for(Mask S:reps){st.maxima++;bool any=false;for(int v=0;v<g.n;v++)if((S&bit(v))&&white(g,v,S)==1){
        any=true;Mask f=0;for(Mask z:fs)if(z&bit(v))f=z;assert(pc(f)==2);int a=first(f),b=first(f&~bit(a));
        for(int x:{a,b})assert(white(g,x,(S&~f)|bit(x))==1);
        int t=-1;for(int x=0;x<g.n;x++)if(!(S&bit(x))&&g.w[v][x]){assert(t<0&&g.w[v][x]==1);t=x;}assert(t>=0);
        if(f&bit(t)){compare_reduction(g,fs,f,f,-1,-1,1,st);continue;}
        assert(g.w[a][t]==1&&g.w[b][t]==1);
        Mask other=0;for(Mask z:fs)if(z&bit(t))other=z;
        if(!other){compare_reduction(g,fs,f|bit(t),f,-1,-1,2,st);continue;}
        int u=first(other&S);assert(u!=t&&g.w[a][u]>=1&&g.w[b][u]>=1);
        compare_reduction(g,fs,f,f,u,t,3,st);
    }assert(any);}
}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):5;assert(maxn>=1&&maxn<=6);for(int n=1;n<=maxn;n++){
    vector<pair<int,int>> es;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)es.push_back({i,j});uint64_t lim=1;for(auto e:es)lim*=3;Stats st;
    for(uint64_t k=0;k<lim;k++){uint64_t x=k;Graph g(n);for(auto [i,j]:es){g.edge(i,j,x%3);x/=3;}check(g,st);}
    cout<<n<<" graphs "<<st.graphs<<" disjoint "<<st.dis<<" equality "<<st.equal<<" maximizing transversals "<<st.maxima<<" reductions ";for(auto a:st.reductions)cout<<a<<" ";cout<<"PASS\n";
}}
