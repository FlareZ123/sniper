// Exhaustive certificate for the degree-five case of starred iterated treewidth.
// C++17; no external libraries. Vertices are 0,...,n-1, n <= 9.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Code=uint64_t;
int pc(Mask x) { return __builtin_popcount(x); }
int first(Mask x) { return __builtin_ctz(x); }
int bitpos(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
struct Graph {
    int n; array<Mask,9> a{};
    Graph(int n=0): n(n) { assert(0<=n && n<=9); }
    void add(int i,int j){assert(i!=j);a[i]|=1u<<j;a[j]|=1u<<i;}
    Code encode()const{Code c=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(a[i]&(1u<<j))c|=1ull<<bitpos(i,j);return c;}
    static Graph decode(int n,Code c){Graph g(n);for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(c&(1ull<<bitpos(i,j)))g.add(i,j);return g;}
};
// Canonical code: the least code among all orderings with nondecreasing
// vertex degree. Two graphs have equal codes exactly when isomorphic.
Code canon(const Graph& g){
    vector<int> p(g.n), deg(g.n);for(int i=0;i<g.n;i++){p[i]=i;deg[i]=pc(g.a[i]);}
    auto less=[&](int i,int j){return deg[i]<deg[j] || (deg[i]==deg[j] && i<j);};
    sort(p.begin(),p.end(),less);
    vector<pair<int,int>> groups;
    for(int i=0,j;i<g.n;i=j){j=i+1;while(j<g.n&&deg[p[j]]==deg[p[i]])j++;groups.push_back({i,j});}
    Code best=~0ull;
    auto go=[&](auto&& self,int k)->void{
        if(k==(int)groups.size()){
            Code c=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++)if(g.a[p[i]]&(1u<<p[j]))c|=1ull<<bitpos(i,j);
            best=min(best,c);return;
        }
        auto [l,r]=groups[k];do{self(self,k+1);}while(next_permutation(p.begin()+l,p.begin()+r));
    };go(go,0);return best;
}
struct Checker {
    const Graph& g; Mask all; array<int8_t,512> chord{}, memo{}; uint64_t visits=0;
    Checker(const Graph& g):g(g),all((1u<<g.n)-1){chord.fill(-1);memo.fill(-1);chord[0]=memo[0]=1;}
    bool clique(Mask s){for(Mask t=s;t;t&=t-1){int v=first(t);if(s&~(g.a[v]|(1u<<v)))return false;}return true;}
    bool is_chordal(Mask s){
        if(chord[s]>=0)return chord[s];
        // A graph is chordal iff its vertices can be successively removed
        // while their neighbors form a clique (perfect elimination order).
        for(Mask t=s;t;t&=t-1){int v=first(t);if(clique(g.a[v]&s)&&is_chordal(s^(1u<<v)))return chord[s]=1;}
        return chord[s]=0;
    }
    Mask bag(Mask r,int v){
        // Fill-neighbors are vertices reachable from v on paths whose
        // internal vertices are all already eliminated (= all ^ r).
        Mask gone=all^r,seen=0,reached=g.a[v],todo=reached&gone;
        while(todo){int u=first(todo);seen|=1u<<u;reached|=g.a[u];todo=(reached&gone)&~seen;}
        return (reached&r)|(1u<<v);
    }
    bool order(Mask r){
        if(memo[r]>=0)return memo[r];
        visits++;
        for(Mask t=r;t;t&=t-1){int v=first(t);if(is_chordal(bag(r,v))&&order(r^(1u<<v)))return memo[r]=1;}
        return memo[r]=0;
    }
};
int main(){
    set<Code> reps{0}; uint64_t total=0,totalB=0,maxvisits=0;
    for(int n=0;n<=8;n++){
        uint64_t tests=0;
        for(Code code:reps){Graph b=Graph::decode(n,code);
            assert(b.encode()==code);
            for(int i=0;i<n;i++)assert(pc(b.a[i])<=3);
            // v has at most 4 neighbors in B and at most 4 nonneighbors.
            for(Mask s=0;s<(1u<<n);s++){
                if(pc(s)>4 || n-pc(s)>4)continue;
                Graph h=b;h.n=n+1;for(int i=0;i<n;i++)if(s&(1u<<i))h.add(i,n);
                Checker check(h);if(!check.order(check.all)){
                    cerr<<"FAIL n="<<n<<" B="<<code<<" S="<<s<<" H="<<h.encode()<<"\n";return 1;
                }
                maxvisits=max(maxvisits,check.visits);tests++;
            }
        }
        total+=tests;totalB+=reps.size();
        cout<<"B order "<<n<<": "<<reps.size()<<" representatives, "<<tests<<" apex cases PASS\n";
        if(n==8)break;
        set<Code> next;
        // Every (n+1)-vertex subcubic graph is obtained by adding a vertex
        // to an n-vertex subcubic graph with at most 3 eligible neighbors.
        for(Code code:reps){Graph b=Graph::decode(n,code);Mask allowed=0;
            for(int i=0;i<n;i++)if(pc(b.a[i])<3)allowed|=1u<<i;
            for(Mask s=allowed;;s=(s-1)&allowed){
                if(pc(s)<=3){Graph h=b;h.n=n+1;for(int i=0;i<n;i++)if(s&(1u<<i))h.add(i,n);next.insert(canon(h));}
                if(!s)break;
            }
        }
        reps.swap(next);
    }
    cout<<"PASS: "<<totalB<<" subcubic representatives, "<<total<<" apex cases; max elimination states "<<maxvisits<<"\n";
}
