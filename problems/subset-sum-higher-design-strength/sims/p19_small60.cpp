#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <functional>
#include <algorithm>
using namespace std;
constexpr int MOD=1000000007;
constexpr int primes[]={3,5,7,11,13,17,19};
struct Group {
 vector<int> d; int n=1; vector<vector<int>> add,sub;
 explicit Group(vector<int> f):d(f){for(int q:d)n*=q;
  add.assign(n,vector<int>(n));sub=add;
  for(int x=0;x<n;++x)for(int y=0;y<n;++y){int xx=x,yy=y,m=1,a=0,b=0;
   for(int q:d){int u=xx%q,v=yy%q;xx/=q;yy/=q;a+=m*((u+v)%q);b+=m*((u-v+q)%q);m*=q;}
   add[x][y]=a;sub[x][y]=b;}
 }
 vector<int> directions(bool three)const{
  vector<int> out;function<void(int,int,int)> go=[&](int j,int b,int m){
   if(j==(int)d.size()){if(b)out.push_back(b);return;}
   int p=0;for(int z:primes)if(d[j]%z==0){p=z;break;}assert(p);
   go(j+1,b,m*d[j]);for(int x=1;x<d[j];x*=p)go(j+1,b+m*x,m*d[j]);};
  if(three)go(1,1,d[0]);else go(0,0,1);return out;
 }
};
void parts(int p,int a,int lim,vector<int>&v,vector<vector<int>>&out){
 if(!a){out.push_back(v);return;}
 for(int j=1;j<=min(a,lim);++j){int q=1;for(int u=0;u<j;++u)q*=p;v.push_back(q);parts(p,a-j,j,v,out);v.pop_back();}
}
vector<vector<int>> forced(const Group&g,const vector<vector<int>>&B,int y,int K){
 vector<vector<int>> R(K+1,vector<int>(g.n));auto& sub=g.sub[y];
 for(int s=1;s<=K;++s)for(int t=0;t<g.n;++t){int v=sub[t],z=B[s-1][v]-R[s-1][v];R[s][t]=z<0?z+MOD:z;}
 return R;
}
int main(){long long cases=0,targets=0,vectors=0,dirs=0;int types=0;
 // Read exactly the K lines from p19_first60.py (grep '^K ').
 char tag;int P,n,klo,khi,ct;
 while(scanf(" %c %d %d %d %d %d",&tag,&P,&n,&klo,&khi,&ct)==6){
  assert(tag=='K'&&klo>7*P&&khi<=(n-3)/2&&ct>0&&n%P==0);
  int x=n,es[7]={},support=0;for(int j=0;j<7;++j){while(x%primes[j]==0){x/=primes[j];++es[j];}support+=es[j]>0;}
  assert(x==1&&support>=2);
  vector<vector<int>> all(1);if(es[0]){int H=1;for(int j=0;j<es[0];++j)H*=3;all[0].push_back(H);}
  for(int j=1;j<7;++j){vector<vector<int>> nxt;for(auto v:all)parts(primes[j],es[j],es[j],v,nxt);all=move(nxt);}
  for(auto dims:all){Group g(dims);assert(g.n==n);++types;
   long long before=cases,bt=targets,bv=vectors,bd=dirs;
   for(int b:g.directions(es[0]>0)){++dirs;
    vector<int> allowed;for(int y=0;y<g.n;++y)if(y&&y!=b)allowed.push_back(y);
    int K=khi;vector<vector<int>> D(K+1,vector<int>(g.n));D[0][0]=1;int num=0;
    for(int y:allowed){++num;auto& perm=g.add[y];for(int s=min(num,K);s>=1;--s){auto& to=D[s];auto& from=D[s-1];for(int x=0;x<g.n;++x){int &a=to[perm[x]];a+=from[x];if(a>=MOD)a-=MOD;}}}
    vector<pair<int,int>> remain;
    for(int k=klo+(es[0]?(2-klo%3+3)%3:0);k<=K;k+=es[0]?3:1){++cases;for(int t=0;t<g.n;++t)if(!es[0]||t%3==1)remain.emplace_back(k,t);}
    targets+=remain.size();auto first=forced(g,D,allowed[0],K);++vectors;
    for(size_t iy=1;iy<allowed.size()&&!remain.empty();++iy){auto v=forced(g,D,allowed[iy],K);++vectors;
     remain.erase(remove_if(remain.begin(),remain.end(),[&](auto x){return first[x.first][x.second]!=v[x.first][x.second];}),remain.end());}
    if(!remain.empty()){auto t=remain.front();printf("survivor n=%d b=%d k=%d t=%d targets=%zu\n",g.n,b,t.first,t.second,remain.size());return 1;}
   }
   printf("type n=%d dims=",g.n);for(int d:dims)printf("%d,",d);printf(" dirs=%lld cases=%lld targets=%lld vectors=%lld\n",dirs-bd,cases-before,targets-bt,vectors-bv);fflush(stdout);
  }
 }
 printf("types=%d directions=%lld direction/size=%lld targets=%lld all_size_vectors=%lld\n",types,dirs,cases,targets,vectors);
 assert(types==47&&dirs==226&&cases==7473&&targets==3620025&&vectors==1416);
 puts("PASS no survivors");
}
