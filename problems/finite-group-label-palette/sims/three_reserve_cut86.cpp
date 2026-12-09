#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <unordered_set>
#include <unordered_map>
using namespace std;
using A=array<int,11>;
struct Hash { size_t operator()(const A& a) const {size_t h=0;for(int x:a)h=h*65537+x;return h;} };
int shiftmask(int a,int e){int out=0;while(a){int i=__builtin_ctz(a);a&=a-1;out|=1<<(4*((i/4+e/4)%4)+((i^e)&3));}return out;}
unordered_map<uint32_t,int> cache;
int sumset(int a,int b){if(a>b)swap(a,b);if(!a)return 0;if(b==65535)return b;if(a==1)return b;uint32_t key=(uint32_t(a)<<16)|b;auto it=cache.find(key);if(it!=cache.end())return it->second;int m=0,c=a;while(c){int i=__builtin_ctz(c);c&=c-1;m|=shiftmask(b,i);if(m==65535)break;}cache.emplace(key,m);return m;}
vector<A> types(int B,int mt){
 set<array<int,4>> prof;for(int x=0;x<=max(3,mt)+7;x++)for(int y=0;y<=max(3,mt)+7;y++)for(int z=0;z<=max(3,mt)+7;z++){int t=x+y+z;if(t>=mt)prof.insert({t%8,min(3,x),min(3,y),min(3,z)});}
 set<A> out;
 for(int k=1;k<=13;k++)for(auto [t,m1,m2,m3]:prof){
  if((k+t)%2!=1)continue;
  for(int g=0;g<=1;g++)for(int c0=0;c0<=k-g;c0++)for(int c1=0;c1<=k-g-c0;c1++)for(int c2=0;c2<=k-g-c0-c1;c2++){
   int c[4]={c0,c1,c2,k-g-c0-c1-c2},M[2]={};
   for(int a=0;a<2;a++)for(int b=0;b<2;b++){
    if(g&&(a^b)==(B^((k+t-1)/2%2)))continue;
    for(int j=0;j<=min(3,k-c[2*a+b]);j++){
     int r=((k+t-1)/2-k+j+2*b+16)%4;
     for(int n1=0;n1<=m1;n1++)for(int n2=0;n2<=m2;n2++)if((r-n1-n2+8)%4<=m3)M[a]|=1<<(4*j+2*(n1%2)+n2%2);
    }
   }
   if(M[0]!=65535&&M[1]!=65535){A x={k%8,M[0],M[1],min(3,k)};int m[3]={m1,m2,m3};for(int mask=1;mask<8;mask++){int a=0,b=0;for(int i=0;i<3;i++)(mask>>i&1?a:b)+=m[i];x[3+mask]=min(3,min(a,k+b));}out.insert(x);}
  }
 }
 for(int i=0;i<3;i++){int M=1|(1<<(4+(i<2?(2>>i):0)));A x={1,M,M,1};for(int mask=1;mask<8;mask++)x[3+mask]=(mask>>i)&1;out.insert(x);}
 cerr<<"raw types="<<out.size()<<"\n";
 vector<A> t(out.begin(),out.end()),minim;
 // Larger capacities are more adverse for reaching terminal (capacity condition), smaller masks more adverse.
 for(size_t i=0;i<t.size();i++){
  const A& x=t[i];bool dom=false;
  for(size_t j=0;j<t.size();j++)if(i!=j){const A& y=t[j];if(y[0]==x[0]&&(x[1]&y[1])==y[1]&&(x[2]&y[2])==y[2]&&[&](){for(int j=3;j<11;j++)if(y[j]<x[j])return false;return true;}()){dom=true;break;}}
  if(!dom)minim.push_back(x);
 }
 cerr<<"minimal types="<<minim.size()<<"\n";return minim;
}
void run(int B,int mt){
 vector<A> ty=types(B,mt);A start={0,1,1,0,0,0,0};vector<A>Q={start};unordered_set<A,Hash>seen={start};int bad=0,terminal=0;
 for(size_t qi=0;qi<Q.size();qi++){
  A x=Q[qi];bool good=x[0]%2==1&&x[0]/2%2==B;for(int j=3;j<11;j++)good&=x[j]==3;
  if(good){terminal++;for(int p=0;p<4;p++){
   int j=(x[0]+1)/2%4;
   if(!(x[1]>>(4*j+p)&1)&&!(x[2]>>(4*((j+2)%4)+p)&1)){bad++;if(bad<=20){cerr<<"bad ";for(int a:x)cerr<<a<<",";cerr<<" p="<<p<<"\n";}}
  }}
  for(const A& y:ty){int a=sumset(x[1],y[1]);if(a==65535)continue;int b=sumset(x[2],y[2]);if(b==65535)continue;A z={(x[0]+y[0])%8,a,b};for(int j=3;j<11;j++)z[j]=min(3,x[j]+y[j]);if(seen.insert(z).second)Q.push_back(z);}
  if(qi%100000==0)cerr<<"B="<<B<<" qi="<<qi<<" queue="<<Q.size()<<" cache="<<cache.size()<<" bad="<<bad<<"\n";
 }
 cout<<"B="<<B<<" mt="<<mt<<" types="<<ty.size()<<" states="<<Q.size()<<" terminal="<<terminal<<" bad="<<bad<<"\n";
 if(mt==4)assert(ty.size()==303&&Q.size()==6868&&terminal==(B?1:4)&&bad==0);
}
int main(){for(int B=0;B<2;B++)run(B,4);}
