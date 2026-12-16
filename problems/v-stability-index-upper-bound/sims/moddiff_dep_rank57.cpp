// Necessary degree filter for dependent two-mixed residue subgroups.
#include <array>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <cstdint>
#include <bitset>
#include <vector>
using namespace std;
constexpr int MAXN=32,MAXD=2000;
using R=array<int,MAXN>;using B=bitset<MAXD+1>;
int mod(int x,int p){int z=x%p;return z<0?z+p:z;}
vector<R> options(int n,int E,int i){vector<R> out;R a{};a[i]=1;auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(!k)out.push_back(a);return;}if(j==i){self(self,j+1,k);return;}for(int t=0;t<=k;t++){a[j]=-t;self(self,j+1,k-t);}a[j]=0;};dfs(dfs,0,E);return out;}
struct Scan {
 int n,E,p,D;vector<vector<R>> opts;vector<B> divisors;B all,found;
 R a{},b{},c{};vector<array<int,3>> triples;int lambda;
 uint64_t canonical=0,independent=0,tested=0,passes=0;
 Scan(int n,int E,int p):n(n),E(E),p(p),D(1+E+E*E+E*E*E){if(D>MAXD)abort();divisors.resize(D+1);for(int d=2;d<=D;d++)if(2*d>=n&&d%p==0&&p*d<=D)all[d]=1;for(int g=0;g<=D;g++)for(int d=p;d<=D;d+=p)if(g%(p*d)==0)divisors[g][d]=1;}
 vector<R> lineOptions(int i){vector<R> out;for(int l=0;l<p;l++){if(mod(a[i]+l*(b[i]-a[i])-1,p))continue;R r{};r[i]=1;int rem=E;for(int j=0;j<n;j++)if(j!=i){r[j]=-mod(-a[j]-l*(b[j]-a[j]),p);rem+=r[j];}if(rem<0||rem%p)continue;
 auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(!k)out.push_back(r);return;}if(j==i){self(self,j+1,k);return;}int x=r[j];for(int t=0;t<=k;t++){r[j]=x-p*t;self(self,j+1,k-t);}r[j]=x;};dfs(dfs,0,rem/p);
 }return out;}
 void check(){canonical++;R B1{},C1{};for(int j=0;j<n;j++){B1[j]=b[j]-a[j];C1[j]=c[j]-a[j];}
  int x=-1,y=-1,M=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int t=B1[i]*C1[j]-B1[j]*C1[i];if(t && (!M||abs(t)<abs(M))){M=t;x=i;y=j;}}
  if(!M)return;independent++;
  B poss=all&~found, outside;if(poss.none())return;
  R X{},Y{};for(int j=0;j<n;j++){X[j]=B1[j]*C1[y]-B1[y]*C1[j];Y[j]=B1[x]*C1[j]-B1[j]*C1[x];}
  for(int i=3;i<n&&!poss.none();i++){
   B good, nonzero;
   for(auto&r:lineOptions(i)){int g=0;int rx=r[x]-a[x],ry=r[y]-a[y];for(int j=0;j<n;j++)if(j!=x&&j!=y){int t=M*(r[j]-a[j])-X[j]*rx-Y[j]*ry;g=gcd(g,t);if(g==1)break;}
    tested++;if(g==1)continue;
    if(g>D){cerr<<"bound failure "<<g<<"\n";exit(1);}
    B want=divisors[g]&poss&(~good|(g?~nonzero:B{}));if(want.none())continue;
    if(g!=0){for(int j=0;j<n&&g>1;j++)for(int k=j+1;k<n&&g>1;k++)for(int l=k+1;l<n&&g>1;l++){
       int t=(B1[j]*C1[k]-B1[k]*C1[j])*(r[l]-a[l])-(B1[j]*C1[l]-B1[l]*C1[j])*(r[k]-a[k])+(B1[k]*C1[l]-B1[l]*C1[k])*(r[j]-a[j]);g=gcd(g,t);
     }}
    good|=divisors[g]&poss;if(g)nonzero|=divisors[g]&poss;if(good==poss && (nonzero|outside)==poss)break;
   }
   poss &= good;outside |= nonzero;outside &= poss;
  }
  poss &= outside;if(poss.any()){passes++;found|=poss;}
 }
 void anonymous(int j,int start,int l0,int l1,int l2){if(j==n){if(!l0&&!l1&&!l2)check();return;}if(l0+l1<n-j)return;
  for(int idx=start;idx<(int)triples.size();idx++){auto [x,y,z]=triples[idx];if(x>l0)break;if(y>l1||z>l2||l0+l1-x-y<n-j-1)continue;a[j]=-x;b[j]=-y;c[j]=-z;anonymous(j+1,idx,l0-x,l1-y,l2-z);}
 }
 void run(){a[0]=b[1]=c[2]=1;
 for(lambda=0;lambda<p;lambda++){
  triples.clear();for(int x=0;x<=E;x++)for(int y=0;y<=E;y++)for(int z=0;z<=E;z++)if((mod(x,p)||mod(y,p))&&!mod(z-x-lambda*(y-x),p))triples.push_back({x,y,z});
 for(int a1=0;a1<=E;a1++)for(int a2=0;a2<=E-a1;a2++)
 for(int b0=0;b0<=E;b0++)for(int b2=0;b2<=E-b0;b2++){
 if(!mod(a2,p)&&!mod(b2,p))continue;
 for(int c0=0;c0<=E;c0++)for(int c1=0;c1<=E-c0;c1++){
  a[1]=-a1;a[2]=-a2;b[0]=-b0;b[2]=-b2;c[0]=-c0;c[1]=-c1;bool ok=true;for(int j=0;j<3;j++)if(mod(c[j]-a[j]-lambda*(b[j]-a[j]),p)){ok=false;break;}if(ok)anonymous(3,0,E-a1-a2,E-b0-b2,E-c0-c1);
 }
 }
 }
 cout<<"n="<<n<<" E="<<E<<" p="<<p<<" opts="<<options(n,E,0).size()<<" canonical="<<canonical<<" independent="<<independent<<" pass="<<passes<<" tested="<<tested<<" d=";for(int d=2;d<=D;d++)if(found[d])cout<<d<<",";cout<<"\n"<<flush;
 }
};
int main(int argc,char**argv){int E=argc>1?atoi(argv[1]):5,p=argc>2?atoi(argv[2]):2,lo=argc>3?atoi(argv[3]):6,hi=argc>4?atoi(argv[4]):2*(E+1);for(int n=lo;n<=hi;n++)Scan(n,E,p).run();}
