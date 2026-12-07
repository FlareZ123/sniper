// Exact graph-cover census, C++17; no graph-library dependency.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;
int bit[8][8];
U edge(int i,int j){return U(1)<<bit[i][j];}
int cnt(U m){return __builtin_popcount(m);}
U canonical(U m,int n){
    vector<int> deg(n,0),p(n);
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
        if(m&edge(i,j))deg[i]++,deg[j]++;
    iota(p.begin(),p.end(),0);
    sort(p.begin(),p.end(),[&](int a,int b){return deg[a]!=deg[b]?deg[a]<deg[b]:a<b;});
    vector<pair<int,int>> blocks;
    for(int i=0;i<n;){int j=i+1;while(j<n&&deg[p[j]]==deg[p[i]])j++;
        blocks.push_back({i,j});i=j;}
    U best=UINT32_MAX;
    auto rec=[&](auto&& self,int k)->void{
        if(k==(int)blocks.size()){
            U a=0;
            for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
                if(m&edge(p[i],p[j]))a|=edge(i,j);
            best=min(best,a);return;
        }
        auto [i,j]=blocks[k];
        do{self(self,k+1);}while(next_permutation(p.begin()+i,p.begin()+j));
    };
    rec(rec,0);return best;
}
struct Clique{U mask;int cost;};
vector<Clique> cliques,triangles;
unordered_map<uint64_t,bool> cache,tc;
bool cover(U m,int b,bool tri){
    int e=cnt(m);
    if(e<=b)return true;
    if(b<=0||2*e>3*b)return false;
    auto &C=tri?tc:cache;
    uint64_t key=(uint64_t(m)<<5)|b;
    auto it=C.find(key);if(it!=C.end())return it->second;
    for(auto c:tri?triangles:cliques){
        U take=m&c.mask;
        if(c.cost<=b&&cnt(take)>c.cost&&cover(m^take,b-c.cost,tri))
            return C[key]=true;
    }
    return C[key]=false;
}
int main(){
    int k=0;U full=0;
    for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
        bit[i][j]=bit[j][i]=k++;full|=edge(i,j);}
    int costs[]={0,0,1,2,4,5,6,6,6};
    for(int s=0;s<256;s++)if(cnt(s)>=3 && cnt(s)<=4){
        U m=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)
            if((s>>i&1)&&(s>>j&1))m|=edge(i,j);
        cliques.push_back({m,costs[cnt(s)]});
        if(cnt(s)==3)triangles.push_back({m,2});
    }
    sort(cliques.begin(),cliques.end(),[](auto a,auto b){return cnt(a.mask)-a.cost>cnt(b.mask)-b.cost;});
    unordered_set<U> prev{0};
    int expect[]={0,1,2,4,11,34,156,1044};
    for(int n=2;n<=7;n++){
        unordered_set<U> next;
        for(U m:prev)for(int s=0;s<(1<<(n-1));s++){
            U a=m;for(int i=0;i<n-1;i++)if(s>>i&1)a|=edge(i,n-1);
            next.insert(canonical(a,n));
        }
        assert((int)next.size()==expect[n]);
        prev=move(next);cout<<n<<" vertices: "<<prev.size()<<" classes\n";
    }
    array<int,29> total{},fail{},tfail{};unordered_set<U> residual;
    for(U m:prev)for(int s=0;s<128;s++){
        U a=m;for(int i=0;i<7;i++)if(s>>i&1)a|=edge(i,7);
        int e=cnt(a);total[e]++;
        if(!cover(a,16,false)){
            fail[e]++;U c=canonical(a,8);residual.insert(c);
        }
        if(e<=22&&!cover(a,16,true)){tfail[e]++;assert(false);}
    }
    int f=accumulate(fail.begin(),fail.end(),0);
    assert(accumulate(total.begin(),total.end(),0)==133632);
    assert(f==234&&residual.size()==20);
    const int expected[]={0,0,0,0,0,0,10,110,75,30,8,1};
    for(int e=17;e<=28;e++)assert(fail[e]==expected[e-17]);
    unordered_set<U> r23;
    for(U a:residual)if(cnt(a)==23)r23.insert(a);
    unordered_set<U> expected23{
        canonical(full^edge(0,1)^edge(0,2)^edge(1,3)^edge(2,4)^edge(3,4),8),
        canonical(full^edge(0,1)^edge(0,2)^edge(1,3)^edge(2,3)^edge(4,5),8),
        canonical(full^edge(0,1)^edge(0,2)^edge(0,3)^edge(4,5)^edge(6,7),8)};
    assert(r23==expected23);
    for(int e=17;e<=28;e++)cout<<e<<" edges: "<<total[e]<<" extensions, "<<fail[e]<<" uncovered\n";
    cout<<"Weighted K4 census failures "<<f<<" isomorphism classes "<<residual.size()<<"\n";
    for(U r:residual)if(cnt(r)==23){cout<<"23-edge residual missing:";for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)if(!(r&edge(i,j)))cout<<" "<<i<<j;cout<<"\n";}
}
