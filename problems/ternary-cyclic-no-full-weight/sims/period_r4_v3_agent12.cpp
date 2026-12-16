// Exhaustive certificate for index 4, v3(order)=1. C++17, STL.
#include <array>
#include <set>
#include <map>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;
using Vec=array<int,12>;
int A[27][27],M[27][27],F[27],T[27],TM[3][27][27];
int digit(int a,int i){while(i--)a/=3;return a%3;}
int enc(int a,int b,int c){return a%3+3*(b%3)+9*(c%3);}
int frob(int a,int k){while(k--)a=F[a];return a;}
void init(){
 for(int a=0;a<27;a++)for(int b=0;b<27;b++){
  A[a][b]=enc(digit(a,0)+digit(b,0),digit(a,1)+digit(b,1),digit(a,2)+digit(b,2));
  int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=digit(a,i)*digit(b,j);
  for(int i=4;i>=3;i--){c[i-2]+=c[i];c[i-3]+=c[i];}
  M[a][b]=enc(c[0],c[1],c[2]);
 }
 for(int a=0;a<27;a++)F[a]=M[M[a][a]][a];
 for(int a=0;a<27;a++){
  assert(frob(a,3)==a);T[a]=A[A[a][F[a]]][F[F[a]]];assert(T[a]<3);
 }
 for(int k=0;k<3;k++)for(int a=0;a<27;a++)for(int b=0;b<27;b++)TM[k][a][b]=T[M[a][frob(b,k)]];
}
void census(int h){
 set<Vec> P,seen;array<int,8> counts{};
 for(int a=0;a<27;a++)for(int b=0;b<27;b++)for(int c=0;c<27;c++)for(int d=0;d<27;d++){
  int q[]={a,b,c,d};if((T[a]+T[b]+T[c]+T[d])%3!=2)continue;++counts[0];
  bool good=true;
  for(int k=0;k<=6;k++){
   int s=0;for(int i=0;i<4;i++)s+=TM[(i+k)/4][q[i]][q[(i+k)%4]];
   if(s%3!=(int(k==6)-h+3)%3){good=false;break;}++counts[k+1];
  }
  if(!good)continue;
  Vec p{};for(int i=0;i<12;i++)p[i]=frob(q[i%4],i/4);P.insert(p);
 }
 assert((counts==array<int,8>{177147,59049,19926,7128,2916,1296,648,648}));assert(P.size()==648);
 int two=0,three=0,reps=0;
 for(const Vec &p:P){
  if(seen.count(p))continue;
  ++reps;
  set<Vec> orbit;for(int u:{1,7})for(int b=0;b<12;b++){
   Vec v{};for(int i=0;i<12;i++)v[i]=p[(u*i+b)%12];assert(P.count(v));orbit.insert(v);
  }
  assert(orbit.size()==24);for(const Vec &v:orbit)assert(seen.insert(v).second);
  set<int> masks;
  for(int x=0;x<4096;x++){
   if((1+h*(12+__builtin_popcount((unsigned)x)))%3)continue;
   int mask=0;for(int j=0;j<4;j++){
    int v=1;for(int i=0;i<12;i++)v=A[v][M[1+((x>>i)&1)][p[(i+j)%12]]];
    if(v)mask|=1<<j;
   }masks.insert(mask);
  }
  int minw=4;for(int m:masks)minw=min(minw,__builtin_popcount((unsigned)m));
  assert(minw==2||minw==3);
  if(minw==2){assert(masks.count(5)||masks.count(10));two++;}
  else {assert(masks.count(7)||masks.count(11)||masks.count(13)||masks.count(14));three++;}
  for(int m:masks)if(__builtin_popcount((unsigned)m)==2)assert(m==5||m==10);
 }
 assert(seen==P&&reps==27&&two==9&&three==18);
 cout<<"h mod 3="<<h<<": 648 candidates, 27 affine orbits of size 24; "<<two<<" pair-success, "<<three<<" triple-success\n";
}
int main(){init();census(1);census(2);cout<<"PASS\n";}
