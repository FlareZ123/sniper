// Prefix-cap version of exact parity-fibre separators (Agent 32).
// E and A fixed; wanted is the number of coordinates in the sought type.
// kinds: 0 repeated outside, 1 repeated star, 2 joint three uniform,
// 3 conditional matching with E fixed literally, A and sought type uniform.
U capsPartner32(U e,U a,int kind,int wanted){
 int cap[32],pe=0,pa=0;
 cap[0]=kind==0?1:0;
 for(int t=1;t<=M;t++){
  int eb=e>>(t-1)&1,ab=a>>(t-1)&1;
  pe+=eb;pa+=ab;
  int q=kind==0?t+1-2*pe:kind==1?(t-pe)/2:t-pe-pa;
  bool h=false;
  if(t<M){
   if(kind==0)h=eb&&!(e>>t&1);
   else if(kind==2)h=(eb||ab)&&!((e|a)>>t&1);
   else if(kind==3)h=ab&&!((e|a)>>t&1);
  }
  cap[t]=q+int(h);
  if(h&&(kind==0||kind==3))cap[t-1]=min(cap[t-1],q);
 }
 int last[12];fill(last,last+12,-1);
 for(int t=0;t<=M;t++){
  if(cap[t]<0)return 0;
  if(cap[t]<wanted)last[cap[t]]=t;
 }
 U out=0;int p=0,lim=-1;
 for(int j=1;j<=wanted;j++){
  lim=max(lim,last[j-1]);p=max(p+1,lim+1);
  p+=(p-j)&1;if(p>M)return 0;
  out|=1u<<(p-1);
 }
 return out;
}
bool conditional3_32(U e,U a,U b){
 int ex=0;
 for(int t=0;t<M;t++){
  ex+=int(e>>t&1)+int(a>>t&1)+int(b>>t&1)-1;
  if(ex>0&&(ex!=1||!(a>>t&1)||!(b>>t&1)||t+1>=M||((e|a|b)>>(t+1)&1)))return false;
 }
 return ex==-1;
}
void capsTest32(){
 long long test=0,cond=0;
 for(U e:ys){
  for(int kind=0;kind<2;kind++){
   assert(capsPartner32(e,0,kind,K)==Earliest32(e,0,kind).get());test++;
  }
  for(U a:star){assert(capsPartner32(e,a,2,K)==Earliest32(e,a,2).get());test++;}
 }
 // Fixed literal star: both remaining uniform fibres. Check the cap
 // minimum against every feasible type, in BOTH directions.
 for(U s=(1u<<K)-1;s<=ALL;s=nextm(s)){
  for(U e:ys){
   U b=capsPartner32(s,e,3,K);bool any=false;
   for(U c:star)if(conditional3_32(s,e,c)){any=true;assert(b&&earlier(b,c));cond++;}
   assert(bool(b)==any);if(b)assert(conditional3_32(s,e,b));
  }
  for(U a:star){
   U e=capsPartner32(s,a,3,R);bool any=false;
   // Include forbidden outside types for this compatibility test.
   for(U c=(1u<<R)-1;c<=ALL;c=nextm(c))if(rnd(c,0)==c&&conditional3_32(s,a,c)){any=true;assert(e&&earlier(e,c));}
   assert(bool(e)==any);if(e)assert(conditional3_32(s,a,e));
  }
 }
 cout<<"CAPS32 comparisons "<<test<<" fixed-star valid allowed triples "<<cond<<"\n";
}
// Condition on a literal representative of a singleton-star fibre.
// Its other two partners are uniform, and may vary with the fixed rep.
struct StarOpt32{int gain=-1,cost=-1;I reward=0;};
void starConditionRows32(Writer&w,const vector<I>&x,int tries,int seed){
 vector<U> sm;sm.reserve(stars.size());
 for(U s=(1u<<K)-1;s<=ALL;s=nextm(s))sm.push_back(s);
 assert(sm.size()==stars.size());
 vector<U> bsplit;
 for(U b=(1u<<K)-1;b<(1u<<(2*R));b=nextm(b))bsplit.push_back(b);
 vector<int> asc[2],desc(NY);iota(desc.begin(),desc.end(),0);
 stable_sort(desc.begin(),desc.end(),[&](int a,int b){return x[yvar(a)]>x[yvar(b)];});
 I maxy=x[yvar(desc[0])];
 for(int lane=0;lane<2;lane++){
  asc[lane].resize(NS);iota(asc[lane].begin(),asc[lane].end(),0);
  stable_sort(asc[lane].begin(),asc[lane].end(),[&](int a,int b){return x[lane*NS+a]<x[lane*NS+b];});
 }
 for(int lane=0;lane<2;lane++){
  int other=1-lane;vector<StarOpt32> options(sm.size());
  #pragma omp parallel for schedule(dynamic,256)
  for(size_t j=0;j<sm.size();j++){
   auto s=stars[j];U a=sm[j];StarOpt32 best;
   int f=s.f;if(lane&&value(x,s.g)>value(x,f))f=s.g;
   if(f>=0)best={f,-1,x[f]};
   if(best.reward<maxy&&x[lane*NS+s.t]<maxy){
    auto withB=[&](int id){
     int bi=other*NS+id;I bc=x[bi];if(maxy-bc<=best.reward)return;
     U e=capsPartner32(a,star[id],3,R);if(!e||!allowed(e))return;
     int ei=yvar(yid[rankm(e)]);assert(ei>=2*NS&&ei<2*NS+NY);
     I v=x[ei]-bc;if(v>best.reward){assert(conditional3_32(a,star[id],e));best={ei,bi,v};}
    };
    auto withE=[&](int id){
     int ei=yvar(id);if(x[ei]<=best.reward)return;
     U b=capsPartner32(a,ys[id],3,K);if(!b)return;
     int bi=other*NS+type32(b);I v=x[ei]-x[bi];
     if(v>best.reward){assert(conditional3_32(a,ys[id],b));best={ei,bi,v};}
    };
    // High-gain/low-cost candidates before sampling actual complementary sets.
    int top=min(tries/4+1,32);
    for(int q=0;q<min(top,NS);q++){if(maxy-x[other*NS+asc[other][q]]<=best.reward)break;withB(asc[other][q]);}
    for(int q=0;q<min(top,NY);q++){if(x[yvar(desc[q])]<=best.reward)break;withE(desc[q]);}
    U c=ALL^a;unsigned n=bsplit.size(),i=mix(a^mix(seed+lane))%n,step=(mix(a+seed+591)%n)|1;
    while(gcd(step,n)!=1)step+=2;
    for(int q=0;q<min(tries,(int)n)&&best.reward<maxy;q++){
     U b=_pdep_u32(bsplit[i],c),e=c^b;i=(i+step)%n;e^=1u<<(31-__builtin_clz(e));
     int bf=floorid[rankm(b)],bc=ceilid[rankm(b)];
     withB(bf);if(bf!=bc)withB(bc);
     U ef=rnd(e,0),ec=rnd(e,1);
     if(ef&&allowed(ef))withE(yid[rankm(ef)]);
     if(ec&&ec!=ef&&allowed(ec))withE(yid[rankm(ec)]);
    }
   }
   options[j]=best;
  }
  vector<I> rewards(NS);for(size_t j=0;j<sm.size();j++)rewards[stars[j].t]+=options[j].reward;
  vector<vector<P>> rows(NS);long long matching=0;int added=0;
  for(size_t j=0;j<sm.size();j++){
   int t=stars[j].t;if(rewards[t]<=I(weight[t])*x[lane*NS+t])continue;
   auto o=options[j];if(o.gain>=0)rows[t].push_back({o.gain,1});
   if(o.cost>=0){rows[t].push_back({o.cost,-1});matching++;}
  }
  for(int t=0;t<NS;t++)if(!rows[t].empty()){
   rows[t].push_back({lane*NS+t,-weight[t]});w.row(move(rows[t]));added++;
  }
  cerr<<"STAR CONDITION lane "<<lane<<" rows "<<added<<" matched representatives "<<matching<<"\n";
 }
}
