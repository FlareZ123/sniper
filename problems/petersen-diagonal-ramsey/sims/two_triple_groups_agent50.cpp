#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <map>
#include <set>
#include <numeric>
#include <cassert>
using namespace std;
using Adj=array<uint32_t,22>;
Adj p;
void edge(Adj&g,int a,int b){g[a]|=1u<<b;g[b]|=1u<<a;}
bool emb(const Adj&g,int n,const Adj&pat,int k){
    array<uint32_t,10> cand{};for(int i=0;i<k;i++){for(int j=0;j<n;j++)if(__builtin_popcount(g[j])>=__builtin_popcount(pat[i]))cand[i]|=1u<<j;}
    auto rec=[&](auto&&self,array<uint32_t,10> c,int used,int depth)->bool{
        if(depth==k)return true;
        int v=-1,sz=23;for(int j=0;j<k;j++)if(!(used>>j&1)){int s=__builtin_popcount(c[j]);if(s<sz || (s==sz && v>=0 && __builtin_popcount(pat[j]&used)>__builtin_popcount(pat[v]&used))){v=j;sz=s;}}
        for(uint32_t x=c[v];x;x&=x-1){int h=__builtin_ctz(x);auto nc=c;bool ok=true;for(int j=0;j<k;j++)if(!(used>>j&1)&&j!=v){nc[j]&=~(1u<<h);if(pat[v]>>j&1)nc[j]&=g[h];if(!nc[j]){ok=false;break;}}if(ok&&self(self,nc,used|(1<<v),depth+1))return true;}return false;
    };return rec(rec,cand,0,0);
}
bool match3(const Adj&g,int n){auto rec=[&](auto&&self,uint32_t left,int k)->bool{if(k==0)return true;if(__builtin_popcount(left)<2*k)return false;int a=__builtin_ctz(left);left^=1u<<a;for(uint32_t x=g[a]&left;x;x&=x-1)if(self(self,left^(x&-x),k-1))return true;return self(self,left,k);};return rec(rec,(1u<<n)-1,3);}
Adj frommask(int n,int m){Adj a{};int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if(m>>b&1)edge(a,i,j);return a;}
Adj comp(const Adj&a,int n){Adj b{};for(int i=0;i<n;i++)b[i]=((1u<<n)-1)^(1u<<i)^a[i];return b;}
bool clique6(const Adj&a,int n){for(int s=0;s<(1<<n);s++)if(__builtin_popcount((unsigned)s)==6){bool ok=true;for(int i=0;i<n;i++)if(s>>i&1)if((a[i]&s)!=(unsigned)(s^(1<<i))){ok=false;break;}if(ok)return true;}return false;}
struct G{int m;Adj a;};vector<G> good[9];
int canonical(const Adj&a,int n){
    vector<int> v(n);iota(v.begin(),v.end(),0);
    sort(v.begin(),v.end(),[&](int i,int j){int x=__builtin_popcount(a[i]),y=__builtin_popcount(a[j]);return x==y?i<j:x<y;});
    vector<pair<int,int>> blocks;for(int i=0;i<n;){int j=i+1;while(j<n&&__builtin_popcount(a[v[i]])==__builtin_popcount(a[v[j]]))j++;blocks.emplace_back(i,j);i=j;}
    int best=(1<<28)-1;
    auto rec=[&](auto&&self,int t)->void{if(t==(int)blocks.size()){int mask=0,k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,k++)if(a[v[i]]>>v[j]&1)mask|=1<<k;best=min(best,mask);return;}auto [i,j]=blocks[t];do{self(self,t+1);}while(next_permutation(v.begin()+i,v.begin()+j));};
    rec(rec,0);return best;
}
int main(){
    for(int i=0;i<5;i++){edge(p,i,(i+1)%5);edge(p,i,i+5);edge(p,i+5,(i+2)%5+5);}
    Adj c{};for(int i=0;i<6;i++)edge(c,i,(i+1)%6);
    // Hereditary constraints; add one vertex in every possible way, then
    // identify isomorphism types by minimum code among degree-ordered permutations.
    good[1].push_back({0,Adj{}});
    for(int n=2;n<=8;n++){
        set<int> seen;int trials=0;
        for(const auto&prev:good[n-1])for(int x=0;x<(1<<(n-1));x++){
            auto g=prev.a;for(int i=0;i<n-1;i++)if(x>>i&1)edge(g,i,n-1);trials++;
            if(emb(g,n,c,6)||match3(comp(g,n),n)||clique6(g,n))continue;
            int m=canonical(g,n);if(seen.insert(m).second)good[n].push_back({m,frommask(n,m)});
        }
        cout<<"good "<<n<<" attempts "<<trials<<" types "<<good[n].size()<<"\n";
    }
    assert(good[8].empty());
for(int a=1;a<=7;a++)for(int b=a;b<=7;b++){int l=14-a-b;if(l<0||l>6)continue;int trials=0, survive=0;map<int,int> sc;for(auto&u:good[a])for(auto&v:good[b]){
  // fixed red graph on A and high vertices; no red A-L edges.
  Adj red{};for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)edge(red,i,j);for(int i=0;i<a;i++){for(int j=0;j<3;j++)edge(red,8+i,j);for(int j=i+1;j<a;j++)if(u.a[i]>>j&1)edge(red,8+i,8+j);}for(int i=0;i<b;i++){for(int j=3;j<6;j++)edge(red,8+a+i,j);for(int j=i+1;j<b;j++)if(v.a[i]>>j&1)edge(red,8+a+i,8+a+j);}
  int h=8+a+b;if(emb(comp(red,h),h,p,10))continue;
  cout<<"BLUE-SURV "<<a<<" "<<b<<" "<<u.m<<" "<<v.m<<"\n";
  // Each group of size >=2 is red complete to L. A singleton may be exceptional.
  for(int i=8;i<h;i++)if((i<8+a?a:b)>=2)for(int j=h;j<22;j++)edge(red,i,j);
  for(int typ=0;typ<2;typ++){if(typ==1&&l<3)continue;auto g=red;for(int i=0;i<l;i++)for(int j=i+1;j<l;j++)if(!(typ==0?i==0:(i<3&&j<3)))edge(g,h+i,h+j);trials++;if(!emb(g,22,p,10)){survive++;sc[typ]++;if(survive<=5)cout<<"SURV "<<a<<" "<<b<<" "<<l<<" "<<typ<<" "<<u.m<<" "<<v.m<<"\n";}}
}assert(survive==0);cout<<"groups "<<a<<" "<<b<<" "<<l<<" trials "<<trials<<" survive "<<survive<<" star="<<sc[0]<<" triangle="<<sc[1]<<endl;}}
