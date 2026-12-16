#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using R=array<int32_t,4>;
R operator+(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R operator-(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R X(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R Xi(R a){return {a[1],a[2]-3*a[0],a[3],-a[0]};}
using V=array<int32_t,6>;
V dirs(R a){return {8*a[0]-21*a[2],8*a[1]-21*a[3],21*a[0]-8*a[2],21*a[1]-8*a[3],-21*a[1]+55*a[3],-8*a[1]+3*a[3]};}
constexpr int xd[]={4,0,5,2};
struct Bound {V lo,hi;};
Bound singleton(R a){V v=dirs(a);return {v,v};}
void merge(Bound &a,Bound const&b){for(int k=0;k<6;k++){a.lo[k]=min(a.lo[k],b.lo[k]);a.hi[k]=max(a.hi[k],b.hi[k]);}}
constexpr int rows[]={730,3698,1618,1618,1762,141,2085,1650,1404,1643,1651,3862,132,1618,2552};
constexpr int ext[]={3564,3580,2747,3895,1742,911,3859,3895,3819,3580,987,975};
struct Base {int del[3],E;vector<int> row;};
int compress(int m,int E){int o=0,j=0;for(int k=0;k<12;k++)if((E>>k)&1){o|=((m>>k)&1)<<j;j++;}return o;}
vector<Base> makebases(){vector<Base> bases;set<pair<int,vector<int>>> seen;for(int a=0;a<27;a++)for(int b=a+1;b<27;b++)for(int c=b+1;c<27;c++){int D=(1<<a)|(1<<b)|(1<<c),E=4095&~(D>>15);vector<int> row;for(int j=0;j<15;j++)if(!(D>>j&1))row.push_back(compress(rows[j],E));sort(row.begin(),row.end());if(seen.emplace(E,row).second)bases.push_back({{a,b,c},E,row});}return bases;}
struct Group{uint32_t m;int w,deg;bool clique;};
struct Search{
 vector<Group> gr;vector<int> rad,stride,prefix;vector<uint32_t> Q;vector<R> p;vector<vector<Bound>> bounds;
 int g,N,id,cut;R target;V tv;uint64_t nodes[2]{},leaves[2]{},hits[2]{};uint64_t limit=0;bool capped=false;
 Search(Base const&b,int id_,uint64_t limit_):id(id_),limit(limit_){
  int r=b.row.size(),q=__builtin_popcount((unsigned)b.E),n=r+q;assert(n==24);vector<uint32_t>a(n);for(int i=0;i<r;i++){a[i]=((1U<<r)-1)^(1U<<i);a[i]|=uint32_t(b.row[i])<<r;}int j=0;for(int u=0;u<12;u++)if((b.E>>u)&1){a[r+j]=uint32_t(compress(ext[u],b.E))<<r;for(int i=0;i<r;i++)if((b.row[i]>>j)&1)a[r+j]|=1U<<i;j++;}
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)assert(((a[i]>>j)&1)==((a[j]>>i)&1));
  uint32_t unused=(1U<<n)-1;while(unused){int v=__builtin_ctz(unused);uint32_t m=1U<<v;for(int u=v+1;u<n;u++)if((unused>>u&1)&&((a[u]^a[v])&~((1U<<u)|(1U<<v)))==0)m|=1U<<u;int w=__builtin_popcount(m);bool cl=w>1&&((a[v]&m)==(m^(1U<<v)));gr.push_back({m,w,__builtin_popcount(a[v]),cl});unused&=~m;}
  // High-degree groups first; larger twin classes first on ties.
  stable_sort(gr.begin(),gr.end(),[](Group a,Group b){return a.deg>b.deg||(a.deg==b.deg&&a.w>b.w);});
  g=gr.size();Q.assign(g,0);rad.resize(g);stride.resize(g);prefix.resize(g+1);prefix[0]=1;for(int i=0;i<g;i++){rad[i]=gr[i].w+1;prefix[i+1]=prefix[i]*rad[i];int v=__builtin_ctz(gr[i].m);for(int j=0;j<g;j++)if(i!=j){uint32_t x=a[v]&gr[j].m;assert(x==0||x==gr[j].m);if(x)Q[i]|=1U<<j;}}N=prefix[g];for(int i=0;i<g;i++)stride[i]=N/prefix[i+1];
  p.resize(N);p[0]={1,0,0,0};
  // Mixed-radix deletion recurrence, starting with suffix graphs.
  for(int i=g-1;i>=0;i--){int M=stride[i],proj=0;vector<int> digits(g);for(int j=0;j<M;j++){
   R base=p[j],link=p[proj],val=link,inc=X(link);for(int d=1;d<rad[i];d++){val=gr[i].clique?val+X(val):val+inc;p[d*M+j]=base+val-link;}
   for(int h=g-1;h>i;h--){digits[h]++;if(digits[h]<rad[h]){if(Q[i]>>h&1)proj+=stride[h];break;}digits[h]=0;if(Q[i]>>h&1)proj-=(rad[h]-1)*stride[h];}
  }}
  target=R{}-Xi(p.back());tv=dirs(target);cut=g-1;while(cut>0 && N/prefix[cut-1]<=128)cut--;bounds.resize(cut+1);
  for(int i=cut;i>=0;i--){int cnt=prefix[i];bounds[i].resize(cnt);for(int j=0;j<cnt;j++){if(i==cut){int len=N/cnt,b=j*len;Bound u=singleton(p[b]);for(int k=1;k<len;k++)merge(u,singleton(p[b+k]));bounds[i][j]=u;}else{int b=j*rad[i];Bound u=bounds[i+1][b];for(int d=1;d<rad[i];d++)merge(u,bounds[i+1][b+d]);bounds[i][j]=u;}}}

 }
 Bound getbound(int d,int j)const{if(d<=cut)return bounds[d][j];int len=N/prefix[d],b=j*len;Bound u=singleton(p[b]);for(int k=1;k<len;k++)merge(u,singleton(p[b+k]));return u;}
 void report(int A,int B,int I,bool adj){hits[adj]++;cout<<"WITNESS id="<<id<<" A="<<A<<" B="<<B<<" I="<<I<<" adjacent="<<adj<<" groups=";for(auto u:gr)cout<<u.m<<",";cout<<endl;}
 void visit(int d,int A,int B,int I,bool adj){
  if(limit&&nodes[adj]>=limit){capped=true;return;}nodes[adj]++;
  if(d==g){leaves[adj]++;R r=p[A]+p[B];if(adj)r=r+X(p[I]);if(r==target)report(A,B,I,adj);return;}
  Bound a=getbound(d,A),b=getbound(d,B),c=adj?getbound(d,I):Bound{};
  for(int k=0;k<4;k++){int lo=a.lo[k]+b.lo[k],hi=a.hi[k]+b.hi[k];if(adj){lo+=c.lo[xd[k]];hi+=c.hi[xd[k]];}if(tv[k]<lo||tv[k]>hi)return;}
  int w=rad[d]-1,AA=A*rad[d],BB=B*rad[d],II=I*rad[d];for(int x=0;x<=w;x++)for(int y=(A==B?x:0);y<=w;y++){
   if(adj){for(int z=max(0,x+y-w);z<=min(x,y);z++)visit(d+1,AA+x,BB+y,II+z,true);}else visit(d+1,AA+x,BB+y,0,false);
   if(capped)return;
  }
 }
};
int main(int argc,char**argv){auto bases=makebases();int a=argc>1?atoi(argv[1]):0,b=argc>2?atoi(argv[2]):bases.size();uint64_t cap=argc>3?strtoull(argv[3],nullptr,10):0;uint64_t n0=0,n1=0,l0=0,l1=0,h0=0,h1=0;int caps=0;for(int i=a;i<b;i++){Search s(bases[i],i,cap);s.visit(0,0,0,0,false);if(!s.capped)s.visit(0,0,0,0,true);n0+=s.nodes[0];n1+=s.nodes[1];l0+=s.leaves[0];l1+=s.leaves[1];h0+=s.hits[0];h1+=s.hits[1];caps+=s.capped;cerr<<"base="<<i<<" groups="<<s.g<<" masks="<<s.N<<" nonadj="<<s.nodes[0]<<" adj="<<s.nodes[1]<<" leaves="<<s.leaves[0]<<","<<s.leaves[1]<<" hits="<<s.hits[0]<<","<<s.hits[1]<<" capped="<<s.capped<<endl;}
 cerr<<"DONE "<<a<<" "<<b<<" nonadj="<<n0<<" adj="<<n1<<" leaves="<<l0<<","<<l1<<" hits="<<h0<<","<<h1<<" caps="<<caps<<endl;
}
