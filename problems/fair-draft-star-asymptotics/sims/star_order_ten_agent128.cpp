// Exact order-ten certificate; reuse the earlier verified-to-replay packing implementation.
#define main order_eleven_main
#include "star_small_orders_agent128.cpp"
#undef main
#include <functional>
namespace cut {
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
 if(n==10){assert(X==0&&p<=8);if(p<8)assert(qlo>=p-1&&qhi<=p+1);}
 out.push_back({n,m,p,qlo,qhi});}return out;}
int emax(int obs,int tar){int k=tar-1,b=min(obs,k);return k*(k-1)/2+b*k-b*(b-1)/2;}
long long multisets=0,validsets=0,nodes=0,profiles=0,byP[100]={};
struct CutEnum{
 int n,N,m,p,M;vector<int> q,Cmax,EF,ER,X;vector<vector<unsigned char>> ok;vector<vector<int>> pcost,pre;int BF=0,BR=0;
 function<void(const CutEnum&)> visit;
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
  validsets++;rec(p,M,N*(p-1)-M,M-N*(p+1),0,0,0);
 }
 void rec(int j,int y,int F,int R,int sf,int sr,int sp){
  nodes++;
  if(j<0){assert(y==0);if(sf<=BF&&sr<=BR&&sp<=0){profiles++;byP[p]++;if(visit)visit(*this);}return;}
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
   X[j]=x;rec(j-1,x,Fn,Rn,s,r,pair);
  }
 }
};
void genq(Domain d,int left,int minq,int remain,vector<int>&q,function<void(vector<int>)> f){if(left==0){if(remain==0)f(q);return;}for(int v=minq;v<=d.hi;v++){if(left*v>remain)break;if(v+(left-1)*d.hi<remain)continue;q.push_back(v);genq(d,left-1,v,remain-v,q,f);q.pop_back();}}
void orderTen(){
 auto ds=domains(10,39);assert(ds.size()==65);
 for(auto d:ds){if(d.p<=3){assert(d.p==3&&d.m==39&&d.lo<=4&&d.hi==4);continue;}vector<int>q;genq(d,9,d.lo,d.m-d.p,q,[&](vector<int> v){CutEnum e;e.n=10;e.m=d.m;e.p=d.p;e.q=v;e.run();});}
 assert(multisets==187&&validsets==187&&nodes==6138775&&profiles==2953986);
 assert(byP[4]==47297&&byP[5]==226433&&byP[6]==2680256);
 for(int p=7;p<100;p++)assert(byP[p]==0);
 printf("cut multisets=%lld valid=%lld nodes=%lld profiles=%lld high-center=0\n",multisets,validsets,nodes,profiles);
}
}
int main(int argc,char**argv){
 assert(argc==2);cut::orderTen();
 ifstream in(argv[1]);assert(in.good());
 int N,p,M,L,S0,SA,SF,H,X,Z,cases=0;
 while(in>>N>>p>>M>>L>>S0>>SA>>SF>>H>>X>>Z){
  assert(N==9&&p==4&&N==L+S0+SA+SF+H);cases++;
  vector<Group> groups={{3,L,3,3},{4,S0,0,2},{4,SA,3,3},{4,SF,4,4},{5,H,0,2}};
  Vec bins{};bins[3]=Z-X;bins[4]=M-Z;
  for(int i=0;i<=X;i++)for(int j=0;j<=X-i;j++){
   bins[0]=i;bins[1]=j;bins[2]=X-i-j;
   assert(!checkProfile(p,bins,groups));
  }
 }
 assert(in.eof()&&cases==221&&profiles==51817&&filter1==33660&&filter2==6466&&packing==0&&leaves==0&&nodes==2044144);
 printf("packing profiles=%lld allgroups=%lld basic=%lld packing=%lld leaves=%lld nodes=%lld\n",profiles,filter1,filter2,packing,leaves,nodes);
}
