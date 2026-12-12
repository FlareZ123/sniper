// Exhaustive sign-normalized BGGH bases for every abelian group of order <=27
// that is a power of three. No external exponent theorem required.
// g++ -O3 -std=c++17 Primary3SmallBase113.cpp -o base113 && ./base113
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using U=uint32_t;using I=uint64_t;
int F(int m){return 1+(m+1)*(m+1)/4;}
struct Audit{
 vector<int> dim;int M=1; vector<int> rep,opp,lines; U shift[27][3][512]{};
 I visited=0,pruned=0,leaves=0,covered=0;vector<I> pow3{1};int minmargin=1000;
 explicit Audit(vector<int> d):dim(d){for(int x:d)M*=x;assert(M<=27);
  for(int x=1;x<M;++x){int y=0,place=1,t=x;for(int q:dim){int a=t%q;t/=q;y+=((q-a)%q)*place;place*=q;}assert(y!=x);if(x<y){rep.push_back(x);opp.push_back(y);if(add(x,add(x,x))==0)lines.push_back(x);}}
  for(int i=0;i<(int)rep.size();++i)pow3.push_back(3*pow3.back());
  for(int x=0;x<M;++x)for(int b=0;b<3;++b)for(int mask=0;mask<512;++mask){U r=0;for(int i=0;i<9;++i)if((mask>>i)&1){int y=9*b+i;if(y<M)r|=U(1)<<add(x,y);}shift[x][b][mask]=r;}
 }
 int add(int x,int y){int z=0,p=1;for(int q:dim){z+=((x%q+y%q)%q)*p;x/=q;y/=q;p*=q;}return z;}
 U trans(int x,U a){return shift[x][0][a&511]|shift[x][1][(a>>9)&511]|shift[x][2][(a>>18)&511];}
 bool periodic(U a){for(int x:lines)if(trans(x,a)==a)return true;return false;}
 void dfs(int i,int m,U a){++visited;if(periodic(a)){++pruned;covered+=pow3[rep.size()-i];return;}
  // Every current support is an actual aperiodic set support, so check it.
  int margin=__builtin_popcount(a)-F(m);assert(margin>=0);minmargin=min(minmargin,margin);
  if(i==(int)rep.size()){++leaves;++covered;return;}
  dfs(i+1,m,a);U b=a|trans(rep[i],a);dfs(i+1,m+1,b);dfs(i+1,m+2,b|trans(opp[i],b));
 }
 void run(){dfs(0,0,1);assert(covered==pow3.back());cout<<"group";for(int d:dim)cout<<" "<<d;cout<<" canonical "<<covered<<" nodes "<<visited<<" periodic subtrees "<<pruned<<" aperiodic leaves "<<leaves<<" min margin "<<minmargin<<"\n";}
};
int main(){for(vector<int> d:vector<vector<int>>{{},{3},{9},{3,3},{27},{9,3},{3,3,3}}){Audit a(d);a.run();}cout<<"PASS: all order-at-most-27 ternary bases\n";}
