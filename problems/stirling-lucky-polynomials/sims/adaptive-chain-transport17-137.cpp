#include "adaptive-chain-common137.hpp"
using V=vector<u64>;
const int M=17,r=8;
const u64 Q=4,PREC=1000000000;
u64 RN=1,RD=1;
string base="/tmp/proj17";
u64 sz(int h){return B[M+h][h];}
int hmax(int e){return min(M,2*((M-r+e+1-r)/2)+2);}
V project(int e,int h){
 assert(e>=1&&e<=M&&h>=2&&h<=hmax(e));
 int hp=hmax(e);u64 num=sz(hp);
 string p=base+"-e"+to_string(e)+"-h"+to_string(hp)+".bin";
 auto *v=(u64*)mapfile(p,num*sizeof(u64));
 V out(sz(h));
 if(h==hp)memcpy(out.data(),v,num*sizeof(u64));
 else{
  u64 i=0;auto fn=[&](u64 x){out[rankmask(prefix(x,h))]+=v[i++];};gen(hp,M+hp,0,fn);assert(i==num);
 }
 munmap(v,num*sizeof(u64));return out;
}
int possum(u64 x){int a=0;while(x){a+=__builtin_ctzll(x)+1;x&=x-1;}return a;}
int bnd(int s,int e){return 2*((s+e-r)/2);}
int hval(int s,int e){return min(M,bnd(s,e)+2);}
u64 sumv(const V &v){return accumulate(v.begin(),v.end(),u64(0));}
struct Router{
 int h,b;V &cap;u64 edges=0;int worst=0;u64 tries=0;
 int S[18],T[18];u64 left=0;
 Router(int h_,int b_,V &v):h(h_),b(b_),cap(v){}
 void tryt(u64 mask,int md){
  if(!left)return;tries++;
  auto j=rankmask(mask);assert(j<cap.size());
  if(!cap[j])return;
  u128 num=1,den=1;int D=0;
  for(int i=0;i<b;i++){if(i<h)D=max(D,T[i]-S[i]);num*=M+i+D;den*=M+i;}
  num*=RN;den*=RD;
  if(num>(~u128(0)-den+1)/PREC)return; // discard an unrepresentable cost; no false capacity credit
  u64 cq=u64((num*PREC+den-1)/den);
  assert(u128(cq)*den>=num*PREC&&cq>=PREC);
  u64 a=min(left,u64(u128(cap[j])*PREC/cq));
  if(!a)return;
  u64 z=u64((u128(a)*cq+PREC-1)/PREC);
  assert(z<=cap[j]&&u128(z)*PREC>=u128(a)*cq);
  cap[j]-=z;left-=a;edges++;worst=max(worst,md);
 }
 void rec(int i,int last,int d,int remain,bool got,u64 mask){
  if(!left)return;
  if(i==h){if(remain==0&&got)tryt(mask,d);return;}
  if(remain<0||remain>(h-i)*d)return;
  int low=max(S[i],last+1),high=min({M+i+1,S[i]+d,S[i]+remain});
  for(int x=low;x<=high&&left;x++){
   T[i]=x;rec(i+1,x,d,remain-(x-S[i]),got||x-S[i]==d,mask|(u64(1)<<(x-1)));
  }
 }
 bool route(u64 mask,u64 a){
  left=a;u64 x=mask;for(int i=0;i<h;i++){S[i]=T[i]=__builtin_ctzll(x)+1;x&=x-1;}
  tryt(mask,0);
  for(int d=1;d<=M&&left;d++)for(int ds=d;ds<=h*d&&left;ds++)rec(0,0,d,ds,false,0);
  return !left;
 }
};
bool run(int s,bool sumorder){
 int ehi=min(M,r+s),elo=max(1,r-s);
 if(ehi<r+s)return true;
 V prev;int oldh=0;auto start=chrono::steady_clock::now();
 for(int e=ehi;e>=elo;e--){
  int h=hval(s,e);V rem;
  if(e==ehi)rem=project(e,h);
  else{
   int hp=hval(s,e+1);assert(hp==oldh&&prev.size()==sz(hp));
   V cur=project(e,hp);u64 tail=0;
   if(h==hp){
    for(u64 i=0;i<cur.size();i++){
     u64 a=cur[i],z=min(a,u64(u128(prev[i])*5*RD/(4*RN)));
     assert((u128(4)*RN*z+5*RD-1)/(5*RD)<=prev[i]);
     tail+=z;cur[i]-=z;
    }
    rem.swap(cur);
   }else{
    rem.resize(sz(h));u64 i=0;
    auto fn=[&](u64 x){
     u64 a=cur[i],z=min(a,u64(u128(prev[i])*5*RD/(4*RN)));
     assert((u128(4)*RN*z+5*RD-1)/(5*RD)<=prev[i]);
     tail+=z;rem[rankmask(prefix(x,h))]+=a-z;i++;
    };gen(hp,M+hp,0,fn);assert(i==cur.size());
   }
   cerr<<"s "<<s<<" e "<<e<<" tail "<<tail<<" rem "<<sumv(rem)<<"\n";
   V().swap(prev);
  }
  if(!sumv(rem)){cerr<<"PASS s "<<s<<" all remaining ranks use tail flips\n";return true;}
  if(e==1){cerr<<"FAIL s "<<s<<" bottom rank1 rem "<<sumv(rem)<<"\n";return false;}
  V cap=project(e-1,h);u64 initial=sumv(cap),rsum=sumv(rem);
  Router router(h,bnd(s,e),cap);bool ok=true;u64 failed=0;
  auto act=[&](u64 mask){if(!ok)return;u64 i=rankmask(mask);if(rem[i]&&!router.route(mask,rem[i])){ok=false;failed=mask;}};
  if(sumorder&&h<=12){
   vector<vector<u64>> bucket(2*M*M+1);auto fn=[&](u64 mask){if(rem[rankmask(mask)])bucket[possum(mask)].push_back(mask);};gen(h,M+h,0,fn);
   for(int k=int(bucket.size())-1;k>=0&&ok;k--)for(auto it=bucket[k].rbegin();it!=bucket[k].rend()&&ok;it++)act(*it);
  }else gen(h,M+h,0,act,true);
  if(!ok){cerr<<"FAIL s "<<s<<" e "<<e<<" source mask "<<failed<<" left "<<router.left<<" edges "<<router.edges<<" tries "<<router.tries<<" initial "<<initial<<" used "<<initial-sumv(cap)<<" rem total "<<rsum<<"\n";return false;}
  cerr<<"s "<<s<<" e "<<e<<" h "<<h<<" states "<<rem.size()<<" prefix source "<<rsum<<" edges "<<router.edges<<" maxD "<<router.worst<<" tries "<<router.tries<<" spare "<<sumv(cap)<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
  prev.swap(cap);oldh=h;
 }
 cerr<<"PASS s "<<s<<"\n";return true;
}
int main(int argc,char**argv){
 if(argc>1)base=argv[1];if(argc>2)RN=stoull(argv[2]);if(argc>3)RD=stoull(argv[3]);
 assert(RN>=RD&&RN*4<=RD*5&&RN<=100&&RD<=100);
 init();int s0=argc>4?atoi(argv[4]):1,s1=argc>5?atoi(argv[5]):9;bool sumorder=argc<=6||atoi(argv[6]);
 bool good=true;for(int s=s0;s<=s1;s++)if(!run(s,sumorder))good=false;
 return good?0:1;
}
