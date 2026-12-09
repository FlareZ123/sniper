// Sharp d=7 exclusion/search for three non-singleton colour classes.
// Pair-connectedness is necessary. First two cross masks are canonically
// reduced under endpoint relabelings; the third is not reduced.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;using I=int64_t;
const int d=7,n=10;int a,b,c;uint32_t adj[10];
static int stamp=0,seen[1<<10];static array<I,9>memo[1<<10];vector<int>cl[10];
const array<I,9>& go(int u){
 if(seen[u]==stamp)return memo[u];seen[u]=stamp;auto &out=memo[u];out.fill(0);
 if(!u){out[0]=1;return out;}
 int v=__builtin_ctz((unsigned)u),r=u^(1<<v);out=go(r);
 for(int x:cl[v])if((u&x)==x){int j=__builtin_popcount((unsigned)x)-1;auto &p=go(u^x);for(int h=j;h<=8;h++)out[h]+=p[h-j];}
 return out;
}
array<I,9> counts(){
 ++stamp;for(int v=0;v<n;v++){cl[v].clear();int r=adj[v]&~((1<<(v+1))-1);for(int x=r;x;x=(x-1)&r){bool ok=true;for(int t=x;t;t&=t-1){int w=__builtin_ctz((unsigned)t);if((x^(1<<w))&~adj[w]){ok=false;break;}}if(ok)cl[v].push_back(x|(1<<v));}}
 return go((1<<n)-1);
}
pair<I,I> eval(const array<I,9>&p){I x=1,y=0,u=0,v=0;for(int j=0;j<=7;j++){u+=p[d-j]*x;v+=p[d-j]*y;I xx=-j*x-y,yy=x+(1-j)*y;x=xx;y=yy;}return {u,v};}
vector<vector<int>> perms(int k){vector<vector<int>>p;vector<int>x(k);iota(x.begin(),x.end(),0);do{p.push_back(x);}while(next_permutation(x.begin(),x.end()));return p;}
int transform(int x,int a,int b,const vector<int>&p,const vector<int>&q){int y=0;for(int t=x;t;t&=t-1){int i=__builtin_ctz((unsigned)t);y|=1<<(p[i/b]*b+q[i%b]);}return y;}
vector<int> valid(int a,int b){vector<int> v;for(int x=0;x<(1<<(a*b));x++){if(__builtin_popcount((unsigned)x)>(a-1)*(b-1))continue;int seen=1;for(int old=-1;old!=seen;){old=seen;for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(!(x>>(i*b+j)&1)&&((seen>>i&1)||(seen>>(a+j)&1)))seen|=(1<<i)|(1<<(a+j));}if(seen==(1<<(a+b))-1)v.push_back(x);}return v;}
void setmask(int x,int l,int r,int b){for(int t=x;t;t&=t-1){int k=__builtin_ctz((unsigned)t),i=l+k/b,j=r+k%b;adj[i]|=1u<<j;adj[j]|=1u<<i;}}
void solve(int A,int B,int C){a=A;b=B;c=C;auto pa=perms(a),pb=perms(b),pc=perms(c);auto ab=valid(a,b),ac=valid(a,c),bc=valid(b,c);I nAB=0,nAC=0,all=0,uniq=0,hits=0;
 for(int x:ab){bool can=true;vector<int> sa;for(int i=0;i<(int)pa.size()&&can;i++){bool yes=false;for(auto &p:pb){int y=transform(x,a,b,pa[i],p);if(y<x){can=false;break;}if(y==x)yes=true;}if(yes)sa.push_back(i);}if(!can)continue;nAB++;
  for(int y:ac){bool okay=true;for(int i:sa){for(auto &p:pc)if(transform(y,a,c,pa[i],p)<y){okay=false;break;}if(!okay)break;}if(!okay)continue;nAC++;
   for(int z:bc){all++;fill(adj,adj+10,0);for(auto [l,r]:{pair<int,int>{0,a},{a,a+b},{a+b,n}})for(int i=l;i<r;i++)for(int j=i+1;j<r;j++){adj[i]|=1u<<j;adj[j]|=1u<<i;}setmask(x,0,a,b);setmask(y,0,a+b,c);setmask(z,a,a+b,c);auto p=counts();if(p[d]!=1||p[d+1])continue;uniq++;if(eval(p)==pair<I,I>{0,0}){hits++;cout<<"HIT "<<a<<","<<b<<","<<c<<" masks "<<x<<","<<y<<","<<z<<" coefficients";for(int j=0;j<=d;j++)cout<<" "<<p[d-j];cout<<endl;}}
  }
 }
 cout<<a<<","<<b<<","<<c<<" valid="<<ab.size()<<","<<ac.size()<<","<<bc.size()<<" first="<<nAB<<" second="<<nAC<<" cases="<<all<<" unique="<<uniq<<" hits="<<hits<<endl;
}
int main(){solve(2,2,6);solve(2,3,5);solve(2,4,4);solve(3,3,4);}
