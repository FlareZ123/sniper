#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <tuple>
#include <vector>
using U=uint64_t;using I=__int128_t;using Mask=uint32_t;
constexpr int N=24;
struct Result{U all=0,l=0,r=0; std::array<U,7> joint{};};
// Maximal monotone-reach partitions in feasible interval [0,h-1].
// Exact maximum monotone total over incomplete cuts: sorted count-vector domination.
U greedy(const int* w,int i,int j){U sum=w[i],mn=1;for(int x=i+1;x<=j;++x){U old=sum;if(w[x-1]==1||w[x]==1){sum=old*w[x];mn=old;}else{sum=old*w[x]-mn;mn=old-mn;}}return sum;}
struct Part{
 int h,b,i,j,w[N],u[N],v[N],c[N];Result ans; U full=0,per=0,mm=0,spec=0;
 void visit(){
  U P[N]={},Q[N]={};P[i]=Q[j]=1;
  for(int x=i+1;x<h-1;++x)P[x]=P[x-1]*u[x];
  for(int x=i-1;x>0;--x)P[x]=P[x+1]*u[x];
  for(int x=j+1;x<h-1;++x)Q[x]=Q[x-1]*v[x];
  for(int x=j-1;x>0;--x)Q[x]=Q[x+1]*v[x];
  U L=w[0]*P[1]*Q[1],R=w[h-1]*P[h-2]*Q[h-2],val=L+R;
  if(b==1){for(int x=i;x<j;++x)val+=P[x+1]*Q[x];}
  else{
   U A[N]={},B[N]={};
   for(int x=1;x<h-1;++x)if(c[x]){
    if(x>=i&&x+1<h-1)A[x]+=P[x+1];
    if(x<=i&&x-1>0)A[x]+=P[x-1];
    if(x>=j&&x+1<h-1)B[x]+=Q[x+1];
    if(x<=j&&x-1>0)B[x]+=Q[x-1];
   }
   int d=j-i+2*b;
   for(int x=1;x<h-1;++x)if(c[x]){
    for(int y=x;y<h-1&&c[y];++y){if(std::abs(x-i)+y-x+std::abs(y-j)+4==d)val+=A[x]*B[y];if(y>x&&std::abs(y-i)+y-x+std::abs(x-j)+4==d)val+=A[y]*B[x];}
   }
  }
  ans.all=std::max(ans.all,val);ans.l=std::max(ans.l,L);ans.r=std::max(ans.r,R);
  if(i<j){
   U pv=v[i],pc=c[i],pu=u[i];
   for(int x=i+1;x<=j;++x){U nv=pv*v[x],nc=(pv+pc)*c[x],nu=(pv+pc+pu)*u[x];pv=nv;pc=nc;pu=nu;}
   U M=std::min(spec,pv+pc+pu);
   for(U m=1+c[i]+c[j];m<=mm;++m)ans.joint[m]=std::max(ans.joint[m],std::min(M,full-m*per)+m*val);
  }
 }
 void rec(int t){if(t==h-1){visit();return;}
  for(int a=1;a<w[t];++a)for(int z=1;a+z<=w[t];++z){if(t==i&&a!=1)continue;if(t==j&&z!=1)continue;u[t]=a;v[t]=z;c[t]=w[t]-a-z;rec(t+1);}
 }
 Result run(const std::vector<int>& ww,int bb){h=ww.size();b=bb;i=b;j=h-1-b;assert(0<i&&i<=j&&j<h-1);for(int x=0;x<h;++x)w[x]=ww[x];
 if(i<j){full=1;for(int x=i;x<=j;++x)full*=w[x];spec=greedy(w,i,j);per=full/w[i]/w[j];mm=w[i]*w[j]-std::max(w[i],w[j]);}
 rec(1);return ans;}
};
std::map<std::pair<std::vector<int>,int>,Result> cache;
Result pairBound(const std::vector<int>& w,int i,int j,int b){std::vector<int> ww(w.begin()+i-b,w.begin()+j+b+1);auto key=std::make_pair(ww,b);auto it=cache.find(key);if(it!=cache.end())return it->second;Part p;Result r=p.run(ww,b);cache.emplace(key,r);return r;}
// Exact local same-layer upper bound with a cap B on pairs of distance >=4.
std::vector<std::vector<int>> supports(int a,int b){
 std::vector<std::vector<int>> out;int full=(1<<a)-1;std::vector<int> s(b);
 auto rec=[&](auto&& self,int t,int used)->void{if(t==b){if(used==full&&(a==1||b==1||std::any_of(s.begin(),s.end(),[&](int x){return x!=full;})))out.push_back(s);return;}for(int x=1;x<=full;++x){s[t]=x;self(self,t+1,used|x);}};rec(rec,0,0);return out;
}
std::map<std::tuple<int,int,int,U>,U> samecache;
U sameBound(int a,int b,int c,U B){auto key=std::make_tuple(a,b,c,B);auto it=samecache.find(key);if(it!=samecache.end())return it->second;
 // each neighboring vertex has a nonempty support in the central b-layer
 auto X=supports(b,a),Y=supports(b,c);U best=0;
 for(auto& x:X)for(auto& y:Y){U val=0;for(int p=0;p<b;++p)for(int q=p+1;q<b;++q){int m=(1<<p)|(1<<q);U n=0;for(int z:x)if((z&m)==m)++n;for(int z:y)if((z&m)==m)++n;val+=n?n:B;}best=std::max(best,val);}
 samecache.emplace(key,best);return best;
}
struct Cut{int a,b;std::array<int,3> col{},row{};};
std::vector<Cut> cutChoices(int a,int b){
 std::vector<Cut> out;int full=(1<<a)-1;std::array<int,3> s{};
 auto rec=[&](auto&& self,int t,int lo,int used)->void{if(t==b){if(used==full&&(a==1||b==1||s[0]!=full)){Cut c;c.a=a;c.b=b;c.col=s;for(int i=0;i<a;++i)for(int j=0;j<b;++j)if((s[j]>>i)&1)c.row[i]|=1<<j;out.push_back(c);}return;}assert(t>=0&&t<3);for(int x=lo;x<=full;++x){s[t]=x;self(self,t+1,x,used|x);}};rec(rec,0,1,0);return out;
}
struct Caps{U all=0,longer=0;std::array<U,7> joint{};};
long long localSame(const Cut& A,const Cut& B,U cap){assert(A.b==B.a);int b=A.b;long long val=0;for(int x=0;x<b;++x)for(int y=x+1;y<b;++y){U c=__builtin_popcount((unsigned)(A.col[x]&A.col[y]))+__builtin_popcount((unsigned)(B.row[x]&B.row[y]));val+=(long long)(c?c:cap)-(A.a+B.b);}return val;}
long long localAdj(const Cut& A,const Cut& B,const Cut& C,U cap){assert(A.b==B.a&&B.b==C.a);long long val=0;for(int x=0;x<B.a;++x)for(int y=0;y<B.b;++y){if((B.row[x]>>y)&1)continue;U paths=0;for(int z=0;z<B.a;++z)if((B.col[y]>>z)&1){paths+=__builtin_popcount((unsigned)(A.col[x]&A.col[z]));paths+=__builtin_popcount((unsigned)(B.row[x]&B.row[z]));}for(int z=0;z<B.b;++z)if((B.row[x]>>z)&1)paths+=__builtin_popcount((unsigned)(C.row[y]&C.row[z]));val+=(long long)(paths?paths:cap)-1;}return val;}
long long localFar(const Cut* const* cuts,int d,const Caps& cap,U full){int a=cuts[0]->a,b=cuts[d-1]->b;U M=0,m=0;for(int x=0;x<a;++x){U p[3]={};p[x]=1;for(int t=0;t<d;++t){U q[3]={};for(int u=0;u<cuts[t]->a;++u)for(int v=0;v<cuts[t]->b;++v)if((cuts[t]->row[u]>>v)&1)q[v]+=p[u];std::copy(q,q+3,p);}for(int y=0;y<b;++y){M+=p[y];if(!p[y])++m;}}assert(m<=6);U best=M;if(m)best=std::min(M+m*cap.all,cap.joint[m]);return (long long)best-(long long)full;}
long long chainBound(const std::vector<int>& w,const Caps (&caps)[N][N],const U (&prod)[N][N]){
 int k=w.size()-2;std::vector<Cut> cs[N];for(int i=0;i<=k;++i)cs[i]=cutChoices(w[i],w[i+1]);
 // state indexed by the last two concrete canonical cut matrices
 std::vector<long long> dp(cs[0].size(),0);int nprev=1,ncur=cs[0].size();
 for(int q=1;q<=k;++q){int nn=cs[q].size();std::vector<long long> nd(ncur*nn,LLONG_MIN);
  for(int j=0;j<ncur;++j)for(int z=0;z<nn;++z){const Cut& B=cs[q-1][j];const Cut& C=cs[q][z];const Cut* c2[2]={&B,&C};
   long long base=localSame(B,C,caps[q][q].all)+localFar(c2,2,caps[q-1][q+1],prod[q-1][q+1]);
   if(q==1){nd[j*nn+z]=dp[j]+base;continue;}
   for(int a=0;a<nprev;++a){if(dp[a*ncur+j]==LLONG_MIN)continue;const Cut& A=cs[q-2][a];const Cut* c3[3]={&A,&B,&C};
    long long val=dp[a*ncur+j]+base+localAdj(A,B,C,caps[q-1][q].longer)+localFar(c3,3,caps[q-2][q+1],prod[q-2][q+1]);nd[j*nn+z]=std::max(nd[j*nn+z],val);
   }
  }
  dp.swap(nd);nprev=ncur;ncur=nn;
 }
 return *std::max_element(dp.begin(),dp.end());
}
struct Res{long long delta,sl,sr;};
Res bound(int k,Mask wm,bool chain=false){
 std::vector<int> w(k+2);w[0]=w[k+1]=1;for(int i=1;i<=k;++i)w[i]=2+((wm>>(i-1))&1);
 U prod[N][N]={},cap[N][N]={};for(int i=0;i<=k+1;++i){U p=w[i];prod[i][i]=cap[i][i]=p;for(int j=i+1;j<=k+1;++j){p*=w[j];prod[i][j]=p;cap[i][j]=greedy(w.data(),i,j);}}
 long long delta=0;U Al=0,Ar=0;Caps caps[N][N]{};
 for(int i=0;i<=k+1;++i)for(int j=i+1;j<=k+1;++j){U F=prod[i][j],mmax=w[i]*w[j]-std::max(w[i],w[j]);U best=cap[i][j];
  if(i>0&&j<=k){for(int b=1;b<=std::min(i,k+1-j);++b){Result x=pairBound(w,i,j,b);caps[i][j].all=std::max(caps[i][j].all,x.all);if(b>=2)caps[i][j].longer=std::max(caps[i][j].longer,x.all);for(U m=1;m<=mmax;++m){best=std::max(best,x.joint[m]);caps[i][j].joint[m]=std::max(caps[i][j].joint[m],x.joint[m]);}if(i==b)Al+=mmax*x.l;if(j+b==k+1)Ar+=mmax*x.r;}}
  if(!chain||j-i>=4)delta+=(long long)best-(long long)F;}
 for(int i=1;i<=k;++i){U B=0;U m=w[i]*(w[i]-1)/2;for(int b=2;b<=std::min(i,k+1-i);++b){Result x=pairBound(w,i,i,b);B=std::max(B,x.all);if(i==b)Al+=m*x.l;if(i+b==k+1)Ar+=m*x.r;}U F=w[i-1]+w[i+1];caps[i][i].all=B;if(!chain)delta+=(long long)sameBound(w[i-1],w[i],w[i+1],B)-(long long)(m*F);}
 if(chain)delta+=chainBound(w,caps,prod);
 U T=prod[0][k+1]-cap[0][k+1],L=0,R=0;for(int j=1;j<=k;++j)L+=prod[0][j]-cap[0][j];for(int i=1;i<=k;++i)R+=prod[i][k+1]-cap[i][k+1];
 return {delta,(long long)(L+T)-(long long)Al,(long long)(R+T)-(long long)Ar};
}
int main(int argc,char**argv){if(argc!=1&&argc!=3)return 2;int k,wm;U checked=0,bad=0;std::map<int,std::array<long long,5>> stat;
 auto run=[&](int kk,int ww){Res x=bound(kk,ww);if(x.delta>=0)x=bound(kk,ww,true);++checked;auto [it,newkey]=stat.try_emplace(kk,std::array<long long,5>{0,0,LLONG_MIN,LLONG_MAX,LLONG_MAX});auto &s=it->second;++s[0];s[2]=std::max(s[2],x.delta);s[3]=std::min(s[3],x.sl);s[4]=std::min(s[4],x.sr);if(x.delta>=0||x.sl<0||x.sr<0){++s[1];++bad;std::cout<<"BAD "<<kk<<' '<<ww<<' '<<x.delta<<' '<<x.sl<<' '<<x.sr<<'\n';}};
 if(argc==3){run(atoi(argv[1]),atoi(argv[2]));}else{while(std::cin>>k>>wm)run(k,wm);}
 for(auto [kk,s]:stat){std::cout<<"SUMMARY "<<kk;for(auto x:s)std::cout<<' '<<x;std::cout<<'\n';}std::cout<<"CACHE "<<cache.size()<<" CHECKED "<<checked<<" BAD "<<bad<<'\n';
}
