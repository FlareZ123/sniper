// Agent5: exact search for twin-free PSD fixed-time-one co-connected graphs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
const int NMAX=24;
int m,n;
Mask all, A[NMAX], attach[NMAX];
vector<Mask> options[NMAX];
vector<uint64_t> sig[NMAX];
uint64_t patterns, nonempty_options, acpass, leaves, graph_ok, conn_ok, tf_ok, nodes;
Mask component(Mask v,Mask W,const Mask*a){Mask c=0,front=v;while(front){c|=front;Mask z=front,nb=0;while(z){int i=__builtin_ctz(z);z&=z-1;nb|=a[i];}front=(nb&W)&~c;}return c;}
Mask targets(Mask W,const Mask*a) {
  Mask t=0,left=W;
  while(left){Mask C=component(left&-left,W,a);left&=~C;Mask b=all^W;while(b){int v=__builtin_ctz(b);b&=b-1;Mask s=a[v]&C;if(s&&!(s&(s-1)))t|=s;}}
  return t;
}
bool slow(Mask w,const Mask*a){Mask x=w&~targets(w,a);if(x==0||x==w)return false;while(x){Mask y=x&~targets(x,a);if(y==x)return false;x=y;}return true;}
bool valid(Mask S,const Mask*a){for(Mask w=S;w;w=(w-1)&S){if(component(w&-w,w,a)!=w)continue;if(slow(w,a))return false;}return true;}
bool connected(bool complement){Mask seen=1;while(true){Mask next=seen,b=seen;while(b){int v=__builtin_ctz(b);b&=b-1;next|=complement?(all^A[v]):A[v];}if(next==seen)return seen==all;seen=next;}}
bool twins(int i,int j){return ((A[i]^A[j])&~((1u<<i)|(1u<<j)))==0;}
bool twin_free(int upto){for(int i=0;i<upto;i++)for(int j=0;j<i;j++)if(twins(i,j))return false;return true;}
uint64_t signature(Mask r){uint64_t s=0;while(r){int j=__builtin_ctz(r);r&=r-1;s+=uint64_t(1)<<(4*attach[j]);}return s;}
// All edges to the six-vertex scope are specified by two rows plus P4 attachments.
bool compatible(int i,int j,int ii,int jj){
 Mask r=options[i][ii],s=options[j][jj];
 if(bool(r&(1u<<j))!=bool(s&(1u<<i)))return false;
 if(attach[i]==attach[j]){
  if(((r^s)&~((1u<<i)|(1u<<j)))==0)return false;
  if(i<j?sig[i][ii]>sig[j][jj]:sig[j][jj]>sig[i][ii])return false;
 }
 A[i+4]=attach[i]|(r<<4);A[j+4]=attach[j]|(s<<4);
 for(int l=0;l<m;l++)if(l!=i&&l!=j){A[l+4]=attach[l]|(((r>>l)&1)<<(i+4))|(((s>>l)&1)<<(j+4));}
 return valid(15|(1u<<(i+4))|(1u<<(j+4)),A);
}
using Domains=array<vector<int>,NMAX>;
array<array<vector<unsigned char>,NMAX>,NMAX> cache;
bool compat(int i,int j,int a,int b){if(i>j){swap(i,j);swap(a,b);}auto&v=cache[i][j];size_t k=size_t(a)*options[j].size()+b;auto &c=v[k];if(!c)c=compatible(i,j,a,b)?2:1;return c==2;}
bool revise(Domains& d,int i,int j){auto&v=d[i];size_t prev=v.size();v.erase(remove_if(v.begin(),v.end(),[&](int a){for(int b:d[j])if(compat(i,j,a,b))return false;return true;}),v.end());return v.size()!=prev;}
bool arc(Domains&d){bool change=true;while(change){change=false;for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(i!=j){if(revise(d,i,j)){if(d[i].empty())return false;change=true;}}}return true;}
void dfs(Domains d){++nodes;int i=-1;for(int j=0;j<m;j++)if(d[j].size()>1&&(i<0||d[j].size()<d[i].size()))i=j;
 if(i<0){++leaves;for(int j=0;j<m;j++)A[j+4]=attach[j]|(options[j][d[j][0]]<<4);if(!valid(all,A))return;++graph_ok;if(!connected(false)||!connected(true))return;++conn_ok;if(!twin_free(n))return;++tf_ok;cout<<"WITNESS n="<<n<<" rows";for(int v=0;v<n;v++)cout<<' '<<A[v];cout<<endl;return;}
 for(int a:d[i]){Domains e=d;e[i]={a};if(arc(e))dfs(move(e));}
}
void handle(){
 A[0]=2;A[1]=5;A[2]=10;A[3]=4;
 for(int j=0;j<m;j++){A[j+4]=attach[j];for(int i=0;i<4;i++)if((attach[j]>>i)&1)A[i]|=1u<<(j+4);}
 if(!valid(15,A))return;++patterns;
 for(int j=0;j<m;j++){
  options[j].clear();sig[j].clear();
  for(Mask r=0;r<(1u<<m);r++)if(!(r&(1u<<j))){
   A[j+4]=attach[j]|(r<<4);
   bool bad=false;for(int i=0;i<4;i++)if(twins(i,j+4)){bad=true;break;}if(bad)continue;
   for(int k=0;k<m;k++)if(k!=j)A[k+4]=attach[k]|(((r>>k)&1)?(1u<<(j+4)):0);
   if(valid(15|(1u<<(j+4)),A)){options[j].push_back(r);sig[j].push_back(signature(r));}
  }
  if(options[j].empty())return;
 }
 ++nonempty_options;Domains d;for(int i=0;i<m;i++){for(int j=i+1;j<m;j++)cache[i][j].assign(options[i].size()*options[j].size(),0);for(int a=0;a<(int)options[i].size();a++)d[i].push_back(a);}
 if(arc(d)){++acpass;dfs(move(d));}
}
void enumerate(int i,int lower){if(i==m){handle();return;}for(int p=lower;p<16;p++){attach[i]=p;enumerate(i+1,p);}}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):14;int minn=argc>2?atoi(argv[2]):4;if(minn<4||maxn>19||minn>maxn)return 2;for(n=minn;n<=maxn;n++){m=n-4;all=(1u<<n)-1;patterns=nonempty_options=acpass=leaves=graph_ok=conn_ok=tf_ok=nodes=0;enumerate(0,0);cout<<"n="<<n<<" P4-valid="<<patterns<<" row-lists="<<nonempty_options<<" arc-pass="<<acpass<<" DFS nodes="<<nodes<<" leaves="<<leaves<<" fast graphs="<<graph_ok<<" connected/co-connected="<<conn_ok<<" twin-free="<<tf_ok<<endl;}}
