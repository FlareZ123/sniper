// Exact projected chain transport without full Catalan table, A121.
#define main projector_main
#include "projected_lucky121.cpp"
#undef main
#include <boost/multiprecision/cpp_int.hpp>
#include <immintrin.h>
#include <limits>
using U256=boost::multiprecision::uint256_t;
using A=vector<u128>;
const u64 PREC=1000000000,Q=1000;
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
 int h,b;A& cap;u64 edges=0,tries=0;int worst=0;int S[MAX],T[MAX];u128 left=0;
 Router(int h_,int b_,A& v):h(h_),b(b_),cap(v){}
 void tryt(u64 mask,int md){if(!left)return;tries++;u64 j=rankmask(mask);assert(j<cap.size());if(!cap[j])return;u128 num=1,den=1;int D=0;bool overflow=false;for(int i=0;i<b;i++){if(i<h)D=max(D,T[i]-S[i]);if(num>~u128(0)/(M+i+D)||den>~u128(0)/(M+i)){overflow=true;break;}num*=M+i+D;den*=M+i;}
  u64 cq;if(!overflow&&num<=(~u128(0)-(den-1))/PREC){u128 cost=(num*PREC+den-1)/den;if(cost>numeric_limits<u64>::max())return;cq=u64(cost);}else{boost::multiprecision::cpp_int n=1,d=1;D=0;for(int i=0;i<b;i++){if(i<h)D=max(D,T[i]-S[i]);n*=M+i+D;d*=M+i;}boost::multiprecision::cpp_int cost=(n*PREC+d-1)/d;if(cost>numeric_limits<u64>::max())return;cq=static_cast<u64>(cost);}assert(cq>=PREC);
  u128 a=min(left,muldiv(cap[j],PREC,cq));if(!a)return;u128 z=muldiv(a,cq,PREC,true);assert(z<=cap[j]);cap[j]-=z;left-=a;edges++;worst=max(worst,md);
 }
 void rec(int i,int last,int d,int remain,bool got,u64 mask){if(!left)return;if(i==h){if(remain==0&&got)tryt(mask,d);return;}if(remain<0||remain>(h-i)*d)return;int lo=max(S[i],last+1),hi=min({M+i+1,S[i]+d,S[i]+remain});for(int x=lo;x<=hi&&left;x++){T[i]=x;rec(i+1,x,d,remain-(x-S[i]),got||x-S[i]==d,mask|(u64(1)<<(x-1)));}}
 bool route(u64 mask,u128 a){left=a;u64 x=mask;for(int i=0;i<h;i++){S[i]=T[i]=__builtin_ctzll(x)+1;x&=x-1;}tryt(mask,0);for(int d=1;d<=M&&left;d++)for(int ds=d;ds<=h*d&&left;ds++)rec(0,0,d,ds,false,0);return !left;}
};
bool run(int s,bool sumorder){int ehi=min(M,R+s),elo=max(1,R-s);if(ehi<R+s)return true;A prev;int oldh=0;auto start=chrono::steady_clock::now();for(int e=ehi;e>=elo;e--){int h=hval(s,e);A rem(sz(h));if(e==ehi)rem=project(e,h);else{int hp=hval(s,e+1);assert(hp==oldh&&prev.size()==sz(hp));A cur=project(e,hp);auto ms=masks(hp);u128 tail=0;for(u64 i=0;i<cur.size();i++){u128 a=cur[i],z=min(a,muldiv(prev[i],GN,GD));assert(muldiv(z,GD,GN,true)<=prev[i]);tail+=z;rem[rankmask(prefix(ms[i],h))]+=a-z;}cerr<<"s "<<s<<" e "<<e<<" tail "<<str128(tail)<<" rem "<<str128(sumv(rem))<<"\n";A().swap(prev);}u128 rsum=sumv(rem);if(!rsum){cerr<<"PASS s "<<s<<" all remaining ranks use tail flips\n";return true;}if(e==1){cerr<<"FAIL s "<<s<<" bottom rank1 rem "<<str128(rsum)<<"\n";return false;}A cap=project(e-1,h);u128 initial=sumv(cap);if(initial<rsum){cerr<<"FAIL s "<<s<<" e "<<e<<" scalar capacity\n";return false;}auto ms=masks(h);Router router(h,bnd(s,e),cap);bool ok=true;u64 failed=0;auto act=[&](u64 i){if(rem[i]&&!router.route(ms[i],rem[i])){ok=false;failed=i;}};if(sumorder){vector<vector<u64>> bucket(2*M*M+1);for(u64 i=0;i<ms.size();i++)if(rem[i])bucket[possum(ms[i])].push_back(i);for(int k=int(bucket.size())-1;k>=0&&ok;k--)for(auto it=bucket[k].rbegin();it!=bucket[k].rend()&&ok;it++)act(*it);}else for(u64 i=rem.size();i-->0&&ok;)act(i);if(!ok){cerr<<"FAIL s "<<s<<" e "<<e<<" source mask "<<ms[failed]<<" left "<<str128(router.left)<<" edges "<<router.edges<<" tries "<<router.tries<<" initial "<<str128(initial)<<" used "<<str128(initial-sumv(cap))<<" rem total "<<str128(rsum)<<"\n";return false;}cerr<<"s "<<s<<" e "<<e<<" h "<<h<<" states "<<rem.size()<<" prefix source "<<str128(rsum)<<" edges "<<router.edges<<" maxD "<<router.worst<<" tries "<<router.tries<<" spare "<<str128(sumv(cap))<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";prev.swap(cap);oldh=h;}cerr<<"PASS s "<<s<<"\n";return true;}
int main(int argc,char**argv){assert(argc>=8);M=atoi(argv[1]);R=atoi(argv[2]);GN=stoull(argv[3]);GD=stoull(argv[4]);int s0=atoi(argv[5]),s1=atoi(argv[6]);work=argv[7];bool sumorder=argc<=8||atoi(argv[8]);assert(M>=1&&M<=MAX&&R>=1&&R<=M&&GN>=GD&&GD>0);assert(u128(GN)*10*(M+1)*(M+4)<=u128(GD)*3*(5*M*M+9*M+2));assert(u128(GN)*3*(5*M*M+9*M+2)<=u128(GD)*20*M*(M+1));init_binom();init_rank();Projector p(M);P=&p;assert(p.T(M,M)>0&&to128(fact2(M))<~u128(0)/Q);bool ok=true;for(int s=s0;s<=s1;s++)ok=run(s,sumorder)&&ok;for(const auto& [key,path]:cache)remove(path.c_str());return !ok;}
