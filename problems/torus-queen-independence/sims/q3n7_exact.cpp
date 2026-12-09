// Exact maximum independent set for 3D toroidal queens on Z_7^3.
// Standard C++17 only. Solve maximum clique in the safe-difference graph.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using namespace std;

constexpr int q=7, N=q*q*q, W=(N+63)/64;
using Vec=array<int,3>;
struct Bits {
    uint64_t w[W]{};
    void set(int i){w[i>>6]|=1ULL<<(i&63);}
    void reset(int i){w[i>>6]&=~(1ULL<<(i&63));}
    bool test(int i)const{return (w[i>>6]>>(i&63))&1ULL;}
    bool any()const{for(int i=0;i<W;i++)if(w[i])return true;return false;}
    int count()const{int s=0;for(int i=0;i<W;i++)s+=__builtin_popcountll(w[i]);return s;}
    int pop(bool rev){
        if(!rev){for(int i=0;i<W;i++)if(w[i]){int b=__builtin_ctzll(w[i]);w[i]&=w[i]-1;return 64*i+b;}}
        else{for(int i=W-1;i>=0;i--)if(w[i]){int b=63-__builtin_clzll(w[i]);w[i]&=~(1ULL<<b);return 64*i+b;}}
        return -1;
    }
    Bits operator&(const Bits&b)const{Bits r;for(int i=0;i<W;i++)r.w[i]=w[i]&b.w[i];return r;}
    void andNot(const Bits&b){for(int i=0;i<W;i++)w[i]&=~b.w[i];}
};
Vec vertices[N];
Bits adj[N];
unordered_set<int> queenDisplacements;
int mod7(int x){x%=q;return x<0?x+q:x;}
int encode(int x,int y,int z){return x*q*q+y*q+z;}

void buildGraph(){
    set<Vec> dirs;
    for(int x=-1;x<=1;x++)for(int y=-1;y<=1;y++)for(int z=-1;z<=1;z++){
        if(x==0&&y==0&&z==0)continue;
        int first=x?x:(y?y:z);
        dirs.insert(first>0?Vec{x,y,z}:Vec{-x,-y,-z});
    }
    if(dirs.size()!=13)throw runtime_error("direction count");
    for(const Vec&e:dirs)for(int t=1;t<q;t++)
        queenDisplacements.insert(encode(mod7(t*e[0]),mod7(t*e[1]),mod7(t*e[2])));
    if(queenDisplacements.size()!=78)throw runtime_error("move count");
    int id=0;
    for(int x=0;x<q;x++)for(int y=0;y<q;y++)for(int z=0;z<q;z++)vertices[id++]={x,y,z};
    for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
        int dx=mod7(vertices[j][0]-vertices[i][0]);
        int dy=mod7(vertices[j][1]-vertices[i][1]);
        int dz=mod7(vertices[j][2]-vertices[i][2]);
        if(!queenDisplacements.count(encode(dx,dy,dz))){adj[i].set(j);adj[j].set(i);}
    }
    for(int i=0;i<N;i++)if(adj[i].count()!=264)throw runtime_error("safe degree");
}

// Translation fixes one clique vertex at 0. Its stabilizer contains coordinate
// permutations, independent sign changes, and common multiplication by F_7^*.
Vec canonical(Vec v){
    array<int,3> perm={0,1,2};
    Vec best={q,q,q};
    do{
        for(int mask=0;mask<8;mask++)for(int lam=1;lam<q;lam++){
            Vec w{};
            for(int i=0;i<3;i++){
                int sign=(mask&(1<<i))?-1:1;
                w[i]=mod7(lam*sign*v[perm[i]]);
            }
            if(w<best)best=w;
        }
    }while(next_permutation(perm.begin(),perm.end()));
    return best;
}
map<Vec,int> orbitCounts(){
    map<Vec,int> counts;
    for(int x=0;x<q;x++)for(int y=0;y<q;y++)for(int z=0;z<q;z++)
        if(x||y||z)++counts[canonical({x,y,z})];
    return counts;
}
struct Stats{long long nodes=0,branches=0,prunes=0;int best=0;vector<int>witness;};
void colorSort(const Bits&P,vector<int>&order,vector<int>&bounds,bool rev){
    Bits U=P;int color=0;
    while(U.any()){
        ++color;Bits A=U;
        while(A.any()){
            int v=A.pop(rev);order.push_back(v);bounds.push_back(color);
            U.reset(v);A.andNot(adj[v]);
        }
    }
}
void expand(vector<int>&R,Bits P,Stats&s,bool rev){
    ++s.nodes;vector<int>order,bounds;order.reserve(N);bounds.reserve(N);
    colorSort(P,order,bounds,rev);
    for(int i=(int)order.size()-1;i>=0;i--){
        if((int)R.size()+bounds[i]<=s.best){++s.prunes;return;}
        int v=order[i];if(!P.test(v))continue;++s.branches;R.push_back(v);
        Bits P2=P&adj[v];
        if(P2.any())expand(R,P2,s,rev);
        else if((int)R.size()>s.best){s.best=R.size();s.witness=R;}
        R.pop_back();P.reset(v);
    }
}
Stats solve(bool rev){
    Stats s;vector<int>R;int origin=encode(0,0,0);
    for(const auto&entry:orbitCounts()){
        Vec v=entry.first;int j=encode(v[0],v[1],v[2]);
        if(!adj[origin].test(j))continue;
        R={origin,j};Bits P=adj[origin]&adj[j];s.best=max(s.best,2);
        expand(R,P,s,rev);
    }
    return s;
}
bool verify(const vector<int>&w){
    if(w.size()!=19)return false;
    for(int i=0;i<(int)w.size();i++)for(int j=i+1;j<(int)w.size();j++){
        int dx=mod7(vertices[w[j]][0]-vertices[w[i]][0]);
        int dy=mod7(vertices[w[j]][1]-vertices[w[i]][1]);
        int dz=mod7(vertices[w[j]][2]-vertices[w[i]][2]);
        if(queenDisplacements.count(encode(dx,dy,dz)))return false;
    }
    return true;
}
void printStats(const char*label,const Stats&s){
    cout<<label<<": Q_3(7)="<<s.best<<", nodes="<<s.nodes
        <<", branches="<<s.branches<<", color_prunes="<<s.prunes<<"\n";
    cout<<"witness:";
    for(int i:s.witness)cout<<" ("<<vertices[i][0]<<","<<vertices[i][1]<<","<<vertices[i][2]<<")";
    cout<<"\n";
}
int main(){
    auto start=chrono::steady_clock::now();buildGraph();
    auto counts=orbitCounts();int safeRoots=0,total=0;
    cout<<"stabilizer_orbits:";
    for(const auto&e:counts){
        total+=e.second;cout<<" ("<<e.first[0]<<","<<e.first[1]<<","<<e.first[2]<<"):"<<e.second;
        if(adj[0].test(encode(e.first[0],e.first[1],e.first[2])))++safeRoots;
    }
    if(total!=N-1)throw runtime_error("orbit partition");
    cout<<"\nvertices=343, queen_degree=78, safe_degree=264, stabilizer_orbits="
        <<counts.size()<<", safe_root_orbits="<<safeRoots<<"\n";
    Stats low=solve(false),high=solve(true);
    if(low.best!=19||high.best!=19||!verify(low.witness)||!verify(high.witness))
        throw runtime_error("search replay or witness check failed");
    printStats("low-order replay",low);printStats("high-order replay",high);
    cout<<"elapsed_seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
