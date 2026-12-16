// Exact all-coloring exclusion at n<=6. g++ -O3 -std=c++17 check_mpf_D2_agent45.cpp && ./a.out
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
int n;
vector<pair<int,int>> E;
uint64_t B[8], C[8], hits;
void go(int i){
    if(i < (int)E.size()){
        auto [a,b]=E[i];
        go(i+1);
        B[a]^=1ull<<b; B[b]^=1ull<<a;
        go(i+1);
        B[a]^=1ull<<b; B[b]^=1ull<<a;
        C[a]^=1ull<<b; C[b]^=1ull<<a;
        go(i+1);
        C[a]^=1ull<<b; C[b]^=1ull<<a;
        return;
    }
    int eu=-1,ev=-1,ex=0,ey=0,deg[8]={};
    for(auto [u,v]:E){
        int x=__builtin_popcountll(B[u]&C[v]);
        int y=__builtin_popcountll(B[v]&C[u]);
        if(x==y && x<=1) { deg[u]+=x; deg[v]+=x; }
        else { if(eu>=0)return; eu=u; ev=v; ex=x; ey=y; }
    }
    if(eu<0)return;
    for(int a=0;a<=1;a++){
        if((ex!=a)+(ey!=a)!=1)continue;
        int mn=n;
        for(int u=0;u<n;u++) mn=min(mn,deg[u]+a*(u==eu||u==ev));
        if(mn>=max(1,n-3)) ++hits;
    }
}
int main(){
    for(n=2;n<=6;n++){
        E.clear();
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++) E.push_back({i,j});
        hits=0; go(0);
        cout<<n<<" feasible="<<hits<<endl;
        assert(hits==0);
    }
}
