#include <cassert>
#include <cstdio>
#include <vector>
#include <functional>
using namespace std;
constexpr int MOD=1000000007;
struct Group {
 vector<int> d; int n=1; vector<vector<int>> add,sub;
 explicit Group(vector<int> f):d(f){for(int q:d)n*=q;
  add.assign(n,vector<int>(n));sub=add;
  for(int x=0;x<n;++x)for(int y=0;y<n;++y){int xx=x,yy=y,m=1,a=0,b=0;
   for(int q:d){int u=xx%q,v=yy%q;xx/=q;yy/=q;a+=m*((u+v)%q);b+=m*((u-v+q)%q);m*=q;}
   add[x][y]=a;sub[x][y]=b;}
 }
 vector<int> directions()const{
  vector<int> out;function<void(int,int,int)> go=[&](int j,int b,int m){
   if(j==(int)d.size()){out.push_back(b);return;}
   go(j+1,b,m*d[j]);for(int x=1;x<d[j];x*=5)go(j+1,b+m*x,m*d[j]);};
  go(1,1,d[0]);return out;
 }
};
int main(){long long cases=0,targets=0,vectors=0;int types=0;
 for(vector<int> dims:vector<vector<int>>{{3,25},{3,5,5},{27,5},{9,25},{9,5,5}}){
  Group g(dims);++types;
  for(int b:g.directions()){
   vector<int> allowed;for(int y=0;y<g.n;++y)if(y&&y!=b)allowed.push_back(y);
   vector<vector<int>> B(36,vector<int>(g.n));B[0][0]=1;int num=0;
   for(int y:allowed){++num;for(int s=min(num,35);s>=1;--s)for(int x=0;x<g.n;++x){int &a=B[s][g.add[x][y]];a+=B[s-1][x];if(a>=MOD)a-=MOD;}}
   for(int k:{32,35}){assert(2*k<=g.n-3);++cases;vector<int> remain;
    for(int t=0;t<g.n;++t)if(t%3==1)remain.push_back(t);
    targets+=remain.size();vector<int> first(g.n,-1);
    for(int y:allowed){++vectors;vector<int> next;
     for(int t:remain){int value=0,z=t;for(int i=1;i<=k;++i){z=g.sub[z][y];int v=B[k-i][z];if(i%2){value+=v;if(value>=MOD)value-=MOD;}else{value-=v;if(value<0)value+=MOD;}}
      if(first[t]<0){first[t]=value;next.push_back(t);}else if(value==first[t])next.push_back(t);
     }
     remain.swap(next);if(remain.empty())break;
    }
    if(!remain.empty()){printf("survivor n=%d b=%d k=%d targets=%zu\n",g.n,b,k,remain.size());return 1;}
   }
  }
 }
 printf("types=%d direction/size=%lld targets=%lld forced_vectors=%lld\n",types,cases,targets,vectors);
 assert(types==5&&cases==32&&targets==1580);puts("PASS no survivors");
}
