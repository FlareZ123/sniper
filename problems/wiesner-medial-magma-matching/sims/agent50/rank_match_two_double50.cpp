// Residual projection: simultaneous local-state/rank matching and joint pair edge/overlap.
#define main rank_pack_main
#include "rank_pack_two_double50.cpp"
#undef main
#include <unordered_map>
#include <chrono>
#include <sstream>
using Bits=bitset<91>;
struct DP{Bits a[2][20];};
void extend(const DP&from,DP&to,const vector<Opt>&options){
 for(auto b:options)if(b.H<=19&&b.T<=90)for(int l=0;l+b.loop<=1;l++)for(int h=0;h+b.H<=19;h++)if(from.a[l][h].any())to.a[l+b.loop][h+b.H]|=from.a[l][h]<<b.T;
}
int optid(int H,int T,int l){assert(H>=0&&H<=19&&T>=0&&T<=90);return (H*91+T)*2+l;}
struct Candidate{int m,d,f,role,delta;array<vector<uint16_t>,Z> dom;};
using Alive=array<vector<int>,Z>;
struct Matcher{
 Solver base;long long nodes=0,matchfail=0,pairfail=0,slotfail=0,packfail=0,leaves=0,limit;bool aborted=false;
 vector<Candidate> c;array<vector<int>,Z+1> roles;array<vector<int>,ARC> bybit;vector<int> defaults,selected;unordered_map<uint64_t,int> paircache;
 array<int,N> mindeg{},maxdeg{};int totalmin=0,totalmax=0;
 Matcher(const Input&a,int w,int D,Vec costs,long long lim):base(a,w,D,costs),limit(lim){}
 bool makecandidate(const Row&r,int role,int delta,const Vec&u){
  int target=90-delta;bool pos[Z];for(int z=0;z<Z;z++)pos[z]=(u[z]>0)||(r.f&&z==base.restore);
  array<bitset<3640>,Z> allowed;
  for(auto a0:base.opts[role][0][u[0]][r.f&&base.restore==0]){
   if(a0.H>19||a0.T>target)continue;int cap[Z];bool ok=true;
   for(int b=0;b<Z;b++){int t=9-a0.H;for(int z=1;z<Z;z++)if(z!=b&&(base.a.s[b]>>z&1))t-=pos[z];if(t<0){ok=false;break;}cap[b]=b==0||t>=base.a.h[b]?19:t;}
   if(!ok)continue;
   array<vector<Opt>,Z> op;for(int z=1;z<Z;z++){for(auto b:base.opts[role][z][u[z]][r.f&&base.restore==z])if(b.H<=cap[z]&&b.T<=target)op[z].push_back(b);if(op[z].empty()){ok=false;break;}}
   if(!ok)continue;
   DP F[Z+1],B[Z+1];F[1].a[a0.loop][a0.H][a0.T]=1;
   for(int z=1;z<Z;z++)extend(F[z],F[z+1],op[z]);
   if(!F[Z].a[1][19][target])continue;
   allowed[0][optid(a0.H,a0.T,a0.loop)]=1;
   B[Z].a[0][0][0]=1;for(int z=Z-1;z>=1;z--)extend(B[z+1],B[z],op[z]);
   for(int z=1;z<Z;z++)for(auto b:op[z]){
    int id=optid(b.H,b.T,b.loop);if(allowed[z][id])continue;bool yes=false;
    int H=19-b.H,T=target-b.T,l0=1-b.loop;
    for(int l=0;l<=l0&&!yes;l++)for(int h=0;h<=H&&!yes;h++){
     const Bits&x=F[z].a[l][h];const Bits&y=B[z+1].a[l0-l][H-h];if(!x.any()||!y.any())continue;
     for(size_t t=x._Find_first();t<=(size_t)T;t=x._Find_next(t))if(y[T-t]){yes=true;break;}
    }
    if(yes)allowed[z][id]=1;
   }
  }
  Candidate x{r.m,r.d,r.f,role,delta,{}};
  for(int z=0;z<Z;z++){
   bool any=false;for(auto v:base.states[z]){
    int mask=0;for(int k=0;k<N;k++){
     if((base.forced>>z&1)&&((k==0)!=(role==z)))continue;
     int l=v->loops>>k&1,flag=v->u[k]==0&&v->H[k]>0;
     if(role!=OTHER&&l!=(role==z))continue;
     if(v->u[k]!=u[z]||flag!=(r.f&&base.restore==z)||v->H[k]>19||v->T[k]>target)continue;
     if(allowed[z][optid(v->H[k],v->T[k],l)])mask|=1<<k;
    }
    x.dom[z].push_back(mask);any|=mask!=0;
   }
   if(!any)return false;
  }
  int id=c.size();c.push_back(move(x));roles[role].push_back(id);
  if(role==OTHER){if(!r.m)defaults.push_back(id);else for(int i=0;i<ARC;i++)if(r.m>>i&1)bybit[i].push_back(id);}
  return true;
 }
 bool build(){
  if(!base.build())return false;
  map<int,Vec> U;for(auto&r:base.a.rows)U[r.m]=r.u;
  for(auto&r:base.rows)for(int role=0;role<=Z;role++)for(int d=0;d<=base.D;d++)if(r.delta[role]>>d&1){bool ok=makecandidate(r,role,d,U.at(r.m));assert(ok);}
  // Preserve base order for its memoized necessary packing tests.
  return true;
 }
 int pairmask(int ia,int ib){
  if(ia>ib)swap(ia,ib);uint64_t key=((uint64_t)ia<<32)|ib;auto hit=paircache.find(key);if(hit!=paircache.end())return hit->second;
  const auto&A=c[ia];const auto&B=c[ib];int maxd=min(A.delta,B.delta);int p0=1,p1=0;
  for(int z=0;z<Z;z++){
   int m0=0,m1=0;
   for(int j=0;j<(int)base.states[z].size();j++)if(A.dom[z][j]&&B.dom[z][j]){
    const State*v=base.states[z][j];for(int aa=A.dom[z][j];aa;aa&=aa-1){int r=__builtin_ctz((unsigned)aa);for(int bb=B.dom[z][j]&~(1<<r);bb;bb&=bb-1){int s=__builtin_ctz((unsigned)bb),h=min(v->H[r],v->H[s]);if(h<=9){if(v->adj[r]>>s&1)m1|=1<<h;else m0|=1<<h;}}}
   }
   int q0=0,q1=0;for(int h=0;h<=9;h++){if(m0>>h&1){q0|=p0<<h;q1|=p1<<h;}if(m1>>h&1)q1|=p0<<h;}
   p0=q0&1023;p1=q1&1023;if(!(p0|p1))return paircache[key]=0;
  }
  int ans=0;for(int d=0;d<=maxd;d++)if(p1>>(9-d)&1)ans|=1<<d;return paircache[key]=ans;
 }
 bool match(const vector<uint16_t>&ds){
  array<int,N> order{},mt;mt.fill(-1);int n=ds.size(),all=0;
  for(int i=0;i<n;i++){if(!ds[i])return false;order[i]=i;all|=ds[i];}if(pc(all)<n)return false;
  sort(order.begin(),order.begin()+n,[&](int a,int b){return pc(ds[a])<pc(ds[b]);});
  auto aug=[&](auto&&self,int a,int&used)->bool{for(int m=ds[a]&~used;m;m&=m-1){int r=__builtin_ctz((unsigned)m);if(used>>r&1)continue;used|=1<<r;if(mt[r]<0||self(self,mt[r],used)){mt[r]=a;return true;}}return false;};
  for(int i=0;i<n;i++){int used=0;if(!aug(aug,order[i],used))return false;}return true;
 }
 bool slotok(const Alive&A){
  bitset<56> dp[12],nx[12];dp[0][0]=1;
  for(int z=0;z<Z;z++){
   bool seen[12][56]={};for(int j:A[z]){auto v=base.states[z][j];seen[pc(v->loops)][v->edges]=1;}
   for(auto&v:nx)v.reset();for(int l=0;l<=11;l++)for(int e=0;e<=55;e++)if(seen[l][e])for(int i=0;i+l<=11;i++)nx[i+l]|=dp[i]<<e;
   for(int i=0;i<=11;i++)dp[i]=nx[i];
  }
  return dp[11][55];
 }
 bool extendalive(int id,const Alive&A,Alive&B){
  for(int z=0;z<Z;z++){
   vector<uint16_t> ds(selected.size()+1);
   for(int j:A[z])if(c[id].dom[z][j]){
    for(int i=0;i<(int)selected.size();i++)ds[i]=c[selected[i]].dom[z][j];ds.back()=c[id].dom[z][j];
    if(match(ds))B[z].push_back(j);
   }
   if(B[z].empty()){matchfail++;return false;}
  }
  if(!slotok(B)){slotfail++;return false;}return true;
 }
 bool pairadd(int id,array<int,N>&lo,array<int,N>&hi,int&sumlo,int&sumhi){
  int n=selected.size();lo=mindeg;hi=maxdeg;sumlo=totalmin;sumhi=totalmax;lo[n]=hi[n]=0;
  for(int i=0;i<n;i++){
   int m=pairmask(id,selected[i]);if(!m){pairfail++;return false;}int a=__builtin_ctz((unsigned)m),b=31-__builtin_clz((unsigned)m);
   lo[i]+=a;hi[i]+=b;lo[n]+=a;hi[n]+=b;sumlo+=a;sumhi+=b;
   if(lo[i]>c[selected[i]].delta||lo[n]>c[id].delta||sumlo>base.D){pairfail++;return false;}
  }
  int rem=N-n-1;
  for(int i=0;i<=n;i++){int d=c[i==n?id:selected[i]].delta;if(hi[i]+rem*d<d){pairfail++;return false;}}
  return true;
 }
 bool deficitgraph(){
  vector<tuple<int,int,int>>pairs;array<int,N>left{};
  for(int i=0;i<N;i++)left[i]=c[selected[i]].delta;
  for(int i=0;i<N;i++)for(int j=0;j<i;j++){
   int m=pairmask(selected[i],selected[j]);if(!m)return false;
   if(left[i]&&left[j])pairs.push_back({i,j,m});else if(!(m&1))return false;
  }
  auto dfs=[&](auto&&self,int k)->bool{
   if(k==(int)pairs.size())return all_of(left.begin(),left.end(),[](int v){return !v;});
   auto[i,j,m]=pairs[k];for(int d=0;d<=min(left[i],left[j]);d++)if(m>>d&1){left[i]-=d;left[j]-=d;if(self(self,k+1))return true;left[i]+=d;left[j]+=d;}return false;
  };return dfs(dfs,0);
 }
 bool search(int m,int d,int empty,int f,int k,int delta,const Alive&A,int lastdefault=-1){
  if(++nodes>limit){aborted=true;return false;}
  int n=selected.size(),remaining=N-n;
  if(empty>3||f>base.Ftarget||delta>2*base.D||delta+remaining*base.D<2*base.D||pc(ALL^m)<max(0,8-(n-empty)))return false;
  if(n==N){if(m!=ALL||d!=base.a.width-1||f!=base.Ftarget||delta!=2*base.D||!deficitgraph())return false;leaves++;return true;}
  const vector<int>*choices;int role=OTHER;
  if(k<(int)base.order.size()){
   if(!base.dfs(m,d,empty,f,k,delta)){packfail++;return false;}role=base.order[k];choices=&roles[role];
  }else if(m!=ALL){choices=&bybit[__builtin_ctz((unsigned)(ALL^m))];}
  else choices=&defaults;
  for(int id:*choices){
   const auto&x=c[id];if((x.m&m)||(x.d&d)||f+x.f>base.Ftarget||empty+!x.m>3||delta+x.delta>2*base.D)continue;
   if(role==OTHER&&m==ALL&&id<lastdefault)continue;
   array<int,N>lo,hi;int slo,shi;if(!pairadd(id,lo,hi,slo,shi))continue;
   Alive B;if(!extendalive(id,A,B))continue;
   auto oldlo=mindeg,oldhi=maxdeg;int os=totalmin,ot=totalmax;mindeg=lo;maxdeg=hi;totalmin=slo;totalmax=shi;selected.push_back(id);
   bool pass=search(m|x.m,d|x.d,empty+!x.m,f+x.f,k+(role!=OTHER),delta+x.delta,B,(role==OTHER&&m==ALL)?id:-1);
   if(pass)return true;selected.pop_back();mindeg=oldlo;maxdeg=oldhi;totalmin=os;totalmax=ot;if(aborted)return false;
  }
  return false;
 }
 bool run(){if(!build())return false;Alive A;for(int z=0;z<Z;z++){A[z].resize(base.states[z].size());iota(A[z].begin(),A[z].end(),0);}return search(0,0,0,0,0,0,A);}
};
int main(int argc,char**argv){
 if(argc<3)return 2;for(int r=0;r<N;r++)for(int s=r;s<N;s++)slots.push_back({r,s,r==s?r-1:r+s-5});
 ifstream in(argv[1]);vector<Vec>S;Vec ss;while(in>>ss[0]){for(int z=1;z<Z;z++)in>>ss[z];S.push_back(ss);}assert(S.size()==1479);
 ifstream led(argv[2]);string ln;int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):100000,idx=0;long long limit=argc>5?atoll(argv[5]):1000000;int ex=0,pass=0,unk=0;
 while(getline(led,ln)){
  istringstream is(ln);int i,dd,w,id;is>>i>>dd>>w;Input a(S.at(i),dd);
  while(is>>id){int j=idx++;if(j<lo||j>=hi)continue;int q=id;Vec costs;for(int z=Z-1;z>=0;z--){costs[z]=q%6;q/=6;}assert(accumulate(costs.begin(),costs.end(),q)==5);Matcher m(a,w,q,costs,limit);bool ok=m.run();
   const char*status=ok?"PASS":m.aborted?"UNKNOWN":"EXCLUDE";ex+=!ok&&!m.aborted;pass+=ok;unk+=m.aborted;
   cout<<j<<' '<<i<<' '<<dd<<' '<<w<<' '<<id<<' '<<status<<' '<<m.c.size()<<' '<<m.nodes<<' '<<m.matchfail<<' '<<m.pairfail<<' '<<m.slotfail<<' '<<m.packfail<<' '<<m.paircache.size()<<' '<<m.base.a.rows.size();
   if(ok)for(int k:m.selected){const auto&x=m.c[k];cout<<' '<<x.m<<':'<<x.d<<':'<<x.role<<':'<<x.f<<':'<<x.delta;}
   cout<<'\n'<<flush;
  }
 }
 cerr<<"allocations "<<ex+pass+unk<<" excluded "<<ex<<" pass "<<pass<<" unknown "<<unk<<'\n';
}
