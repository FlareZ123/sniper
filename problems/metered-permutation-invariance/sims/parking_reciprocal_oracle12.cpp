#define main parking_calibration_main
#include "parking_reciprocal12.cpp"
#undef main
struct Proj12{int S,i;};
Proj12 project12(const vector<int>&q){int S=0,b=0,m=0;vector<pair<int,int>> spatial;
 for(int j=0;j<t;j++)if(q[j]<L){S|=1u<<j;m|=1u<<q[j];spatial.emplace_back(q[j],b++);}
 sort(spatial.begin(),spatial.end());int age[J];for(int j=0;j<b;j++)age[j]=spatial[j].second;
 const auto&P=plans[t][S];int i=mrank[m];return {S,int(P.off[i]+rankcode(b,P.k[i],age))};}
uint32_t weight12(const vector<int>&q,const vector<vector<uint32_t>>&w){int S=0,h=0;uint64_t word=0;for(int j=0;j<t;j++){if(q[j]<L)S|=1<<j;else word|=uint64_t(q[j]-L)<<(4*h++);}return w[S][tail12::rankword(word,h)];}
int main(int argc,char**argv){assert(argc==8);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);int trials=atoi(argv[7]);G=n-L;assert(n<=9&&t<=6&&n>t&&G>=0);prepare();tail12::prep_tail();
 vector<vector<int>> qlist;vector<int>q;
 function<void(unsigned)> visit=[&](unsigned used){if(int(q.size())==t){qlist.push_back(q);return;}for(int x=0;x<n;x++)if(!(used>>x&1)){q.push_back(x);visit(used|(1u<<x));q.pop_back();}};visit(0);
 mt19937 gen(121248);long long checks=0,prefixes=0,gridchecks=0;
 for(unsigned e=0;e<OCT;e++)for(unsigned a=Q;a<2*Q;a++){
  unsigned base=a<<(BS+e),step=1u<<(BS+e);for(unsigned m:{base,base+1,base+step-1})if(m<=unsigned(CAP)){
   I z=decode(encode(sgn*int(m)));assert(z<=sgn*I(m)&&sgn*z>0);assert((I(m)-sgn*z)*(sgn>0?Q:-Q)<=I(m));
   assert(I(sgn)*z*Q<=I(m)*(Q+1)&&I(sgn)*z*(Q+1)>=I(m)*Q);gridchecks++;
  }
 }
 for(int trial=0;trial<trials;trial++){
  for(auto&f:layers[t])for(auto &x:f)x=encode(sgn*(CAP/2+gen()%(CAP/4)));
  vector<vector<uint32_t>> w(1<<t);for(int S=0;S<(1<<t);S++)if(feasible(t,S)){w[S].resize(tail12::fall[G][t-pc(S)]);for(auto&x:w[S])x=tail12::WMAX*3/4+gen()%(tail12::WMAX/4);}
  recip12::build_tables(w);vector<vector<I>> expected(1<<t);for(int S=0;S<(1<<t);S++)expected[S].assign(layers[t][S].size(),INT64_MAX);
  vector<__int128> sums;Rate direct;needrate=true;setdiv(recip12::recurrent_divisor(recip12::maxabs_layer(t)));
  for(const auto&q:qlist){auto p=project12(q);I wp=weight12(q,w),v=decode(layers[t][p.S][p.i]);I A=0,Z=0,F=0;__int128 all=0;int y=-1;unsigned occ=0;for(int x:q)occ|=1u<<x;
   for(int a=0;a<n;a++){if(!(occ>>a&1))y=a;if(y<0)continue;vector<int>z(q.begin()+1,q.end());z.push_back(y);auto k=project12(z);I val=decode(layers[t][k.S][k.i]);all+=(__int128)val*weight12(z,w);if(a<L){A+=val;Z=val;}else if(y>=L){assert(!F||F==val);F=val;}}
   I got=recip12::raw(p.S,A,Z,F);assert((__int128)got*wp<=all*recip12::D);expected[p.S][p.i]=min(expected[p.S][p.i],got);sums.push_back(all);assert(all>=INT64_MIN&&all<=INT64_MAX);direct.add(I(all),v*wp);checks++;
  }
  for(int S=0;S<(1<<t);S++)if(feasible(t,S)){
   int h=t-pc(S),SV=(S>>1)|(1<<(t-1)),SH=S>>1;vector<uint64_t> exact((recip12::M+1)*(recip12::M+2)/2,sgn>0?UINT64_MAX:0);
   for(uint64_t word:tail12::words[h]){vector<int> H;for(int j=0;j<h;j++)H.push_back((word>>(4*j))&15);unsigned occ=0;for(int x:H)occ|=1<<x;vector<int> R(H.begin()+(!(S&1)),H.end());uint64_t rw=0;for(size_t j=0;j<R.size();j++)rw|=uint64_t(R[j])<<(4*j);uint64_t a=w[SV].empty()?0:w[SV][tail12::rankword(rw,R.size())],b=0;int y=-1,r=G;
    for(int x=0;x<G;x++){if(!(occ>>x&1)){y=x;r=min(r,x);}if(y>=0)b+=w[SH][tail12::rankword(rw|(uint64_t(y)<<(4*R.size())),R.size()+1)];}
    uint64_t wp=w[S][tail12::rankword(word,h)],x=(a*recip12::D+(sgn<0?wp-1:0))/wp,z=(b*recip12::D+(sgn<0?wp-1:0))/wp;
    for(unsigned i=0;i<=recip12::M;i++)for(unsigned j=0;i+j<=recip12::M;j++){size_t k=recip12::Tri::ix(i,j);uint64_t u=x*(i+r*j)+z*(recip12::M-i-j);exact[k]=sgn>0?min(exact[k],u):max(exact[k],u);}
   }
   assert(exact==recip12::tables[S].val);gridchecks+=exact.size();
  }
  int d=divi;Rate rr=recip12::weighted_step();assert((sgn>0?(__int128)rr.a*direct.b<=(__int128)direct.a*rr.b:(__int128)rr.a*direct.b>=(__int128)direct.a*rr.b));
  for(size_t j=0;j<qlist.size();j++){auto&q=qlist[j];auto p=project12(q);I z=decode(layers[t][p.S][p.i]);assert(z==decode(recip12::roundraw(expected[p.S][p.i])));assert((__int128)d*z*weight12(q,w)<=sums[j]);}
  __int128 total=0;vector<int> path;function<void(unsigned)> prefix=[&](unsigned occ){if(int(path.size())==t){auto p=project12(path);total+=(__int128)decode(layers[t][p.S][p.i])*weight12(path,w);prefixes++;return;}int y=-1;for(int a=0;a<n;a++){if(!(occ>>a&1))y=a;if(y>=0){path.push_back(y);prefix(occ|(1<<y));path.pop_back();}}};prefix(0);
  auto[e,ds]=recip12::prefix_anchor(trial);__int128 b=(__int128)e*tail12::WMAX;for(int x:ds)b*=x;assert(b<=total);
 }
 printf("PASS reciprocal %lld literal rows, %lld literal successful prefixes, %lld grid/round checks sign %d\n",checks,prefixes,gridchecks,sgn);
}
