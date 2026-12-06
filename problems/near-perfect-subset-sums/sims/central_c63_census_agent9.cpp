#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <functional>
#include <chrono>
#include <numeric>
#include "c63_data.h"
using namespace std;
constexpr int K=4782969;
int pow9[7]={1,9,81,729,6561,59049,531441};
int md(int x){ x%=3;return x<0?x+3:x; }
struct Opt{int a,b,c,t,u;};
vector<Opt> opts[5];
using Poly=array<int16_t,32>;
struct Row { vector<uint32_t> code; vector<int> offset; vector<Poly> pol[2]; } rows[3];
constexpr int primes[2]={1009,2017}, roots[2]={993,50};
int residue(int a,int p){ a%=p;return a<0?a+p:a; }
int center(int a,int p){a=residue(a,p);return a>p/2?a-p:a;}
int label(int i,int t){for(int j=i;j<63;j+=21)if(j%9==i%3+3*t)return j;abort();}
Poly poly(int row,uint32_t code,int which){
 int p=primes[which]; int pw[63];pw[0]=1;for(int i=1;i<63;i++)pw[i]=pw[i-1]*roots[which]%p;
 Poly v{};v[0]=1;int deg=0;
 for(int j=0;j<7;j++){int i=row+3*j;auto o=opts[n[i]][(code>>(4*j))&15];int counts[3]={o.a,o.b,o.c};
  for(int t=0;t<3;t++)for(int k=0;k<counts[t];k++){int x=pw[label(i,t)];deg++;for(int d=deg;d>=1;d--)v[d]=center(v[d]+x*v[d-1],p);}
 }
 return v;
}
Poly pairpoly(const Poly&a,const Poly&b,int p){ // reverse coefficients for final dot: index d stores coeff 32-d
 Poly v{};for(int d=0;d<=22;d++){int k=32-d,s=0;for(int j=max(0,k-21);j<=min(k,21);j++)s+=int(a[j])*b[k-j];v[d]=center(s,p);}return v;
}
int dot(const Poly&a,const Poly&b){
 int s=0;for(int k=0;k<32;k++)s+=int(a[k])*b[k];return s;
}
bool exact(uint32_t c0,uint32_t c1,uint32_t c2){
 int counts[63]={};uint32_t codes[]={c0,c1,c2};
 for(int i=0;i<21;i++){int row=i%3,j=i/3;auto o=opts[n[i]][(codes[row]>>(4*j))&15];int v[]={o.a,o.b,o.c};for(int t=0;t<3;t++)counts[label(i,t)]=v[t];}
 int64_t P[33][63]={};P[0][0]=1;int deg=0;
 for(int i=0;i<63;i++)for(int a=0;a<counts[i];a++){deg++;for(int k=min(32,deg);k>=1;k--)for(int y=0;y<63;y++)P[k][y]+=P[k-1][(y+63-i)%63];}
 for(int y=0;y<63;y++)if(P[32][y]!=1832624140942590534LL/63)return false;
 assert(counts[0]==2);for(int i=1;i<63;i++)assert(counts[i]==1);
 cout<<"EXACT";for(int i=0;i<63;i++)cout<<" "<<counts[i];cout<<"\n";return true;
}
void genrow(int row){
 auto &R=rows[row]; R.offset.assign(K+1,0);
 vector<pair<int,uint32_t>> records;
 function<void(int,int,int,int,uint32_t)> rec=[&](int j,int a,int b,int key,uint32_t code){
  if(j==7){ if(a==7+(row==0)&&b==7) records.push_back({key,code}); return; }
  int z=n[row+3*j]; for(int k=0;k<(int)opts[z].size();k++){
   auto o=opts[z][k]; if(a+o.a>7+(row==0)||b+o.b>7)continue;
   int done=3*j+(row==0&&j>0);int cc=done-a-b;
   if(cc+o.c>7)continue;
   rec(j+1,a+o.a,b+o.b,key+(o.t+3*o.u)*pow9[j],code|(uint32_t(k)<<(4*j)));
  }
 };
 rec(0,0,0,0,0);
 sort(records.begin(),records.end());for(auto [k,c]:records)R.offset[k+1]++;
 for(int k=0;k<K;k++)R.offset[k+1]+=R.offset[k];
 for(auto [k,c]:records)R.code.push_back(c);
 for(int m=0;m<2;m++){R.pol[m].reserve(R.code.size());for(auto c:R.code)R.pol[m].push_back(poly(row,c,m));}
 int keys=0;for(int k=0;k<K;k++)keys+=R.offset[k+1]>R.offset[k];
 cerr<<"row "<<row<<" records "<<records.size()<<" keys "<<keys<<"\n";
 assert(records.size()==(row==0?335923:248137));
 assert(keys==(row==0?187516:158635));
}
int key(int row,const int *t,const int*u){int k=0;for(int j=0;j<7;j++)k+=(t[row+3*j]+3*u[row+3*j])*pow9[j];return k;}
int main(){
 for(int z:{3,4})for(int a=0;a<=z;a++)for(int b=0;b<=z-a;b++){int c=z-a-b;opts[z].push_back({a,b,c,(b+2*c)%3,(b+c)%3});}
 for(int m=0;m<2;m++){int p=primes[m],w=roots[m],v=1,s=0;for(int i=0;i<63;i++){if(i)assert(v!=1);s=(s+v)%p;v=v*w%p;}assert(v==1&&s==0);}
 for(int row=0;row<3;row++)genrow(row);
 uint64_t nT=0,keys0=0,keys12=0,keysAll=0,actual=0,actualPairs=0,mod1=0,mod2=0,exactn=0;
 int t[21],u[21],w[24];
 for(int m=0;m<19683;m++){
  int z=m;for(int j=12;j<21;j++){t[j]=z%3;z/=3;}
  for(int i=0;i<12;i++){int v=Tb[i];for(int j=12;j<21;j++)v-=Tmat[i][j]*t[j];t[i]=md(v);}
  bool good=true;
  for(int a=0;a<24;a++){int v=Const[a];for(int i=0;i<21;i++){v+=Lin[a][i]*t[i];for(int j=0;j<21;j++)v-=Q[a][i][j]*t[i]*t[j];}w[a]=md(v);if(a>=12&&w[a])good=false;}
  if(!good)continue;nT++;
  vector<int> valid0; uint64_t ct0=0, ct12=0,nkeys12=0;
  for(int b0=0;b0<27;b0++){
   int z=b0;for(int j:{12,15,18}){u[j]=z%3;z/=3;}
   for(int i:{0,3,6,9}){int v=w[i];for(int j:{12,15,18})v-=Umat[i][j]*u[j];u[i]=md(v);}
   int k=key(0,t,u),ct=rows[0].offset[k+1]-rows[0].offset[k];
   if(ct){valid0.push_back(k);ct0+=ct;}
  }
  if(!ct0)continue;keys0+=valid0.size();
  for(int b1=0;b1<729;b1++){
   int z=b1;for(int j:{13,14,16,17,19,20}){u[j]=z%3;z/=3;}
   for(int i:{1,2,4,5,7,8,10,11}){int v=w[i];for(int j:{13,14,16,17,19,20})v-=Umat[i][j]*u[j];u[i]=md(v);}
   int k1=key(1,t,u),k2=key(2,t,u);int c1=rows[1].offset[k1+1]-rows[1].offset[k1],c2=rows[2].offset[k2+1]-rows[2].offset[k2];if(!c1||!c2)continue;
   nkeys12++;ct12+=uint64_t(c1)*c2;
   for(int a=rows[1].offset[k1];a<rows[1].offset[k1+1];a++)for(int b=rows[2].offset[k2];b<rows[2].offset[k2+1];b++){
    Poly v=pairpoly(rows[1].pol[0][a],rows[2].pol[0][b],primes[0]),v2{};bool second=false;
    for(int k:valid0)for(int c=rows[0].offset[k];c<rows[0].offset[k+1];c++){
     if(dot(rows[0].pol[0][c],v)%primes[0])continue;mod1++;
     if(!second){v2=pairpoly(rows[1].pol[1][a],rows[2].pol[1][b],primes[1]);second=true;}
     if(dot(rows[0].pol[1][c],v2)%primes[1])continue;mod2++;
     if(exact(rows[0].code[c],rows[1].code[a],rows[2].code[b]))exactn++;
    }
   }
  }
  keys12+=nkeys12;keysAll+=valid0.size()*nkeys12;actualPairs+=ct12;actual+=ct0*ct12;
  if(m%2000==0)cerr<<m<<" cumulative "<<actual<<" pairs "<<actualPairs<<"\n";
 }
 assert(nT==19683 && actual==61811431 && mod1==61489 && mod2==27 && exactn==1);
 cout<<"T "<<nT<<" keys0 "<<keys0<<" keys12 "<<keys12<<" key triples "<<keysAll<<" actual row12 pairs "<<actualPairs<<" actual triples "<<actual<<" mod1 "<<mod1<<" mod2 "<<mod2<<" exact "<<exactn<<"\n";
}
