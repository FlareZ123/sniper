// Joint two-receiver extension of A40's marked default/anchor rank relaxation.
// Invoke on C2 cyclic patterns only. Integer proof search; no solver.
#define main old_main40
#include "c2_default_bound_agent101.cpp"
#undef main

using JointTab=array<array<array<int,2>,2>,8>; // k, sh, physical receiver-edge bit
struct JointKey {int h,l1,l2,cap1,cap2,F1,F2,paircap;
 bool operator<(const JointKey&b)const{return tie(h,l1,l2,cap1,cap2,F1,F2,paircap)<tie(b.h,b.l1,b.l2,b.cap1,b.cap2,b.F1,b.F2,b.paircap);}};
map<JointKey,JointTab> jointcache;

JointTab make_joint(JointKey a){
 JointTab out;for(auto&v:out)for(auto&w:v)w.fill(INF);
 constexpr int Q=5;int r[Q]={};
 auto rec=[&](auto&&rec,int i,int used)->void{
  if(i<Q){for(int x=0;x<N;x++)if(!(used>>x&1)){r[i]=x;rec(rec,i+1,used|1<<x);}return;}
  int heavy=0;for(int j=0;j<Q;j++)heavy+=r[j];int left=a.h-Q;
  for(int t=0;t<N&&left;t++)if(!(used>>t&1))heavy+=t,--left;
  assert(left==0);int mixed=heavy-C2(a.h)+a.l1*r[3]+a.l2*r[4];
  if(mixed>BUDGET)return;
  int cost[Q][8];
  for(int j=0;j<Q;j++){
   vector<int>w={r[j]-1};for(int t=0;t<N;t++)if(!(used>>t&1))w.push_back(r[j]+t-5);
   sort(w.begin(),w.end());assert(w.size()==7);int neg=0;for(int x:w)neg+=min(0,x);
   cost[j][0]=-neg;for(int d=1;d<=7;d++)cost[j][d]=cost[j][d-1]+w[d-1];
  }
  for(int sh=0;sh<=1;sh++)for(int am=0;am<8;am++){
   int b1=am&1,b2=(am>>1)&1,edge=(am>>2)&1;
   int deg[Q]={sh+b1+b2,sh,0,b1+edge,b2+edge};int p=mixed;
   for(int j=0;j<Q;j++)for(int k=j+1;k<Q;k++){
    bool take=(j==0&&k==1&&sh)||(j==0&&k==3&&b1)||(j==0&&k==4&&b2)||(j==3&&k==4&&edge);
    int w=r[j]+r[k]-5;p+=(take?w:0)-min(w,0);
   }
   p+=cost[1][0]+cost[2][0];if(p>BUDGET)continue;
   for(int k=sh;k<8;k++){
    if(k<deg[0]||k-deg[0]>7)continue;int pp=p+cost[0][k-deg[0]];if(pp>BUDGET)continue;
    int H[Q]={1+k,1+sh,1,0,0};bool ok=true;
    for(int j=0;j<3;j++)for(int v=0;v<3;v++)if(r[j]<r[v]&&H[j]<H[v])ok=false;
    if(!ok)continue;
    for(int q1=deg[3];q1<=11&&q1-deg[3]<=7;q1++)if(a.cap1>>q1&1){
     int p1=pp+cost[3][q1-deg[3]];if(p1>BUDGET)continue;
     H[3]=1+a.l1+q1;bool ok1=true;
     for(int j=0;j<3;j++){
      if((r[j]<r[3]&&H[j]<H[3])||(r[j]>r[3]&&H[j]>H[3]))ok1=false;
      int inc=min(H[j]-1,a.l1+q1);if(inc>a.F1+1||(inc==a.F1+1&&!(j==0&&b1)))ok1=false;
     }
     if(!ok1)continue;
     for(int q2=deg[4];q2<=11&&q2-deg[4]<=7;q2++)if(a.cap2>>q2&1){
      int p2=p1+cost[4][q2-deg[4]];if(p2>BUDGET)continue;
      H[4]=1+a.l2+q2;bool ok2=true;
      for(int j=0;j<4;j++)if((r[j]<r[4]&&H[j]<H[4])||(r[j]>r[4]&&H[j]>H[4]))ok2=false;
      for(int j=0;j<3;j++){
       int inc=min(H[j]-1,a.l2+q2);if(inc>a.F2+1||(inc==a.F2+1&&!(j==0&&b2)))ok2=false;
      }
      int inc=min(1+a.l1+q1,1+a.l2+q2)-min(1+a.l1,1+a.l2);
      if(inc>a.paircap||(inc==a.paircap&&!edge))ok2=false;
      if(ok2)out[k][sh][edge]=min(out[k][sh][edge],p2);
     }
    }
   }
  }
 };rec(rec,0,0);return out;
}
const JointTab& get_joint(JointKey k){auto it=jointcache.find(k);if(it==jointcache.end())it=jointcache.emplace(k,make_joint(k)).first;return it->second;}

int solve_joint(V s,Mat u){
 if(s!=old_s)qcache.clear(),old_s=s;
 V h,delta;int D=0;for(int b=0;b<8;b++)h[b]=12-pop(s[b]),delta[b]=11-h[b]-(b!=0&&(s[b]&1));
 for(auto&r:u)if(r==Row{1,1,1,1,1,1,1,1})D++;assert(D==3);
 array<V,11> caps;for(int i=0;i<N;i++){auto it=qcache.find(u[i]);if(it==qcache.end())it=qcache.emplace(u[i],rowmask(s,h,u[i])).first;caps[i]=it->second;if(!caps[i][0])return INF;}
 JointTab tables[8];
 for(int z=0;z<8;z++){
  vector<int> anchors;for(int i=0;i<N;i++)if(u[i][z]>1)anchors.push_back(i);assert(anchors.size()<=2);
  if(anchors.size()==2){
   int i=anchors[0],j=anchors[1],f1=0,f2=0,ov=0;
   for(int b=0;b<8;b++){f1+=!u[i][b];f2+=!u[j][b];ov+=min(u[i][b],u[j][b]);}
   tables[z]=get_joint({h[z],u[i][z]-1,u[j][z]-1,caps[i][z],caps[j][z],f1,f2,9-ov});
  }else{
   Tab t;if(anchors.empty())t=get({D,h[z],0,0,0,0});else{int i=anchors[0],f=0;for(int b=0;b<8;b++)f+=!u[i][b];t=get({D,h[z],u[i][z]-1,0,caps[i][z],f});}
   for(int k=0;k<8;k++)for(int sh=0;sh<2;sh++){tables[z][k][sh][0]=t[k][sh];tables[z][k][sh][1]=INF;}
  }
 }
 auto options=[&](const JointTab&t,array<int,3>cp){vector<Opt>op;for(int edge=0;edge<2;edge++){Tab tt;for(int k=0;k<8;k++)for(int sh=0;sh<2;sh++)tt[k][sh]=t[k][sh][edge];for(auto o:opts(tt,cp,3)){o.mask|=8*edge;op.push_back(o);}}return op;};
 constexpr int SZ=12*12*12*16;static int dp[SZ],nd[SZ];auto ix=[](int a,int b,int c,int m){return ((a*12+b)*12+c)*16+m;};int best=INF;
 for(auto star:options(tables[0],{5,5,5})){
  if(star.d[0]<star.d[1]||star.d[1]<star.d[2])continue;
  fill(dp,dp+SZ,INF);vector<int>active,next;int init=ix(star.d[0],star.d[1],star.d[2],star.mask);dp[init]=star.cost;active.push_back(init);
  for(int z=1;z<8;z++){
   array<int,3>cp;for(int i=0;i<3;i++)cp[i]=max(0,7-star.d[i]-delta[z]);auto op=options(tables[z],cp);fill(nd,nd+SZ,INF);next.clear();
   for(int id:active){int m=id%16,v=id/16,c=v%12;v/=12;int b=v%12,a=v/12;int old=dp[id];for(auto&o:op)if(old+o.cost<=BUDGET&&!(o.mask&m)&&a+o.d[0]<=11&&b+o.d[1]<=11&&c+o.d[2]<=11){int id2=ix(a+o.d[0],b+o.d[1],c+o.d[2],m|o.mask);if(nd[id2]==INF)next.push_back(id2);nd[id2]=min(nd[id2],old+o.cost);}}
   copy(nd,nd+SZ,dp);active.swap(next);if(active.empty())break;
  }
  best=min({best,dp[ix(11,11,11,7)],dp[ix(11,11,11,15)]});
 }
 return best;
}
int main(){int i;V s;Mat u;int total=0;while(cin>>i){for(int&x:s)cin>>x;for(auto&r:u)for(int&x:r)cin>>x;int bound=solve_joint(s,u);cout<<i<<' '<<bound;for(auto&r:u)for(int x:r)cout<<' '<<x;cout<<'\n';cout.flush();cerr<<"DONECASE "<<i<<" bound "<<bound<<" keys "<<jointcache.size()<<'\n';total++;}cerr<<"DONE "<<total<<'\n';}
