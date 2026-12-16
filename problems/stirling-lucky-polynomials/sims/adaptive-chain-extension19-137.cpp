#define main t17_main
#include "adaptive-chain-transport17-137.cpp"
#undef main
using W=vector<u128>;
constexpr int M2=19,r2=9;
u64 sz2(int h){return B[M2+h][h];}
u64 update_prefix(u64 x,int g,int keep){
 u64 low=x&lowmask(g),high=(x&~lowmask(g))<<2;
 u64 y=low|high|(u64(3)<<g);y&=y-1;return prefix(y,keep);
}
W P19[11];
void build(){
 for(int e=7;e<=10;e++)P19[e].resize(sz2(4));
 V p[11];for(int e=5;e<=10;e++)p[e]=project(e,6);
 u64 i=0;
 auto fn=[&](u64 x){
  int h=__builtin_ctzll(x)+1;
  for(int g=0;g<=34;g++){
   int a=g<h;u64 y=update_prefix(x,g,5);int h1=__builtin_ctzll(y)+1;
   for(int f=0;f<=36;f++){
    int d=a+(f<h1);u64 z=update_prefix(y,f,4);u32 j=rankmask(z);assert(j<sz2(4));
    for(int e=7;e<=10;e++)P19[e][j]+=p[e-d][i];
   }
  }
  i++;
 };
 gen(6,M+6,0,fn);assert(i==sz(6));
 for(int e=7;e<=10;e++){u128 total=0;for(auto a:P19[e])total+=a;cerr<<"M19 e "<<e<<" total "<<dec(total)<<" (scaled Q=4)\n";}
}
u128 sumw(const W &w){u128 a=0;for(auto x:w)a+=x;return a;}
W p19(int e,int h){
 assert(e>=7&&e<=10&&(h==2||h==4));
 if(h==4)return P19[e];
 W out(sz2(2));u64 i=0;auto fn=[&](u64 x){out[rankmask(prefix(x,2))]+=P19[e][i++];};gen(4,M2+4,0,fn);assert(i==sz2(4));return out;
}
struct Router19{
 int h,b;W &cap;u64 edges=0,tries=0;int worst=0;
 int S[4],T[4];u128 left=0;
 Router19(int h_,int b_,W &c):h(h_),b(b_),cap(c){}
 void tryt(u64 mask,int md){
  if(!left)return;tries++;
  auto j=rankmask(mask);assert(j<cap.size());if(!cap[j])return;
  u128 num=RN,den=RD;int D=0;
  for(int i=0;i<b;i++){D=max(D,T[i]-S[i]);num*=M2+i+D;den*=M2+i;}
  u128 cq=(num*PREC+den-1)/den;assert(cq*den>=num*PREC);
  u128 z=min(left,cap[j]*PREC/cq);if(!z)return;
  u128 debit=(z*cq+PREC-1)/PREC;assert(debit<=cap[j]&&debit*PREC>=z*cq);
  cap[j]-=debit;left-=z;edges++;worst=max(worst,md);
 }
 void rec(int i,int last,int d,int remain,bool got,u64 mask){
  if(!left)return;
  if(i==h){if(!remain&&got)tryt(mask,d);return;}
  if(remain<0||remain>(h-i)*d)return;
  int low=max(S[i],last+1),high=min({M2+i+1,S[i]+d,S[i]+remain});
  for(int x=low;x<=high&&left;x++){T[i]=x;rec(i+1,x,d,remain-(x-S[i]),got||x-S[i]==d,mask|(u64(1)<<(x-1)));}
 }
 bool route(u64 mask,u128 a){
  left=a;u64 x=mask;for(int i=0;i<h;i++){S[i]=T[i]=__builtin_ctzll(x)+1;x&=x-1;}
  tryt(mask,0);
  for(int d=1;d<=M2&&left;d++)for(int ds=d;ds<=h*d&&left;ds++)rec(0,0,d,ds,false,0);
  return !left;
 }
};
bool run19(int s){
 W prev;int oldh=0;
 for(int e=r2+s;e>=r2-s;e--){
  int b=2*((s+e-r2)/2),h=b+2;W rem(sz2(h));
  if(e==r2+s)rem=p19(e,h);
  else{
   int hp=2*((s+e+1-r2)/2)+2;assert(hp==oldh);
   W cur=p19(e,hp);u64 i=0;u128 tail=0;
   auto fn=[&](u64 x){u128 a=cur[i],z=min(a,prev[i]*5*RD/(4*RN));assert((4*RN*z+5*RD-1)/(5*RD)<=prev[i]);tail+=z;rem[rankmask(prefix(x,h))]+=a-z;i++;};gen(hp,M2+hp,0,fn);
   assert(i==cur.size());cerr<<"M19 s "<<s<<" e "<<e<<" tail "<<dec(tail)<<" rem "<<dec(sumw(rem))<<"\n";
  }
  if(!sumw(rem)){cerr<<"PASS M19 s "<<s<<" all remaining tail\n";return true;}
  W cap=p19(e-1,h);Router19 router(h,b,cap);
  vector<vector<u64>> bucket(2*M2*M2+1);auto fn=[&](u64 x){if(rem[rankmask(x)])bucket[possum(x)].push_back(x);};gen(h,M2+h,0,fn);
  for(int k=int(bucket.size())-1;k>=0;k--)for(auto it=bucket[k].rbegin();it!=bucket[k].rend();it++)if(!router.route(*it,rem[rankmask(*it)])){cerr<<"FAIL M19 s "<<s<<" e "<<e<<" mask "<<*it<<" left "<<dec(router.left)<<"\n";return false;}
  cerr<<"M19 s "<<s<<" e "<<e<<" h "<<h<<" prefix "<<dec(sumw(rem))<<" edges "<<router.edges<<" maxD "<<router.worst<<" spare "<<dec(sumw(cap))<<"\n";prev.swap(cap);oldh=h;
 }
 cerr<<"PASS M19 s "<<s<<"\n";return true;
}
int main(int argc,char**argv){
 if(argc>1)base=argv[1];if(argc>2)RN=stoull(argv[2]);if(argc>3)RD=stoull(argv[3]);
 assert(RN>=RD&&RN*4<=RD*5);init();build();bool a=run19(0),b=run19(1);return a&&b?0:1;
}
