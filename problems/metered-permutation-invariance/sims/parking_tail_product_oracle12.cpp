#define main parking_calibration_main
#include "parking_tail_product_agent12.cpp"
#undef main
// Independent literal full-queue oracle, including each actual preference.
// Compare the entire rounded product support map with its brute-force extrema.
struct Proj12{int S,i;};
Proj12 project12(const vector<int>&q){int S=0,b=0,m=0;vector<pair<int,int>> spatial;
 for(int j=0;j<t;j++)if(q[j]<L){S|=1u<<j;m|=1u<<q[j];spatial.emplace_back(q[j],b++);}
 sort(spatial.begin(),spatial.end());int age[J];for(int j=0;j<b;j++)age[j]=spatial[j].second;
 const auto&P=plans[t][S];int i=mrank[m];return {S,int(P.off[i]+rankcode(b,P.k[i],age))};}
pair<int,vector<int>> tailkey12(const vector<int>&q){int S=0;vector<int> h;for(int j=0;j<t;j++){if(q[j]<L)S|=1<<j;else h.push_back(q[j]-L);}return {S,h};}
int main(int argc,char**argv){assert(argc==8);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);int trials=atoi(argv[7]);G=n-L;assert(n<=9&&t<=6&&n>t&&G>=0);prepare();tail12::prep_tail();
 map<pair<int,vector<int>>,int> ids;vector<pair<int,vector<int>>> keys;vector<vector<int>> qlist;vector<int> q;
 function<void(unsigned)> visit=[&](unsigned used){if(int(q.size())==t){qlist.push_back(q);auto p=tailkey12(q);if(!ids.count(p)){ids[p]=keys.size();keys.push_back(p);}return;}for(int x=0;x<n;x++)if(!(used>>x&1)){q.push_back(x);visit(used|(1u<<x));q.pop_back();}};visit(0);
 mt19937 gen(121246);long long checks=0;
 for(int trial=0;trial<trials;trial++){
  for(int p=0;p<=t;p++)for(auto&f:layers[p])for(auto &x:f)x=encode(sgn*(CAP/2+gen()%(CAP/4)));
  vector<uint32_t> w(keys.size());for(auto&x:w)x=1000000+gen()%9000000;
  vector<uint64_t> want(keys.size(),sgn>0?UINT64_MAX:0);vector<pair<uint64_t,uint64_t>> exact(keys.size(),{0,1});
  for(const auto&q:qlist){auto p=project12(q);I den=sgn*decode(layers[t][p.S][p.i]);assert(den>0);int id=ids.at(tailkey12(q));I A=0,Z=0,F=0;uint64_t all=0,B=0,aWeight=0;int r=0,y=-1;unsigned occ=0;for(int x:q)occ|=1u<<x;
   for(int a=0;a<n;a++){
    if(!(occ>>a&1))y=a;
    if(a>=L&&y<L)r++;
    if(y<0)continue;
    vector<int> z(q.begin()+1,q.end());z.push_back(y);auto k=project12(z);I v=sgn*decode(layers[t][k.S][k.i]);uint64_t ww=w[ids.at(tailkey12(z))];all+=v*ww;
    if(y<L){if(a<L){A+=v;Z=v;}assert(aWeight==0||aWeight==ww);aWeight=ww;}
    else{assert(F==0||F==v);F=v;B+=ww;}
   }
   auto round=[&](I x){return (x*tail12::D+(sgn<0?den-1:0))/den;};
   uint64_t z=(round(A)+r*round(Z))*aWeight+round(F)*B;
   want[id]=sgn>0?min(want[id],z):max(want[id],z);
   assert(sgn>0?__uint128_t(z)*den<=__uint128_t(all)*tail12::D:__uint128_t(z)*den>=__uint128_t(all)*tail12::D);
   auto &e=exact[id];if(e.first==0||(sgn>0?__uint128_t(all)*e.second<__uint128_t(e.first)*den:__uint128_t(all)*e.second>__uint128_t(e.first)*den))e={all,uint64_t(den)};
   checks++;
  }
  tail12::start();needrate=true;setdiv(n);step();tail12::extracting=false;
  for(size_t id=0;id<keys.size();id++){
   auto [S,H]=keys[id];int h=H.size(),drop=!(S&1),SV=(S>>1)|(1<<(t-1)),SH=S>>1;uint64_t word=0;for(int j=0;j<h;j++)word|=uint64_t(H[j])<<(4*j);
   auto &tr=tail12::trans[h][drop][tail12::rankword(word,h)];
   vector<int> V(H.begin()+drop,H.end());uint64_t a=ids.count({SV,V})?w[ids.at({SV,V})]:0;uint64_t b=0;int r=G;
   int y=-1;for(int x=0;x<G;x++){if(find(H.begin(),H.end(),x)==H.end()){y=x;r=min(r,x);}if(y>=0){auto Z=V;Z.push_back(y);b+=w[ids.at({SH,Z})];}}
   assert(r==tr.r);
   uint64_t b2=0;for(int j=0;j<tr.len;j++){
    uint64_t word=tail12::words[h-drop+1][tr.dst[j]];vector<int> Z;for(int i=0;i<h-drop+1;i++)Z.push_back((word>>(4*i))&15);b2+=tr.gap[j]*w[ids.at({SH,Z})];}
   assert(b==b2);
   uint64_t got=tail12::evaluate(tail12::supports[S][r],a,b);
   if(got!=want[id]){fprintf(stderr,"mismatch S=%d h=%d r=%d want=%llu got=%llu\n",S,h,r,(unsigned long long)want[id],(unsigned long long)got);abort();}
   auto [num,den]=exact[id];assert(sgn>0?__uint128_t(got)*den<=__uint128_t(num)*tail12::D:__uint128_t(got)*den>=__uint128_t(num)*tail12::D);
   uint64_t c=uint64_t(r+1)*a+b,out=sgn>0?got+c:(got>c?got-c:0);assert(sgn>0?__uint128_t(out)*den>=__uint128_t(num)*tail12::D:__uint128_t(out)*den<=__uint128_t(num)*tail12::D);
  }
 }
 printf("PASS %lld literal full-queue product rows; %zu independent tail states per trial; sign %d\n",checks,keys.size(),sgn);
}
