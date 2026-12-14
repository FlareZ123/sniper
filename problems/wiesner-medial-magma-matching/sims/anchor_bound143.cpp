#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int N=11,M=8,INF=1000000;
using V=array<int,3>;
struct Key {int L,h,cap; bool operator<(const Key&b)const{return tie(L,h,cap)<tie(b.L,b.h,b.cap);}};
// Exact independent per-colour relaxed regret, conditioned on three default rows
// and the anchor. Degree types: (k,0,0), (k,1,0). Defaults are interchangeable.
using Tab=array<array<int,2>,8>;
map<Key,Tab> cache;
Tab make(int L,int h,int cap){
 Tab out;for(auto &a:out)a.fill(INF);
 for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(b!=a)for(int c=0;c<N;c++)if(c!=a&&c!=b)for(int s=0;s<N;s++)if(s!=a&&s!=b&&s!=c){
  int r[4]={a,b,c,s};
  // Heavy column must contain all 3 defaults plus the anchor. Fill other ranks cheaply.
  int heavy=a+b+c+s,left=h-4;
  for(int t=0;t<N&&left;t++)if(t!=a&&t!=b&&t!=c&&t!=s)heavy+=t,--left;
  assert(left==0);heavy-=h*(h-1)/2;
  int mixed=heavy+L*s;
  int cost[4][9];
  for(int i=0;i<4;i++){
   vector<int> w={r[i]-1};for(int t=0;t<N;t++)if(t!=a&&t!=b&&t!=c&&t!=s)w.push_back(r[i]+t-5);
   sort(w.begin(),w.end());int base=0;for(int u:w)base+=min(u,0);cost[i][0]=-base;for(int d=1;d<=8;d++)cost[i][d]=cost[i][d-1]+w[d-1];
  }
  // Internal default-default edges: only the shared pair (a,b), if present.
  for(int sh=0;sh<=1;sh++)for(int am=0;am<8;am++){
   int deg[4]={sh,sh,0,0};int penalty=mixed;
   for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
    bool take=(j==3)?(am>>i&1):(sh&&i==0&&j==1);
    int w=r[i]+r[j]-5;penalty+=(take?w:0)-min(w,0);
    if(take&&j==3)deg[i]++,deg[j]++;
   }
   if(deg[1]>sh||deg[2])continue;
   penalty+=cost[1][sh-deg[1]]+cost[2][0];
   for(int k=sh;k<8;k++){
    if(k<deg[0]||k-deg[0]>8)continue;
    int H[3]={1+k,1+sh,1};bool ok=true;
    for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(r[i]<r[j]&&H[i]<H[j])ok=false;
    if(!ok)continue;
    for(int q=deg[3];q<=11&&q-deg[3]<=8;q++){
     if(!(cap>>q&1))continue;
     int Hs=1+L+q;bool ok2=true;
     for(int i=0;i<3;i++){
      if((r[i]<s&&H[i]<Hs)||(r[i]>s&&H[i]>Hs))ok2=false;
      if(min(H[i]-1,L+q)>L+1)ok2=false;
      if(min(H[i]-1,L+q)==L+1&&!(am>>i&1))ok2=false; // each default-anchor pair
     }
     if(!ok2)continue;
     out[k][sh]=min(out[k][sh],penalty+cost[0][k-deg[0]]+cost[3][q-deg[3]]);
    }
   }
  }
 }
 return out;
}
const Tab& get(int L,int h,int cap){Key key{L,h,cap};auto i=cache.find(key);if(i==cache.end())i=cache.emplace(key,make(L,h,cap)).first;return i->second;}
int pop(int x){return __builtin_popcount((unsigned)x);}
// All possible default degree triples and their minimum regret, with star cap/other comparisons.
struct Opt{V d;int mask,cost;};
vector<Opt> opts(const Tab&t,V caps){vector<Opt> out;out.push_back({{0,0,0},0,t[0][0]});
 for(int i=0;i<3;i++)for(int k=1;k<=caps[i];k++){
  V v={0,0,0};v[i]=k;out.push_back({v,0,t[k][0]});
  for(int j=0;j<3;j++)if(j!=i&&caps[j]>=1){v[j]=1;int bit=(i+j==1)?1:(i+j==2)?2:4;out.push_back({v,bit,t[k][1]});v[j]=0;}
 }
 return out;
}
// Exact row-local anchor-degree feasibility against all eight B rows.
// This ignores other A rows and AA symmetry, so is necessary only.
int qmask(array<int,8> masks,int z,const int*h){
 int u[8]={};for(int b=0;b<8;b++)u[(b!=z&&(masks[b]>>z&1))?z:b]++;
 int res=0;
 for(int s=u[0];s<=6;s++)for(int mask=0;mask<256;mask++){
  if(bool(mask&1)!=bool(s))continue;
  int lo[8],hi[8];lo[0]=hi[0]=s;bool ok=true;
  for(int b=0;b<8;b++){
   if(!(mask>>b&1)&&u[b])ok=false;
   int off=pop((mask&masks[b])&~(1|(1<<b)));
   if(!b){if(s+off>9)ok=false;continue;}
   int c=9-s-off;
   lo[b]=max(u[b],int(bool(mask>>b&1)));hi[b]=(mask>>b&1)?(c<h[b]?c:19):0;
   if(lo[b]>hi[b]||c<0)ok=false;
  }
  if(!ok)continue;
  int tl=0,th=0;for(int b=0;b<8;b++)if(b!=z)tl+=lo[b],th+=hi[b];
  int mn=max(lo[z],19-th)-u[z],mx=min(hi[z],19-tl)-u[z];
  for(int q=max(0,mn);q<=min(11,mx);q++)res|=1<<q;
 }
 return res;
}
int solve(array<int,8> masks){
 int h[8],L[8]={},delta[8];for(int b=0;b<8;b++){h[b]=12-pop(masks[b]);delta[b]=11-h[b]-(b!=0&&(masks[b]&1));for(int z=0;z<8;z++)if(z!=b&&(masks[b]>>z&1))L[z]++;}
 for(int z=0;z<8;z++)if(!L[z])return INF; // C=0 => all 8 touched anchor colours
 const Tab* tab[8];for(int z=0;z<8;z++)tab[z]=&get(L[z],h[z],qmask(masks,z,h));
 int best=INF;
 constexpr int SZ=12*12*12*8;static int dp[SZ],nd[SZ];
 auto ix=[](int a,int b,int c,int mask){return ((a*12+b)*12+c)*8+mask;};
 for(auto star:opts(*tab[0],{5,5,5})){
  // By permuting defaults, keep a single ordering of star degrees.
  if(star.d[0]<star.d[1]||star.d[1]<star.d[2]||star.cost>=INF)continue;
  fill(dp,dp+SZ,INF);dp[ix(star.d[0],star.d[1],star.d[2],star.mask)]=star.cost;
  for(int z=1;z<8;z++){
   V caps;for(int i=0;i<3;i++)caps[i]=max(0,7-star.d[i]-delta[z]);
   auto op=opts(*tab[z],caps);fill(nd,nd+SZ,INF);
   for(int a=0;a<12;a++)for(int b=0;b<12;b++)for(int c=0;c<12;c++)for(int m=0;m<8;m++){
    int old=dp[ix(a,b,c,m)];if(old>=INF)continue;
    for(auto &o:op)if(!(o.mask&m)&&a+o.d[0]<=11&&b+o.d[1]<=11&&c+o.d[2]<=11){int id=ix(a+o.d[0],b+o.d[1],c+o.d[2],m|o.mask);nd[id]=min(nd[id],old+o.cost);}
   }
   copy(nd,nd+SZ,dp);
  }
  best=min(best,dp[ix(11,11,11,7)]);
 }
 return best;
}
int main(int argc,char**argv){array<int,8> a;int i=0;map<int,int> hist;while(cin>>a[0]){for(int j=1;j<8;j++)cin>>a[j];if(argc>1&&i!=atoi(argv[1])){i++;continue;}int v=solve(a);hist[v]++;cout<<i<<' '<<v<<'\n';i++;}for(auto [v,n]:hist)cerr<<v<<' '<<n<<'\n';cerr<<"cached "<<cache.size()<<'\n';}
