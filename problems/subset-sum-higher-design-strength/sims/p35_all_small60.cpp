#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <functional>
#include <algorithm>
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
void partitions(int a,int lim,vector<int>&v,vector<vector<int>>&out){
 if(!a){out.push_back(v);return;}
 for(int j=1;j<=min(a,lim);++j){int q=1;for(int u=0;u<j;++u)q*=5;v.push_back(q);partitions(a-j,j,v,out);v.pop_back();}
}
int main(int argc,char**argv){long long cases=0,targets=0,vectors=0,dirs=0;int types=0;
 for(int H=3;H*5<1215;H*=3){int A=0;for(int P=5;H*P<1215;P*=5){++A;int n=H*P;if(n<79||(argc>1&&n!=atoi(argv[1])))continue;
  vector<vector<int>> parts;vector<int> dims0{H};partitions(A,A,dims0,parts);
 for(auto dims:parts){Group g(dims);++types;
  for(int b:g.directions()){++dirs;
   vector<int> allowed;for(int y=0;y<g.n;++y)if(y&&y!=b)allowed.push_back(y);
   int K=(g.n-3)/2;
   vector<vector<int>> B(K+1,vector<int>(g.n));B[0][0]=1;int num=0;
   for(int y:allowed){++num;auto& perm=g.add[y];for(int s=min(num,K);s>=1;--s){auto& to=B[s];auto& from=B[s-1];for(int x=0;x<g.n;++x){int &a=to[perm[x]];a+=from[x];if(a>=MOD)a-=MOD;}}}
   for(int k=38;k<=K;k+=3){++cases;vector<int> remain;
    for(int t=0;t<g.n;++t)if(t%3==1)remain.push_back(t);
    targets+=remain.size();vector<int> first(g.n,-1);
    for(int y:allowed){++vectors;vector<int> next;auto& sub=g.sub[y];
     for(int t:remain){int value=0,z=t;for(int i=1;i<=k;++i){z=sub[z];int v=B[k-i][z];if(i%2){value+=v;if(value>=MOD)value-=MOD;}else{value-=v;if(value<0)value+=MOD;}}
      if(first[t]<0){first[t]=value;next.push_back(t);}else if(value==first[t])next.push_back(t);
     }
     remain.swap(next);if(remain.empty())break;
    }
    if(!remain.empty()){printf("survivor n=%d b=%d k=%d targets=%zu\n",g.n,b,k,remain.size());return 1;}
   }
  }
  printf("type n=%d dims=",g.n);for(int d:dims)printf("%d,",d);printf(" total cases=%lld targets=%lld vectors=%lld\n",cases,targets,vectors);fflush(stdout);
 }
 }}
 printf("types=%d directions=%lld direction/size=%lld targets=%lld forced_vectors=%lld\n",types,dirs,cases,targets,vectors);
 if(argc==1)assert(types==12&&dirs==54&&cases==5055&&targets==1480125&&vectors==10110);
 else assert(types>0);
 puts("PASS no survivors");
}
