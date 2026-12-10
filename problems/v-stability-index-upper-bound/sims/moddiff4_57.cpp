// Exact necessary degree census for E=4, two mixed columns.
// First three rows cover all columns, differences independent over Q.
#include <array>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <cstdint>
#include <bitset>
#include <vector>
using namespace std;
constexpr int MAXN=15,E=4,D=85;
using R=array<int,MAXN>;
using B=bitset<D+1>;
vector<R> options(int n,int i){vector<R> out;R a{};a[i]=1;auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(!k)out.push_back(a);return;}if(j==i){self(self,j+1,k);return;}for(int t=0;t<=k;t++){a[j]=-t;self(self,j+1,k-t);}a[j]=0;};dfs(dfs,0,E);return out;}
struct Scan {
 int n; vector<vector<R>> opts; array<B,D+1> divisors; B all,found;
 R a{},b{},c{}; vector<array<int,3>> triples;
 uint64_t canonical=0,independent=0,tested=0,passes=0;
 Scan(int n):n(n){for(int i=0;i<n;i++)opts.push_back(options(n,i));for(int d=2;d<=D;d++)if(2*d>=n)all[d]=1;for(int g=0;g<=D;g++)for(int d=2;d<=D;d++)if(g%d==0)divisors[g][d]=1;
 for(int x=0;x<=E;x++)for(int y=0;y<=E;y++)for(int z=0;z<=E;z++)if(x||y||z)triples.push_back({x,y,z});
 }
 void check(){canonical++;R B1{},C1{};for(int j=0;j<n;j++){B1[j]=b[j]-a[j];C1[j]=c[j]-a[j];}
  int x=-1,y=-1,M=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int t=B1[i]*C1[j]-B1[j]*C1[i];if(t && (!M||abs(t)<abs(M))){M=t;x=i;y=j;}}
  if(!M)return;independent++;
  B poss=all&~found;if(poss.none())return;
  R X{},Y{};for(int j=0;j<n;j++){X[j]=B1[j]*C1[y]-B1[y]*C1[j];Y[j]=B1[x]*C1[j]-B1[j]*C1[x];}
  // Anchored 3-minors give a necessary modulus test.
  // Use all minors if a modulus survives the anchored gcd.
  for(int i=3;i<n&&!poss.none();i++){
   B good;
   for(auto&r:opts[i]){int g=0;int rx=r[x]-a[x],ry=r[y]-a[y];for(int j=0;j<n;j++)if(j!=x&&j!=y){int t=M*(r[j]-a[j])-X[j]*rx-Y[j]*ry;g=gcd(g,t);if(g==1)break;}
    tested++;if(g==1)continue;
    if(g>D){cerr<<"bound failure "<<g<<"\n";exit(1);}
    B want=divisors[g]&poss&~good;if(want.none())continue;
    if(g!=0){for(int j=0;j<n&&g>1;j++)for(int k=j+1;k<n&&g>1;k++)for(int l=k+1;l<n&&g>1;l++){
       int t=(B1[j]*C1[k]-B1[k]*C1[j])*(r[l]-a[l])-(B1[j]*C1[l]-B1[l]*C1[j])*(r[k]-a[k])+(B1[k]*C1[l]-B1[l]*C1[k])*(r[j]-a[j]);g=gcd(g,t);
     }}
    good|=divisors[g]&poss;if(good==poss)break;
   }
   poss &= good;
  }
  if(poss.any()){passes++;found|=poss;}
 }
 void anonymous(int j,int start,int l0,int l1,int l2){if(j==n){if(!l0&&!l1&&!l2)check();return;}if(l0+l1+l2<n-j)return;
  for(int idx=start;idx<(int)triples.size();idx++){auto [x,y,z]=triples[idx];if(x>l0)break;if(y>l1||z>l2||l0+l1+l2-x-y-z<n-j-1)continue;a[j]=-x;b[j]=-y;c[j]=-z;anonymous(j+1,idx,l0-x,l1-y,l2-z);}
 }
 void run(){a[0]=b[1]=c[2]=1;
 for(int a1=0;a1<=E;a1++)for(int a2=0;a2<=E-a1;a2++)
 for(int b0=0;b0<=E;b0++)for(int b2=0;b2<=E-b0;b2++)
 for(int c0=0;c0<=E;c0++)for(int c1=0;c1<=E-c0;c1++){
  a[1]=-a1;a[2]=-a2;b[0]=-b0;b[2]=-b2;c[0]=-c0;c[1]=-c1;anonymous(3,0,E-a1-a2,E-b0-b2,E-c0-c1);
 }
 cout<<"n="<<n<<" E="<<E<<" opts="<<opts[0].size()<<" canonical="<<canonical<<" independent="<<independent<<" pass="<<passes<<" tested="<<tested<<" d=";for(int d=2;d<=D;d++)if(found[d])cout<<d<<",";cout<<"\n"<<flush;
 }
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):15;for(int n=lo;n<=hi;n++)Scan(n).run();}
