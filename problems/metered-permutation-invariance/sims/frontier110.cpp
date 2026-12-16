// Agent 110: mask, age set and first K occupied labels. Reversed sites.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <climits>
#include <vector>
#include <array>
#include <numeric>
#include <omp.h>
using namespace std;
using I=int64_t;
using V=int32_t;
using Key=uint32_t;
const int J=18;
const V CAP=1000000000;
int n,t,L,K,G,signum,A,D,H;
int pc(int i){return __builtin_popcount(i);}
struct Row{
  unsigned char k, y[J], gap[J], rank[J];
  int target[J],R;
};
struct Insert{
  int newcar[J],old[J];
};
struct Family{
 int b, P, nc;
 vector<Row> rows;
 vector<Insert> map;
};
Family fam[J];
vector<int> masks[J],sets[J][J];
vector<int> mrank,srank[J];
struct Layer{
 int p;
 vector<V> a[J];
 V* ptr(int b,int r){
  return a[b].data()+size_t(r)*fam[b].nc;
 }
 void init(int p0){
  p=p0;
  for(int b=0;b<=min(p,L);++b)a[b].resize(size_t(fam[b].nc)*sets[p][b].size());
 }
};
Layer cur[J],spare;
int rankPrefix(int b, const int*q){
 int f=0,used=0;
 for(int i=0;i<min(K,b);++i){
  int x=q[i];assert(x>=0&&x<b&&!(used>>x&1));
  f=f*(b-i)+x-pc(used&((1<<x)-1));used|=1<<x;
 }
 return f;
}
void prepare(){
 for(int m=0;m<(1<<L);++m){
  int b=pc(m);mrank.push_back(masks[b].size());masks[b].push_back(m);
 }
 for(int p=0;p<=t;p++)for(int s=0;s<(1<<p);s++){
  int b=pc(s);srank[p].push_back(sets[p][b].size());sets[p][b].push_back(s);
 }
 for(int b=0;b<=min(L,t);b++){
  Family& F=fam[b];F.b=b;F.P=1;
  for(int i=0;i<min(b,K);i++)F.P*=b-i;
  assert(size_t(F.P)*masks[b].size()<INT_MAX);
  F.nc=F.P*masks[b].size();
  for(int m:masks[b]){
   Row r={};
   for(int y=0;y<L;y++)if(!(m>>y&1)){
    int j=r.k++;r.y[j]=y;r.rank[j]=y-j;
    r.target[j]=mrank[m|(1<<y)];
   }
   for(int j=0;j<r.k;j++)r.gap[j]=(j+1<r.k?r.y[j+1]:L)-r.y[j];
   r.R=r.k?r.y[0]:L;F.rows.push_back(r);
  }
  if(b==t||b==L)continue;
  for(int a=0;a<F.P;++a){
   int q[J]={},u=a;
   for(int j=min(b,K)-1;j>=0;--j)q[j]=u%(b-j),u/=b-j;
   int used=0;
   for(int j=0;j<min(b,K);++j){
    int z=q[j];for(int i=0;i<=z;i++)if(used>>i&1)z++;
    q[j]=z;used|=1<<z;
   }
   assert(rankPrefix(b,q)==a);
   Insert step={};
   for(int h=0;h<=b;h++){
    int tmp[J]={};
    for(int i=0;i<min(K,b+1);i++)tmp[i]=i==h?b:q[i-(i>h)];
    step.newcar[h]=rankPrefix(b+1,tmp);
    for(int i=0;i<min(K,b+1);i++)tmp[i]=i==h?0:q[i-(i>h)]+1;
    step.old[h]=rankPrefix(b+1,tmp);
   }
   F.map.push_back(step);
  }
 }
 for(int p=0;p<=t;p++)cur[p].init(p);
 spare.init(t);
}
V down(I z){
 I q=z/n-(z<0&&z%n);
 assert(-CAP<=q&&q<=CAP);return q;
}
struct Work{int p,b,r;};
vector<Work> jobs;
void work(int p,int b,int r){
 bool full=p==t-1;
 int S=sets[p][b][r];
 auto &f=fam[b];int P=f.P;
 V* partial=cur[p].ptr(b,r);
 V *oldFar=nullptr,*oldLow=nullptr;
 int h=p-b;
 const V *far=cur[p+1].ptr(b,srank[p+1][S]);
 const V *low=nullptr;
 if(b<L)low=cur[p+1].ptr(b+1,srank[p+1][S|(1<<p)]);
 int PN=b<L?fam[b+1].P:0;
 if(full){
  oldFar=spare.ptr(b,srank[t][2*S]);
  if(b<L){
   oldLow=spare.ptr(b+1,srank[t][2*S+1]);
   fill(oldLow,oldLow+fam[b+1].nc,INT_MAX);
  }
 }
 int idx=0;
 for(const Row&r:f.rows){
  int k=r.k;const V* ins[J];V* out[J];
  for(int j=0;j<k;j++){
   ins[j]=low+r.target[j]*PN;
   if(full)out[j]=oldLow+r.target[j]*PN;
  }
  for(int a=0;a<P;a++,idx++){
   const Insert* m=k?&f.map[a]:nullptr;
   I z=I(G)*far[idx];I w[J+1]={0};
   for(int j=0;j<k;j++){
    w[j+1]=ins[j][m->newcar[r.rank[j]]];
    z+=r.gap[j]*w[j+1];
   }
   I slope=w[k]-far[idx];
   // Any 0..h consecutive tail occupants may precede the first tail hole.
   I best=z+min<I>(0,h*slope);
   partial[idx]=down(best);
   if(full){
    oldFar[idx]=down(z+min<I>(0,(h+1)*slope));
    for(int j=0;j<k;j++){
     I d=w[j]-w[j+1];
     I val=(j+1<k?best:z+min<I>(0,h*(slope+d)))+r.gap[j]*d;
     V& dst=out[j][m->old[r.rank[j]]];
     dst=min(dst,down(val));
    }
   }
  }
 }
 assert(idx==f.nc);
}
void step(){
 // Layers read only p+1. Process in increasing p, with t-1 also making t.
 for(int p=0;p<t;p++){
  jobs.clear();
  for(int b=0;b<=min(p,L);b++)for(int r=0;r<int(sets[p][b].size());r++)jobs.push_back({p,b,r});
#pragma omp parallel for schedule(dynamic,2)
  for(int j=0;j<int(jobs.size());++j)work(p,jobs[j].b,jobs[j].r);
 }
 swap(cur[t],spare);
}
void start(){
 I scale=CAP/max<I>(1,max(A,abs(A-D*t)));
 assert(scale>0);
 size_t total=0;
 for(int p=0;p<=t;p++){
  for(int b=0;b<=min(p,L);b++){
   auto& f=fam[b];auto &v=cur[p].a[b];total+=v.size();
   for(int r=0;r<(int)sets[p][b].size();++r){
    V* dst=cur[p].ptr(b,r);
    for(const Row&row:f.rows){
     int R=row.R+((signum>0&&row.R==L)?p-b:0);
     fill(dst,dst+f.P,scale*signum*(A-I(D)*R));dst+=f.P;
    }
   }
  }
 }
 size_t sz=0;for(auto&v:cur[t].a)sz+=v.size();
 printf("n=%d t=%d L=%d K=%d sign=%d A=%d D=%d scale=%lld full=%zu total=%zu\n",n,t,L,K,signum,A,D,(long long)scale,sz,total);
}
#ifdef ORACLE
void dump(){
 for(int p=0;p<=t;p++)for(const auto &vec:cur[p].a)
  for(V x:vec)printf("%d ",x);
 puts("");
}
void oracle(){
 dump();
 uint64_t i=17;
 for(int p=0;p<=t;p++)for(auto &vec:cur[p].a)for(V& x:vec){
  i=(i*48271)%2147483647;
  x=V(i%2000000001)-CAP;
 }
 dump();step();dump();
}
#endif
int main(int argc,char**argv){
 assert(argc==9);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);signum=atoi(argv[5]);A=atoi(argv[6]);D=atoi(argv[7]);H=atoi(argv[8]);G=n-L;
 assert(0<t&&t<=12&&0<L&&L<=16&&0<=K&&K<=t&&G>=t+1&&n<=1000&&abs(signum)==1&&A>=0&&A<=1000000&&D>0&&D<=1000000&&H>=0);
 prepare();start();
#ifdef ORACLE
 oracle();return 0;
#endif
 for(int h=0;h<=H;h++){
  V mn=INT_MAX,mx=INT_MIN;
  for(int p=0;p<=t;p++)for(auto &v:cur[p].a)if(!v.empty()){
   V l=INT_MAX,u=INT_MIN;
#pragma omp parallel for if(v.size()>100000) reduction(min:l) reduction(max:u)
   for(size_t i=0;i<v.size();i++)l=min(l,v[i]),u=max(u,v[i]);
   mn=min(mn,l);mx=max(mx,u);
  }
  assert(mn>=-CAP&&mx<=CAP);
  printf("%d %d %d %d\n",h,mn,mx,cur[0].a[0][0]);fflush(stdout);
  if(h==H||mn>0||(mx<0&&h>=23))break;
  step();
 }
}
