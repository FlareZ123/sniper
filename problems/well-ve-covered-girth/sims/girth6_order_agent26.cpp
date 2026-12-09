// Exhaustive anchored-six-cycle enumeration for small order, no external deps.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int MAXN=16;
using Graph=array<Mask,MAXN>;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
Mask bit(int i){return Mask(1)<<i;}
void add(Graph &g,int u,int v){assert(u!=v && !(g[u]&bit(v)));g[u]|=bit(v);g[v]|=bit(u);}
void del(Graph &g,int u,int v){assert(g[u]&bit(v));g[u]^=bit(v);g[v]^=bit(u);}
// All newly created cycles contain the new edge; no cycle of length <6 iff
// endpoints had no pre-existing path of length <=4.
bool shortPath(const Graph &g,int u,int v){
    Mask reached=bit(u),front=reached;
    for(int d=0;d<4;++d){
        Mask next=0;for(Mask m=front;m;m&=m-1) next|=g[first(m)];
        if(next&bit(v))return true;
        front=next&~reached;reached|=front;
        if(!front)break;
    }return false;
}
Mask reachable(const Graph &g,int u){Mask seen=bit(u),f=seen;while(f){Mask next=0;for(Mask m=f;m;m&=m-1)next|=g[first(m)];f=next&~seen;seen|=f;}return seen;}
// Canonical code for outside graphs (k<=8): sort by degree and try all
// permutations within degree classes. Equal codes iff isomorphic.
uint64_t code(const Graph &g,const vector<int>&p){uint64_t c=0;for(int j=1;j<(int)p.size();++j)for(int i=0;i<j;++i)c=(c<<1)|bool(g[p[i]]&bit(p[j]));return c;}
uint64_t canon(const Graph&g,int k){
    vector<int> p(k);iota(p.begin(),p.end(),0);
    sort(p.begin(),p.end(),[&](int a,int b){return pc(g[a])!=pc(g[b])?pc(g[a])<pc(g[b]):a<b;});
    vector<pair<int,int>> blocks;for(int i=0,j;i<k;i=j){for(j=i+1;j<k&&pc(g[p[i]])==pc(g[p[j]]);++j){}blocks.push_back({i,j});}
    uint64_t best=UINT64_MAX;
    auto dfs=[&](auto&&self,int b)->void{if(b==(int)blocks.size()){best=min(best,code(g,p));return;}auto [i,j]=blocks[b];do{self(self,b+1);}while(next_permutation(p.begin()+i,p.begin()+j));};
    dfs(dfs,0);return best;
}
Graph decode(uint64_t c,int k){Graph g{};for(int j=k-1;j>=1;--j)for(int i=j-1;i>=0;--i){if(c&1)add(g,i,j);c>>=1;}assert(c==0);return g;}
vector<vector<Graph>> outside(int maxk){
    vector<vector<Graph>> all(maxk+1);all[0].push_back(Graph{});
    for(int k=1;k<=maxk;++k){set<uint64_t> seen;
        for(Graph g:all[k-1]){for(Mask s=0;s<bit(k-1);++s){
            // Add new vertex k-1, reject any forbidden cycle at each edge.
            Graph h=g;bool ok=true;for(Mask m=s;m;m&=m-1){int u=first(m);if(shortPath(h,u,k-1)){ok=false;break;}add(h,u,k-1);}if(ok)seen.insert(canon(h,k));
        }}
        for(auto c:seen)all[k].push_back(decode(c,k));
        cerr<<"outside k="<<k<<" girth>=6 reps="<<all[k].size()<<"\n";
    }return all;
}
// Literal independent minimal isolator test. The constraints are N[u] U N[v].
// A selected vertex must be the sole hit of at least one constraint. Branch on
// an uncovered constraint, excluding previous alternatives; reject lost private
// witnesses, which cannot reappear when S grows. This enumerates each minimal
// transversal exactly once, optionally restricted to independent ones.
vector<Mask> covers(const Graph&g,int n){vector<Mask> c;for(int u=0;u<n;++u)for(Mask m=g[u]&~(bit(u+1)-1);m;m&=m-1){int v=first(m);c.push_back(g[u]|g[v]|bit(u)|bit(v));}sort(c.begin(),c.end(),[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});vector<Mask>d;for(Mask x:c){bool redundant=false;for(Mask y:d)if((x&y)==y){redundant=true;break;}if(!redundant)d.push_back(x);}return d;}
struct Uniform{int size=-1;uint64_t leaves=0;bool mixed=false;Mask one=0,two=0;};
Uniform uniform(const Graph&g,int n,bool independent){auto c=covers(g,n);Uniform ans;
    auto dfs=[&](auto&&self,Mask s,Mask forbid)->void{
        if(ans.mixed)return;
        Mask privateHits=0,choice=0;int best=100;
        for(Mask x:c){Mask h=x&s;if(!h){Mask avail=x&~forbid;int a=pc(avail);if(!a)return;if(a<best){best=a;choice=avail;}}else if(!(h&(h-1)))privateHits|=h;}
        if((privateHits&s)!=s)return;
        if(best==100){++ans.leaves;int k=pc(s);if(ans.size<0){ans.size=k;ans.one=s;}else if(k!=ans.size){ans.mixed=true;ans.two=s;}return;}
        for(Mask m=choice;m&&!ans.mixed;m&=m-1){int v=first(m);self(self,s|bit(v),forbid|bit(v)|(independent?g[v]:0));forbid|=bit(v);}
    };dfs(dfs,0,0);assert(ans.size>=0);return ans;
}
// Independent cross-check by scanning EVERY subset using direct neighborhood
// unions and single-deletion minimality, not the transversal recursion.
map<int,pair<uint64_t,uint64_t>> brute(const Graph&g,int n){
    vector<Mask> covered(bit(n));vector<bool> indep(bit(n),true),iso(bit(n));
    for(Mask s=1;s<bit(n);++s){int v=first(s);Mask t=s&(s-1);covered[s]=covered[t]|g[v]|bit(v);indep[s]=indep[t]&&!(g[v]&t);}
    for(Mask s=0;s<bit(n);++s){Mask u=(bit(n)-1)&~covered[s];bool ok=true;for(Mask m=u;m;m&=m-1)if(g[first(m)]&u){ok=false;break;}iso[s]=ok;}
    map<int,pair<uint64_t,uint64_t>> hist;for(Mask s=0;s<bit(n);++s){if(!iso[s])continue;bool minimal=true;for(Mask m=s;m;m&=m-1)if(iso[s^bit(first(m))]){minimal=false;break;}if(minimal){++hist[pc(s)].first;hist[pc(s)].second+=indep[s];}}
    return hist;
}
// Weighted suppressed core canonical code. This is used ONLY to distinguish
// positive graphs, not to prune the exhaustive search. With min degree>=2 and
// connected, noncycle graphs are exactly expansions of this weighted multigraph.
string coreKey(const Graph&g,int n){
    vector<int> b;array<int,MAXN>idx{};idx.fill(-1);
    for(int u=0;u<n;++u)if(pc(g[u])!=2){idx[u]=b.size();b.push_back(u);}
    if(b.empty())return "cycle:"+to_string(n);
    int k=b.size();vector<array<int,3>> edges;set<pair<int,int>> used;
    for(int u:b)for(Mask m=g[u];m;m&=m-1){int v=first(m);if(used.count({u,v}))continue;int prev=u,cur=v,len=1;used.insert({u,v});used.insert({v,u});while(idx[cur]<0){Mask q=g[cur]&~bit(prev);assert(pc(q)==1);int w=first(q);used.insert({cur,w});used.insert({w,cur});prev=cur;cur=w;++len;assert(len<=n);}edges.push_back({idx[u],idx[cur],len});}
    vector<int> p(k);iota(p.begin(),p.end(),0);vector<array<int,3>> best;bool have=false;
    do{vector<array<int,3>> e;for(auto [u,v,l]:edges)e.push_back({min(p[u],p[v]),max(p[u],p[v]),l});sort(e.begin(),e.end());if(!have||e<best){best=e;have=true;}}while(next_permutation(p.begin(),p.end()));
    string ans=to_string(k)+":";for(auto [u,v,l]:best)ans+=to_string(u)+"-"+to_string(v)+"/"+to_string(l)+",";return ans;
}
void printGraph(const Graph&g,int n){for(int u=0;u<n;++u)for(Mask m=g[u]&~(bit(u+1)-1);m;m&=m-1)cout<<u<<"-"<<first(m)<<" ";cout<<"\n";}
struct Counts{uint64_t outside=0,assign=0,connected=0,well=0,proper=0;map<string,uint64_t> types,properTypes;map<int,uint64_t> ranks;};
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):14;assert(maxn>=6&&maxn<=14);bool fullBrute=argc>2&&string(argv[2])=="--all-brute";
    auto all=outside(maxn-6);for(int n=6;n<=maxn;++n){int k=n-6;Counts st;
        for(const Graph&f:all[k]){
            bool good=true;for(int u=0;u<k;++u)if(!f[u])good=false;if(!good)continue;++st.outside;
            Graph g{};for(int i=0;i<6;++i)add(g,i,(i+1)%6);
            for(int j=1;j<k;++j)for(int i=0;i<j;++i)if(f[i]&bit(j))add(g,6+i,6+j);
            // First attachment (in outside representative order) may be fixed
            // to cycle vertex 0 by rotation. Leaves of outside graph must attach.
            auto dfs=[&](auto&&self,int i,bool attached)->void{
                if(i==k){++st.assign;if(reachable(g,0)!=bit(n)-1)return;++st.connected;
                    auto a=uniform(g,n,true);if(fullBrute){auto h=brute(g,n);int ns=0;for(auto [z,c]:h)ns+=c.second>0;assert(a.mixed==(ns>1));}
                    if(a.mixed)return;
                    ++st.well;
                    auto b=uniform(g,n,false);auto h=brute(g,n);int ns=0,os=0;uint64_t ic=0;for(auto [z,c]:h){ns+=c.second>0;os+=c.first>0;ic+=c.second;}assert(ns==1&&ic==a.leaves&&b.mixed==(os>1));
                    if(!b.mixed){uint64_t oc=0;for(auto [z,c]:h)oc+=c.first;assert(oc==b.leaves);}
                    auto key=coreKey(g,n);++st.types[key];if(b.mixed){++st.proper;bool novel=!st.properTypes.count(key);++st.properTypes[key];if(novel){cout<<"PROPER n="<<n<<" key="<<key<<"\n";printGraph(g,n);for(auto [z,c]:h)cout<<"hist "<<z<<" "<<c.first<<" "<<c.second<<"\n";}}
                    int e=0;for(int u=0;u<n;++u)e+=pc(g[u]);++st.ranks[e/2-n+1];return;
                }
                int u=6+i;if(pc(f[i])>=2)self(self,i+1,attached);
                for(int v=0;v<(attached?6:1);++v){if(shortPath(g,u,v))continue;add(g,u,v);self(self,i+1,true);del(g,u,v);}
            };dfs(dfs,0,false);
        }
        cout<<"ORDER "<<n<<" outside="<<st.outside<<" assignments="<<st.assign<<" connected="<<st.connected<<" well="<<st.well<<" proper="<<st.proper<<" types="<<st.types.size()<<" properTypes="<<st.properTypes.size()<<"\n";
        for(auto [s,c]:st.types)cout<<"TYPE "<<s<<" occurrences="<<c<<" proper="<<st.properTypes.count(s)<<"\n";
        for(auto [r,c]:st.ranks)cout<<"RANK "<<r<<" occurrences="<<c<<"\n";
        cout<<flush;
    }
}
