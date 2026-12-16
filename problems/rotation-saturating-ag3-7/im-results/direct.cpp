#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using Point=array<int,3>;
constexpr int N=343, M=119;
int code(Point p){return p[0]*49+p[1]*7+p[2];}
Point decode(int x){return {x/49,x/7%7,x%7};}
int rho(int x){auto p=decode(x);return code({p[1],p[2],p[0]});}
int mod7(int x){return (x%7+7)%7;}
int line(int x,int y,int t){auto p=decode(x),q=decode(y);Point r;for(int i=0;i<3;i++)r[i]=mod7(p[i]+t*(q[i]-p[i]));return code(r);}
Mask bit(int k){return Mask(1)<<k;}
int pop(Mask m){return __builtin_popcountll(uint64_t(m))+__builtin_popcountll(uint64_t(m>>64));}
int oi[N];vector<vector<int>> orbits;Mask A[M][M];
int main(){
 fill(oi,oi+N,-1);
 for(int i=0;i<N;i++)if(oi[i]<0){vector<int> o;int j=i;do{oi[j]=orbits.size();o.push_back(j);j=rho(j);}while(j!=i);orbits.push_back(o);}
 assert(orbits.size()==M);
 vector<int> F,T;for(int i=0;i<M;i++)(orbits[i].size()==1?F:T).push_back(i);
 assert(F.size()==7&&T.size()==112&&F.front()==oi[0]);
 // All endpoints are considered, including pairs within a 3-orbit.
 for(int i=0;i<M;i++)for(int j=i;j<M;j++){
  Mask m=0;for(int x:orbits[i])for(int y:orbits[j])if(x!=y)for(int t=0;t<7;t++)m|=bit(oi[line(x,y,t)]);
  A[i][j]=A[j][i]=m;
 }
 const uint64_t expected[3]={6216,4558400,6210820};const int maxima[3]={91,99,104};
 for(int k=2;k<=4;k++){
  int l=13-3*k,best=0;uint64_t cases=0;
  for(int fm=1;fm<128;fm+=2)if(__builtin_popcount((unsigned)fm)==l){
   vector<int> s;Mask base=0;
   for(int i=0;i<7;i++)if(fm>>i&1){for(int j:s)base|=A[F[i]][j];s.push_back(F[i]);}
   auto dfs=[&](auto&& dfs,int start,int left,Mask m)->void{
    if(left==0){++cases;best=max(best,pop(m));return;}
    for(int j=start;j<=int(T.size())-left;j++){
     int v=T[j];Mask b=m|A[v][v];for(int u:s)b|=A[v][u];s.push_back(v);dfs(dfs,j+1,left-1,b);s.pop_back();
    }
   };
   dfs(dfs,0,k,base);
  }
  cout<<k<<" "<<l<<" "<<cases<<" "<<best<<"\n";
  assert(cases==expected[k-2]&&best==maxima[k-2]&&best<M);
 }
 vector<Point> W={{0,5,5},{2,3,4},{3,4,2},{3,4,5},{4,2,3},{4,4,6},{4,5,3},{4,6,4},{5,0,5},{5,3,4},{5,5,0},{5,5,5},{6,4,4},{6,6,6}};
 array<bool,N> selected{},covered{};
 for(auto p:W){assert(!selected[code(p)]);selected[code(p)]=true;}
 for(auto p:W)assert(selected[rho(code(p))]);
 assert(W.size()==14);
 for(int i=0;i<int(W.size());i++)for(int j=i+1;j<int(W.size());j++)for(int t=0;t<7;t++)covered[line(code(W[i]),code(W[j]),t)]=true;
 assert(count(covered.begin(),covered.end(),true)==N);
 cout<<"witness size "<<W.size()<<", covered "<<N<<"\n";
}
