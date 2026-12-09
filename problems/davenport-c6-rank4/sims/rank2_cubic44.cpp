// Exhaustive F5^2 coefficient-system obstruction, Agent 44.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int N=25;
using Row=array<int,4>;
int add[N][N],neg[N];
int mod(int a){return (a%5+5)%5;}
void init(){for(int a=0;a<N;a++){neg[a]=mod(-a%5)+5*mod(-a/5);for(int b=0;b<N;b++)add[a][b]=mod(a%5+b%5)+5*mod(a/5+b/5);}}
int sum4(Row const&r){return add[add[r[0]][r[1]]][add[r[2]][r[3]]];}
Mask bit(int a){return Mask(1)<<a;}
bool has(Mask m,int a){return (m&bit(a))!=0;}
long long tested=0,rowsA=0,rowsB=0,crossOK=0,survivors=0;
void check(array<int,N> const&q){
  ++tested;Mask F=0;for(int s=0;s<N;s++)if(q[neg[s]]==0)F|=bit(s);
  Mask good[N][N]={};
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int z=0;z<N;z++){
    int v=mod(q[0]-q[neg[x]]-q[neg[y]]-q[neg[z]]+q[neg[add[x][y]]]+q[neg[add[x][z]]]+q[neg[add[y][z]]]-q[neg[add[add[x][y]][z]]]);
    if(v==1)good[x][y]|=bit(z);
  }
  vector<Row> rows;
  for(int x=1;x<N;x++)for(int y=x;y<N;y++)for(int z=y;z<N;z++)if(has(good[x][y],z))for(int w=z;w<N;w++)
    if(has(good[x][y],w)&&has(good[x][z],w)&&has(good[y][z],w)&&has(F,sum4({x,y,z,w})))rows.push_back({x,y,z,w});
  for(auto A:rows){
    ++rowsA;Mask allowed[4]={};
    for(int d=1;d<4;d++)for(int s=0;s<N;s++){
      bool ok=true;for(int i=0;i<4;i++)if(i<(i^d)&&!has(F,add[s][add[A[i]][A[i^d]]]))ok=false;
      if(ok)allowed[d]|=bit(s);
    }
    for(int b0=1;b0<N;b0++)for(int b1=b0;b1<N;b1++)if(has(allowed[1],add[b0][b1]))
    for(int b2=b0;b2<N;b2++)if(has(good[b0][b1],b2)&&has(allowed[2],add[b0][b2])&&has(allowed[3],add[b1][b2]))
    for(int b3=b0;b3<N;b3++)if(has(good[b0][b1],b3)&&has(good[b0][b2],b3)&&has(good[b1][b2],b3)&&has(allowed[3],add[b0][b3])&&has(allowed[2],add[b1][b3])&&has(allowed[1],add[b2][b3])){
      Row B={b0,b1,b2,b3};int sa=sum4(A),sb=sum4(B);
      if(!has(F,sb)||!has(F,add[sa][sb]))continue;
      ++rowsB;
      Mask D[4];for(int k=0;k<4;k++){
        Mask m=(Mask(1)<<N)-2;
        for(int j=0;j<4;j++){
          int u=A[j],v=B[j^k];m&=good[u][v];
          for(int z=0;z<N;z++)if(has(m,z)&&!has(F,add[add[u][v]][z]))m&=~bit(z);
        }
        D[k]=m;
      }
      if(!D[0]||!D[1]||!D[2]||!D[3])continue;
      ++crossOK;
      int sd=add[4][neg[add[sa][sb]]]; // -T-A-B, with T=(1,0)
      for(int d0=1;d0<N;d0++)if(has(D[0],d0))
      for(int d1=1;d1<N;d1++)if(has(D[1],d1))
      for(int d2=1;d2<N;d2++)if(has(D[2],d2)){
        int d3=add[sd][neg[add[add[d0][d1]][d2]]];
        if(has(D[3],d3))++survivors;
      }
    }
  }
}
int main(){
  init();for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)for(int e=0;e<5;e++)for(int f=0;f<5;f++){
    int a=mod(3*(1-3*c));array<int,N>q{};
    for(int s=0;s<N;s++){int x=mod(s%5-3),y=s/5;q[s]=mod(a*x+b*y+c*x*x*x+d*x*x*y+e*x*y*y+f*y*y*y);}
    assert(q[0]==1&&q[1]==4);check(q);
  }
  cout<<"polynomials "<<tested<<" A "<<rowsA<<" AB "<<rowsB<<" cross "<<crossOK<<" survivors "<<survivors<<'\n';
  assert(tested==3125&&rowsA==47350&&rowsB==4252&&crossOK==1040&&survivors==0);
}
