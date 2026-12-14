// Joint receiver rank relaxation for arbitrary no-rescue C=2 patterns.
// Supports one, two, or three defaults. Physical receiver-edge choices
// are minimized independently in each colour, a deliberate relaxation.
#define main old_default_main101
#include "c2_default_bound_agent101.cpp"
#undef main

using GeneralJointTab=array<array<array<int,2>,2>,8>;
struct GeneralJointKey {
 int D,h,l1,l2,cap1,cap2,F1,F2,paircap;
 bool operator<(const GeneralJointKey& b)const{
  return tie(D,h,l1,l2,cap1,cap2,F1,F2,paircap)
       < tie(b.D,b.h,b.l1,b.l2,b.cap1,b.cap2,b.F1,b.F2,b.paircap);
 }
};
map<GeneralJointKey,GeneralJointTab> generaljointcache;
map<vector<int>,int> generaldpcache;
bool compare_with_old=false;

GeneralJointTab make_general_joint(GeneralJointKey a){
 GeneralJointTab out;for(auto&v:out)for(auto&w:v)w.fill(INF);
 int D=a.D,Q=D+2,slots=N-Q+1,r[5]={};
 assert(D>=1&&D<=3&&a.l1>0&&a.l2>0&&a.h>=Q);
 auto rec=[&](auto&&rec,int i,int used)->void{
  if(i<Q){for(int x=0;x<N;x++)if(!(used>>x&1)){r[i]=x;rec(rec,i+1,used|1<<x);}return;}
  // Every marked row is in this colour's own-heavy support. Fill its
  // remaining positions at the cheapest still-unused physical ranks.
  int heavy=0;for(int j=0;j<Q;j++)heavy+=r[j];int left=a.h-Q;
  for(int t=0;t<N&&left;t++)if(!(used>>t&1))heavy+=t,--left;
  assert(left==0);
  int mixed=heavy-C2(a.h)+a.l1*r[D]+a.l2*r[D+1];
  if(mixed>BUDGET)return;
  int cost[5][12];
  for(int j=0;j<Q;j++){
   vector<int>w={r[j]-1};
   for(int t=0;t<N;t++)if(!(used>>t&1))w.push_back(r[j]+t-5);
   sort(w.begin(),w.end());assert((int)w.size()==slots);
   int neg=0;for(int x:w)neg+=min(0,x);
   cost[j][0]=-neg;
   for(int d=1;d<=slots;d++)cost[j][d]=cost[j][d-1]+w[d-1];
  }
  for(int sh=0;sh<=(D>=2);sh++)for(int am=0;am<8;am++){
   int b1=am&1,b2=(am>>1)&1,edge=(am>>2)&1;
   int deg[5]={};deg[0]=sh+b1+b2;
   if(D>=2)deg[1]=sh;
   deg[D]=b1+edge;deg[D+1]=b2+edge;
   int p=mixed;
   for(int j=0;j<Q;j++)for(int k=j+1;k<Q;k++){
    bool take=(D>=2&&j==0&&k==1&&sh)
           ||(j==0&&k==D&&b1)||(j==0&&k==D+1&&b2)
           ||(j==D&&k==D+1&&edge);
    int w=r[j]+r[k]-5;p+=(take?w:0)-min(w,0);
   }
   // The lower nonzero default degree is exhausted by the shared
   // default-default edge; every other default has degree zero.
   if(D>=2)p+=cost[1][0];
   if(D==3)p+=cost[2][0];
   if(p>BUDGET)continue;
   for(int k=sh;k<8;k++){
    if(k<deg[0]||k-deg[0]>slots)continue;
    int pp=p+cost[0][k-deg[0]];if(pp>BUDGET)continue;
    int H[5]={};H[0]=1+k;
    if(D>=2)H[1]=1+sh;
    if(D==3)H[2]=1;
    bool ok=true;
    for(int j=0;j<D;j++)for(int v=0;v<D;v++)
     if(r[j]<r[v]&&H[j]<H[v])ok=false;
    if(!ok)continue;
    for(int q1=deg[D];q1<=11&&q1-deg[D]<=slots;q1++)if(a.cap1>>q1&1){
     int p1=pp+cost[D][q1-deg[D]];if(p1>BUDGET)continue;
     H[D]=1+a.l1+q1;bool ok1=true;
     for(int j=0;j<D;j++){
      if((r[j]<r[D]&&H[j]<H[D])||(r[j]>r[D]&&H[j]>H[D]))ok1=false;
      int inc=min(H[j]-1,a.l1+q1);
      if(inc>a.F1+1||(inc==a.F1+1&&!(j==0&&b1)))ok1=false;
     }
     if(!ok1)continue;
     for(int q2=deg[D+1];q2<=11&&q2-deg[D+1]<=slots;q2++)if(a.cap2>>q2&1){
      int p2=p1+cost[D+1][q2-deg[D+1]];if(p2>BUDGET)continue;
      H[D+1]=1+a.l2+q2;bool ok2=true;
      for(int j=0;j<D+1;j++)
       if((r[j]<r[D+1]&&H[j]<H[D+1])||(r[j]>r[D+1]&&H[j]>H[D+1]))ok2=false;
      for(int j=0;j<D;j++){
       int inc=min(H[j]-1,a.l2+q2);
       if(inc>a.F2+1||(inc==a.F2+1&&!(j==0&&b2)))ok2=false;
      }
      int inc=min(1+a.l1+q1,1+a.l2+q2)-min(1+a.l1,1+a.l2);
      if(inc>a.paircap||(inc==a.paircap&&!edge))ok2=false;
      if(ok2)out[k][sh][edge]=min(out[k][sh][edge],p2);
     }
    }
   }
  }
 };rec(rec,0,0);
 if(compare_with_old){
  const Tab& first=get({a.D,a.h,a.l1,a.l2,a.cap1,a.F1});
  const Tab& second=get({a.D,a.h,a.l2,a.l1,a.cap2,a.F2});
  for(int k=0;k<8;k++)for(int sh=0;sh<2;sh++)
   assert(min(out[k][sh][0],out[k][sh][1])>=max(first[k][sh],second[k][sh]));
 }
 return out;
}

const GeneralJointTab& get_general_joint(GeneralJointKey k){
 // Swapping the two anchors leaves the local table unchanged.
 if(tie(k.l2,k.cap2,k.F2)<tie(k.l1,k.cap1,k.F1)){
  swap(k.l1,k.l2);swap(k.cap1,k.cap2);swap(k.F1,k.F2);
 }
 auto it=generaljointcache.find(k);
 if(it==generaljointcache.end())it=generaljointcache.emplace(k,make_general_joint(k)).first;
 return it->second;
}

int solve_general_joint(V s,Mat u){
 if(s!=old_s)qcache.clear(),old_s=s;
 V h,delta;int D=0;
 for(int b=0;b<8;b++)h[b]=12-pop(s[b]),delta[b]=11-h[b]-(b!=0&&(s[b]&1));
 for(auto&r:u)if(r==Row{1,1,1,1,1,1,1,1})D++;
 assert(D>=1&&D<=3);
 array<V,11> caps;
 for(int i=0;i<N;i++){
  auto it=qcache.find(u[i]);if(it==qcache.end())it=qcache.emplace(u[i],rowmask(s,h,u[i])).first;
  caps[i]=it->second;if(!caps[i][0])return INF;
 }
 Tab tables[8];int base=0;
 for(int z=0;z<8;z++){
  vector<int> anchors;for(int i=0;i<N;i++)if(u[i][z]>1)anchors.push_back(i);
  assert(anchors.size()<=2);
  if(anchors.size()==2){
   int i=anchors[0],j=anchors[1],f1=0,f2=0,ov=0;
   for(int b=0;b<8;b++){f1+=!u[i][b];f2+=!u[j][b];ov+=min(u[i][b],u[j][b]);}
   const auto&t=get_general_joint({D,h[z],u[i][z]-1,u[j][z]-1,caps[i][z],caps[j][z],f1,f2,9-ov});
   for(int k=0;k<8;k++)for(int sh=0;sh<2;sh++)tables[z][k][sh]=min(t[k][sh][0],t[k][sh][1]);
  }else if(anchors.empty())tables[z]=get({D,h[z],0,0,0,0});
  else{
   int i=anchors[0],f=0;for(int b=0;b<8;b++)f+=!u[i][b];
   tables[z]=get({D,h[z],u[i][z]-1,0,caps[i][z],f});
  }
  int best=INF;for(auto&a:tables[z])for(int x:a)best=min(best,x);base+=best;
 }
 if(base>BUDGET)return base;
 vector<vector<int>> parts;
 for(int z=1;z<8;z++){
  vector<int> part{delta[z]};for(auto&a:tables[z])for(int x:a)part.push_back(min(x,BUDGET+1));
  parts.push_back(part);
 }
 sort(parts.begin(),parts.end());
 vector<int> key{D};for(auto&a:tables[0])for(int x:a)key.push_back(min(x,BUDGET+1));
 for(auto&part:parts)key.insert(key.end(),part.begin(),part.end());
 auto found=generaldpcache.find(key);if(found!=generaldpcache.end())return found->second;
 int best=INF;
 constexpr int SZ=12*12*12*8;static int dp[SZ],nd[SZ];
 auto ix=[](int a,int b,int c,int mask){return ((a*12+b)*12+c)*8+mask;};
 int fullmask=D==3?7:(D==2?1:0);
 for(auto star:opts(tables[0],{5,5,5},D)){
  if((D>=2&&star.d[0]<star.d[1])||(D==3&&star.d[1]<star.d[2]))continue;
  fill(dp,dp+SZ,INF);vector<int>active,next;
  int init=ix(star.d[0],star.d[1],star.d[2],star.mask);dp[init]=star.cost;active.push_back(init);
  for(int z=1;z<8;z++){
   array<int,3>cp={};for(int i=0;i<D;i++)cp[i]=max(0,7-star.d[i]-delta[z]);
   auto op=opts(tables[z],cp,D);fill(nd,nd+SZ,INF);next.clear();
   for(int id:active){
    int m=id%8,v=id/8,c=v%12;v/=12;int b=v%12,a=v/12;int old=dp[id];
    for(auto&o:op)if(old+o.cost<=BUDGET&&!(o.mask&m)&&a+o.d[0]<=11&&b+o.d[1]<=11&&c+o.d[2]<=11){
     int id2=ix(a+o.d[0],b+o.d[1],c+o.d[2],m|o.mask);
     if(nd[id2]==INF)next.push_back(id2);nd[id2]=min(nd[id2],old+o.cost);
    }
   }
   copy(nd,nd+SZ,dp);active.swap(next);if(active.empty())break;
  }
  best=min(best,dp[ix(11,D>=2?11:0,D==3?11:0,fullmask)]);
 }
 generaldpcache.emplace(move(key),best);return best;
}

int main(int argc,char**argv){
 compare_with_old=argc>1&&string(argv[1])=="--compare-old";
 int i,total=0,survivors=0;V s;Mat u;array<int,4> countD={},survivorD={};
 while(cin>>i){
  for(int&x:s)cin>>x;for(auto&r:u)for(int&x:r)cin>>x;
  int D=0;for(auto&r:u)if(r==Row{1,1,1,1,1,1,1,1})D++;
  int bound=solve_general_joint(s,u);
  if(compare_with_old){int previous=solve(s,u);assert(min(bound,BUDGET+1)>=min(previous,BUDGET+1));}
  total++;countD[D]++;
  if(bound<=BUDGET){
   survivors++;survivorD[D]++;cout<<i<<' '<<bound;
   for(auto&r:u)for(int x:r)cout<<' '<<x;cout<<'\n';cout.flush();
  }
  if(total%1000==0)cerr<<"PROGRESS "<<total<<" survivors "<<survivors
                       <<" jointkeys "<<generaljointcache.size()<<" dp "<<generaldpcache.size()<<'\n';
 }
 cerr<<"DONE "<<total<<" survivors "<<survivors<<" jointkeys "<<generaljointcache.size()
     <<" dp "<<generaldpcache.size()<<'\n';
 for(int d=1;d<=3;d++)cerr<<"DEFAULTS "<<d<<" tested "<<countD[d]<<" survivors "<<survivorD[d]<<'\n';
}
