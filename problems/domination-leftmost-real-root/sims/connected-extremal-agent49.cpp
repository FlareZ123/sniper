// Exact monotone unsigned-inclusion-exclusion pruning, orders 6..12.
// Build: g++ -std=c++17 -O3 connected-extremal-agent49.cpp -o check
// Run: ./check 12 6
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=unsigned __int128;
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

U powu(unsigned a,int n){U r=1;while(n--)r*=a;return r;}
struct Bound{
    int n; vector<U> w;U threshold;vector<unsigned> cover;
    Bound(int n_,unsigned p,unsigned q):n(n_),w(n+1),threshold(2*powu(p,n)),cover(1u<<n){
        // p/q = s = R-1. Bound is Q^n Z_G(s)>=2 p^n.
        // On this range n<=12, p<=469, q=100, so 3*p^n < 2^128.
        assert(n<=12 && p<=469 && q<=p);
        for(int k=0;k<=n;++k)w[k]=powu(p,n-k)*powu(q,k);
    }
    bool unsafe(const Graph& g){
        U z=w[0];
        array<unsigned,16> closed{};for(int i=0;i<n;++i)closed[i]=g[i]|1u<<i;
        // All terms nonnegative. At any point a partial sum >= threshold is enough.
        for(unsigned m=1;m<(1u<<n);++m){unsigned b=m&-m;cover[m]=cover[m^b]|closed[first(b)];z+=w[pc(cover[m])];if(z>=threshold)return true;}
        return false;
    }
};
vector<int> domination(const Graph& g){
    int n=g.size();unsigned full=(1u<<n)-1;vector<unsigned> cover(1u<<n);vector<int> c(n+1);
    for(unsigned m=1;m<=full;++m){unsigned b=m&-m;int i=first(b);cover[m]=cover[m^b]|g[i]|b;if(cover[m]==full)++c[pc(m)];}
    return c;
}
cpp_int absint(cpp_int x){return x<0?-x:x;}
cpp_int gcdint(cpp_int a,cpp_int b){a=absint(a);b=absint(b);while(b!=0){cpp_int r=a%b;a=b;b=r;}return a;}
cpp_int ipow(int a,int n){cpp_int r=1;while(n--)r*=a;return r;}
bool disk(const vector<int>& c,int p,int q){
    int n=c.size()-1;vector<cpp_int>a(n+1);for(int i=0;i<=n;++i)a[i]=c[i]*ipow(p,i)*ipow(q,n-i);
    for(;n>0;--n){if(absint(a[0])>=absint(a[n]))return false;vector<cpp_int>b(n);cpp_int d=0;for(int i=1;i<=n;++i){b[i-1]=a[n]*a[i]-a[0]*a[n-i];d=gcdint(d,b[i-1]);}assert(d!=0);for(auto& x:b)x/=d;a=move(b);}
    return a[0]!=0;
}
Graph star(int n){Graph g(n);for(int i=1;i<n;++i){g[0]|=1u<<i;g[i]=1;}return canonical(g);}
Graph broom(int n){Graph g(n);for(int i=1;i<n-1;++i){g[0]|=1u<<i;g[i]=1;}g[n-2]|=1u<<(n-1);g[n-1]=1u<<(n-2);return canonical(g);}
void printgraph(const Graph& g){for(auto x:g)cerr<<x<<",";cerr<<"\n";}
int main(int argc,char** argv){
    int maxn=argc>1?stoi(argv[1]):12;
    int mincheck=argc>2?stoi(argv[2]):6;
    assert(6<=mincheck && mincheck<=maxn && maxn<=12);
    const map<int,int> R={{6,314},{7,362},{8,407},{9,450},{10,491},{11,530},{12,569}};
    const int tree_counts[]={0,1,1,1,2,3,6,11,23,47,106,235,551};
    set<Graph> trees{{0}};
    for(int n=2;n<=maxn;++n){
        set<Graph> next;
        for(auto& g:trees)for(int u=0;u<n-1;++u){Graph h=g;h[u]|=1u<<(n-1);h.push_back(1u<<u);next.insert(canonical(h));}
        trees=move(next);assert(trees.size()==(size_t)tree_counts[n]);
        if(n<mincheck)continue;
        int p=R.at(n),q=100;
        assert(ipow(p-q,n-3)<q*ipow(p,n-4)); // g_(n-2)(R)<1
        Bound bound(n,p-q,q);
        auto S=star(n), B=broom(n);
        set<Graph> layer;for(auto& g:trees)if(bound.unsafe(g))layer.insert(g);
        size_t count=0;set<vector<int>> polys;
        cout<<"n="<<n<<" R="<<p<<"/"<<q<<" unsafe trees="<<layer.size()<<endl;
        for(int e=n-1;!layer.empty();++e){
            cout<<" edges="<<e<<" layer="<<layer.size()<<endl;
            set<Graph> nextlayer;
            for(auto& g:layer){
                ++count;
                if(g!=S&&g!=B){auto c=domination(g);if(polys.insert(c).second && !disk(c,p,q)){
                    cerr<<"FAIL n="<<n<<" edges="<<e<<" graph ";printgraph(g);cerr<<"poly ";for(int a:c)cerr<<a<<",";cerr<<"\n";return 1;
                }}
                for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)if(!(g[u]>>v&1)){
                    Graph h=g;h[u]|=1u<<v;h[v]|=1u<<u;
                    if(bound.unsafe(h))nextlayer.insert(canonical(h));
                }
            }
            layer=move(nextlayer);
        }
        cout<<"PASS n="<<n<<" unsafe graphs="<<count<<" checked distinct polynomials="<<polys.size()<<endl;
    }
}
