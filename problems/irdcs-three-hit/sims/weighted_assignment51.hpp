// Exact sparse square assignment, with checked integer dual certificate.
#pragma once
#include <algorithm>
#include <cassert>
#include <functional>
#include <numeric>
#include <queue>
#include <string>
#include <utility>
#include <vector>
namespace assign51 {
using I=__int128_t;
constexpr I INF=(I(1)<<100);
struct Edge {int x; I c;};
using Graph=std::vector<std::vector<Edge>>;
struct Answer {bool ok=false; I cost=0; std::vector<I> u,v; std::vector<int> l,r;};
inline std::string str(I a) {
    if(a==0)return "0"; bool neg=a<0;if(neg)a=-a;std::string s;
    while(a){s.push_back('0'+int(a%10));a/=10;}if(neg)s.push_back('-');
    std::reverse(s.begin(),s.end());return s;
}
inline Answer solve(const Graph& g) {
    const int n=g.size();Answer a;
    a.u.assign(n,INF);a.v.assign(n,0);a.l.assign(n,-1);a.r.assign(n,-1);
    for(int i=0;i<n;++i){for(auto e:g[i]){assert(0<=e.x&&e.x<n&&0<=e.c&&e.c<INF/4);a.u[i]=std::min(a.u[i],e.c);}if(a.u[i]==INF)return a;}
    // First exhaust the zero-reduced-cost matching (Hopcroft--Karp).
    std::vector<int> layer(n),q(n);
    auto bfs=[&](){
        int h=0,t=0;bool found=false;std::fill(layer.begin(),layer.end(),-1);
        for(int i=0;i<n;++i)if(a.l[i]<0){q[t++]=i;layer[i]=0;}
        while(h<t){int i=q[h++];for(auto e:g[i])if(e.c==a.u[i]){
            int j=a.r[e.x];if(j<0)found=true;
            else if(layer[j]<0){layer[j]=layer[i]+1;q[t++]=j;}
        }}return found;
    };
    auto dfs=[&](auto&& self,int i)->bool{
        for(auto e:g[i])if(e.c==a.u[i]){
            int j=a.r[e.x];if(j<0||(layer[j]==layer[i]+1&&self(self,j))){
                a.l[i]=e.x;a.r[e.x]=i;return true;
            }
        }layer[i]=-1;return false;
    };
    while(bfs())for(int i=0;i<n;++i)if(a.l[i]<0)dfs(dfs,i);
    std::vector<I> dl(n),dr(n);std::vector<int> parent(n);
    for(int root=0;root<n;++root)if(a.l[root]<0){
        std::fill(dl.begin(),dl.end(),INF);std::fill(dr.begin(),dr.end(),INF);
        std::fill(parent.begin(),parent.end(),-1);
        using P=std::pair<I,int>;
        std::priority_queue<P,std::vector<P>,std::greater<P>> heap;
        auto scan=[&](int i,I d){
            for(auto e:g[i]){
                I slack=e.c-a.u[i]-a.v[e.x];assert(slack>=0);
                I nd=d+slack;if(nd<dr[e.x]){
                    dr[e.x]=nd;parent[e.x]=i;heap.emplace(nd,e.x);
                }
            }
        };
        dl[root]=0;scan(root,0);int end=-1;I delta=INF;
        while(!heap.empty()){
            auto [d,x]=heap.top();heap.pop();if(d!=dr[x])continue;
            int j=a.r[x];
            if(j<0){end=x;delta=d;break;}
            if(dl[j]==INF){dl[j]=d;scan(j,d);}
        }
        if(end<0)return a;
        for(int i=0;i<n;++i){
            if(dl[i]<delta)a.u[i]+=delta-dl[i];
            if(dr[i]<delta)a.v[i]-=delta-dr[i];
        }
        int steps=0;
        for(int x=end;x>=0;){
            assert(++steps<=n&&parent[x]>=0);
            int i=parent[x],next=a.l[i];a.l[i]=x;a.r[x]=i;x=next;
        }
    }
    // Independent primal/dual checks: no optimality claim depends on a solver flag.
    I primal=0,dual=0;
    for(int i=0;i<n;++i){
        assert(a.l[i]>=0&&a.r[a.l[i]]==i);
        I chosen=INF;for(auto e:g[i]){
            assert(a.u[i]+a.v[e.x]<=e.c);
            if(e.x==a.l[i])chosen=std::min(chosen,e.c);
        }
        assert(chosen<INF&&chosen==a.u[i]+a.v[a.l[i]]);
        primal+=chosen;dual+=a.u[i]+a.v[i];
    }
    assert(primal==dual);a.ok=true;a.cost=primal;return a;
}
inline I split(I c,int k,int j){assert(c>=0&&0<=j&&j<k);return c/k+(j<c%k);}
}
