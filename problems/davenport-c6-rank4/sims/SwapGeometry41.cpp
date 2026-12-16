// Literal puncture geometry after a singleton swap from the ternary normal form.
// No pair-domain, quartic-deletion or pair-prefix calculation.
// Little-endian vector code x+5y+25z+125w. The affected fiber is restricted
// by the independently proved A18 expanded-quartic line lemma.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using Vec=array<int,4>; using Row=array<int,25>;
const int N=625;
int inv[5]={0,1,3,2,4}; Vec vs[N]; int sumv[N][N],mulv[5][N],neg[N]; Row mono[N];
int encode(Vec a){int r=0;for(int i=3;i>=0;--i)r=5*r+a[i];return r;}
void init(){
 for(int a=0;a<N;++a){int t=a;for(int i=0;i<4;++i){vs[a][i]=t%5;t/=5;}}
 for(int a=0;a<N;++a){
  for(int b=0;b<N;++b){Vec z;for(int i=0;i<4;++i)z[i]=(vs[a][i]+vs[b][i])%5;sumv[a][b]=encode(z);}
  for(int c=0;c<5;++c){Vec z;for(int i=0;i<4;++i)z[i]=c*vs[a][i]%5;mulv[c][a]=encode(z);}
  neg[a]=mulv[4][a];int n=0;
  for(int i=0;i<4;++i)for(int j=i;j<4;++j)for(int k=j;k<4;++k)mono[a][n++]=vs[a][i]*vs[a][j]*vs[a][k]%5;
  for(int i=0;i<4;++i)mono[a][n++]=vs[a][i];assert(n==24);
 }
}
struct Lin {
 array<Row,24> a{};
 bool add(Row r){
  for(int i=0;i<24;++i){int u=r[i];if(!u)continue;
   if(!a[i][i]){for(int j=i;j<25;++j)r[j]=r[j]*inv[u]%5;a[i]=r;return true;}
   for(int j=i;j<25;++j)r[j]=(r[j]+25-u*a[i][j])%5;
  }
  return !r[24];
 }
};
int main(){
 init();vector<int> K;
 for(int m=0;m<4096;++m){int t=0;for(int i=0;i<12;++i)if(m>>i&1)t^=i+4;if(!t)K.push_back(m);}
 assert(K.size()==256);
 array<int,12> old{17,17,23,23,55,55,80,80,68,68,93,93};
 int nonlinear=0,two=0,checked=0;
 for(int j=0;j<12;j+=2){
  auto y=old;y[j]=125;cout<<"case "<<j<<"\n";
  for(int g=0;g<12;++g){
   vector<int> D;
   if(j==g){int d=sumv[125][neg[old[j]]];for(int c=0;c<5;++c)D.push_back(sumv[old[j]][mulv[c][d]]);}
   else{
    auto z=y;z[g]=0;int t=0;for(int v:z)t=sumv[t][v];int h=mulv[3][t];array<int,256>A{};
    for(int i=0;i<256;++i){int s=0;for(int b=0;b<12;++b)if(K[i]>>b&1)s=sumv[s][z[b]];A[i]=sumv[h][neg[s]];}
    for(int a=0;a<N;++a){
     ++checked;Lin r;bool ok=true;array<int,N> seen;seen.fill(-1);
     for(int i=0;i<256;++i){
      int v=sumv[A[i]][mulv[3-(K[i]>>g&1)][a]];int b=i==0?1:i==255?4:0;
      if(seen[v]>=0){if(seen[v]!=b){ok=false;break;}continue;}
      seen[v]=b;auto w=mono[v];w[24]=b;if(!r.add(w)){ok=false;break;}
     }
     if(ok)D.push_back(a);
    }
   }
   assert(!D.empty());assert(find(D.begin(),D.end(),y[g])!=D.end());
   int d=D.size()>1?sumv[D[1]][neg[D[0]]]:0;bool line=true;
   for(int a:D){bool yes=false;for(int c=0;c<5;++c)if(sumv[D[0]][mulv[c][d]]==a)yes=true;if(!yes)line=false;}
   int inW=count_if(D.begin(),D.end(),[](int a){return a<125;});
   if(!line){++nonlinear;two+=(inW==2);assert(g!=j&&inW<=2);assert(find(D.begin(),D.end(),old[g])!=D.end());}
   cout<<g<<" "<<D.size()<<" "<<line<<" "<<inW<<"\n";
  }
 }
 assert(checked==41250&&nonlinear==18&&two==3);
 cout<<"PASS: 41250 cubic systems, 54 lines, 18 nonlinear domains with at most two old-span points.\n";
}
