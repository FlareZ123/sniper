#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <queue>
#include <unordered_map>
#include <vector>
using namespace std;
using u64=uint64_t;
struct Desc {int p,q,d,s,t,a,b,c;}; // c=0 two paths; t=-1 Y, c stem, a,b arms
struct Core {
 int p,q,d,m,h,k;
 vector<int> sites;
 vector<vector<int>> dist;
 vector<array<int,2>> enter;
 vector<array<int,2>> fake;
 vector<array<int,4>> end;
 Core(int p,int q,int d):p(p),q(q),d(d),m(p+q+d-1),h((p-1)/2),k((q-1)/2),dist(m,vector<int>(m,100000)),enter(m),fake(m),end(m){
  for(int x=0;x<m;x++){
   if(x!=0&&x!=p)sites.push_back(x);
   dist[x][x]=0;
  }
  auto edge=[&](int x,int y){dist[x][y]=dist[y][x]=1;};
  for(int x=0;x<p;x++)edge(x,(x+1)%p);
  for(int x=0;x<q;x++)edge(p+x,p+(x+1)%q);
  int x=0; for(int t=1;t<d;t++){int y=p+q+t-1;edge(x,y);x=y;}edge(x,p);
  for(int z=0;z<m;z++)for(int x=0;x<m;x++)for(int y=0;y<m;y++)dist[x][y]=min(dist[x][y],dist[x][z]+dist[z][y]);
  for(int x=0;x<m;x++){
   enter[x]={x<p?x:0,x>=p&&x<p+q?x:p};
   fake[x]={dist[x][enter[x][0]]+h,dist[x][enter[x][1]]+k};
   int i=enter[x][0],j=enter[x][1]-p;
   end[x]={(i+h)%p,(i+h+1)%p,p+(j+k)%q,p+(j+k+1)%q};
  }
 }
 int reflect(int x,int a,int b,bool sw)const{
  if(x<p){x=a&&x?p-x:x;return sw?x+p:x;}
  if(x<p+q){int y=x-p;y=b&&y?q-y:y;return sw?y:y+p;}
  return sw?p+q+d-2-(x-(p+q)):x;
 }
 bool canonicalP(int s,int t,int a,int b)const{
  array<int,4> orig{s,t,a,b};
  for(int sw=0;sw<=int(p==q);sw++)for(int i=0;i<2;i++)for(int j=0;j<2;j++){
   int x=reflect(s,i,j,sw),y=reflect(t,i,j,sw);
   array<int,4> z=x<y?array<int,4>{x,y,a,b}:array<int,4>{y,x,b,a};
   if(z<orig)return false;
  }return true;
 }
 bool canonicalY(int s)const{
  for(int sw=0;sw<=int(p==q);sw++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)if(reflect(s,i,j,sw)<s)return false;
  return true;
 }
};
static inline u64 mix(u64 x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
// encode row in 7-bit digits, nonzero depths; lex not important.
static inline u64 row(int u,int v,int a,int b,int na,int nb){
 int w[6];int k=0;w[k++]=u;w[k++]=v;while(na--)w[k++]=a;while(nb--)w[k++]=b;
 for(int i=1;i<k;i++){int x=w[i],j=i;while(j&&w[j-1]>x){w[j]=w[j-1];j--;}w[j]=x;}
 u64 z=0;for(int i=0;i<k;i++)z=(z<<7)|w[i];return z;
}
struct Key{u64 a,b;bool operator==(const Key&o)const{return a==o.a&&b==o.b;}};
struct Hash{size_t operator()(const Key&k)const{return mix(k.a+0x9e3779b97f4a7c15ULL*k.b);}};
Key deck(const Core&C,int s,int t,int a,int b,int c,vector<u64>*out=nullptr){
 Key H{0,0};
 auto emit=[&](int u,int v,int x,int z){
  auto f=C.fake[x];auto e=C.end[x];
  int na=2,nb=2;
  for(int i=0;i<4;i++){int y=e[i];if(y==0||y==C.p||y==s||y==t){if(i<2)na--;else nb--;}}
  u64 R=row(u,v,f[0]+z,f[1]+z,na,nb);if(out)out->push_back(R);
  H.a+=mix(R);H.b+=mix(R^0x9e3779b97f4a7c15ULL);
 };
 if(c==0){
  for(int x:C.sites)if(x!=s&&x!=t)emit(C.dist[x][s]+a,C.dist[x][t]+b,x,0);
  int D=C.dist[s][t];
  for(int z=1;z<a;z++)emit(a-z,z+D+b,s,z);
  for(int z=1;z<b;z++)emit(z+D+a,b-z,t,z);
 }else{
  for(int x:C.sites)if(x!=s)emit(C.dist[x][s]+c+a,C.dist[x][s]+c+b,x,0);
  for(int z=1;z<c;z++)emit(c-z+a,c-z+b,s,z);
  for(int z=1;z<a;z++)emit(a-z,z+b,s,c+z);
  for(int z=1;z<b;z++)emit(z+a,b-z,s,c+z);
 }
 if(out)sort(out->begin(),out->end());return H;
}
vector<u64> exact(Desc x){Core C(x.p,x.q,x.d);vector<u64> out;deck(C,x.s,x.t,x.a,x.b,x.c,&out);return out;}
// Independent literal BFS bearing-tree shell extraction, used for regression.
vector<u64> literal(Desc x){
 int p=x.p,q=x.q,d=x.d,m=p+q+d-1;vector<vector<int>> adj(m);
 auto edge=[&](int a,int b){adj[a].push_back(b);adj[b].push_back(a);};
 for(int i=0;i<p;i++)edge(i,(i+1)%p);
 for(int i=0;i<q;i++)edge(p+i,p+(i+1)%q);
 int z=0;for(int t=1;t<d;t++){int y=p+q+t-1;edge(z,y);z=y;}edge(z,p);
 auto path=[&](int a,int k){while(k--){int b=adj.size();adj.emplace_back();edge(a,b);a=b;}return a;};
 if(x.c==0){path(x.s,x.a);path(x.t,x.b);}else{int f=path(x.s,x.c);path(f,x.a);path(f,x.b);}
 vector<u64> out;
 for(int r=0;r<(int)adj.size();r++)if(adj[r].size()==2){
  vector<int> dd(adj.size(),-1),ch(adj.size());queue<int> Q;Q.push(r);dd[r]=0;
  while(!Q.empty()){int u=Q.front();Q.pop();for(int v:adj[u])if(dd[v]<0){dd[v]=dd[u]+1;Q.push(v);}}
  for(int u=0;u<(int)adj.size();u++)if(u!=r){int parents=0;for(int v:adj[u])if(dd[v]+1==dd[u]){ch[v]++;parents++;}assert(parents==1);}
  vector<int> w;for(int u=0;u<(int)adj.size();u++)if(u!=r&&!ch[u])w.push_back(dd[u]);sort(w.begin(),w.end());
  u64 R=0;for(int v:w)R=(R<<7)|v;out.push_back(R);
 }
 sort(out.begin(),out.end());return out;
}
void print(Desc x){cout<<"p,q,d,s,t,a,b,c="<<x.p<<","<<x.q<<","<<x.d<<","<<x.s<<","<<x.t<<","<<x.a<<","<<x.b<<","<<x.c<<"\n";}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):24,hi=argc>2?atoi(argv[2]):40;assert(hi<=127);
 for(int n=lo;n<=hi;n++){
 auto start=chrono::steady_clock::now();unordered_map<Key,Desc,Hash> seen;u64 count=0,hashhits=0,coll=0,replays=0;unordered_map<Key,vector<Desc>,Hash> overflow;
 auto test=[&](const Core&C,int s,int t,int a,int b,int c){Desc x{C.p,C.q,C.d,s,t,a,b,c};Key k=deck(C,s,t,a,b,c);count++;
 if(n<=16||count%10007==0){assert(exact(x)==literal(x));replays++;}
 auto [it,newkey]=seen.try_emplace(k,x);if(!newkey){hashhits++;auto current=exact(x);auto check=[&](Desc y){if(exact(y)==current){coll++;cout<<"COLLISION n="<<n<<"\n";print(y);print(x);cout.flush();}};check(it->second);auto &v=overflow[k];for(auto y:v)check(y);v.push_back(x);}};
 for(int p=3;p+3<=n;p+=2)for(int q=p;p+q<=n-2;q+=2){if(p==3&&q==3)continue;
  for(int d=1;d<=n-p-q-1;d++){Core C(p,q,d);int extra=n-C.m;
   for(int s:C.sites)for(int t:C.sites)if(s<t)for(int a=1;a<extra;a++){int b=extra-a;if(C.canonicalP(s,t,a,b))test(C,s,t,a,b,0);}
   for(int s:C.sites)if(C.canonicalY(s))for(int c=1;c<=extra-2;c++)for(int a=1;2*a<=extra-c;a++)test(C,s,-1,a,extra-c-a,c);
  }
 }
 cout<<"n="<<n<<" canonical="<<count<<" hashhits="<<hashhits<<" collisions="<<coll<<" literal_replays="<<replays<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 if(coll)break;
 }
}
