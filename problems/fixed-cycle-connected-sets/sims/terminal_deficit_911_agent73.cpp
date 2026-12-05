// Exact ear census for D<=11, p<=12; standard C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Edge=pair<int,int>;
struct Graph {
    int n;
    vector<Edge> es;
    Graph(int n_,vector<Edge> e):n(n_),es(move(e)) {
        for(auto &x:es) if(x.first>x.second) swap(x.first,x.second);
        sort(es.begin(),es.end());
    }
    vector<vector<int>> matrix()const{
        vector<vector<int>> a(n,vector<int>(n));
        for(auto [i,j]:es) {assert(i!=j);a[i][j]++;a[j][i]++;}return a;
    }
    int rmin()const{
        int ans=n-2;
        for(int k=0;k<(int)es.size();k++){
            auto e=es[k];if(e==Edge{0,1} || (k>0 && es[k-1]==e))ans++;
        }return ans;
    }
};
using Partition=vector<vector<int>>;
Partition refine(const vector<vector<int>>&a,Partition part){
    for(;;){Partition next;
        for(const auto&cell:part){
            map<vector<vector<int>>,vector<int>> groups;
            for(int i:cell){vector<vector<int>> sig;
                for(const auto&c:part){vector<int> s;for(int j:c)s.push_back(a[i][j]);sort(s.begin(),s.end());sig.push_back(move(s));}
                groups[sig].push_back(i);
            }
            for(auto &x:groups)next.push_back(move(x.second));
        }
        if(next==part)return next;
        part=move(next);
    }
}
string canonrec(const vector<vector<int>>&a,Partition part){
    part=refine(a,move(part));int idx=-1,n=a.size();
    for(int k=0;k<(int)part.size();k++)if(part[k].size()>1){idx=k;break;}
    if(idx<0){string s;s+=char(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)s+=char(a[part[i][0]][part[j][0]]);return s;}
    const auto cell=part[idx];vector<int> tried;string best;bool first=true;
    for(int i:cell){bool duplicate=false;
        for(int j:tried){bool twin=true;for(int w=0;w<n;w++)if(w!=i&&w!=j&&a[i][w]!=a[j][w]){twin=false;break;}if(twin){duplicate=true;break;}}
        if(duplicate)continue;
        tried.push_back(i);Partition p=part;vector<int> rest;
        for(int j:cell)if(j!=i)rest.push_back(j);
        p[idx]={i};p.insert(p.begin()+idx+1,rest);
        string x=canonrec(a,move(p));if(first||x<best){best=move(x);first=false;}
    }return best;
}
string canonical(const Graph&g){Partition p={{0},{1}};if(g.n>2){vector<int> tail(g.n-2);iota(tail.begin(),tail.end(),2);p.push_back(move(tail));}return canonrec(g.matrix(),move(p));}
Graph decode(const string&s){int n=(unsigned char)s[0],k=1;vector<Edge>es;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int l=0,m=(unsigned char)s[k++];l<m;l++)es.emplace_back(i,j);return Graph(n,move(es));}
struct PathGen {
    int cap;vector<vector<pair<int,Mask>>> adj;vector<Mask> paths;
    PathGen(const Graph&g,int cap_):cap(cap_),adj(g.n){assert(g.es.size()<64);for(int k=0;k<(int)g.es.size();k++){auto [i,j]=g.es[k];adj[i].emplace_back(j,1ull<<k);adj[j].emplace_back(i,1ull<<k);}}
    bool dfs(int v,Mask seen,Mask edge){if(v==1){paths.push_back(edge);return (int)paths.size()>cap;}for(auto [w,e]:adj[v])if(!(seen>>w&1)&&dfs(w,seen|(1ull<<w),edge|e))return true;return false;}
    vector<Mask> run(){dfs(0,1,0);return move(paths);}
};
bool cycle(Mask edges,const Graph&g){
    if(!edges)return false;
    array<int,64>deg{};Mask verts=0;auto m=edges;
    while(m){int k=__builtin_ctzll(m);m&=m-1;auto [i,j]=g.es[k];if(++deg[i]>2||++deg[j]>2)return false;verts|=(1ull<<i)|(1ull<<j);}
    for(Mask v=verts;v;v&=v-1)if(deg[__builtin_ctzll(v)]!=2)return false;
    Mask reached=verts&-verts;for(;;){Mask old=reached;m=edges;while(m){int k=__builtin_ctzll(m);m&=m-1;auto[i,j]=g.es[k];if((reached>>i&1)||(reached>>j&1))reached|=(1ull<<i)|(1ull<<j);}if(reached==old)return reached==verts;}
}
struct Profile {int d,b,R;};
Profile profile(const Graph&g,const vector<Mask>&p){
    struct Group{int num=0;Mask covered=0;};unordered_map<Mask,Group> groups;int n=p.size();
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){auto &a=groups[p[i]^p[j]];a.num++;a.covered|=(1ull<<i)|(1ull<<j);}
    int c=0,R=0;Mask covered=0;
    for(auto &x:groups){if(cycle(x.first,g))c++;int k=x.second.num;if(k>=2){covered|=x.second.covered;R+=k*(k-1)/2;}}
    assert(R%3==0);return {n*(n-1)/2-c,__builtin_popcountll(covered),R/3};
}
// Callback all open ears, with endpoints old vertices or internal edge points.
template<class F> void extensions(const Graph&g,F f){
    const auto &es=g.es;int n=g.n,m=es.size();
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){auto e=es;e.emplace_back(i,j);f(Graph(n,move(e)));}
    for(int k=0;k<m;k++){if(k&&es[k]==es[k-1])continue;auto[i,j]=es[k];vector<Edge>rest=es;rest.erase(rest.begin()+k);
        auto split=rest;split.emplace_back(i,n);split.emplace_back(n,j);
        for(int v=0;v<n;v++){auto e=split;e.emplace_back(v,n);f(Graph(n+1,move(e)));}
        auto same=rest;same.insert(same.end(),{{i,n},{n,n+1},{n+1,j},{n,n+1}});f(Graph(n+2,move(same)));
        for(int l=k+1;l<m;l++){if(l>k+1&&es[l]==es[l-1])continue;auto[x,y]=es[l];vector<Edge>e;
            for(int t=0;t<m;t++)if(t!=k&&t!=l)e.push_back(es[t]);
            e.insert(e.end(),{{i,n},{n,j},{x,n+1},{n+1,y},{n,n+1}});f(Graph(n+2,move(e)));}
    }
}
bool feasible(int p,Profile x,int D){if(x.d>D)return false;if(p<=4)return true;if(p==6&&x.b==6)return true;
    if(D>=11){
        static const set<array<int,4>> special={{1,0,0,0},{2,0,0,0},{3,0,0,0},{4,0,0,0},{4,3,4,1},{5,0,0,0},{5,3,4,1},{6,3,4,1},{6,8,6,3},{7,3,4,1},{7,6,7,2},{7,8,6,3},{8,6,8,2},{8,8,6,3},{9,11,9,4},{10,11,10,4}};
        if(special.count({p,x.d,x.b,x.R}))return true;
    }
    int rem=min(3-x.R,(D-x.d)/3);return rem>=0&&p-x.b<=2*rem;}
int main(int argc,char**argv){
    int D=argc>1?stoi(argv[1]):10, cap=argc>2?stoi(argv[2]):12,rmax=argc>3?stoi(argv[3]):40;
    assert(D>=9&&D<=11&&cap<=12&&rmax<=40);
    vector<unordered_set<string>> levels(cap+1);levels[1].insert(canonical(Graph(2,{{0,1}})));
    ofstream out(argc>4?argv[4]:"terminal-deficit-910-atoms.tsv");
    int atomcount=0;for(int p=1;p<=cap;p++){
        map<int,int> completed;uint64_t extensions_count=0,good=0;
        for(const auto&s:levels[p]){auto g=decode(s);auto paths=PathGen(g,cap).run();assert((int)paths.size()==p);auto x=profile(g,paths);
            if(x.b==p){completed[x.d]++;if(x.d>=9){atomcount++;out<<p<<'\t'<<x.d<<'\t'<<g.rmin()<<'\t'<<g.n<<'\t';for(auto [i,j]:g.es)out<<i<<','<<j<<';';out<<'\n';}}
            if(p>=cap-1||x.d>D-3||(D<=10&&p==6&&x.b==6))continue;
            extensions(g,[&](Graph h){extensions_count++;if(h.rmin()>rmax)return;auto pp=PathGen(h,cap).run();int q=pp.size();assert(q>p);if(q>cap)return;auto y=profile(h,pp);if(!feasible(q,y,D))return;if(q>=cap-1&&y.b!=q)return;good++;levels[q].insert(canonical(h));});
        }
        cout<<"p "<<p<<" skeletons "<<levels[p].size()<<" extensions "<<extensions_count<<" surviving raw "<<good<<" complete";for(auto[d,k]:completed)cout<<" ("<<d<<","<<k<<")";cout<<endl;
        levels[p].clear();
    }cout<<"D9/10/11 skeletons "<<atomcount<<endl;
}
