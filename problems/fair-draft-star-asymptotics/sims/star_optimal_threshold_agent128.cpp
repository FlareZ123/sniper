// Exact finite count-domain and center-bin packing certificate.
// Compile: g++ -O3 -std=c++17 star_small_orders_agent128.cpp -o star_small
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
#include <functional>
#include <unordered_set>
#include <string>
#include <cstdlib>
using namespace std;
using ll=long long;
bool gap(int p,int q,int m){
    if(q<=p+1)return true;
    ll d=q-p-1;
    return 2*d*m<=2LL*p*p+4LL*p*d+d*(d-1);
}
bool allowed(int p,int q,int m){return gap(p,q,m)&&gap(q,p,m);}
struct Domain{int n,m,p,lo,hi;};
vector<Domain> domains(int n,int minm){vector<Domain> out;int N=n-1;for(int m=minm;m<170*n-153;m++)for(int p=2;p<=m-N;p++){
 if(1LL*p*(p+1)*n>1LL*m*(m+1)+2LL*N*(m-p+1))continue;
 int lo=1,hi=min(p,m-p-N+1);if(lo>hi||!allowed(p,hi,m))continue;while(lo<hi){int mid=(lo+hi)/2;if(allowed(p,mid,m))hi=mid;else lo=mid+1;}int qlo=lo;
 lo=min(p,m-p-N+1);hi=m-p-N+1;while(lo<hi){int mid=(lo+hi+1)/2;if(allowed(p,mid,m))lo=mid;else hi=mid-1;}int qhi=lo;
 qhi=min(qhi,m-p-(N-1)*qlo);if(qhi<qlo||1LL*N*qhi<m-p||1LL*N*qlo>m-p)continue;
 lo=qlo;hi=qhi;auto chron=[&](int q){return 1LL*(p+q)*(p+q+1)*n<=2LL*m*(m+1)+4LL*N*(m-p+1)+2LL*n*(m-q+1);};if(!chron(lo))continue;
 while(lo<hi){int mid=(lo+hi+1)/2;if(chron(mid))lo=mid;else hi=mid-1;}qhi=lo;if(1LL*N*qhi<m-p)continue;
 int Q=p+qhi,l=(m-Q)/3+1,X=0;if(5*Q>2*m+28){for(int k=4;k<=qhi;k++){if(1LL*(k-2)*(2*l+k-1)<=2LL*l+qhi-2)X=k-3;else break;}}
 if(m>6*n-4+Q+3*X)continue;
 out.push_back({n,m,p,qlo,qhi});}return out;}
constexpr int K=16;
using Vec=array<int,K>;
struct Type {Vec r{},d{},j{},k{}; int q,p,early,last,edgeF,edgeR;};
struct Row{const Type* t; int base,adj;};
vector<Type> makeTypes(int p,int q){
    vector<Type> out; Vec r{};
    auto rec=[&](auto&&self,int a,int left)->void{
        if(a<p){for(int i=0;i<=left;i++){r[a]=i;self(self,a+1,left-i);}return;}
        r[p]=left;Type t{};t.r=r;t.p=p;t.q=q;
        t.early=accumulate(r.begin(),r.begin()+p-1,0);t.last=q-r[p];
        Vec starts{},ends{},ks{};int seen=0;
        for(int j=0;j<=p;j++){
            starts[j]=min(j,p-1)-seen;
            if(j>0){t.edgeF+=starts[j];t.edgeR+=min(seen,q-1)-j;}
            for(int v=1;v<=r[j];v++){t.edgeF+=starts[j]-v;t.edgeR+=min(seen+v,q-1)-j;}
            seen+=r[j];ends[j]=min(j,p-1)-seen;ks[j]=min(seen,q-1)-j;
        }
        int F=ends[p],R=ks[p];
        for(int j=p;j>=0;j--){
            t.j[j]=max(ends[j],F);t.d[j]=max(starts[j],F)-t.j[j];
            F=max(F,starts[j]);R=max(R,ks[j]);t.k[j]=R;
        }
        out.push_back(t);
    };rec(rec,0,q);return out;
}
map<pair<int,int>,vector<Type>> cache;
const vector<Type>& types(int p,int q){
    auto key=make_pair(p,q);if(!cache.count(key))cache[key]=makeTypes(p,q);return cache[key];
}
int C2(int x){return x*(x-1)/2;}
struct Group{int q,k,lo,hi;};
long long pack_profiles=0,filter1=0,filter2=0,packing=0,leaves=0,pack_nodes=0;
vector<Row> rowsFor(int p,const Vec&L,Group g){
    vector<Row> out;
    for(auto& t:types(p,g.q)){
        if(t.early<g.lo||t.early>g.hi)continue;
        int f=t.edgeF,b=t.edgeR,adj=0;bool ok=true;
        for(int j=0;j<=p;j++){
            if(t.r[j]>L[j]){ok=false;break;}
            f+=(L[j]-t.r[j])*t.j[j];b+=(L[j]-t.r[j])*t.k[j];adj+=C2(t.d[j]);
        }
        if(ok&&f<=0&&b<=0)out.push_back({&t,f,f-adj});
    }return out;
}
struct Solver{
    int p;Vec L;vector<vector<Row>> options;vector<Vec> minR,maxR,minD;
    vector<int> minAdj,gstart; vector<Row> chosen;
    bool solve(){
        int n=options.size();minR.resize(n+1);maxR.resize(n+1);minD.resize(n+1);minAdj.assign(n+1,0);
        for(int i=n-1;i>=0;i--){
            minR[i]=minR[i+1];maxR[i]=maxR[i+1];minD[i]=minD[i+1];minAdj[i]+=minAdj[i+1];
            for(int j=0;j<=p;j++){
                int lo=1000,hi=0,dl=1000;
                for(auto row:options[i]){lo=min(lo,row.t->r[j]);hi=max(hi,row.t->r[j]);dl=min(dl,row.t->d[j]);}
                minR[i][j]+=lo;maxR[i][j]+=hi;minD[i][j]+=dl;
            }
            int ad=100000;for(auto row:options[i])ad=min(ad,row.adj);minAdj[i]+=ad;
        }
        Vec d{};chosen.clear();return rec(0,0,L,d,0);
    }
    bool schedule(){
  int n=chosen.size();vector<int>budget(n),order(p+1);iota(order.begin(),order.end(),0);
  vector<vector<int>> sched(p+1),ds(p+1,vector<int>(n));
  vector<int>pairs(p+1),tot(p+1);
  for(int i=0;i<n;i++){budget[i]=-chosen[i].base;for(int j=0;j<=p;j++)ds[j][i]=chosen[i].t->d[j];}
  for(int j=0;j<=p;j++){tot[j]=accumulate(ds[j].begin(),ds[j].end(),0);pairs[j]=C2(tot[j]);for(int d:ds[j])pairs[j]-=C2(d);}
  sort(order.begin(),order.end(),[&](int a,int b){return pairs[a]>pairs[b];});
  vector<int>rest(p+2);for(int z=p;z>=0;z--)rest[z]=rest[z+1]+pairs[order[z]];
  vector<unordered_set<string>> failed(p+1);
  function<bool(int)> bins=[&](int z){
   if(z>p)return true;int j=order[z];vector<int>done(n);sched[j].clear();
   if(accumulate(budget.begin(),budget.end(),0)<rest[z])return false;
   function<bool(int)> jobs=[&](int pos){
    if(pos==tot[j])return bins(z+1);
    string key;key.reserve(4*n);
    for(int i=0;i<n;i++){int b=budget[i],d=done[i];assert(0<=b&&b<65536&&0<=d&&d<256);key.push_back(char(b&255));key.push_back(char(b>>8));key.push_back(char(d));}
    if(failed[z].count(key))return false;
    for(int i=0;i<n;i++)if(ds[j][i]>done[i]){
      int force=(ds[j][i]-done[i])*(pos-done[i]);if(force>budget[i]){failed[z].insert(move(key));return false;}
    }
    for(int i=0;i<n;i++)if(done[i]<ds[j][i]){
     int extra=pos-done[i];if(extra>budget[i])continue;
     budget[i]-=extra;done[i]++;sched[j].push_back(i);
     if(jobs(pos+1))return true;
     sched[j].pop_back();done[i]--;budget[i]+=extra;
    }
    failed[z].insert(move(key));return false;
   };
   return jobs(0);
  };
  if(!bins(0))return false;
  vector<int>word;
  for(int j=0;j<=p;j++){
   if(j)word.push_back(0);
   for(int i:sched[j])word.push_back(i+1);
   for(int i=0;i<n;i++)for(int k=ds[j][i];k<chosen[i].t->r[j];k++)word.push_back(i+1);
  }
  printf("WITNESS");for(int a:word)printf(" %d",a);puts("");
  for(int i=1;i<=n;i++)for(int rev=0;rev<2;rev++){
   int obs=rev?0:i,tar=rev?i:0,last=-1;for(int t=0;t<(int)word.size();t++)if(word[t]==tar)last=t;
   int h=0;vector<int>H;for(int t=0;t<(int)word.size();t++){if(word[t]==obs)h--;if(word[t]==tar&&t!=last)h++;H.push_back(h);}
   int J=-100000,delta=0;for(int t=(int)word.size()-1;t>=0;t--){J=max(J,H[t]);delta+=(word[t]==obs||word[t]==tar)?H[t]:J;}
   assert(delta<=0);printf(" arc %d->%d %d",obs,tar,delta);
  }puts("");fflush(stdout);return true;
 }
    bool rec(int i,int lower,Vec rem,Vec d,int adj){
        pack_nodes++;
        for(int j=0;j<=p;j++)if(rem[j]<minR[i][j]||rem[j]>maxR[i][j])return false;
        int LB=adj+minAdj[i];
        for(int j=0;j<=p;j++)LB+=C2(d[j]+minD[i][j]);
        if(LB>0)return false;
        if(i==(int)options.size()){leaves++;return schedule();}
        if(i==0||gstart[i]!=gstart[i-1])lower=0;
        for(int k=lower;k<(int)options[i].size();k++){
            const Row&row=options[i][k];Vec nr=rem,nd=d;bool ok=true;
            for(int j=0;j<=p;j++){nr[j]-=row.t->r[j];nd[j]+=row.t->d[j];if(nr[j]<0){ok=false;break;}}
            if(ok){chosen.push_back(row);if(rec(i+1,k,nr,nd,adj+row.adj))return true;chosen.pop_back();}
        }return false;
    }
};
bool checkProfile(int p,const Vec& L,vector<Group> groups){
    pack_profiles++;vector<pair<vector<Row>,int>> opts;
    Vec lo{},hi{},dmin{};int adj=0;
    for(auto g:groups){
        if(!g.k)continue;auto rows=rowsFor(p,L,g);if(rows.empty())return false;
        for(int j=0;j<=p;j++){
            int l=1000,h=0,dl=1000;
            for(auto row:rows){l=min(l,row.t->r[j]);h=max(h,row.t->r[j]);dl=min(dl,row.t->d[j]);}
            lo[j]+=g.k*l;hi[j]+=g.k*h;dmin[j]+=g.k*dl;
        }
        int a=100000;for(auto row:rows)a=min(a,row.adj);adj+=g.k*a;opts.push_back({move(rows),g.k});
    }
    filter1++;
    for(int j=0;j<=p;j++)if(L[j]<lo[j]||L[j]>hi[j])return false;
    for(int j=0;j<=p;j++)adj+=C2(dmin[j]);
    if(adj>0)return false;filter2++;
    sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.first.size()<b.first.size();});
    Solver s;s.p=p;s.L=L;int id=0;
    for(auto &o:opts){for(int k=0;k<o.second;k++){s.options.push_back(o.first);s.gstart.push_back(id);}id++;}
    if(s.solve()){packing++;return true;}return false;
}
int emax(int obs,int tar){int k=tar-1,b=min(obs,k);return k*(k-1)/2+b*k-b*(b-1)/2;}
long long multisets=0,validsets=0,nodes=0,profiles=0,byP[100]={},filter_calls=0,filter_fail=0;
struct Candidate{const Type*t;int f,r;};
struct QGroup{int q,k;vector<vector<Candidate>> layer;};
struct CutEnum{
 int n,N,m,p,M;vector<int> q,Cmax,EF,ER,X;vector<vector<unsigned char>> ok;vector<vector<int>> pcost,pre;int BF=0,BR=0;
 function<void(const CutEnum&)> visit;
 vector<QGroup> groups;Vec L{};
 void run(){
  multisets++;N=n-1;M=m-p;Cmax.resize(M+1);EF.resize(N);ER.resize(N);X.resize(p+2);X[p+1]=M;ok.assign(p+1,vector<unsigned char>(M+1));
  int cum=0,k=0;for(int r=0;r<=M;r++){while(k<N&&cum+q[k]<=r){cum+=q[k];k++;}Cmax[r]=k;}
  for(int i=0;i<N;i++){int v=q[i];EF[i]=emax(v,p);ER[i]=emax(p,v);BF+=EF[i];BR+=ER[i];if(EF[i]<m*(p-1-v)||ER[i]<m*(v-1-p))return;}
  for(int j=1;j<=p;j++)for(int x=0;x<=M;x++){
   int t=x+j,lo=0,hi=0;bool valid=true;
   for(int i=0;i<N;i++){int v=q[i],h=p-1-v,k=v-1-p;
    int l=min(j,p-1)-h-(EF[i]-m*h)/t;
    if(l>v){valid=false;break;}lo+=max(0,l);
    int u=v;if(t>1){int cap=j-1+k+(ER[i]-m*k)/(t-1);if(cap<0){valid=false;break;}if(cap<v-1)u=cap;}
    hi+=u;
   }
   ok[j][x]=valid&&lo<=x&&x<=hi;
  }
  for(int j=1;j<=p;j++)if(find(ok[j].begin(),ok[j].end(),1)==ok[j].end())return;
  const int INF=1000000;pcost.assign(p+1,vector<int>(M+1));
  for(int c=0;c<=p;c++){
   vector<int> best(M+1,INF);
   for(int cur=0;cur<N;cur++){if(cur&&q[cur]==q[cur-1])continue;
    vector<int> dp(M+1,INF);dp[0]=0;int upto=0;
    for(int i=0;i<N;i++){vector<int> nd(M+1,INF);int hi=q[i]-(i==cur);
     for(int a=0;a<=upto;a++)if(dp[a]<INF)for(int k=0;k<=hi;k++){
      int lift=max({0,abs(c-k)-1,(c>=2&&k>=2)?1:0});
      int cost=(i==cur?0:lift)-(k==0);nd[a+k]=min(nd[a+k],dp[a]+cost);
     }upto+=hi;dp.swap(nd);
    }for(int r=0;r<M;r++)best[r]=min(best[r],dp[r]);
   }for(int r=1;r<=M;r++)pcost[c][r]=pcost[c][r-1]+best[M-r]-(c==0?N:0);
  }
  pre.assign(p+1,vector<int>(M+1,INF));pre[0][0]=0;
  for(int j=1;j<=p;j++)for(int x=0;x<=M;x++)if(ok[j][x]){
   for(int z=0;z<=x;z++)if(pre[j-1][z]<INF){
    int v=pre[j-1][z]+pcost[p-j+1][x]-pcost[p-j+1][z]-(j>1?Cmax[z]:0);
    pre[j][x]=min(pre[j][x],v);
   }
  }
  validsets++;
  for(int i=0;i<N;){int j=i+1;while(j<N&&q[j]==q[i])j++;QGroup g{q[i],j-i,{}};g.layer.resize(p+2);for(auto&t:types(p,q[i]))g.layer[p+1].push_back({&t,t.edgeF,t.edgeR});groups.push_back(move(g));i=j;}
  rec(p,M,N*(p-1)-M,M-N*(p+1),0,0,0);
 }
 bool filter(int j,int x,int y){
  filter_calls++;int lower=0,upper=0,minThis=0,maxThis=0,minAdj=0;Vec minD{};
  for(auto&g:groups){
   int q=g.q,h=p-1-q,k=q-1-p,ef=emax(q,p),er=emax(p,q),t=x+j;
   int lo=0,hi=q;
   if(j){lo=max(0,min(j,p-1)-h-(ef-m*h)/t);if(t>1){int cap=j-1+k+(er-m*k)/(t-1);if(cap<q-1)hi=cap;}}
   int glo=1000,ghi=-1,tl=1000,th=-1,ga=1000000;Vec gd;gd.fill(1000);
   auto&out=g.layer[j];out.clear();
   for(auto cand:g.layer[j+1]){
    const Type &a=*cand.t;if(a.r[j]>y-x)continue;
    int pref=accumulate(a.r.begin(),a.r.begin()+j,0);
    if(pref<lo||pref>hi||pref>x)continue;
    int f=cand.f+(y-x-a.r[j])*a.j[j],r=cand.r+(y-x-a.r[j])*a.k[j];
    int bf=f,br=r;
    if(j){bf+=(x-pref)*(*min_element(a.j.begin(),a.j.begin()+j));br+=(x-pref)*(*min_element(a.k.begin(),a.k.begin()+j));}
    if(bf>0||br>0)continue;
    out.push_back({cand.t,f,r});glo=min(glo,pref);ghi=max(ghi,pref);tl=min(tl,a.r[j]);th=max(th,a.r[j]);
    int ad=bf;for(int z=j;z<=p;z++){ad-=C2(a.d[z]);gd[z]=min(gd[z],a.d[z]);}ga=min(ga,ad);
   }
   if(out.empty()){filter_fail++;return false;}
   lower+=g.k*glo;upper+=g.k*ghi;minThis+=g.k*tl;maxThis+=g.k*th;minAdj+=g.k*ga;
   for(int z=j;z<=p;z++)minD[z]+=g.k*gd[z];
  }
  for(int z=j;z<=p;z++)minAdj+=C2(minD[z]);
  if(lower>x||upper<x||minThis>y-x||maxThis<y-x||minAdj>0){filter_fail++;return false;}return true;
 }
 void rec(int j,int y,int F,int R,int sf,int sr,int sp){
  nodes++;
  if(j<0){assert(y==0);if(sf<=BF&&sr<=BR&&sp<=0){profiles++;byP[p]++;vector<Group> gs;for(auto&g:groups)gs.push_back({g.q,g.k,0,g.q});if(checkProfile(p,L,gs)){printf("PACKING HIT n=%d m=%d p=%d bins",n,m,p);for(int j=0;j<=p;j++)printf(" %d",L[j]);printf(" counts");for(int a:q)printf(" %d",a);puts("");fflush(stdout);if(visit)visit(*this);}}return;}
  int a=min(j,p-1),Rn=max(R,y-Cmax[y]-N*j);
  for(int x=0;x<=(j==0?0:y);x++){
   if(j&&!ok[j][x])continue;
   int Fn=max(F,N*a-x),L=y-x;
   int z=max(x,min(y,N*a-F));int s=sf+(z-x)*N*a-(z*(z+1)-x*(x+1))/2+(y-z)*F+(j?Fn:0);
   int r=sr+(L+(j!=0))*Rn;
   int rem=x+max(0,j-1);
   if(s+rem*Fn>BF||r+rem*Rn>BR)continue;
   int pair=sp+pcost[p-j][y]-pcost[p-j][x]-(j?Cmax[x]+(j==p?N:0):0);
   if(pair+pre[j][x]>0)continue;
   X[j]=x;this->L[j]=L;
   if(!filter(j,x,y))continue;
   rec(j-1,x,Fn,Rn,s,r,pair);
  }
 }
};
void genq(Domain d,int left,int minq,int remain,vector<int>&q,function<void(vector<int>)> f){if(left==0){if(remain==0)f(q);return;}for(int v=minq;v<=d.hi;v++){if(left*v>remain)break;if(v+(left-1)*d.hi<remain)continue;q.push_back(v);genq(d,left-1,v,remain-v,q,f);q.pop_back();}}

int main(int argc,char**argv){
 assert(argc==5);int n=atoi(argv[1]),minm=atoi(argv[2]),minp=atoi(argv[3]),maxp=atoi(argv[4]);assert(5<=n&&n<=9&&minp>=4&&maxp<K);
 int maximumP=0;
 for(auto d:domains(n,minm)){maximumP=max(maximumP,d.p);if(d.p<=3){assert(d.p==3&&d.m==4*n-1&&d.hi==4);}
  if(d.p<minp||d.p>maxp)continue;
  vector<int>q;genq(d,n-1,d.lo,d.m-d.p,q,[&](vector<int> v){CutEnum e;e.n=n;e.m=d.m;e.p=d.p;e.q=v;e.run();});
 }
 printf("n=%d multisets=%lld valid=%lld nodes=%lld profiles=%lld maxp=%d\n",n,multisets,validsets,nodes,profiles,maximumP);
 for(int p=0;p<100;p++)if(byP[p])printf(" p%d:%lld",p,byP[p]);puts("");
 printf("filter calls=%lld fail=%lld packing=%lld packnodes=%lld\n",filter_calls,filter_fail,packing,pack_nodes);
 // Exact replay of the finite certificate. Separate high-center runs limit memory.
 if(n==5&&minm==19&&minp==4&&maxp==9){assert(maximumP==11&&multisets==355&&validsets==355&&nodes==23141&&profiles==8908&&packing==4&&pack_nodes==120007);}
 if(n==5&&minm==19&&minp==10&&maxp==10){assert(maximumP==11&&multisets==52&&validsets==52&&nodes==244&&profiles==0&&packing==0);}
 if(n==5&&minm==19&&minp==11&&maxp==11){assert(maximumP==11&&multisets==18&&validsets==18&&nodes==20&&profiles==0&&packing==0);}
 if(n==6&&minm==23&&minp==4&&maxp==10){assert(maximumP==10&&multisets==362&&validsets==362&&nodes==14732&&profiles==5661&&packing==0&&pack_nodes==170796);}
 if(n==7&&minm==27&&minp==4&&maxp==9){assert(maximumP==9&&multisets==275&&validsets==275&&nodes==12575&&profiles==5065&&packing==0&&pack_nodes==278195);}
 if(n==8&&minm==31&&minp==4&&maxp==9){assert(maximumP==9&&multisets==211&&validsets==211&&nodes==11333&&profiles==4637&&packing==0&&pack_nodes==428329);}
 if(n==9&&minm==35&&minp==4&&maxp==8){assert(maximumP==8&&multisets==179&&validsets==179&&nodes==10471&&profiles==4290&&packing==0&&pack_nodes==634060);}
}
