// Independent certificate: full 12x12 color matrices and all 6-column minors.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
struct Field {
  int p,d,Q=1,f,half=1; vector<int> powers,logs; vector<uint16_t> diffs;
  int digitSub(int x,int y,int m) const {int z=0,h=1;for(int j=0;j<m;++j){z+=((x%p-y%p+p)%p)*h;h*=p;x/=p;y/=p;}return z;}
  Field(int pp,int dd,int ff):p(pp),d(dd),f(ff){for(int j=0;j<d;++j)Q*=p;for(int j=0;j<d/2;++j)half*=p;
    powers.resize(2*(Q-1)); logs.assign(Q,-1); int a=1;
    // Multiplication by X in F_p[X]/(X^d+f(X)); one full cycle proves it is a field.
    for(int i=0;i<Q-1;++i){assert(a>0&&a<Q&&logs[a]==-1); logs[a]=i; powers[i]=powers[i+Q-1]=a;
      if(p==2){a<<=1;if(a&Q)a^=Q|f;}
      else{int carry=a/(Q/p);int b=(a%(Q/p))*p;int r=0,m=1,t=f;for(int j=0;j<d;++j){r+=((b%p+p-carry*(t%p)%p)%p)*m;b/=p;t/=p;m*=p;}a=r;}
    } assert(a==1);
    if(p!=2){assert(half*half==Q&&half<65536);diffs.resize((size_t)half*half);for(int x=0;x<half;++x)for(int y=0;y<half;++y)diffs[x*half+y]=digitSub(x,y,d/2);}
  }
  int sub(int x,int y)const {if(p==2)return x^y;return diffs[(x%half)*half+y%half]+half*diffs[(x/half)*half+y/half];}
  int mul(int x,int y)const{return x&&y?powers[logs[x]+logs[y]]:0;}
  int inv(int x)const{assert(x);return powers[Q-1-logs[x]];}
};
using Row=array<int,12>;
using Mat=array<Row,12>;
bool nonsingular(Mat &a,int n,const Field&F){
  // Eliminate with row exchanges, from right to left (not discovery's reduced determinant).
  for(int j=n-1;j>=0;--j){int k=j;while(k>=0&&!a[k][j])--k;if(k<0)return false;swap(a[k],a[j]);int inv=F.inv(a[j][j]);for(int i=0;i<j;++i)if(a[i][j]){int z=F.mul(a[i][j],inv);for(int h=0;h<j;++h)a[i][h]=F.sub(a[i][h],F.mul(z,a[j][h]));}}
  return true;
}
void verify(int q,int p,int d,int f,const array<array<int,6>,6>&A){Field F(p,d,f);array<array<int,6>,12>g{};for(int i=0;i<6;++i){g[i][i]=1;g[6+i]=A[i];}
  Mat a{};int minors=0;for(int mask=0;mask<4096;++mask)if(__builtin_popcount((unsigned)mask)==6){int k=0;for(int j=0;j<12;++j)if(mask>>j&1){for(int i=0;i<6;++i)a[k][i]=g[j][i];++k;}assert(nonsingular(a,6,F));++minors;}
  vector<int> c{0,F.Q,1};for(int i=2;i<F.Q;++i)if((long long)F.logs[i]*(q-1)%(F.Q-1)==0)c.push_back(i);assert(c.size()==(size_t)q+1);
  vector<vector<Row>> rows(12,vector<Row>(q+1));for(int i=0;i<12;++i)for(int j=0;j<=q;++j)for(int h=0;h<6;++h){if(c[j]==F.Q)rows[i][j][h+6]=g[i][h];else{rows[i][j][h]=g[i][h];rows[i][j][h+6]=F.sub(0,F.mul(c[j],g[i][h]));}}
  int chosen[12]={},counts[8]={};long long tests=0;
  auto dfs=[&](auto&&self,int i,int seen)->void{if(i==12){assert(seen>=3);for(int j=0;j<12;++j)a[j]=rows[j][chosen[j]];assert(nonsingular(a,12,F));++tests;return;}for(int x=0;x<(seen<3?seen+1:q+1);++x)if(counts[x]<5){++counts[x];chosen[i]=x;self(self,i+1,max(seen,x+1));--counts[x];}};
  dfs(dfs,0,0);cout<<"q="<<q<<" k=10 Q="<<F.Q<<" MDS minors="<<minors<<" colorings="<<tests<<" PASS"<<endl;
}
int main(int argc,char**argv){int sel=argc==2?atoi(argv[1]):0;
 if(!sel||sel==3)verify(3,3,10,32,{{
 {44847,46947,46070,21603,815,29597},{38270,38433,34408,12140,5422,12309},{42550,48912,37658,54431,6832,3157},{2723,47045,10583,21980,3030,10694},{13334,43166,7727,904,50076,57257},{4457,39351,4953,8519,20695,51086}}});
 if(!sel||sel==4)verify(4,2,20,9,{{
 {968508,1017092,884480,608570,535033,942137},{936410,66714,563016,667692,859910,1041881},{437807,176829,169073,50979,536040,1021271},{475450,927710,329196,293914,914111,68167},{702117,631461,221532,615151,253392,129943},{584866,782635,332089,521040,942531,40014}}});
 if(!sel||sel==5)verify(5,5,10,33,{{
 {3789211,8167498,1928306,8309496,2235335,6493049},{1166288,3856446,111151,546810,81689,1561010},{3375758,4442499,7597681,54540,893996,241150},{1875195,7199320,468047,149109,1323993,4583562},{5022937,5620745,7431810,6350857,7765606,6446801},{7469877,3666274,2570494,481516,6694381,8850604}}});
}
