// Joint parity-fibre separators; proof in im-results/joint-parity-agent32.md.
#define main parity36_main
#include "parity_couple36.cpp"
#undef main
#include <cstring>

bool joint3(U e,U a,U b){
 int ex=0;bool last=false;
 for(int t=0;t<M;t++){
  ex+=int(e>>t&1)+int(a>>t&1)+int(b>>t&1)-1;
  if(ex>1||(ex==1&&last))return false;
  last=ex==1;
 }
 return ex==-1;
}
// rs: repeated singleton star (lane 2); otherwise repeated outside.
bool joint2(U e,U a,bool rs){
 int ex=rs?0:-1;
 for(int t=0;t<M;t++){
  int x=e>>t&1,y=a>>t&1;
  ex+=(rs?x+2*y:2*x+y)-1;
  if(ex>0&&(ex!=1||!x||!y||t+1>=M||((e|a)>>(t+1)&1)))return false;
 }
 return ex==-1;
}

// Exact earliest compatible parity type, or zero if none.
// kind 0: repeated outside; 1: repeated star; 2: three fibres,
// with e,a fixed and the second star to be chosen.
struct Earliest32{
 U e,a;int kind,pe[32]{},pa[32]{};
 signed char memo[32][12][2];
 Earliest32(U ee,U aa,int kk):e(ee),a(aa),kind(kk){
  for(int t=1;t<=M;t++){pe[t]=pe[t-1]+int(e>>(t-1)&1);pa[t]=pa[t-1]+int(a>>(t-1)&1);}
  memset(memo,-1,sizeof(memo));
 }
 bool transition(int t,int c,int prev,int bit,int &nc,int &np){
  // Append bit at zero-based position t, giving prefix length t+1.
  nc=c+bit;if(nc>K||nc+M-t-1<K)return false;
  if(bit&&((t+1-nc)&1))return false;
  int eb=e>>t&1,ab=a>>t&1;
  if(prev&&(bit||eb||(kind==2&&ab)))return false;
  int ex=kind==2?pe[t+1]+pa[t+1]+nc-t-1:
     kind==1?pe[t+1]+2*nc-t-1:2*pe[t+1]+nc-t-2;
  if(ex>1)return false;
  if(ex==1&&kind!=2&&(!eb||!bit))return false;
  np=ex==1;return true;
 }
 bool can(int t,int c,int prev){
  if(t==M)return c==K&&!prev;
  auto &z=memo[t][c][prev];if(z>=0)return z;
  for(int bit=1;bit>=0;bit--){int nc,np;if(transition(t,c,prev,bit,nc,np)&&can(t+1,nc,np)){z=1;return true;}}
  z=0;return false;
 }
 U get(){
  if(!can(0,0,0))return 0;
  U out=0;int c=0,prev=0;
  for(int t=0;t<M;t++){
   bool ok=false;
   for(int bit=1;bit>=0;bit--){int nc,np;if(transition(t,c,prev,bit,nc,np)&&can(t+1,nc,np)){
    if(bit)out|=1u<<t;
    c=nc;prev=np;ok=true;break;
   }}
   assert(ok);
  }
  assert(rnd(out,false)==out&&__builtin_popcount(out)==K);
  assert(kind==2?joint3(e,a,out):joint2(e,out,kind==1));
  return out;
 }
};
int type32(U a){if(!a)return -1;int i=stid[rankm(a)];assert(i>=0&&star[i]==a);return i;}
#ifdef AGENT32_CAPS
#include "parity_caps32.hpp"
U earliestPartner32(U e,U a,int k){return capsPartner32(e,a,k,K);}
#else
U earliestPartner32(U e,U a,int k){return Earliest32(e,a,k).get();}
#endif
void jointPairRows32(Writer &w){
 int counts[2]{},extra[2]{};
 for(int t=0;t<NY;t++)for(int k=0;k<2;k++){
  U a=earliestPartner32(ys[t],0,k);if(!a)continue;
  counts[k]++;extra[k]+=!pv(a,ys[t],1,k==1);
  w.row({{yvar(t),1},{type32(a)+k*NS,-1}});
 }
 cerr<<"JOINT PAIR rows "<<counts[0]<<" "<<counts[1]<<" beyond earliest deadline "<<extra[0]<<" "<<extra[1]<<"\n";
}
struct Search32{
 U e;const vector<I>&x;Option best;vector<int> order;
 Search32(U ee,const vector<I>&xx):e(ee),x(xx){best.cost=INT64_MAX;}
 void test(int a,int b){
  I c=x[a]+x[NS+b];if(c>=best.cost||!joint3(e,star[a],star[b]))return;
  best={a,NS+b,c};
 }
 // Fixed-lane optimum for nondecreasing x; always a valid row otherwise.
 void fixed(int i,bool lane){
  if(x[i+int(lane)*NS]>=best.cost)return;
  U b=earliestPartner32(e,star[i],2);if(!b)return;
  int j=type32(b);if(lane)test(j,i);else test(i,j);
 }
 Option solve(int tries,int seed,const vector<int>&asc){
  U c=ALL^e;c^=1u<<(31-__builtin_clz(c));
  int n=splits.size();unsigned st=mix(e^mix(seed))%n,step=n>1?((mix(e+seed+123)%n)|1):1;
  while(gcd(step,unsigned(n))!=1)step+=2;
  for(int j=0;j<min(tries,n);j++){
   U a=_pdep_u32(splits[st],c),b=c^a;st=(st+step)%n;
   int fa=floorid[rankm(a)],ca=ceilid[rankm(a)],fb=floorid[rankm(b)],cb=ceilid[rankm(b)];
   // Cheap candidates first, then exact conditional completion.
   test(fa,fb);test(fa,cb);test(ca,fb);test(ca,cb);
   if(best.cost==0)break;
   fixed(fa,false);if(ca!=fa)fixed(ca,false);
   fixed(fb,true);if(cb!=fb)fixed(cb,true);
   if(best.cost==0)break;
  }
  assert(best.a>=0);
  // Optional exact separator: enumerate all lane-1 types of potentially
  // improving cost. Valid for nondecreasing weights (the LP order rows).
  // For numerical seeds without that property all generated rows remain valid.
  if(tries>=n&&best.cost>0)for(int i:asc){
   if(x[i]>=best.cost)break;
   fixed(i,false);if(!best.cost)break;
  }
  assert(joint3(e,star[best.a],star[best.b-NS]));
  return best;
 }
};
void jointRows32(Writer&w,const vector<I>&x,int tries,int seed,bool initial){
 vector<int> asc(NS);iota(asc.begin(),asc.end(),0);
 stable_sort(asc.begin(),asc.end(),[&](int a,int b){return x[a]<x[b];});
 vector<Option> choices(NY);
 #pragma omp parallel for schedule(dynamic,64)
 for(int t=0;t<NY;t++){
  if(!initial&&x[yvar(t)]==0)continue;
  choices[t]=Search32(ys[t],x).solve(tries,seed,asc);
 }
 int total=0,newcoupling=0;
 for(int t=0;t<NY;t++){auto o=choices[t];if(o.a<0)continue;
  if(initial||o.cost<x[yvar(t)]){
   w.row({{yvar(t),1},{o.a,-1},{o.b,-1}});total++;
   newcoupling+=!coupled(ys[t],o.a,o.b-NS);
  }
 }
 cerr<<"JOINT MATCH rows "<<total<<" not conditional on earliest outside "<<newcoupling<<"\n";
}
void test32(){
 // Exhaustively verify the DP minimum against direct type enumeration
 // (small ranks). No floating-point LP calls.
 long long pairn=0,trin=0;
 for(U e:ys){
  for(int kind=0;kind<2;kind++){
   U a=Earliest32(e,0,kind).get();bool any=false;
   for(U b:star)if(joint2(e,b,kind==1)){any=true;assert(a&&earlier(a,b));pairn++;}
   assert(bool(a)==any);
  }
  for(U a:star){
   U b=Earliest32(e,a,2).get();bool any=false;
   for(U c:star)if(joint3(e,a,c)){any=true;assert(b&&earlier(b,c));trin++;}
   assert(bool(b)==any);
  }
 }
 cout<<"EARLIEST32 exhaustive feasible pairs "<<pairn<<" triples "<<trin<<"\n";
}
int main(int argc,char**argv){
 if(argc==3&&string(argv[2])=="test"){assert(atoi(argv[1])<=5);prepare(atoi(argv[1]));test32();
#ifdef AGENT32_CAPS
 if(atoi(argv[1])<=4)capsTest32();
#endif
 return 0;}
 if(argc!=7||atoi(argv[1])<3||atoi(argv[1])>9)return 2;
 prepare(atoi(argv[1]));string mode=argv[2];vector<I>x(V);
 if(mode!="base"){ifstream f(argv[3],ios::binary);f.read((char*)x.data(),8*V);assert(f&&f.peek()==EOF);for(auto a:x)assert(a>=0&&a<=1000000000);}
 Writer w(argv[6]);
 if(mode=="base"){baseRows(w);jointPairRows32(w);}
 else{
  assert(mode=="init"||mode=="sep");
  conditionalRows(w,x,atoi(argv[4]),atoi(argv[5]),mode=="init");
  jointRows32(w,x,atoi(argv[4]),atoi(argv[5]),mode=="init");
#ifdef AGENT32_CAPS
  if(mode=="sep")starConditionRows32(w,x,min(64,atoi(argv[4])),atoi(argv[5]));
#endif
 }
 w.finish();return 0;
}
