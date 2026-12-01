// Ordinary genus of GP(4m,m) without symmetry quotient or marked DP.
#include <array>
#include <vector>
#include <algorithm>
#include <map>
#include <cassert>
#include <iostream>
using namespace std;
using P=array<int,8>;
const int N=40320,NEG=-10000;
int rankp(const P&p){int k=0,used=0;for(int i=0;i<8;i++){int v=p[i];k=k*(8-i)+v-__builtin_popcount((unsigned)used&((1u<<v)-1));used|=1<<v;}return k;}
int main(){
 vector<P> ps;P id{0,1,2,3,4,5,6,7};do{assert(rankp(id)==(int)ps.size());ps.push_back(id);}while(next_permutation(id.begin(),id.end()));assert(ps.size()==N);
 map<P,int> options;
 // Independent local construction: internal vertices numbered U0..U3,V0..V3;
 // a negative label -1..-8 is a boundary halfedge. Build full neighbor lists.
 array<array<int,3>,8> adj{};for(int b=0;b<4;b++){adj[b]={-1-b,-5-b,4+b};adj[4+b]={4+(b+3)%4,4+(b+1)%4,b};}
 for(int mask=0;mask<256;mask++){
  array<bool,24> seen{};P p{};int f=0;
  auto follow=[&](int incoming,int v){int x=find(adj[v].begin(),adj[v].end(),incoming)-adj[v].begin();assert(x<3);int slot=3*v+x;assert(!seen[slot]);seen[slot]=true;return adj[v][(x+1+(mask>>v&1))%3];};
  for(int j=0;j<8;j++){int u=-1-j,v=j%4;while(v>=0){int w=follow(u,v);u=v;v=w;}p[j]=-1-v;}
  for(int k=0;k<24;k++)if(!seen[k]){int v=k/3,u=adj[v][k%3],u0=u,v0=v;do{int w=follow(u,v);assert(w>=0);u=v;v=w;}while(u!=u0||v!=v0);f++;}
  if(!options.count(p)||options[p]<f)options[p]=f;
 }
 assert(options.size()==144);vector<int> dest(N*options.size());vector<int8_t> wt(dest.size());vector<int> close(N);
 for(int i=0;i<N;i++){
  const P&a=ps[i];int seen=0,f=0;for(int j=0;j<8;j++)if(!(seen>>j&1)){int v=j;do{seen|=1<<v;int x=a[v];v=x<4?4+(x+3)%4:(x-4+1)%4;}while(v!=j);f++;}close[i]=f;
  int t=0;for(auto&[b,g]:options){int seen=0;P q{};int d[16];for(int j=0;j<8;j++){int x=a[j],y=b[j];d[j]=x<4?16+x:8+x-4;d[j+8]=y<4?4+y:16+y;}
   for(int j=0;j<8;j++){int v=j<4?j:j+8;while(v<16){assert(!(seen>>v&1));seen|=1<<v;v=d[v];}q[j]=v-16;}
   int c=0;for(int j=0;j<16;j++)if(!(seen>>j&1)){int v=j;do{assert(!(seen>>v&1));seen|=1<<v;v=d[v];}while(v!=j);c++;}
   assert(seen==65535);dest[i*options.size()+t]=rankp(q);wt[i*options.size()+t]=g+c;t++;
  }
 }
 P through{4,5,6,7,0,1,2,3};vector<int>a(N,NEG),b(N,NEG),u6;a[rankp(through)]=0;
 for(int m=1;m<=12;m++){fill(b.begin(),b.end(),NEG);for(int i=0;i<N;i++)if(a[i]!=NEG){int base=i*options.size();for(int j=0;j<(int)options.size();j++)b[dest[base+j]]=max(b[dest[base+j]],a[i]+wt[base+j]);}a.swap(b);int F=NEG;for(int i=0;i<N;i++)if(a[i]!=NEG)F=max(F,a[i]+close[i]);int g=1+(4*m-F)/2;cout<<"m="<<m<<" F="<<F<<" genus="<<g<<"\n";assert(g==(m<=2?0:m==4?2:m/2+1));if(m==6)u6=a;if(m==8){for(int i=0;i<N;i++)if(a[i]!=NEG)assert(u6[i]!=NEG&&a[i]<=u6[i]+6);cout<<"unquotiented U8<=U6+6 PASS\n";}}
}
