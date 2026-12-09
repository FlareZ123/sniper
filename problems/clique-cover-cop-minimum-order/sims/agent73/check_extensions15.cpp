#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using M=uint32_t;
struct Cert {int a=-1,b=-1;array<int,16>x{},y{};};
bool trap_certificate(const vector<M>&adj,Cert&cert){
 const int n=adj.size();const M full=(M(1)<<n)-1;
 array<array<M,16>,16>dest{};
 for(int x=0;x<n;x++)for(int y=0;y<n;y++){
  M covered=adj[x]|adj[y];for(int r=0;r<n;r++)if(!(adj[r]&~covered))dest[r][x]|=M(1)<<y;
 }
 for(int a=0;a<n;a++)for(int b=a;b<n;b++){
  bool ok=true;M rs=full&~(adj[a]|adj[b]);
  while(rs){int r=countr_zero(rs);rs&=rs-1;bool found=false;M xs=adj[a];
   while(xs){int x=countr_zero(xs);xs&=xs-1;M ys=dest[r][x]&adj[b];if(ys){cert.x[r]=x;cert.y[r]=countr_zero(ys);found=true;break;}}
   if(!found){ok=false;break;}
  }
  if(ok){cert.a=a;cert.b=b;return true;}
 }
 return false;
}
void verify_trap(const vector<M>&adj,const Cert&cert){
 const int n=adj.size();bool g[16][16]{};for(int u=0;u<n;u++)for(int v=0;v<n;v++)g[u][v]=(adj[u]>>v)&1;
 if(cert.a<0||cert.a>=n||cert.b<0||cert.b>=n)throw runtime_error("invalid certificate placement");
 for(int r=0;r<n;r++)if(!g[cert.a][r]&&!g[cert.b][r]){
  int x=cert.x[r],y=cert.y[r];if(x<0||x>=n||y<0||y>=n||!g[cert.a][x]||!g[cert.b][y])throw runtime_error("invalid certificate move");
  for(int s=0;s<n;s++)if(g[r][s]&&!g[x][s]&&!g[y][s])throw runtime_error("unguarded response in certificate");
 }
}
pair<int,int> dominating(const vector<M>&adj){M full=(M(1)<<adj.size())-1;for(int a=0;a<(int)adj.size();a++)for(int b=a;b<(int)adj.size();b++)if((adj[a]|adj[b])==full)return {a,b};return {-1,-1};}
void verify_dom(const vector<M>&adj,int a,int b){for(int v=0;v<(int)adj.size();v++)if(!(adj[a]>>v&1)&&!(adj[b]>>v&1))throw runtime_error("dominating-pair defect");}
vector<M> choices(int n,M own){vector<int>ext;for(int v=0;v<n;v++)if(!(own>>v&1))ext.push_back(v);vector<M>out(M(1)<<ext.size());out[0]=own;for(M x=1;x<out.size();x++){int i=countr_zero(x);out[x]=out[x&(x-1)]|(M(1)<<ext[i]);}return out;}
vector<M> extend(const vector<M>&base,const vector<M>&masks,unsigned joins){int k=base.size();vector<M>adj=base;for(int i=0;i<(int)masks.size();i++){adj.push_back(masks[i]|(M(1)<<(k+i)));M m=masks[i];while(m){int v=countr_zero(m);m&=m-1;adj[v]|=M(1)<<(k+i);}}int bit=0;for(int a=0;a<(int)masks.size();a++)for(int b=a+1;b<(int)masks.size();b++,bit++)if(joins>>bit&1){adj[k+a]|=M(1)<<(k+b);adj[k+b]|=M(1)<<(k+a);}return adj;}
#ifndef EXTENSION15_NO_MAIN
int main(int argc,char**argv){
 int extras=argc>1?stoi(argv[1]):1,limit=argc>2?stoi(argv[2]):0;uint64_t cases=0,cores=0,dom=0,traps=0;auto start=chrono::steady_clock::now();
 auto check=[&](const vector<M>&base,const vector<M>&masks,unsigned joins)->bool{
  cases++;auto adj=extend(base,masks,joins);auto[a,b]=dominating(adj);if(a>=0){verify_dom(adj,a,b);dom++;return true;}
  Cert cert;if(!trap_certificate(adj,cert)){
   cout<<"{\"verdict\":\"UNRESOLVED\",\"core_index\":"<<cores<<",\"case\":"<<cases<<",\"adj\":[";for(int i=0;i<(int)adj.size();i++){if(i)cout<<",";cout<<adj[i];}cout<<"]}"<<endl;return false;
  }
  verify_trap(adj,cert);traps++;return true;
 };
 int k;array<int,3>sz{};while(cin>>k>>sz[0]>>sz[1]>>sz[2]){
  if(k+extras!=15)throw runtime_error("wrong order");vector<M>base(k);for(M&v:base)cin>>v;cores++;
  if(accumulate(sz.begin(),sz.end(),0)!=k)throw runtime_error("part sizes mismatch");
  vector<int>part;for(int p=0;p<3;p++)for(int j=0;j<sz[p];j++)part.push_back(p);
  for(int a=0;a<k;a++){
   if(!(base[a]>>a&1)||(base[a]>>k))throw runtime_error("invalid closed adjacency");
   for(int b=0;b<k;b++)if(bool(base[a]>>b&1)!=bool(base[b]>>a&1)||(part[a]==part[b]&&!(base[a]>>b&1)))throw runtime_error("invalid core graph");
  }
  array<vector<M>,3>opts;int startv=0;for(int p=0;p<3;p++){opts[p]=choices(k,((M(1)<<sz[p])-1)<<startv);startv+=sz[p];}
  if(extras==1){for(int p=0;p<3;p++)for(M m:opts[p])if(!check(base,{m},false))return 2;}
  else if(extras==2){for(int p=0;p<3;p++)for(int q=p;q<3;q++)for(int i=0;i<(int)opts[p].size();i++)for(int j=(p==q?i:0);j<(int)opts[q].size();j++)for(int join=(p==q?1:0);join<2;join++)if(!check(base,{opts[p][i],opts[q][j]},join))return 2;}
  else if(extras==3){for(int p=0;p<3;p++)for(int q=p;q<3;q++)for(int r=q;r<3;r++){
   unsigned forced=(p==q?1:0)|(p==r?2:0)|(q==r?4:0);
   for(int i=0;i<(int)opts[p].size();i++)for(int j=(p==q?i:0);j<(int)opts[q].size();j++)for(int h=(q==r?j:0);h<(int)opts[r].size();h++)for(unsigned join=0;join<8;join++)if((join&forced)==forced)if(!check(base,{opts[p][i],opts[q][j],opts[r][h]},join))return 2;
   cout<<"progress location "<<p<<q<<r<<" core "<<cores<<" cases "<<cases<<" traps "<<traps<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  }}
  else throw runtime_error("unsupported extras");
  if(cores%20==0)cout<<"progress cores "<<cores<<" cases "<<cases<<" traps "<<traps<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  if(limit&&cores>=limit)break;
 }
 cout<<"{\"verdict\":\"PASS\",\"cores\":"<<cores<<",\"finite_cases\":"<<cases<<",\"dominating_pair\":"<<dom<<",\"independently_checked_two_turn\":"<<traps<<",\"seconds\":"<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"}"<<endl;
}
#endif
