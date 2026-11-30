// Exact certificate for the residue-zero (5,8) problem.
// g++ -O3 -std=c++17 pair58.cpp -o pair58 && ./pair58
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <set>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using P = pair<string,string>;
struct Block { string w, p, q; };
void require(bool b, const char* msg) { if (!b) throw runtime_error(msg); }
bool sf(const string& s) {
    int n = int(s.size());
    for (int d=1; 2*d<=n; ++d)
        for (int i=0; i+2*d<=n; ++i)
            if (s[i]==s[i+d] && memcmp(s.data()+i,s.data()+i+d,d)==0) return false;
    return true;
}
string dec(const string& s, int p) {
    string t; for (int i=0; i<int(s.size()); i+=p) t += s[i]; return t;
}
vector<Block> blocks;
void gen(string& s) {
    if (s.size()==40) { blocks.push_back({s,dec(s,5),dec(s,8)}); return; }
    for (char c='0'; c<='2'; ++c) {
        s+=c;
        if (sf(s) && sf(dec(s,5)) && sf(dec(s,8))) gen(s);
        s.pop_back();
    }
}
// Append a block to a previously square-free stream; any new square ends
// at one of the appended letters. Caller restores string lengths on return.
bool append(string& s, const string& t) {
    for (char c:t) {
        s+=c; int n=int(s.size());
        for (int d=1; 2*d<=n; ++d)
            if (s[n-1]==s[n-1-d] && memcmp(s.data()+n-2*d,s.data()+n-d,d)==0) return false;
    }
    return true;
}
int main() {
    string s; gen(s); int n=int(blocks.size());
    vector<vector<int>> g(n), rg(n); long long ne=0;
    for (int i=0;i<n;++i) for (int j=0;j<n;++j) {
        const auto& a=blocks[i]; const auto& b=blocks[j];
        if (sf(a.q+b.q) && sf(a.p+b.p) && sf(a.w+b.w)) {
            g[i].push_back(j); rg[j].push_back(i); ++ne;
        }
    }
    vector<int> seen(n), order, comp(n,-1), sizes;
    function<void(int)> f=[&](int u){seen[u]=1;for(int v:g[u])if(!seen[v])f(v);order.push_back(u);};
    for(int u=0;u<n;++u)if(!seen[u])f(u);
    function<void(int,int)> rev=[&](int u,int c){comp[u]=c;++sizes[c];for(int v:rg[u])if(comp[v]<0)rev(v,c);};
    for(auto it=order.rbegin();it!=order.rend();++it)if(comp[*it]<0){sizes.push_back(0);rev(*it,int(sizes.size())-1);}
    int big=int(max_element(sizes.begin(),sizes.end())-sizes.begin());
    for(int i=0;i<int(sizes.size());++i)if(i!=big)require(sizes[i]==1,"extra nontrivial SCC");
    for(int u=0;u<n;++u)for(int v:g[u])require(u!=v,"self loop");
    cout<<"blocks "<<n<<" edges "<<ne<<" SCCs "<<sizes.size()<<" recurrent "<<sizes[big]<<'\n';
    // Merge recurrent full blocks having identical pairs of decimations.
    map<P,int> ids; vector<P> pat; vector<int> id(n,-1);
    for(int u=0;u<n;++u)if(comp[u]==big){P p={blocks[u].p,blocks[u].q};auto it=ids.find(p);if(it==ids.end()){int j=int(pat.size());ids[p]=j;pat.push_back(p);id[u]=j;}else id[u]=it->second;}
    set<pair<int,int>> pe;long long core_edges=0;
    for(int u=0;u<n;++u)if(id[u]>=0)for(int v:g[u])if(id[v]>=0){pe.emplace(id[u],id[v]);++core_edges;}
    vector<vector<int>> pg(pat.size());for(auto [u,v]:pe)pg[u].push_back(v);
    cout<<"core edges "<<core_edges<<" projected vertices "<<pat.size()<<" projected edges "<<pe.size()<<'\n';
    // Exhaustively check all projected paths through depth 89, retaining
    // precisely those with both concatenated streams square-free.
    array<uint64_t,90> counts{};string p,q;
    function<void(int,int)> visit=[&](int u,int d){++counts[d];if(d==89)return;for(int v:pg[u]){size_t a=p.size(),b=q.size();if(append(p,pat[v].first)&&append(q,pat[v].second))visit(v,d+1);p.resize(a);q.resize(b);}};
    for(int u=0;u<int(pat.size());++u){p=pat[u].first;q=pat[u].second;require(sf(p)&&sf(q),"invalid root");visit(u,1);}
    uint64_t total=accumulate(counts.begin(),counts.end(),uint64_t(0));
    cout<<"projected valid paths "<<total<<" depth88 "<<counts[88]<<" depth89 "<<counts[89]<<'\n';
    require(counts[89]==0,"projected path of length 89 exists");
    // Optional sharper bound on finite words: the outside graph is a DAG.
    vector<int> deg(n), pre(n,1), post(n,1), topo; queue<int> ready;
    for(int u=0;u<n;++u)if(id[u]<0)for(int v:g[u])if(id[v]<0)++deg[v];
    for(int u=0;u<n;++u)if(id[u]<0&&!deg[u])ready.push(u);
    while(!ready.empty()){int u=ready.front();ready.pop();topo.push_back(u);for(int v:g[u])if(id[v]<0){pre[v]=max(pre[v],pre[u]+1);if(!--deg[v])ready.push(v);}}
    require(int(topo.size())==n-sizes[big],"outside cycle");
    for(auto it=topo.rbegin();it!=topo.rend();++it)for(int v:g[*it])if(id[v]<0)post[*it]=max(post[*it],post[v]+1);
    int outside=0,in=0,out=0;
    for(int u:topo){outside=max(outside,pre[u]);for(int v:g[u])if(id[v]>=0)in=max(in,pre[u]);for(int v:rg[u])if(id[v]>=0)out=max(out,post[u]);}
    int bound=max(outside,in+88+out);
    cout<<"outside "<<outside<<" before "<<in<<" after "<<out<<" full-block bound "<<bound<<" word-length bound "<<40*(bound+1)-1<<'\n';
    require(n==2352&&ne==21378&&sizes.size()==1993&&sizes[big]==360,"block graph census mismatch");
    require(core_edges==2910&&pat.size()==66&&pe.size()==210,"projection census mismatch");
    require(total==658098&&counts[88]==36,"path census mismatch");
    require(outside==2&&in==1&&out==1,"transient bound mismatch");
    cout<<"CERTIFIED: no valid word of length 3640, hence no infinite (5,8) word.\n";
}
