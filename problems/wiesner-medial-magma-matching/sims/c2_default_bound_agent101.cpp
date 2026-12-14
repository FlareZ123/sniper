// Agent101 C=2 default/rank test, extending Agent40 by supporting one default.
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int N=11,M=8,INF=1000000,BUDGET=12;
using V=array<int,8>; using Row=array<int,8>;using Mat=array<Row,11>;
using Tab=array<array<int,2>,8>;
int pop(int x){return __builtin_popcount((unsigned)x);}
int C2(int x){return x*(x-1)/2;}
struct Key{int D,h,l,m,cap,f; bool operator<(const Key&b)const{return tie(D,h,l,m,cap,f)<tie(b.D,b.h,b.l,b.m,b.cap,b.f);}};
map<Key,Tab> cache;
Tab make(Key a){
 int D=a.D,h=a.h,L=a.l,minor=a.m,cap=a.cap,F=a.f,T=L>0,Q=D+T;Tab out;for(auto &x:out)x.fill(INF);
 if(T&&!cap)return out;
 int r[4]={};
 auto rec=[&](auto&&rec,int i,int used)->void{
  if(i<Q){for(int x=0;x<N;x++)if(!(used>>x&1)){r[i]=x;rec(rec,i+1,used|1<<x);}return;}
  int heavy=0;for(int j=0;j<Q;j++)heavy+=r[j];int left=h-Q,other=-1;
  for(int t=0;t<N;t++)if(!(used>>t&1)){if(other<0)other=t;if(left)heavy+=t,--left;}
  assert(left==0);int mixed=heavy-C2(h)+(T?L*r[D]:0)+minor*other;
  if(mixed>BUDGET)return;
  int cost[4][12];for(int j=0;j<Q;j++){
   vector<int>w={r[j]-1};for(int t=0;t<N;t++)if(!(used>>t&1))w.push_back(r[j]+t-5);
   sort(w.begin(),w.end());int base=0;for(int x:w)base+=min(0,x);cost[j][0]=-base;for(int d=1;d<=N-Q+1;d++)cost[j][d]=cost[j][d-1]+w[d-1];
  }
  for(int sh=0;sh<=(D>=2);sh++)for(int am=0;am<(T?(1<<D):1);am++){
   int deg[4]={};if(D>=2)deg[0]=deg[1]=sh;int penalty=mixed;
   if(!T){} // default pair 0,1 is the only selected default-default edge when sh=1
   for(int j=0;j<Q;j++)for(int k=j+1;k<Q;k++){
    bool take=(T&&k==D)?(am>>j&1):(sh&&j==0&&k==1);
    int w=r[j]+r[k]-5;penalty+=(take?w:0)-min(w,0);
    if(take&&T&&k==D)deg[j]++,deg[k]++;
   }
   if((D>=2&&deg[1]>sh)||(D==3&&deg[2]))continue;
   if(D>=2)penalty+=cost[1][sh-deg[1]];if(D==3)penalty+=cost[2][0];
   if(penalty>BUDGET)continue;
   for(int k=sh;k<8;k++){
    if(k<deg[0]||k-deg[0]>N-Q+1)continue;
    int H[3]={1+k,1+sh,1};bool ok=true;
    for(int j=0;j<D;j++)for(int v=0;v<D;v++)if(r[j]<r[v]&&H[j]<H[v])ok=false;
    if(!ok)continue;
    int p=penalty+cost[0][k-deg[0]];if(p>BUDGET)continue;
    if(!T){out[k][sh]=min(out[k][sh],p);continue;}
    for(int q=deg[D];q<=11&&q-deg[D]<=N-Q+1;q++){
     if(!(cap>>q&1))continue;
     int Hs=1+L+q;bool ok2=true;
     for(int j=0;j<D;j++){
      if((r[j]<r[D]&&H[j]<Hs)||(r[j]>r[D]&&H[j]>Hs))ok2=false;
      int inc=min(H[j]-1,L+q);if(inc>F+1||(inc==F+1&&!(am>>j&1)))ok2=false;
     }
     if(ok2)out[k][sh]=min(out[k][sh],p+cost[D][q-deg[D]]);
    }
   }
  }
 };rec(rec,0,0);return out;
}
const Tab& get(Key k){auto it=cache.find(k);if(it==cache.end())it=cache.emplace(k,make(k)).first;return it->second;}
struct Opt{array<int,3>d;int mask,cost;};
vector<Opt> opts(const Tab&t,array<int,3>caps,int D){vector<Opt> out;if(t[0][0]<=BUDGET)out.push_back({{0,0,0},0,t[0][0]});
 for(int i=0;i<D;i++)for(int k=1;k<=caps[i];k++){
  array<int,3>v={0,0,0};v[i]=k;if(t[k][0]<=BUDGET)out.push_back({v,0,t[k][0]});
  for(int j=0;j<D;j++)if(j!=i&&caps[j]>=1&&t[k][1]<=BUDGET){v[j]=1;int bit=(i+j==1)?1:(i+j==2)?2:4;out.push_back({v,bit,t[k][1]});v[j]=0;}
 }
 return out;
}
// All possible degrees of each colour in a row (independent projection of exact B comparisons).
V rowmask(const V&s,const V&h,const Row&u){
 V res={};int um=0;for(int z=0;z<8;z++)if(u[z])um|=1<<z;
 for(int mask=um;mask<256;mask=(mask+1)|um){
  for(int star=max(u[0],int(bool(mask&1)));star<=((mask&1)?6:0);star++){
   int lo[8],hi[8];lo[0]=hi[0]=star;int tl=star,th=star;bool ok=true;
   for(int b=0;b<8;b++){
    int off=pop((mask&s[b])&~(1|(1<<b)));
    if(!b){if(star+off>9)ok=false;continue;}
    int c=9-star-off;lo[b]=max(u[b],int(bool(mask>>b&1)));hi[b]=(mask>>b&1)?(c<h[b]?c:19):0;
    if(lo[b]>hi[b]||c<0)ok=false;tl+=lo[b];th+=hi[b];
   }
   if(!ok||tl>19||th<19)continue;
   for(int z=0;z<8;z++){
    int mn=max(lo[z],19-(th-hi[z]))-u[z],mx=min(hi[z],19-(tl-lo[z]))-u[z];
    for(int q=max(0,mn);q<=min(11,mx);q++)res[z]|=1<<q;
   }
  }
  if(mask==255)break;
 }
 return res;
}
map<Row,V> qcache;
map<vector<int>,int> dpcache;
V old_s={};
int solve(V s,Mat u){
 if(s!=old_s)qcache.clear(),old_s=s;
 V h,delta;int D=0;for(int b=0;b<8;b++)h[b]=12-pop(s[b]),delta[b]=11-h[b]-(b!=0&&(s[b]&1));
 for(auto&r:u)if(r==Row{1,1,1,1,1,1,1,1})D++;
 assert(D>=1&&D<=3);
 array<V,11> caps;for(int i=0;i<N;i++){auto it=qcache.find(u[i]);if(it==qcache.end())it=qcache.emplace(u[i],rowmask(s,h,u[i])).first;caps[i]=it->second;if(!caps[i][0])return INF;}
 Tab tables[8];int base=0;for(int z=0;z<8;z++){
  vector<int> anchors;for(int i=0;i<N;i++)if(u[i][z]>1)anchors.push_back(i);assert(anchors.size()<=2);
  if(anchors.empty())tables[z]=get(Key{D,h[z],0,0,0,0});else{
   bool first=true;for(int i:anchors){int l=u[i][z]-1,m=0;for(int j:anchors)if(i!=j)m+=u[j][z]-1;
    int f=0;for(int b=0;b<8;b++)if(!u[i][b])f++;
    const Tab&t=get(Key{D,h[z],l,m,caps[i][z],f});if(first){tables[z]=t;first=false;}else for(int k=0;k<8;k++)for(int a=0;a<2;a++)tables[z][k][a]=max(tables[z][k][a],t[k][a]);
   }
  }
  int best=INF;for(auto&a:tables[z])for(int x:a)best=min(best,x);base+=best;
 }
 if(base>BUDGET)return base;
 // Sort nonstar columns by their exact default-option data; order does not affect the DP.
 vector<vector<int>> parts;for(int z=1;z<8;z++){vector<int> part{delta[z]};for(auto&a:tables[z])for(int x:a)part.push_back(min(x,BUDGET+1));parts.push_back(part);}sort(parts.begin(),parts.end());
 vector<int> key{D};for(auto&a:tables[0])for(int x:a)key.push_back(min(x,BUDGET+1));for(auto&part:parts)key.insert(key.end(),part.begin(),part.end());
 auto found=dpcache.find(key);if(found!=dpcache.end())return found->second;
 int best=INF;
 constexpr int SZ=12*12*12*8;static int dp[SZ],nd[SZ];auto ix=[](int a,int b,int c,int mask){return ((a*12+b)*12+c)*8+mask;};
 int fullmask=D==3?7:(D==2?1:0);
 for(auto star:opts(tables[0],{5,5,5},D)){
  if((D>=2&&star.d[0]<star.d[1])||(D==3&&star.d[1]<star.d[2]))continue;
  fill(dp,dp+SZ,INF);vector<int>active,next;int init=ix(star.d[0],star.d[1],star.d[2],star.mask);dp[init]=star.cost;active.push_back(init);
  for(int z=1;z<8;z++){
   array<int,3> cp={0,0,0};for(int i=0;i<D;i++)cp[i]=max(0,7-star.d[i]-delta[z]);
   auto op=opts(tables[z],cp,D);fill(nd,nd+SZ,INF);next.clear();
   for(int id:active){int m=id%8,v=id/8,c=v%12;v/=12;int b=v%12,a=v/12;int old=dp[id];
    for(auto&o:op)if(old+o.cost<=BUDGET&&!(o.mask&m)&&a+o.d[0]<=11&&b+o.d[1]<=11&&c+o.d[2]<=11){int id2=ix(a+o.d[0],b+o.d[1],c+o.d[2],m|o.mask);if(nd[id2]==INF)next.push_back(id2);nd[id2]=min(nd[id2],old+o.cost);}
   }
   copy(nd,nd+SZ,dp);active.swap(next);if(active.empty())break;
  }
  best=min(best,dp[ix(11,D>=2?11:0,D==3?11:0,fullmask)]);
 }
 dpcache.emplace(move(key),best);return best;
}
int main(int argc,char**argv){int i;V s;Mat u;int cnt=0,shard=0,mod=1;if(argc>2)shard=atoi(argv[1]),mod=atoi(argv[2]);while(cin>>i){for(int&x:s)cin>>x;for(auto&r:u)for(int&x:r)cin>>x;if(i%mod!=shard)continue;int v=solve(s,u);if(v<=BUDGET){cout<<i<<' '<<v;for(auto&r:u)for(int x:r)cout<<' '<<x;cout<<'\n';}cnt++;if(cnt%10000==0)cerr<<cnt<<' '<<cache.size()<<" dp "<<dpcache.size()<<'\n';}cerr<<"DONE "<<cnt<<" cached "<<cache.size()<<" dp "<<dpcache.size()<<'\n';return 0;}

