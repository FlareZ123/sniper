// Independent exact finite base for Zhang--Li Problem 7.
// Generate connected unlabeled graphs by all nonempty one-vertex extensions.
// Canonical key: minimum edge bitstring among all permutations sorted by degree.
// This does not use color refinement or any precomputed graph atlas.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mask=uint16_t;
using Key=uint64_t;
struct Graph {
    int n;
    array<Mask,10> adj{};
    explicit Graph(int n):n(n){}
    void add(int i,int j){ adj[i]|=Mask(1u<<j); adj[j]|=Mask(1u<<i); }
    bool edge(int i,int j)const{return (adj[i]>>j)&1;}
    int degree(int i)const{return __builtin_popcount(unsigned(adj[i]));}
};
Graph decode(int n,Key key){
    Graph g(n);int b=0;
    for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++b)if((key>>b)&1)g.add(i,j);
    return g;
}
Key canonical(const Graph&g){
    array<int,10> p{},degree{};for(int i=0;i<g.n;++i){p[i]=i;degree[i]=g.degree(i);}
    sort(p.begin(),p.begin()+g.n,[&](int a,int b){return degree[a]!=degree[b]?degree[a]<degree[b]:a<b;});
    // Recursion permutes only vertices in the required next degree class;
    // every degree-ordered labeling occurs exactly once.
    Key best=~Key(0);
    auto visit=[&](auto&&self,int i,Key key)->void{
        if(i==g.n){best=min(best,key);return;}
        int end=i+1;while(end<g.n&&degree[p[end]]==degree[p[i]])++end;
        for(int j=i;j<end;++j){swap(p[i],p[j]);Key next=key;
            for(int z=0;z<i;++z)if(g.edge(p[z],p[i])){
                int bit=z*(2*g.n-z-1)/2+(i-z-1);next|=Key(1)<<bit;
            }
            // Every as yet unknown bit is nonnegative, so a partial key
            // already larger than the minimum cannot improve it.
            if(next<best)self(self,i+1,next);
            swap(p[i],p[j]);
        }
    };
    visit(visit,0,0);assert(best!=~Key(0));return best;
}
Graph extend(const Graph&g,Mask s){Graph h=g;int u=h.n++;for(int i=0;i<u;++i)if((s>>i)&1)h.add(i,u);return h;}
bool connected_without(const Graph&g,int omit){
    Mask goal=Mask(((1u<<g.n)-1)&~(1u<<omit));
    Mask reached=Mask(goal&-goal),old=0;
    while(reached!=old){old=reached;for(int i=0;i<g.n;++i)if((old>>i)&1)reached|=g.adj[i]&goal;}
    return reached==goal;
}
bool two_connected(const Graph&g){if(g.n<3)return false;for(int i=0;i<g.n;++i)if(g.degree(i)<2)return false;for(int i=0;i<g.n;++i)if(!connected_without(g,i))return false;return true;}
using Dist=array<array<unsigned char,10>,10>;
Dist distances(const Graph&g){
    Dist d{};const unsigned full=(1u<<g.n)-1;
    for(int a=0;a<g.n;++a){unsigned seen=1u<<a,front=seen;int r=0;
        while(seen!=full){unsigned next=0;while(front){int i=__builtin_ctz(front);front&=front-1;next|=g.adj[i];}
            front=next&~seen;assert(front);seen|=front;++r;
            for(unsigned x=front;x;x&=x-1)d[a][__builtin_ctz(x)]=r;
        }
    }return d;
}
int gap(const Graph&g){
    const auto d=distances(g);int sum=0;
    for(int i=0;i<g.n;++i)for(int j=i+1;j<g.n;++j){sum-=d[i][j];
        if(g.edge(i,j)){int left=0,right=0;for(int a=0;a<g.n;++a){left+=d[a][i]<d[a][j];right+=d[a][i]>d[a][j];}sum+=left*right;}
    }return sum;
}
// Independent direct good-edge count, checked on every retained small graph
// and each final extension. This also guards against a mistaken gap formula.
int gap_pair(const Graph&g){
    const auto d=distances(g);int ans=0;
    for(int a=0;a<g.n;++a)for(int b=a+1;b<g.n;++b){int good=0;
        for(int i=0;i<g.n;++i)for(int j=i+1;j<g.n;++j)if(g.edge(i,j)){
            good+=((d[a][i]<d[a][j]&&d[b][i]>d[b][j])||(d[a][i]>d[a][j]&&d[b][i]<d[b][j]));
        }assert(good>=d[a][b]);ans+=good-d[a][b];
    }return ans;
}
Graph exceptional(int n,int t){Graph g(n);for(int i=0;i<n-1;++i)for(int j=i+1;j<n-1;++j)g.add(i,j);for(int i=0;i<t;++i)g.add(i,n-1);return g;}
Graph double_clique(int r,int s){Graph g(4+r+s);for(int i=0;i<4;++i)g.add(i,(i+1)%4);for(int i=4;i<4+r;++i){g.add(0,i);g.add(1,i);for(int j=4;j<i;++j)g.add(j,i);}for(int i=4+r;i<g.n;++i){g.add(1,i);g.add(2,i);for(int j=4+r;j<i;++j)g.add(j,i);}return g;}
Graph chain_cone(const vector<int>&sizes){
    int n=2;for(int s:sizes)n+=s-1;Graph g(n);int last=1,next=2;
    for(int s:sizes){vector<int> C{last};for(int j=1;j<s;++j)C.push_back(next++);for(int i=0;i<s;++i)for(int j=i+1;j<s;++j)g.add(C[i],C[j]);last=C.back();}
    assert(next==n);for(int i=1;i<n;++i)g.add(0,i);return g;
}
int main(){
    set<Key> cur{0};const int known[]={0,1,1,2,6,21,112,853,11117};
    for(int n=2;n<=8;++n){set<Key> next;for(Key x:cur){Graph g=decode(n-1,x);for(Mask s=1;s<(1u<<(n-1));++s)next.insert(canonical(extend(g,s)));}cur.swap(next);cout<<"connected "<<n<<" "<<cur.size()<<endl;assert(int(cur.size())==known[n]);}
    set<Key> small9;uint64_t trials9=0,biconn9=0,smallLabels9=0;map<int,int> hist;
    for(Key x:cur){Graph g=decode(8,x);for(Mask s=1;s<256;++s){++trials9;Graph h=extend(g,s);if(!two_connected(h))continue;++biconn9;int e=gap(h);if(e>18)continue;assert(e==gap_pair(h));++smallLabels9;small9.insert(canonical(h));}}
    for(Key x:small9)++hist[gap(decode(9,x))];
    cout<<"n9 trials "<<trials9<<" biconnected "<<biconn9<<" retained extensions "<<smallLabels9<<" distinct "<<small9.size()<<endl;
    for(auto [e,c]:hist)cout<<"eta9 "<<e<<" count "<<c<<endl;
    set<Key> excluded{canonical(exceptional(10,9)),canonical(exceptional(10,2)),canonical(exceptional(10,8))};
    set<Key> found;uint64_t trials10=0,hits=0;int below=0;
    for(Key x:small9){Graph g=decode(9,x);for(Mask s=1;s<512;++s){if(__builtin_popcount(unsigned(s))<2)continue;
        Graph h=extend(g,s);bool dominated=false;for(int i=0;i<9;++i)if(((s>>i)&1)&&((h.adj[9]|(1u<<9))&~(h.adj[i]|(1u<<i)))==0){dominated=true;break;}if(!dominated)continue;
        ++trials10;assert(two_connected(h));int e=gap(h);assert(e==gap_pair(h));if(e>20)continue;Key key=canonical(h);if(excluded.count(key))continue;if(e<20){++below;cerr<<"unexpected small gap "<<e<<" key "<<key<<endl;}else{++hits;found.insert(key);}
    }}
    set<Key> expected;
    for(int r=0;r<=3;++r){auto g=double_clique(r,6-r);assert(two_connected(g)&&gap_pair(g)==20);assert(!excluded.count(canonical(g)));expected.insert(canonical(g));}
    const vector<vector<int>> chains={{2,2,2,2,2,2,2,2},{3,2,2,2,2,3},{2,2,2,2,2,2,3},{4,2,2,4},{3,2,2,2,4},{2,2,2,2,2,4},{3,2,2,5},{2,2,2,2,5},{2,2,2,6},{2,2,7}};
    for(const auto&s:chains){auto g=chain_cone(s);assert(g.n==10&&two_connected(g)&&gap_pair(g)==20);assert(!excluded.count(canonical(g)));expected.insert(canonical(g));}
    cout<<"n10 tested "<<trials10<<" equality extensions "<<hits<<" distinct "<<found.size()<<" below-bound "<<below<<" expected "<<expected.size()<<endl;
    assert(below==0&&expected.size()==14&&found==expected);
    for(auto x:found)cout<<"key10 "<<x<<endl;
    cout<<"PASS independent exact base, including lower-bound induction seed"<<endl;
}
