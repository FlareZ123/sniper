// g++ -O3 -std=c++17 leaf-core-min-agent49.cpp -o leafcore && ./leafcore
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Graph=vector<unsigned>;
using Partition=vector<vector<int>>;
int pc(unsigned x){return __builtin_popcount(x);}
int first(unsigned x){return __builtin_ctz(x);}

Partition refine(const Graph& g, Partition p){
    while(true){
        Partition q;
        vector<unsigned> masks;
        for(auto& c:p){unsigned m=0;for(int u:c)m|=1u<<u;masks.push_back(m);}
        for(auto& c:p){
            map<vector<int>,vector<int>> groups;
            for(int u:c){vector<int> sig;for(unsigned m:masks)sig.push_back(pc(g[u]&m));groups[sig].push_back(u);}
            for(auto& kv:groups)q.push_back(kv.second);
        }
        if(q.size()==p.size())return q;
        p=move(q);
    }
}
Graph canonical_rec(const Graph& g,Partition p){
    p=refine(g,move(p));
    int idx=-1;
    for(int i=0;i<(int)p.size();++i)if(p[i].size()>1){idx=i;break;}
    if(idx==-1){
        Graph h(g.size());
        for(int i=0;i<(int)p.size();++i)for(int j=0;j<(int)p.size();++j)
            if(g[p[i][0]]>>p[j][0]&1)h[i]|=1u<<j;
        return h;
    }
    Graph best;
    vector<int> tried;
    for(int u:p[idx]){
        bool twin=false;
        for(int v:tried)if(((g[u]^g[v])&~((1u<<u)|(1u<<v)))==0){twin=true;break;}
        if(twin)continue;
        tried.push_back(u);
        Partition q=p;
        vector<int> rest;for(int v:p[idx])if(v!=u)rest.push_back(v);
        q[idx]={u};q.insert(q.begin()+idx+1,rest);
        Graph h=canonical_rec(g,move(q));
        if(best.empty()||h<best)best=move(h);
    }
    return best;
}
Graph canonical(const Graph& g){
    map<int,vector<int>> groups;for(int i=0;i<(int)g.size();++i)groups[pc(g[i])].push_back(i);
    Partition p;for(auto& kv:groups)p.push_back(kv.second);
    return canonical_rec(g,move(p));
}

struct Target {int q;vector<int>d;};
vector<Target> targets={
{2,{0,0,0,24,96,206,282,252,146,53,11,1}},
{3,{0,0,0,16,64,152,232,225,138,52,11,1}}
};
int binom(int n,int k){if(k<0||k>n)return 0;int b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
vector<int> needed_A(const Target& t,const vector<int>& B){
    int r=B.size()-1,n=t.d.size()-1,q=t.q;
    assert(n==r+q+1);vector<int> z=t.d;
    for(int k=0;k<=r;k++)z[k+q]-=B[k];
    // Divide by x(1+x)^q using its monic leading coefficient.
    vector<int>A(r+1);
    for(int k=r;k>=0;k--){A[k]=z[k+q+1];if(A[k]<B[k]||A[k]>binom(r,k))return {};
        for(int j=0;j<=q;j++)z[k+j+1]-=A[k]*binom(q,j);}
    if(any_of(z.begin(),z.end(),[](int v){return v!=0;}))return {};
    return A;
}
void check(const Graph& g,int& tested,int& admissible,int& matches){
    int r=g.size(),M=1<<r,full=M-1;
    vector<unsigned> cov(M);vector<int>B(r+1);
    for(int S=1;S<M;S++){unsigned b=S&-S;int u=first(b);cov[S]=cov[S^b]|g[u]|b;if(cov[S]==(unsigned)full)B[pc(S)]++;}
    vector<pair<int,vector<int>>> wants;
    for(auto& t:targets)if((int)t.d.size()-1==r+t.q+1){tested++;auto a=needed_A(t,B);if(!a.empty()){admissible++;wants.push_back({t.q,a});}}
    if(wants.empty())return;
    // zeta[undominated mask][size] counts subsets, then sum over masks contained in Y.
    vector<vector<int>>zeta(M,vector<int>(r+1));
    for(int S=0;S<M;S++)zeta[full^cov[S]][pc(S)]++;
    for(int i=0;i<r;i++)for(int Y=0;Y<M;Y++)if(Y>>i&1)for(int k=0;k<=r;k++)zeta[Y][k]+=zeta[Y^(1<<i)][k];
    for(int Y=1;Y<full;Y++){
        bool ok=true;for(int u=0;u<r;u++)if(pc(g[u])+((Y>>u)&1)<2){ok=false;break;}
        if(!ok)continue;
        unsigned reachable=Y;while(true){unsigned old=reachable;for(int u=0;u<r;u++)if(old>>u&1)reachable|=g[u];if(old==reachable)break;}
        if(reachable!=(unsigned)full)continue;
        for(auto& [q,a]:wants)if(zeta[Y]==a){matches++;cout<<"WITNESS q="<<q<<" R=";for(auto u:g)cout<<u<<",";cout<<" Y="<<Y<<endl;}
    }
}
int main(){
    set<Graph>gs{{0}};const int counts[]={0,1,2,4,11,34,156,1044,12346};
    for(int n=2;n<=8;n++){
        set<Graph>next;
        for(auto& g:gs)for(unsigned mask=0;mask<(1u<<(n-1));mask++){
            Graph h=g;for(int u=0;u<n-1;u++)if(mask>>u&1)h[u]|=1u<<(n-1);h.push_back(mask);next.insert(canonical(h));}
        gs=move(next);assert((int)gs.size()==counts[n]);
        if(n>=7){int tested=0,admissible=0,matches=0;for(auto&g:gs)check(g,tested,admissible,matches);cout<<"r="<<n<<" graphs="<<gs.size()<<" tested="<<tested<<" quotient possible="<<admissible<<" matches="<<matches<<endl;assert(!matches);}
    }
}
