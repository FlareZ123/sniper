// Exhaustive cone spectrum through 450; no external libraries.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Graph=vector<Mask>;
using Edge=pair<int,int>;
int bit(Mask x){return __builtin_ctz(x);}
int pop(Mask x){return __builtin_popcount(x);}
vector<Edge> edges(const Graph& g){vector<Edge> e;for(int u=0;u<(int)g.size();++u)for(int v=u+1;v<(int)g.size();++v)if(g[u]>>v&1)e.emplace_back(u,v);return e;}
void add(Graph& g,int u,int v){assert(u!=v && !(g[u]>>v&1));g[u]|=Mask(1)<<v;g[v]|=Mask(1)<<u;}
void del(Graph& g,int u,int v){assert(g[u]>>v&1);g[u]^=Mask(1)<<v;g[v]^=Mask(1)<<u;}
int cone_count(const Graph& g,int cap){
    const int n=g.size();const Mask all=(Mask(1)<<n)-1;
    int count=0;
    // All nontrivial paths are oriented from their smaller endpoint.
    // A cycle in H is counted if s is its least vertex and first<last.
    auto dfs=[&](auto&& self,int s,int v,Mask free,int first,int depth,bool least)->void{
        if(v>s)++count;
        if(depth>=3 && least && (g[v]>>s&1) && first<v)++count;
        if(count>cap)return;
        Mask next=g[v]&free;
        while(next){int w=bit(next);next&=next-1;self(self,s,w,free^(Mask(1)<<w),depth==1?w:first,depth+1,least&&w>s);if(count>cap)return;}
    };
    for(int s=0;s<n;++s){dfs(dfs,s,s,all^(Mask(1)<<s),-1,1,true);if(count>cap)return cap+1;}
    return count;
}
using Part=vector<Mask>;
Part refine(const Graph& g,Part p){
    while(true){
        Part q;
        for(Mask c:p){
            // Lexicographic vectors of neighbor counts relative to the ordered partition.
            map<vector<int>,Mask> d;
            while(c){int v=bit(c);c&=c-1;vector<int> sig;for(Mask m:p)sig.push_back(pop(g[v]&m));d[sig]|=Mask(1)<<v;}
            for(auto& x:d)q.push_back(x.second);
        }
        if(q.size()==p.size())return q;
        p=move(q);
    }
}
Graph canonical(const Graph& g){
    auto rec=[&](auto&& self,Part p)->Graph{
        p=refine(g,move(p));int idx=0;while(idx<(int)p.size()&&pop(p[idx])==1)++idx;
        if(idx==(int)p.size()){
            Graph h(g.size());for(int i=0;i<(int)p.size();++i)for(int j=0;j<(int)p.size();++j)if(g[bit(p[i])]&p[j])h[i]|=Mask(1)<<j;
            return h;
        }
        Graph best;Mask c=p[idx];
        while(c){Mask b=c&-c;c-=b;Part q=p;q[idx]=b;q.insert(q.begin()+idx+1,p[idx]^b);Graph h=self(self,move(q));if(best.empty()||h<best)best=move(h);}
        return best;
    };
    return rec(rec,{(Mask(1)<<g.size())-1});
}
struct Hash {size_t operator()(const Graph& g)const{size_t h=g.size();for(Mask x:g)h^=size_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
bool connected_after(const Graph& g,int deleted){Mask rem=((Mask(1)<<g.size())-1)^(Mask(1)<<deleted),seen=rem&-rem,todo=seen;while(todo){int v=bit(todo);todo&=todo-1;Mask fresh=g[v]&rem&~seen;seen|=fresh;todo|=fresh;}return seen==rem;}
int main(){
    constexpr int cap=450,maxn=21;Graph base(3);add(base,0,1);add(base,0,2);add(base,1,2);
    map<int,unordered_set<Graph,Hash>> levels;levels[6].insert(canonical(base));map<int,int> counts,orders;map<int,Graph> witness;
    int total=0;
    while(!levels.empty()){
        auto it=levels.begin();int weight=it->first;auto current=move(it->second);levels.erase(it);
        for(const Graph& g:current){
            int n=g.size(),c=cone_count(g,cap);assert(c<=cap);for(int v=0;v<n;++v)assert(connected_after(g,v));
            ++counts[c];++orders[n];++total;witness.try_emplace(c,g);
            auto visit=[&](Graph h){if(cone_count(h,cap)>cap)return;int w=h.size();for(Mask a:h)w+=pop(a);w=(w+h.size())/2;assert(w>weight);levels[w].insert(canonical(h));};
            for(int u=0;u<n;++u)for(int v=u+1;v<n;++v){
                if(!(g[u]>>v&1)){Graph h=g;add(h,u,v);visit(move(h));}
                if(n<maxn){Graph h=g;h.push_back(0);add(h,u,n);add(h,v,n);visit(move(h));}
            }
            if(n<maxn)for(auto [u,v]:edges(g)){Graph h=g;h.push_back(0);del(h,u,v);add(h,u,n);add(h,v,n);visit(move(h));}
        }
        cout<<"weight "<<weight<<" states "<<current.size()<<" total "<<total<<endl;
    }
    cout<<"orders:";for(auto [n,k]:orders)cout<<' '<<n<<':'<<k;cout<<"\nmissing:";for(int c=1;c<=cap;++c)if(!counts.count(c))cout<<' '<<c;cout<<"\niso total "<<total<<endl;
    for(auto [c,g]:witness){cout<<c<<" : "<<g.size();for(auto [u,v]:edges(g))cout<<' '<<u<<','<<v;cout<<'\n';}
}
