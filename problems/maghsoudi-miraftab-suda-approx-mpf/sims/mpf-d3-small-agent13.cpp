#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <numeric>
using namespace std;
int n,D=3;
vector<pair<int,int>> E;
uint64_t B[8], C[8], hits;
set<uint64_t> targets, types;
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
        if(mn>=max(1,n-1-D)) {
            if(!hits){cout<<" witness B=";for(auto [x,y]:E)if(B[x]>>y&1)cout<<x<<","<<y<<";";cout<<" C=";for(auto [x,y]:E)if(C[x]>>y&1)cout<<x<<","<<y<<";";cout<<" special="<<eu<<","<<ev<<" a="<<a<<"\n";}
            ++hits;
            uint64_t A=0; for(int j=0;j<(int)E.size();++j){auto[x,y]=E[j];int axy=(x==eu&&y==ev)?a:__builtin_popcountll(B[x]&C[y]);if(axy) A|=1ull<<j;} targets.insert(A);
        }
    }
}
int main(int argc,char**argv){
    if(argc>1)D=stoi(argv[1]);
    for(n=2;n<=6;n++){
        E.clear();
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++) E.push_back({i,j});
        hits=0;targets.clear();types.clear();go(0);
        for(auto A:targets){vector<int> p(n);iota(p.begin(),p.end(),0);uint64_t canon=A;do{uint64_t z=0;for(int j=0;j<(int)E.size();++j)if(A>>j&1){auto[x,y]=E[j];auto t=minmax(p[x],p[y]);int k=find(E.begin(),E.end(),make_pair(t.first,t.second))-E.begin();z|=1ull<<k;}canon=min(canon,z);}while(next_permutation(p.begin(),p.end()));types.insert(canon);}
        cout<<"labeled targets="<<targets.size()<<" types="<<types.size()<<" ";for(auto A:types){cout<<"[";for(int j=0;j<(int)E.size();++j)if(A>>j&1)cout<<E[j].first<<","<<E[j].second<<";";cout<<"]";}cout<<"\n";
        cout<<n<<" feasible="<<hits<<endl;
    }
}
