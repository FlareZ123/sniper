// Exact enumeration of the small regular triangle-free exceptions.
// g++ -O3 -std=c++17 regular_exception_enum.cpp -o check && ./check
// Normalize N(0)={1,...,d}; sort the rows of its bipartite incidence to
// the other vertices. No quotient by non-neighbor permutations is needed.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int d,n,adj[16],need[16],memo[1<<16];
vector<int> rowsets;
long long tested;
map<int,long long> hist;
int greedy(int mask){
    if(!mask)return 0;
    int &r=memo[mask]; if(r>=0)return r;
    int md=d+1;
    for(int z=mask;z;z&=z-1){int i=__builtin_ctz(z);md=min(md,__builtin_popcount(adj[i]&mask));}
    r=0;
    for(int z=mask;z;z&=z-1){int i=__builtin_ctz(z);if(__builtin_popcount(adj[i]&mask)==md)r=max(r,md*md+greedy(mask^(1<<i)));}
    return r;
}
void eval(){
    for(int i=0;i<n;i++){
        assert(__builtin_popcount(adj[i])==d && !(adj[i]&(1<<i)));
        for(int j=0;j<n;j++)if(adj[i]&(1<<j))assert((adj[j]&(1<<i))&&!(adj[i]&adj[j]));
    }
    ++tested;fill(memo,memo+(1<<n),-1);memo[0]=0;
    hist[greedy((1<<n)-1)]++;
}
// Recursively add every possible graph on the non-neighbors of 0.
// Vertex i chooses exactly its remaining required neighbors among j>i.
void extend(int i){
    if(i==n){eval();return;}
    if(need[i]<0)return;
    if(need[i]==0){extend(i+1);return;}
    int allowed=0;
    for(int j=i+1;j<n;j++)if(need[j]>0&&!(adj[i]&adj[j]))allowed|=1<<j;
    int k=need[i];if(__builtin_popcount(allowed)<k)return;
    for(int sub=allowed;sub;sub=(sub-1)&allowed){
        if(__builtin_popcount(sub)!=k)continue;
        bool good=true;
        for(int z=sub;z;z&=z-1){int j=__builtin_ctz(z);if(adj[j]&sub){good=false;break;}}
        if(!good)continue;
        adj[i]|=sub;need[i]=0;
        for(int z=sub;z;z&=z-1){int j=__builtin_ctz(z);adj[j]|=1<<i;need[j]--;}
        extend(i+1);
        for(int z=sub;z;z&=z-1){int j=__builtin_ctz(z);adj[j]^=1<<i;need[j]++;}
        adj[i]^=sub;need[i]=k;
    }
}
void make(int r,int first){
    if(r>d){extend(d+1);return;}
    for(int j=first;j<(int)rowsets.size();j++){
        int sub=rowsets[j];bool ok=true;
        for(int z=sub;z;z&=z-1){int i=__builtin_ctz(z);if(need[i]==0){ok=false;break;}}
        if(!ok)continue;
        adj[r]=1|sub;
        for(int z=sub;z;z&=z-1){int i=__builtin_ctz(z);adj[i]|=1<<r;need[i]--;}
        make(r+1,j);
        for(int z=sub;z;z&=z-1){int i=__builtin_ctz(z);adj[i]^=1<<r;need[i]++;}
        adj[r]=1;
    }
}
int main(){
    map<pair<int,int>,pair<long long,int>> expected={{{3,6},{1,19}},{{3,8},{16,24}},{{4,8},{1,44}},{{4,9},{0,-1}},{{4,10},{20,52}},{{4,11},{660,58}},{{4,12},{50190,62}}};
    for(d=3;d<=4;d++)for(n=2*d;n<=(d==3?8:12);n++){
        if(d*n%2)continue;
        int s=n-d-1;rowsets.clear();
        for(int sub=1;sub<(1<<s);sub++)if(__builtin_popcount(sub)==d-1)rowsets.push_back(sub<<(d+1));
        fill(adj,adj+16,0);fill(need,need+16,d);
        for(int i=1;i<=d;i++){adj[0]|=1<<i;adj[i]=1;need[i]=d-1;}
        tested=0;hist.clear();make(1,0);
        int best=hist.empty()?-1:hist.rbegin()->first;
        assert(expected.at({d,n})==make_pair(tested,best));
        cout<<"d="<<d<<" n="<<n<<" normalized labeled graphs="<<tested<<" maxD="<<best<<" histogram=";
        for(auto [k,v]:hist)cout<<k<<":"<<v<<",";
        cout<<endl;
    }
    cout<<"PASS\n";
}
