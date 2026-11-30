// Exhaustive finite equality certificates for d=2,p=3. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint32_t; using State=uint64_t;
struct Edge{int dst,cost;};
struct Transfer {
 int m,a,budget; Mask full;
 vector<Mask> masks,blocked,cover;
 unordered_map<Mask,int> maskid;
 vector<State> states;
 unordered_map<State,int> stateid;
 vector<vector<Edge>> adj;
 vector<int> starts;
 Mask rot(Mask x,int r) const {return ((x<<r)|(x>>(m-r)))&full;}
 void generate(Mask x,State state){
   if(!x){states.push_back(state);return;}
   int k=__builtin_ctz(x);x^=Mask(1)<<k;
   for(int row=0;row<4;row++)generate(x,state|(State(1)<<(row*m+k)));
 }
 Transfer(int width,int surplus):m(width),a((m+4)/5),budget(surplus),full((Mask(1)<<m)-1){
   assert(m>=6&&m<=16&&budget>=0);
   for(Mask x=0;x<=full;x++){
     bool ok=true;for(int r=1;r<=3;r++)if(x&rot(x,r))ok=false;
     if(!ok)continue;
     maskid[x]=masks.size();masks.push_back(x);
     Mask c=x,v=x;for(int r=1;r<=3;r++)c|=rot(x,r)|rot(x,m-r);
     for(int r=1;r<=2;r++)v|=rot(x,r)|rot(x,m-r);
     blocked.push_back(c);cover.push_back(v);
     generate(x,0);
   }
   sort(states.begin(),states.end());
   for(int i=0;i<(int)states.size();i++)stateid[states[i]]=i;
   adj.resize(states.size());
   for(int i=0;i<(int)states.size();i++){
     State st=states[i];Mask row[4];for(int j=0;j<4;j++)row[j]=(st>>(j*m))&full;
     Mask recent=row[1]|row[2]|row[3],old=recent|row[0];
     Mask ban=blocked[maskid.at(recent)];int k=__builtin_popcount(old);
     for(int j=0;j<(int)masks.size();j++){
       if((masks[j]&ban)||((cover[maskid.at(old)]|cover[j])!=full))continue;
       int e=k+__builtin_popcount(masks[j])-a;
       if(e<0||e>budget)continue;
       State to=(st>>m)|(State(masks[j])<<(3*m));
       adj[i].push_back({stateid.at(to),e});
     }
     State canon=st;
     for(int r=1;r<m;r++){
       State u=0;for(int j=0;j<4;j++)u|=State(rot(row[j],r))<<(j*m);
       canon=min(canon,u);
     }
     if(canon==st&&!adj[i].empty())starts.push_back(i);
   }
 }
 bool has_strict(int n) const {
   const int INF=1000000;vector<int> dp(states.size(),INF),next(states.size(),INF),active,upcoming;
   for(int start:starts){
     active={start};dp[start]=0;
     for(int j=0;j<n;j++){
       upcoming.clear();
       for(int u:active){
         for(Edge e:adj[u]){
           int cost=dp[u]+e.cost;if(cost>budget)continue;
           if(next[e.dst]==INF)upcoming.push_back(e.dst);
           next[e.dst]=min(next[e.dst],cost);
         }
         dp[u]=INF;
       }
       swap(dp,next);swap(active,upcoming);
       if(active.empty())break;
     }
     if(dp[start]!=INF)return true;
     for(int u:active)dp[u]=INF;
   }
   return false;
 }
};
int main(){
 vector<pair<int,int>> eq={{12,12},{12,16},{12,17},{12,21},{12,22},{13,13},{13,16},{13,17},{13,18},{16,16},{16,17},{16,18},{16,21}};
 for(auto [m,n]:eq){
   int a=(m+4)/5,b=(n+4)/5,s=5*b-n,E=a*s-5;
   assert(E>=0&&m>=4*a&&n>=4*b&&m<=n);
   Transfer T(m,E);bool strict=T.has_strict(n);
   cout<<m<<" "<<n<<" states="<<T.states.size()<<" strict="<<strict<<endl;
   assert(!strict);
 }
 cout<<"All 13 finite equality certificates passed.\n";
}
