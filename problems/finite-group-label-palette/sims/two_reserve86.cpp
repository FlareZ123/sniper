#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <unordered_set>
using namespace std;
using A=array<int,10>;
struct Hash { size_t operator()(const A& a) const {size_t h=0;for(int x:a)h=h*1021+x;return h;} };
int S[256][256];
void sums(){for(int a=0;a<256;a++)for(int b=0;b<256;b++)for(int i=0;i<8;i++)if(a>>i&1)for(int j=0;j<8;j++)if(b>>j&1)S[a][b]|=1<<(2*((i/2+j/2)%4)+((i^j)&1));}
// local type fields: center-degree mod8, masks at a=0/1, capped degree,
// split, number of items, genuine, capped column sizes, large split (t>=3).
vector<A> types(int B,int mt){
 set<A> out;
 for(int k=1;k<=13;k++)for(int m1=0;m1<=10;m1++)for(int m2=0;m2<=10;m2++){
  int t=m1+m2;if(t<mt||(k+t)%2!=1)continue;
  for(int g=0;g<=1;g++)for(int c0=0;c0<=k-g;c0++)for(int c1=0;c1<=k-g-c0;c1++)for(int c2=0;c2<=k-g-c0-c1;c2++){
   int c[4]={c0,c1,c2,k-g-c0-c1-c2},M[2]={};
   for(int a=0;a<2;a++)for(int b=0;b<2;b++){
    if(g&&(a^b)==(B^((k+t-1)/2%2)))continue;
    for(int j=0;j<=min(3,k-c[2*a+b]);j++){
     int r=((k+t-1)/2-k+j+2*b+16)%4;
     for(int n1=0;n1<=min(3,m1);n1++)if((r-n1+4)%4<=m2)M[a]|=1<<(2*j+n1%2);
    }
   }
   int sp=m1>0&&m2>0;out.insert({k%8,M[0],M[1],min(3,k),sp,1,g,min(3,m1),min(3,m2),sp&&t>=3});
  }
 }
 out.insert({1,9,9,1,0,1,0,1,0,0});out.insert({1,5,5,1,0,1,0,0,1,0});
 return {out.begin(),out.end()};
}
void run(int B,int mt,int split,int items,int genuine,int cap,int large,int expbad=-1){
 A lim={0,0,0,3,split,items,genuine,cap,cap,large};
 set<A> filtered;for(auto a:types(B,mt)){for(int i=3;i<10;i++)a[i]=min(a[i],lim[i]);filtered.insert(a);}
 vector<A> ty(filtered.begin(),filtered.end());
 A start={0,1,1,0,0,0,0,0,0,0};vector<A>Q={start};unordered_set<A,Hash> seen={start};int bad=0,terminal=0;
 for(size_t qi=0;qi<Q.size();qi++){
  A x=Q[qi];bool good=x[0]%2==1&&x[0]/2%2==B;
  for(int i=3;i<10;i++)good&=x[i]==lim[i];
  if(good){terminal++;for(int p=0;p<2;p++){
   int j=(x[0]+1)/2%4;
   if(!(x[1]>>(2*j+p)&1)&&!(x[2]>>(2*((j+2)%4)+p)&1))bad++;
  }}
  for(const A& y:ty){A z={(x[0]+y[0])%8,S[x[1]][y[1]],S[x[2]][y[2]]};for(int i=3;i<10;i++)z[i]=min(lim[i],x[i]+y[i]);if(seen.insert(z).second)Q.push_back(z);}
 }
 cout<<"B="<<B<<" t="<<mt<<" split="<<split<<" items="<<items<<" genuine="<<genuine<<" cap="<<cap<<" large="<<large<<" types="<<ty.size()<<" states="<<Q.size()<<" terminal="<<terminal<<" bad="<<bad<<"\n";
 if(expbad>=0)assert(bad==expbad);
}
int main(){sums();for(int B=0;B<2;B++){
 // Two-column theorem with all t>=3 and either two split rows,
 // or at least three boundary slots per column and a split row.
 run(B,3,2,0,0,0,0,0);
 run(B,3,1,0,0,3,0,0);
 // Four split rows; or three split rows and a fourth item;
 // or two large split rows; or three split rows with one large.
 run(B,2,4,0,0,0,0,0);
 run(B,2,3,4,0,0,0,0);
 run(B,2,2,0,0,0,2,0);
 run(B,2,3,0,0,0,1,0);
 // The center residue B=1 permits two split rows with one large.
 if(B==1)run(B,2,2,0,0,0,1,0);
 // Non-vacuous negative controls: one/two split rows alone do not suffice.
 run(B,3,1,0,0,0,0,B==0?16:11);
 run(B,2,2,0,0,0,0,B==0?44:38);
}}
