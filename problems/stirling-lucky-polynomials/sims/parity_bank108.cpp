// Agent108: parity-sensitive chain-bank transport, adapted from A121 exact solver.
// Fixed absolute virtual BA probability GN/GD; alternate unmatched-position gains.
#define main projector_main
#include "projected_lucky121.cpp"
#undef main
#include <boost/multiprecision/cpp_int.hpp>
#include <immintrin.h>
#include <limits>
#include "credit-support121.hpp"
using U256=boost::multiprecision::uint256_t;
using A=vector<u128>;
const u64 PREC=1000000000;u64 Q=1000;
int M,R;u64 GN,GD;
Projector *P;
vector<u64> rk[4][MAX+1];unsigned char popc[65536];int chunks;
void init_rank(){chunks=(2*M+15)/16;for(unsigned x=0;x<65536;x++)popc[x]=__builtin_popcount(x);for(int c=0;c<chunks;c++)for(int j=0;j<=M;j++){auto&v=rk[c][j];v.resize(65536);for(unsigned x=1;x<65536;x++){unsigned y=x;int k=j;u64 s=0;while(y&&k<M){int p=16*c+__builtin_ctz(y);y&=y-1;if(p<=2*MAX+2)s+=ball[p][++k];else k++;}v[x]=s;}}}
inline u64 rankmask(u64 x){u64 z=0;int j=0;for(int c=0;c<chunks;c++){unsigned y=(x>>(16*c))&65535;z+=rk[c][j][y];j+=popc[y];}return z;}
inline u64 lowmask(int h){return (u64(1)<<h)-1;}
inline u64 prefix(u64 x,int h){return _pdep_u64(lowmask(h),x);}
inline u64 sz(int h){return ball[M+h][h];}
template<class F> void gen(int i,int lim,u64 mask,F& fn){if(!i){fn(mask);return;}for(int p=2*i;p<=lim;p++)gen(i-1,p-1,mask|(u64(1)<<(p-1)),fn);}
vector<u64> masks(int h){vector<u64> a;a.reserve(sz(h));auto f=[&](u64 x){assert(rankmask(x)==a.size());a.push_back(x);};gen(h,M+h,0,f);assert(a.size()==sz(h));return a;}
int possum(u64 x){int a=0;while(x){a+=__builtin_ctzll(x)+1;x&=x-1;}return a;}
inline u128 sumv(const A& a){return accumulate(a.begin(),a.end(),u128(0));}
// All cached files are written and read only within this invocation; no prior file is trusted.
map<pair<int,int>,string> cache;string work;
A project(int e,int h){assert(e>=1&&e<=M);auto key=make_pair(e,h);u64 count=sz(h);A a(count);auto start=chrono::steady_clock::now();auto it=cache.find(key);if(it!=cache.end()){FILE*f=fopen(it->second.c_str(),"rb");assert(f&&fread(a.data(),sizeof(u128),count,f)==count&&fgetc(f)==EOF);fclose(f);}else{u64 seen=0;Z sum=0;vector<unsigned char> used(count);P->enumerate(h,[&](u64 rank,u64 mask,const Z& z){assert(rank<count&&!used[rank]&&rank==rankmask(mask));used[rank]=1;seen++;sum+=z;a[rank]=to128(P->extract(z,e))*Q;});assert(seen==count&&sum==P->T(M,M));if(!work.empty()){string path=work+".h"+to_string(h)+".e"+to_string(e);FILE*f=fopen(path.c_str(),"wb");assert(f&&fwrite(a.data(),sizeof(u128),count,f)==count);fclose(f);cache[key]=path;}cerr<<"project M="<<M<<" h="<<h<<" e="<<e<<" count="<<count<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}assert(sumv(a)==to128(P->extract(P->T(M,M),e))*Q);return a;}
int bnd(int s,int e){return 2*((s+e-R)/2);}
int hval(int s,int e){return min(M,bnd(s,e)+2);}
u128 muldiv(u128 x,u64 y,u64 z,bool up=false){assert(z);if(y==0)return 0;u128 extra=up?z-1:0;if(x<=(~u128(0)-extra)/y)return (x*y+extra)/z;U256 v=U256(x)*y+extra;v/=z;assert(v<=U256(~u128(0)));return static_cast<u128>(v);}
struct Router{
 int h,b;A& cap;CreditSupport121 support;u64 edges=0,tries=0;int worst=0;int S[MAX],T[MAX];u128 left=0;
 Router(int h_,int b_,A& v):h(h_),b(b_),cap(v),support(v){}
 void tryt(u64 mask,int md){if(!left)return;tries++;u64 j=rankmask(mask);assert(j<cap.size());if(!cap[j])return;u128 num=1,den=1;int D=0;bool overflow=false;for(int i=0;i<b;i++){if(i<h)D=max(D,T[i]-S[i]);int B0=max(M+i,2*M+1-T[min(i,h-1)]);if(num>~u128(0)/(B0+D)||den>~u128(0)/B0){overflow=true;break;}num*=B0+D;den*=B0;}
  u64 cq;if(!overflow&&num<=(~u128(0)-(den-1))/PREC){u128 cost=(num*PREC+den-1)/den;if(cost>numeric_limits<u64>::max())return;cq=u64(cost);}else{boost::multiprecision::cpp_int n=1,d=1;D=0;for(int i=0;i<b;i++){if(i<h)D=max(D,T[i]-S[i]);int B0=max(M+i,2*M+1-T[min(i,h-1)]);n*=B0+D;d*=B0;}boost::multiprecision::cpp_int cost=(n*PREC+d-1)/d;if(cost>numeric_limits<u64>::max())return;cq=static_cast<u64>(cost);}assert(cq>=PREC);
  u128 a=min(left,muldiv(cap[j],PREC,cq));if(!a)return;u128 z=muldiv(a,cq,PREC,true);assert(z<=cap[j]);cap[j]-=z;if(cap[j]<100){cap[j]=0;support.erase(j);}left-=a;edges++;worst=max(worst,md);
 }
 // Search a box of coordinate displacements <=d exactly once.
 void box(int i,int next,int d,bool got,u64 mask,u64 off){
  if(!left)return;
  if(i<0){if(got)tryt(mask,d);return;}
  int lo=max(S[i],2*(i+1)),hi=min({M+i+1,next-1,S[i]+d});
  for(int x=lo;x<=hi&&left;x++){u64 base=off+ball[x-1][i+1],cnt=ball[x-1][i];if(!support.any(base,base+cnt))continue;T[i]=x;box(i-1,x,d,got||x-S[i]==d,mask|(u64(1)<<(x-1)),base);}
 }
 bool route(u64 mask,u128 a){left=a;u64 x=mask;for(int i=0;i<h;i++){S[i]=T[i]=__builtin_ctzll(x)+1;x&=x-1;}tryt(mask,0);for(int d=1;d<=M&&left;d++)box(h-1,M+h+1,d,false,0,0);return !left;}

};

u128 satadd(u128 a,u128 b){return b>~u128(0)-a?~u128(0):a+b;}
u128 bankscale(u128 a,u64 gn,u64 gd){if(a<=~u128(0)/gn)return a*gn/gd;U256 z=U256(a)*gn/gd;return z>U256(~u128(0))?~u128(0):static_cast<u128>(z);}
u128 capsum(const A& a){u128 z=0;for(auto x:a)z=satadd(z,x);return z;}
pair<u64,u64> gain(int m,int d){
 // The first unmatched A is at position parity d+1. If d is even,
 // the flip is AA->BA; if odd it is BA->BB. Constant theta gives
 // both phase-specific bounds nondecreasing in absolute parent order.
 if(d%2==0)return {GN*u64(5*m*m+9*m+2),GD*u64((m+1)*(m+4))};
 return {GD*u64(2*m*(m+1)),GN*u64(5*m*m+9*m+2)};
}
// Finite minimum of the phase-specific state-sensitive kernel bound.
pair<u64,u64> stategain(int b,int d,u64 mask){
 auto best=pair<u64,u64>{numeric_limits<u64>::max(),1};
 for(int t=b;;t+=2){
  int m=M+t,idx=min(t,b+1)+1,H=m+1;bool global=idx>M;
  if(!global){u64 v=prefix(mask,idx);assert(__builtin_popcountll(v)==idx);int x=64-__builtin_clzll(v);H=min(H,x+2*t);global=(H==m+1 && t>=b+1);}
  u64 q=2*m+1,h=H,yn=h*(2*q-h+1),zn=2*(q-h)*(h+1);
  pair<u64,u64> g=d%2==0?make_pair(GN*(yn+zn),GD*h*(h+3)):make_pair(GD*2*(q-h)*(m+1),GN*(yn+2*(q-h)*(m+2)));
  if(u128(g.first)*best.second<u128(best.first)*g.second)best=g;
  if(global)break;
  assert(t<=M+2);
 }
 return best;
}
bool run(int s,bool sumorder){
 int ehi=R+s,elo=max(1,R-s);if(ehi>M)return true;A bank;int oldh=0;auto start=chrono::steady_clock::now();
 for(int e=ehi;e>=elo;e--){int h=hval(s,e);A cap=e==1?A(sz(h)):project(e-1,h);
  if(!bank.empty()){
   auto [gn,gd]=gain(M+bnd(s,e),s+e-R);assert(gn>=gd);
   if(h!=oldh){A lower(sz(h));auto ms=masks(oldh);assert(ms.size()==bank.size());for(u64 i=0;i<ms.size();i++){auto j=rankmask(prefix(ms[i],h));lower[j]=satadd(lower[j],bank[i]);}bank.swap(lower);}
   assert(bank.size()==cap.size());auto gms=masks(h);for(u64 i=0;i<cap.size();i++)if(bank[i]){auto [xn,xd]=stategain(bnd(s,e),s+e-R,gms[i]);assert(u128(xn)*gd>=u128(gn)*xd);cap[i]=satadd(cap[i],bankscale(bank[i],xn,xd));}A().swap(bank);
  }
  A rem=project(e,h);u128 initial=capsum(cap),rsum=sumv(rem);if(initial<rsum){cerr<<"FAIL s "<<s<<" e "<<e<<" scalar bank\n";return false;}
  auto ms=masks(h);Router router(h,bnd(s,e),cap);bool ok=true;u64 failed=0;auto act=[&](u64 i){if(rem[i]&&!router.route(ms[i],rem[i])){ok=false;failed=i;}};
  if(sumorder){vector<vector<u64>> bucket(2*M*M+1);for(u64 i=0;i<ms.size();i++)if(rem[i])bucket[possum(ms[i])].push_back(i);for(int k=int(bucket.size())-1;k>=0&&ok;k--)for(auto it=bucket[k].rbegin();it!=bucket[k].rend()&&ok;)act(*it++);}else for(u64 i=rem.size();i-->0&&ok;)act(i);
  if(!ok){cerr<<"FAIL s "<<s<<" e "<<e<<" source mask "<<ms[failed]<<" left "<<str128(router.left)<<" edges "<<router.edges<<" tries "<<router.tries<<" initial "<<str128(initial)<<" remaining "<<str128(capsum(cap))<<" rem total "<<str128(rsum)<<"\n";return false;}
  cerr<<"s "<<s<<" e "<<e<<" h "<<h<<" states "<<rem.size()<<" source "<<str128(rsum)<<" edges "<<router.edges<<" maxD "<<router.worst<<" tries "<<router.tries<<" bank "<<str128(capsum(cap))<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";bank.swap(cap);oldh=h;
 }
 cerr<<"PASS s "<<s<<"\n";return true;
}
int main(int argc,char**argv){assert(argc>=8);M=atoi(argv[1]);R=atoi(argv[2]);GN=stoull(argv[3]);GD=stoull(argv[4]);int s0=atoi(argv[5]),s1=atoi(argv[6]);work=argv[7];bool sumorder=argc<=8||atoi(argv[8]);assert(M>=1&&M<=MAX&&R>=1&&R<=M&&GN>0&&GN<GD&&GD<=1000000);auto ge=gain(M,0),go=gain(M,1);assert(ge.first>=ge.second&&go.first>=go.second);init_binom();init_rank();Projector p(M);P=&p;Q=M>=28?100:1000;assert(p.T(M,M)>0);Z rowsum=0,df=1;for(int e=1;e<=M;e++){Z v=p.extract(p.T(M,M),e);rowsum+=v;df*=2*e-1;assert(to128(v)<=~u128(0)/Q);}assert(rowsum==df);if(M==26&&R==11){assert(p.extract(p.T(M,M),10)==Z("651402320899970885770256542868857"));assert(p.extract(p.T(M,M),11)==Z("672963331727011265370036326603665"));}if(M==28&&R==12){assert(p.extract(p.T(M,M),11)==Z("1936494807549479234262428072933857518"));assert(p.extract(p.T(M,M),12)==Z("1793563115168068155034744081238530602"));}bool ok=true;for(int s=s1;s>=s0;s--){if(!run(s,sumorder)){ok=false;break;}}for(const auto& [key,path]:cache)remove(path.c_str());return !ok;}
