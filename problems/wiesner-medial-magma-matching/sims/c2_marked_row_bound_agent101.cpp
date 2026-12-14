// D=2 joint degree/loop projection for one physical nondefault row.
// Every colour carries the same marked row's AA degree and loop choice.
// At most one other receiver is marked at a time; when two are available,
// maximize their necessary bounds at fixed marked-row degree/loop data.
#define main old_default_main101
#include "c2_default_bound_agent101.cpp"
#undef main

// k, shared-default degree, target degree, target loop, high-default edge.
using MarkTab=array<array<array<array<array<int,2>,2>,12>,2>,8>;
struct MarkKey{
 int h,ut,L,minor,anchorcap,Ftarget,Fanchor,paircap;
 bool operator<(const MarkKey&b)const{
  return tie(h,ut,L,minor,anchorcap,Ftarget,Fanchor,paircap)
       < tie(b.h,b.ut,b.L,b.minor,b.anchorcap,b.Ftarget,b.Fanchor,b.paircap);
 }
};
map<MarkKey,MarkTab> markcache;
unordered_map<string,int> marked_dpcache;

MarkTab make_marked(MarkKey a){
 MarkTab out;for(auto&v:out)for(auto&w:v)for(auto&q:w)for(auto&l:q)l.fill(INF);
 int T=a.L>0,Q=3+T,ext=N-Q,r[4]={};
 auto rec=[&](auto&&rec,int i,int used)->void{
  if(i<Q){for(int x=0;x<N;x++)if(!(used>>x&1)){r[i]=x;rec(rec,i+1,used|1<<x);}return;}
  int heavy=r[0]+r[1]+(a.ut>0?r[2]:0)+(T?r[3]:0);
  int left=a.h-2-int(a.ut>0)-T,other=-1;assert(left>=0);
  for(int t=0;t<N;t++)if(!(used>>t&1)){
   if(other<0)other=t;if(left)heavy+=t,--left;
  }
  assert(left==0&&other>=0);
  int mixed=heavy-C2(a.h)+max(a.ut-1,0)*r[2]+(T?a.L*r[3]:0)+a.minor*other;
  if(mixed>BUDGET)return;
  int cost[4][12];
  for(int j=0;j<Q;j++){
   vector<int>w;if(j!=2)w.push_back(r[j]-1);
   for(int t=0;t<N;t++)if(!(used>>t&1))w.push_back(r[j]+t-5);
   sort(w.begin(),w.end());assert((int)w.size()==ext+int(j!=2));
   int neg=0;for(int x:w)neg+=min(0,x);
   cost[j][0]=-neg;for(int d=1;d<=(int)w.size();d++)cost[j][d]=cost[j][d-1]+w[d-1];
  }
  for(int sh=0;sh<=1;sh++)for(int am=0;am<(T?8:2);am++){
   int bt=am&1,ba=(am>>1)&1,ta=(am>>2)&1;
   int deg[4]={sh+bt+ba,sh,bt+ta,ba+ta};
   int penalty=mixed+cost[1][0];
   for(int j=0;j<Q;j++)for(int k=j+1;k<Q;k++){
    bool take=(j==0&&k==1&&sh)||(j==0&&k==2&&bt)
           ||(T&&j==0&&k==3&&ba)||(T&&j==2&&k==3&&ta);
    int w=r[j]+r[k]-5;penalty+=(take?w:0)-min(w,0);
   }
   if(penalty>BUDGET)continue;
   for(int k=sh;k<8;k++){
    if(k<deg[0]||k-deg[0]>ext+1)continue;
    int pp=penalty+cost[0][k-deg[0]];if(pp>BUDGET)continue;
    int H[4]={1+k,1+sh,0,0};
    if((r[0]<r[1]&&H[0]<H[1])||(r[0]>r[1]&&H[0]>H[1]))continue;
    for(int loop=0;loop<2;loop++){
     int lw=r[2]-1,lp=(loop?lw:0)-min(lw,0);
     for(int q=deg[2]+loop;q<=11&&q-deg[2]-loop<=ext;q++){
      int p=pp+lp+cost[2][q-deg[2]-loop];if(p>BUDGET)continue;
      H[2]=a.ut+q;bool ok=true;
      for(int j=0;j<2;j++){
       if((r[j]<r[2]&&H[j]<H[2])||(r[j]>r[2]&&H[j]>H[2]))ok=false;
       int inc=min(H[j],H[2])-min(1,a.ut);
       if(inc>a.Ftarget+1||(inc==a.Ftarget+1&&!(j==0&&bt)))ok=false;
      }
      if(!ok)continue;
      if(!T){out[k][sh][q][loop][bt]=min(out[k][sh][q][loop][bt],p);continue;}
      for(int qa=deg[3];qa<=11&&qa-deg[3]<=ext+1;qa++)if(a.anchorcap>>qa&1){
       int p2=p+cost[3][qa-deg[3]];if(p2>BUDGET)continue;
       H[3]=1+a.L+qa;bool ok2=true;
       for(int j=0;j<3;j++)
        if((r[j]<r[3]&&H[j]<H[3])||(r[j]>r[3]&&H[j]>H[3]))ok2=false;
       for(int j=0;j<2;j++){
        int inc=min(H[j]-1,a.L+qa);
        if(inc>a.Fanchor+1||(inc==a.Fanchor+1&&!(j==0&&ba)))ok2=false;
       }
       int inc=min(H[2],H[3])-min(a.ut,1+a.L);
       if(inc>a.paircap||(inc==a.paircap&&!ta))ok2=false;
       if(ok2)out[k][sh][q][loop][bt]=min(out[k][sh][q][loop][bt],p2);
      }
     }
    }
   }
  }
 };rec(rec,0,0);return out;
}

const MarkTab& get_marked(MarkKey k){
 auto it=markcache.find(k);if(it==markcache.end())it=markcache.emplace(k,make_marked(k)).first;
 return it->second;
}

struct MarkOpt{array<int,2>d;int q,mask,cost;array<int,2>inc={};};
vector<MarkOpt> mark_options(const MarkTab&t,array<int,2>cp,int qlo,int qhi){
 vector<MarkOpt>out;
 for(int q=qlo;q<=qhi;q++)for(int loop=0;loop<2;loop++){
  if(t[0][0][q][loop][0]<=BUDGET)out.push_back({{0,0},q,2*loop,t[0][0][q][loop][0]});
  for(int i=0;i<2;i++)for(int k=1;k<=cp[i];k++)for(int sh=0;sh<=1;sh++)for(int bt=0;bt<2;bt++){
   if(sh>cp[1-i]||t[k][sh][q][loop][bt]>BUDGET)continue;
   array<int,2>d={};d[i]=k;d[1-i]=sh;
   out.push_back({d,q,sh+2*loop+(4<<i)*bt,t[k][sh][q][loop][bt]});
  }
 }
 return out;
}

int marked_row_choice(const Mat&u){
 int star=-1;tuple<int,int,int> star_score{-100,-1,-1};
 for(int i=0;i<N;i++)if(u[i][0]>1){
  int zeros=0,received=0;for(int v:u[i])zeros+=!v,received+=v>1;
  auto s=make_tuple(-zeros,u[i][0],received);
  if(s>star_score)star_score=s,star=i;
 }
 if(star>=0)return star;
 int best=-1;tuple<int,int,int,int> score{-1,-1,-1,-1};
 for(int i=0;i<N;i++){
  int received=0,zeros=0,largest=0;
  for(int v:u[i])received+=v>1,zeros+=v==0,largest=max(largest,v);
  if(!received)continue;
  auto s=make_tuple(received,zeros,largest,int(u[i][0]==0));
  if(s>score)score=s,best=i;
 }
 assert(best>=0);return best;
}

int solve_marked(V s,Mat u,int target){
 if(s!=old_s)qcache.clear(),old_s=s;
 V h,delta;int D=0;
 for(int b=0;b<8;b++)h[b]=12-pop(s[b]),delta[b]=11-h[b]-(b!=0&&(s[b]&1));
 for(auto&r:u)if(r==Row{1,1,1,1,1,1,1,1})D++;
 assert(D==2&&u[target]!=Row({1,1,1,1,1,1,1,1}));
 array<V,11> caps;
 for(int i=0;i<N;i++){
  auto it=qcache.find(u[i]);if(it==qcache.end())it=qcache.emplace(u[i],rowmask(s,h,u[i])).first;
  caps[i]=it->second;if(!caps[i][0])return INF;
 }
 int Ft=0,um=0;for(int z=0;z<8;z++)Ft+=!u[target][z],um|=(u[target][z]>0)<<z;
 MarkTab tables[8];
 for(int z=0;z<8;z++){
  vector<int>others;for(int i=0;i<N;i++)if(i!=target&&u[i][z]>1)others.push_back(i);
  if(others.empty())tables[z]=get_marked({h[z],u[target][z],0,0,0,Ft,0,0});
  else{
   bool first=true;
   for(int a:others){
    int L=u[a][z]-1,minor=0,Fa=0,ov=0;
    for(int b:others)if(b!=a)minor+=u[b][z]-1;
    for(int b=0;b<8;b++)Fa+=!u[a][b],ov+=min(u[target][b],u[a][b]);
    const auto&t=get_marked({h[z],u[target][z],L,minor,caps[a][z],Ft,Fa,9-ov});
    if(first)tables[z]=t,first=false;
    else for(int k=0;k<8;k++)for(int sh=0;sh<2;sh++)for(int q=0;q<12;q++)for(int loop=0;loop<2;loop++)for(int bt=0;bt<2;bt++)
     tables[z][k][sh][q][loop][bt]=max(tables[z][k][sh][q][loop][bt],t[k][sh][q][loop][bt]);
   }
  }
 }
 // Record all data needed by the global DP. Mixed-zero coordinates have
 // fixed hole labels. For each colour, its self-hole bit and incidences
 // to other nonstar holes recover its exact B cap for every restored-hole
 // subset. Nonstar colour transitions commute, so their records may be
 // sorted. No quotient by hole permutations is taken.
 array<int,8>hole;hole.fill(-1);int nholes=0;
 for(int z=0;z<8;z++)if(!u[target][z])hole[z]=nholes++;
 assert(nholes==Ft);
 auto incidence=[&](int z){int value=0;for(int b=1;b<8;b++)
  if(b!=z&&hole[b]>=0&&(s[z]>>b&1))value|=1<<hole[b];return value;};
 auto packed_table=[](const MarkTab&t){
  string out;out.reserve(384);int packed=-1;
  for(const auto&a:t)for(const auto&b:a)for(const auto&c:b)for(const auto&d:c)for(int cost:d){
   int v=min(cost,BUDGET+1);
   if(packed<0)packed=v;else out.push_back(char(packed|(v<<4))),packed=-1;
  }
  assert(packed<0);return out;
 };
 string dpkey;dpkey.reserve(3120);
 for(int x:{Ft,u[target][0],h[0],pop(s[0]&~1),incidence(0)})dpkey.push_back(char(x));
 dpkey+=packed_table(tables[0]);
 vector<string>parts;
 for(int z=1;z<8;z++){
  string part;for(int x:{u[target][z],h[z],delta[z],hole[z]>=0?1<<hole[z]:0,incidence(z)})part.push_back(char(x));
  part+=packed_table(tables[z]);parts.push_back(move(part));
 }
 sort(parts.begin(),parts.end());for(const auto&part:parts)dpkey+=part;
 auto saved=marked_dpcache.find(dpkey);if(saved!=marked_dpcache.end())return saved->second;
 int best=INF;
 int K=Ft+2,SZ=12*12*12*16*K*K;
 vector<int>dp(SZ,INF),nd(SZ,INF),active,next;
 auto ix=[K](int a,int b,int q,int mask,int v0,int v1){
  return ((((a*12+b)*12+q)*16+mask)*K+v0)*K+v1;
 };
 // The proved global restoration bound gives at most two restorations
 // in this particular row. All its B comparisons are checked jointly.
 for(int mask=um;mask<256;mask=(mask+1)|um){
  if(pop(mask&~um)<=2){
   for(auto star:mark_options(tables[0],{5,5},0,11)){
    if(star.d[0]<star.d[1])continue;
    int H0=u[target][0]+star.q;
    if(H0>6||bool(H0)!=bool(mask&1)||H0+pop((mask&s[0])&~1)>9)continue;
    array<int,8>qlo={},qhi={};bool valid=true;
    for(int z=1;z<8;z++){
     int off=pop((mask&s[z])&~(1|(1<<z))),c=9-H0-off;
     if(c<0)valid=false;
     if(!(mask>>z&1)){qlo[z]=qhi[z]=0;continue;}
     qlo[z]=max(0,1-u[target][z]);qhi[z]=min(11,(c<h[z]?c:19)-u[target][z]);
     if(c<0||qlo[z]>qhi[z])valid=false;
    }
    if(!valid)continue;
    for(int id:active)dp[id]=INF;for(int id:next)nd[id]=INF;active.clear();next.clear();
    int si0=min(1+star.d[0],H0)-min(1,u[target][0]);
    int si1=min(1+star.d[1],H0)-min(1,u[target][0]);
    if(si0>=K||si1>=K)continue;
    int init=ix(star.d[0],star.d[1],star.q,star.mask,si0,si1);
    dp[init]=star.cost;active.push_back(init);
    for(int z=1;z<8;z++){
     array<int,2>cp={max(0,7-star.d[0]-delta[z]),max(0,7-star.d[1]-delta[z])};
     auto op=mark_options(tables[z],cp,qlo[z],qhi[z]);
     for(auto&o:op)for(int j=0;j<2;j++)
      o.inc[j]=min(1+o.d[j],u[target][z]+o.q)-min(1,u[target][z]);
     for(int id:next)nd[id]=INF;next.clear();
     for(int id:active){
      int v1=id%K,v=id/K,v0=v%K;v/=K;int m=v%16;v/=16;
      int q=v%12;v/=12;int b=v%12,a=v/12,old=dp[id];
      for(auto&o:op)if(old+o.cost<=BUDGET&&!(o.mask&m)&&a+o.d[0]<=11&&b+o.d[1]<=11&&q+o.q<=11&&v0+o.inc[0]<K&&v1+o.inc[1]<K){
       int id2=ix(a+o.d[0],b+o.d[1],q+o.q,m|o.mask,v0+o.inc[0],v1+o.inc[1]);
       if(nd[id2]==INF)next.push_back(id2);nd[id2]=min(nd[id2],old+o.cost);
      }
     }
     dp.swap(nd);active.swap(next);if(active.empty())break;
    }
    for(int v0=0;v0<K;v0++)for(int v1=0;v1<K;v1++)
     best=min(best,dp[ix(11,11,11,15,v0,v1)]);
   }
  }
  if(mask==255)break;
 }
 marked_dpcache.emplace(move(dpkey),best);return best;
}

int main(int argc,char**argv){
 bool all_targets=argc>1&&string(argv[1])=="--all-targets";
 int idx,total=0,survivors=0;V s;Mat u;
 while(cin>>idx){
  for(int&x:s)cin>>x;for(auto&r:u)for(int&x:r)cin>>x;
  int D=0;for(auto&r:u)if(r==Row{1,1,1,1,1,1,1,1})D++;
  if(D!=2)continue;
  int target=marked_row_choice(u),bound=solve_marked(s,u,target);
  if(all_targets&&bound<=BUDGET){
   vector<pair<pair<int,int>,int>>more;
   for(int a=0;a<N;a++)if(a!=target&&u[a]!=Row({1,1,1,1,1,1,1,1})){
    int zeros=0;for(int v:u[a])zeros+=!v;
    more.push_back({{u[a][0]>1,zeros},a});
   }
   sort(more.rbegin(),more.rend());
   for(auto item:more){
    int a=item.second,value=solve_marked(s,u,a);
    if(value>bound)bound=value,target=a;
    if(bound>BUDGET)break;
   }
  }
  total++;survivors+=bound<=BUDGET;
  cout<<idx<<' '<<bound<<' '<<target;for(auto&r:u)for(int x:r)cout<<' '<<x;cout<<'\n';cout.flush();
  if(total%10==0)cerr<<"PROGRESS "<<total<<" survivors "<<survivors<<" keys "<<markcache.size()<<" dp "<<marked_dpcache.size()<<'\n';
 }
 cerr<<"DONE "<<total<<" survivors "<<survivors<<" keys "<<markcache.size()<<" dp "<<marked_dpcache.size()<<'\n';
}
