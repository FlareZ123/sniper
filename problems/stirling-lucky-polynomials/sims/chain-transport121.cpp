// A121 generalized transport, adapted from A137. Build without -DNDEBUG.
#define main seed_main
#include "chain-seed137.cpp"
#undef main
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
#include <immintrin.h>
#include <limits>
using V=vector<u64>;
int M=16,R=7;
const u64 Q=100,PREC=1000000000;
u64 RN=1,RD=1,GN=5,GD=4;
string base="/tmp/seed16";
u64 *rows;u32 *fullmasks;u64 nfull;
void *mapfile(const string &p,size_t size){
 int fd=open(p.c_str(),O_RDONLY);assert(fd>=0);struct stat st{};assert(fstat(fd,&st)==0);assert(size_t(st.st_size)==size);
 void *a=mmap(nullptr,size,PROT_READ,MAP_PRIVATE,fd,0);assert(a!=MAP_FAILED);close(fd);return a;
}
u32 prefix(u32 x,int h){return _pdep_u32(lowmask(h),x);}
u64 sz(int h){return B[M+h][h];}
V project(int e,int h){
 assert(e>=1&&e<=M&&h>=2&&h<=M);
 V v(sz(h));
 if(h==M){for(u64 i=0;i<nfull;i++)v[i]=rows[i*M+M-e]*Q;}
 else for(u64 i=0;i<nfull;i++){auto a=rows[i*M+M-e];if(a)v[rankmask(prefix(fullmasks[i],h))]+=a*Q;}
 return v;
}
vector<u32> masks(int h){
 vector<u32> v;v.reserve(sz(h));auto fn=[&](u32 x){assert(rankmask(x)==v.size());v.push_back(x);};gen(h,M+h,0,fn);assert(v.size()==sz(h));return v;
}
int possum(u32 x){int a=0;while(x){a+=__builtin_ctz(x)+1;x&=x-1;}return a;}
int bnd(int s,int e){return 2*((s+e-R)/2);}
int hval(int s,int e){return min(M,bnd(s,e)+2);}
u64 sumv(const V &v){return accumulate(v.begin(),v.end(),u64(0));}
struct Router{
 int h,b;V &cap;u64 edges=0;int worst=0;u64 tries=0;
 int S[16],T[16];u64 left=0;
 Router(int h_,int b_,V &v):h(h_),b(b_),cap(v){}
 void tryt(u32 mask,int md){
  if(!left)return;tries++;
  auto j=rankmask(mask);assert(j<cap.size());
  if(!cap[j])return;
  u128 num=1,den=1;int D=0;
  for(int i=0;i<b;i++){if(i<h)D=max(D,T[i]-S[i]);num*=M+i+D;den*=M+i;}
  num*=RN;den*=RD;
  if(num>(~u128(0)-(den-1))/PREC)return;
  u64 cq=u64((num*PREC+den-1)/den);
  assert(u128(cq)*den>=num*PREC&&cq>=PREC);
  u64 a=min(left,u64(u128(cap[j])*PREC/cq));
  if(!a)return;
  u64 z=u64((u128(a)*cq+PREC-1)/PREC);
  assert(z<=cap[j]&&u128(z)*PREC>=u128(a)*cq);
  cap[j]-=z;left-=a;edges++;worst=max(worst,md);
 }
 void rec(int i,int last,int d,int remain,bool got,u32 mask){
  if(!left)return;
  if(i==h){if(remain==0&&got)tryt(mask,d);return;}
  if(remain<0||remain>(h-i)*d)return;
  int low=max(S[i],last+1),high=min({M+i+1,S[i]+d,S[i]+remain});
  for(int x=low;x<=high&&left;x++){
   T[i]=x;rec(i+1,x,d,remain-(x-S[i]),got||x-S[i]==d,mask|(u32(1)<<(x-1)));
  }
 }
 bool route(u32 mask,u64 a){
  left=a;u32 x=mask;for(int i=0;i<h;i++){S[i]=T[i]=__builtin_ctz(x)+1;x&=x-1;}
  tryt(mask,0);
  for(int d=1;d<=M&&left;d++){
   for(int ds=d;ds<=h*d&&left;ds++){
    rec(0,0,d,ds,false,0);
   }
  }
  return !left;
 }
};
bool run(int s,bool sumorder){
 int ehi=min(M,R+s),elo=max(1,R-s);
 if(ehi<R+s)return true; // all sources can use a tail flip
 V prev;int oldh=0;auto start=chrono::steady_clock::now();
 for(int e=ehi;e>=elo;e--){
  int h=hval(s,e);V rem(sz(h));
  if(e==ehi)rem=project(e,h);
  else{
   int hp=hval(s,e+1);assert(hp==oldh&&prev.size()==sz(hp));
   V cur=project(e,hp);auto ms=masks(hp);u64 tail=0;
   for(u64 i=0;i<cur.size();i++){
    u64 a=cur[i],z=min(a,u64(u128(prev[i])*GN*RD/(GD*RN)));
    assert((u128(GD)*RN*z+GN*RD-1)/(GN*RD)<=prev[i]);
    tail+=z;rem[rankmask(prefix(ms[i],h))]+=a-z;
   }
   cerr<<"s "<<s<<" e "<<e<<" tail "<<tail<<" rem "<<sumv(rem)<<"\n";
   V().swap(prev);
  }
  if(!sumv(rem)){cerr<<"PASS s "<<s<<" all remaining ranks use tail flips\n";return true;}
  if(e==1){cerr<<"FAIL s "<<s<<" bottom rank1 rem "<<sumv(rem)<<"\n";return false;}
  V cap=project(e-1,h);u64 initial=sumv(cap),rsum=sumv(rem);
  if(u128(initial)*RD<u128(rsum)*RN){cerr<<"FAIL s "<<s<<" e "<<e<<" scalar capacity\n";return false;}
  auto ms=masks(h);Router r(h,bnd(s,e),cap);
  bool ok=true;u64 failed=0;
  auto act=[&](u64 i){if(rem[i]&&!r.route(ms[i],rem[i])){ok=false;failed=i;}};
  if(sumorder){
   // Counting-sort by coordinate sum, then descending colex within each bucket.
   vector<vector<u32>> bucket(2*M*M+1);
   for(u64 i=0;i<ms.size();i++)if(rem[i])bucket[possum(ms[i])].push_back(u32(i));
   for(int k=int(bucket.size())-1;k>=0&&ok;k--)for(auto it=bucket[k].rbegin();it!=bucket[k].rend()&&ok;it++)act(*it);
  }else for(u64 i=rem.size();i-->0&&ok;)act(i);
  if(!ok){cerr<<"FAIL s "<<s<<" e "<<e<<" source mask "<<ms[failed]<<" left "<<r.left<<" edges "<<r.edges<<" tries "<<r.tries<<" initial "<<initial<<" used "<<initial-sumv(cap)<<" rem total "<<rsum<<"\n";return false;}
  cerr<<"s "<<s<<" e "<<e<<" h "<<h<<" states "<<rem.size()<<" prefix source "<<rsum<<" edges "<<r.edges<<" maxD "<<r.worst<<" tries "<<r.tries<<" spare "<<sumv(cap)<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
  prev.swap(cap);oldh=h;
 }
 cerr<<"PASS s "<<s<<"\n";return true;
}
int main(int argc,char**argv){
 assert(argc>=7);base=argv[1];M=atoi(argv[2]);R=atoi(argv[3]);GN=stoull(argv[4]);GD=stoull(argv[5]);int s0=atoi(argv[6]),s1=argc>7?atoi(argv[7]):M-R;bool sumorder=argc<=8||atoi(argv[8]);
 assert(M>=2&&M<=16&&R>=1&&R<=M&&GN>=GD&&GD>0&&2*s1<=18);
 assert(u128(GN)*10*(M+1)*(M+4)<=u128(GD)*3*(5*M*M+9*M+2));assert(u128(GN)*3*(5*M*M+9*M+2)<=u128(GD)*20*M*(M+1));
 init();nfull=catalan(M);rows=(u64*)mapfile(base+".rows",nfull*M*sizeof(u64));fullmasks=(u32*)mapfile(base+".masks",nfull*sizeof(u32));
 bool ok=true;for(int s=s0;s<=s1;s++)ok=run(s,sumorder)&&ok;
 return !ok;
}
