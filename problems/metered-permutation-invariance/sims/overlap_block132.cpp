// Agent132: exact snapshot-ratio block witness on the leading-run product.
#define main overlap_run132_legacy_main
#include "overlap_run132.cpp"
#undef main
static Rate ratio(const Model& m,const array<vector<u32>,2>& old){
 vector<Rate> rates(m.ctx.size());
 #pragma omp parallel for schedule(dynamic,4)
 for(int i=0;i<int(m.ctx.size());i++){
  const auto& c=m.ctx[i];size_t nl=m.ls.st[c.b[0]].size(),nr=m.hs.st[c.b[1]].size();int ns=m.rslots(c.b[1]);
  vector<Rate> a(ns),b(ns);
  for(int k=0;k<ns;k++)for(size_t j=0;j<nl;j++){size_t z=c.off[0]+size_t(k)*nl+j;a[k].add(m.f[0][z],old[0][z],m.lower);}
  for(size_t j=0;j<nr;j++){int k=m.rslot(c.b[1],lead(m.hs.st[c.b[1]][j].mask,m.G));need(k>=0,"snapshot high feature");size_t z=c.off[1]+j;b[k].add(m.f[1][z],old[1][z],m.lower);}
  for(int k=0;k<ns;k++){need(a[k].set&&b[k].set,"snapshot empty feature");rates[i].add(narrow(u128(a[k].p)*b[k].p),narrow(u128(a[k].q)*b[k].q),m.lower);}
 }
 Rate r;for(auto a:rates){need(a.set,"snapshot empty context");r.add(a.p,a.q,m.lower);}return r;
}
static void snapshotOracle(){
 mt19937 gen(9132);u64 rows=0,configs=0;
 for(int n=5;n<=7;n++)for(int t=2;t<=min(4,n-1);t++)for(int L=1;L<=n-2;L++)for(int sg=0;sg<2;sg++){
  bool lower=sg==0;Model m(n,t,L,1,1,2,1,lower,32768,65536);
  auto old=m.f;for(auto&v:old)for(auto&x:v)x=1000+gen()%31769;
  for(auto&v:m.f)for(auto&x:v)x=1000+gen()%31769;
  auto got=ratio(m,old);Rate want;vector<int> q;
  function<void(int)> rec=[&](int mask){if(int(q.size())==t){want.add(narrow(m.eval(q,m.f)),narrow(m.eval(q,old)),lower);rows++;return;}for(int y=0;y<n;y++)if(!(mask>>y&1)){q.push_back(y);rec(mask|(1<<y));q.pop_back();}};
  rec(0);need(want.set&&u128(got.p)*want.q==u128(want.p)*got.q,"literal snapshot ratio");configs++;
 }
 cout<<"BLOCK ORACLE PASS configs="<<configs<<" literal_queues="<<rows<<endl;
}
int main(int argc,char**argv){
 try{
  if(const char*x=getenv("PARK_PPM"))APPROX_PPM=stoul(x);
  need(APPROX_PPM<1000000,"PARK_PPM");
  if(argc==2&&string(argv[1])=="--oracle"){omp_set_num_threads(2);snapshotOracle();return 0;}
  need(argc==15,"usage: n t L KL OL KH OH sign steps CAP D prefix_from prefix_stride threads");
  int n=stoi(argv[1]),t=stoi(argv[2]),L=stoi(argv[3]),kl=stoi(argv[4]),ol=stoi(argv[5]),kh=stoi(argv[6]),oh=stoi(argv[7]),sign=stoi(argv[8]),steps=stoi(argv[9]);
  u32 cap=stoul(argv[10]);u64 D=stoull(argv[11]);int from=stoi(argv[12]),stride=stoi(argv[13]),threads=stoi(argv[14]);
  int anchor=10;if(const char*x=getenv("PARK_BLOCK"))anchor=stoi(x);
  need((sign==1||sign==-1)&&steps>=0&&stride>=1&&threads>=1&&anchor>=0&&anchor<=steps,"parameters");omp_set_num_threads(threads);
  Model m(n,t,L,kl,ol,kh,oh,sign==1,cap,D);
  cout<<"PARAM n="<<n<<" t="<<t<<" L="<<L<<" G="<<m.G<<" sign="<<sign<<" CAP="<<cap<<" D="<<D<<" contexts="<<m.ctx.size()<<" low="<<m.f[0].size()<<" high="<<m.f[1].size()<<" ppm="<<APPROX_PPM<<" block="<<anchor<<endl;
  auto start=chrono::steady_clock::now();array<vector<u32>,2> old;
  for(int h=0;h<=steps;h++){
   if(h==0||h>=anchor||(h>=from&&((h-from)%stride==0||h==steps)))cout<<"PREFIX h="<<h<<" E="<<dec(m.prefix())<<endl;
   if(h==anchor)old=m.f;
   else if(h>anchor){auto r=ratio(m,old);cout<<"BLOCK a="<<anchor<<" b="<<h<<" ratio="<<r.p<<"/"<<r.q<<endl;}
   auto [r,d]=m.step();
   double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
   cout<<"STEP h="<<h<<" rate="<<r.p<<"/"<<r.q<<" divisor="<<d<<" approx="<<double(r.p)/r.q<<" sec="<<sec<<endl;
  }
 }catch(const exception&e){cerr<<"ERROR "<<e.what()<<endl;return 1;}
}
