// Enumerate distance monoids with a canonical full chain of length ell=n-d.
// Completeness for ell>(n+1)/2 uses multiplicative witness theorem.
// For each gap vector, enumerate T=r+; then recursively enumerate only off-chain
// products, enforcing T compatibility in descending pair order, monotonicity,
// associativity and least maximal power chain. No full n^2/n^3 table search.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int MAXD=16;
struct Solver {
 int ell,d,n;
 array<int,MAXD> g,T,depth,terminal;
 array<array<int,MAXD+2>,MAXD> orbit;
 array<array<int,MAXD>,MAXD> Q;
 vector<pair<int,int>> pairs;
 U count=0, marked=0, vectors=0, translations=0, rawleaves=0;
 int rank(int z) const { // only used for candidate enumeration and ordering
   if(z<0){int i=-z-1;return g[i]+i+1;}
   return z+int(lower_bound(g.begin(),g.begin()+d,z)-g.begin());
 }
 int fromrank(int r)const {
   int i=0;while(i<d && g[i]+i+1<r)++i;
   if(i<d && g[i]+i+1==r)return -i-1;
   return r-i;
 }
 bool le(int a,int b)const{
   if(a>=0&&b>=0)return a<=b;
   if(a<0&&b<0)return a>=b;
   if(a>=0)return a<=g[-b-1];
   return g[-a-1]<b;
 }
 int maxv(int a,int b)const{return le(a,b)?b:a;}
 int minv(int a,int b)const{return le(a,b)?a:b;}
 int translate(int z)const{return z>=0?min(ell,z+1):T[-z-1];}
 int it(int i,int p)const{
   if(p<depth[i])return orbit[i][p];
   if(terminal[i]<0)return terminal[i];
   return min(ell,terminal[i]+p-depth[i]);
 }
 int add(int a,int b)const{
   if(a>=0&&b>=0)return min(ell,a+b);
   if(a>=0)return it(-b-1,a);
   if(b>=0)return it(-a-1,b);
   return Q[-a-1][-b-1];
 }
 void accept(){
   ++rawleaves;
   for(int i=0;i<d;i++)for(int j=i;j<d;j++)for(int k=j;k<d;k++){
     int a=-i-1,b=-j-1,c=-k-1;
     int z=add(add(a,b),c);
     if(z!=add(add(a,c),b)||z!=add(add(b,c),a))return;
   }
   ++marked;
   for(int i=0;i<d&&g[i]==0;i++){
     int a=-i-1,z=a,len=1;
     while(len<ell){int w=add(z,a);if(w==z)break;z=w;++len;}
     if(len>=ell)return;
   }
   ++count;
 }
 void products(int pos){
   if(pos==(int)pairs.size()){accept();return;}
   auto [i,j]=pairs[pos];int x=-i-1,y=-j-1;
   int lo=maxv(x,y),hi=fromrank(n);
   lo=maxv(lo,it(j,g[i]));lo=maxv(lo,it(i,g[j]));
   if(g[i]<ell)hi=minv(hi,it(j,g[i]+1));
   if(g[j]<ell)hi=minv(hi,it(i,g[j]+1));
   if(i+1<d)hi=minv(hi,Q[i+1][j]);
   if(j+1<d)hi=minv(hi,Q[i][j+1]);
   if(!le(lo,hi))return;
   bool fixi=T[i]==x, fixj=T[j]==y;
   int zi=fixi?0:add(T[i],y),zj=fixj?0:add(x,T[j]);
   if(!fixi&&!fixj&&zi!=zj)return;
   for(int r=rank(lo),end=rank(hi);r<=end;r++){
     int z=fromrank(r),tz=translate(z);
     if(tz!=(fixi?z:zi)||tz!=(fixj?z:zj))continue;
     Q[i][j]=Q[j][i]=z;products(pos+1);
   }
 }
 void orbits(){
   ++translations;
   for(int i=0;i<d;i++){
     int z=-i-1,p=0;orbit[i][0]=z;
     while(z<0&&translate(z)!=z){z=translate(z);orbit[i][++p]=z;assert(p<=d);}
     depth[i]=p;terminal[i]=z;
     if(it(i,ell)!=it(i,ell+1))return;
   }
   products(0);
 }
 void trans(int i){
   if(i==d){orbits();return;}
   int lo,hi;
   if(g[i]<ell){lo=g[i]+1;hi=min(ell,g[i]+2);}
   else{lo=-i-1;hi=-d;}
   if(i>0)lo=maxv(lo,T[i-1]);
   if(!le(lo,hi))return;
   for(int r=rank(lo),end=rank(hi);r<=end;r++){T[i]=fromrank(r);trans(i+1);}
 }
 void gaps(int i,int lo){
   if(i==d){++vectors;trans(0);return;}
   for(int t=lo;t<=ell;t++){g[i]=t;gaps(i+1,t);}
 }
 Solver(int n_,int d_):ell(n_-d_),d(d_),n(n_){
   assert(0<=d&&d<=MAXD&&ell>d+1);
   for(int i=0;i<d;i++)for(int j=i;j<d;j++)pairs.emplace_back(i,j);
   sort(pairs.begin(),pairs.end(),[](auto p,auto q){return p.first+p.second>q.first+q.second;});
 }
};
int main(int argc,char**argv){
 if(argc<4){cerr<<"usage: fixed_defect_enum d nmin nmax [step]\n";return 2;}
 int d=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]),step=argc>4?atoi(argv[4]):1;
 for(int n=lo;n<=hi;n+=step){Solver s(n,d);s.gaps(0,0);cout<<n<<" "<<d<<" "<<s.count<<" "<<s.marked<<" "<<s.vectors<<" "<<s.translations<<" "<<s.rawleaves<<"\n"<<flush;}
}
