#define main parking_calibration_main
#include "parking_mask_hull_agent46.cpp"
#undef main

// Independent exhaustive ordered-queue oracle, for small streets only.
struct Proj{int p,S,i;};
Proj project_literal(const vector<int>&q){int p=q.size(),S=0,b=0,m=0;vector<pair<int,int>> spatial;
 for(int j=0;j<p;j++)if(q[j]<L){S|=1u<<j;m|=1u<<q[j];spatial.emplace_back(q[j],b++);}
 sort(spatial.begin(),spatial.end());int age[J];for(int j=0;j<b;j++)age[j]=spatial[j].second;
 const auto&r=rows[b][mrank[m]];return {p,S,r.off+rankcode(b,r.k,age)};
}
int main(int argc,char**argv){assert(argc==10);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);int trials=atoi(argv[7]);B=atoi(argv[8]);QLOW=atoi(argv[9]);G=n-L;assert(n<=11&&t<=5&&G>=0&&n>t&&L>=1&&abs(sgn)==1);prepare();
 vector<int>grid;for(int e=0;e<E;e++)for(int a=Q;a<2*Q;a++)grid.push_back(a<<(BS+e));assert(grid.size()==E*Q&&grid.back()==CAP);
 auto independent_encode=[&](I x){assert(sgn*x>0&&abs(x)<=CAP);int mag=abs(x);auto it=sgn>0?upper_bound(grid.begin(),grid.end(),mag):lower_bound(grid.begin(),grid.end(),mag);if(sgn>0){assert(it!=grid.begin());--it;}assert(it!=grid.end());return sgn*(*it);};
 mt19937 gen(20261215);long long queues=0,projections=0,strict_quant=0;
 for(int trial=0;trial<trials;trial++){
  vector<vector<vector<I>>> want(t+1);
  constexpr int W=5;vector<vector<int>> weights(W,vector<int>(1u<<t));for(auto&u:weights)for(auto&x:u)x=100+gen()%901;
  vector<vector<pair<I,I>>> ex(W,vector<pair<I,I>>(1u<<t,{0,0}));
  for(int p=0;p<=t;p++){want[p].resize(1u<<p);for(int S=0;S<(1<<p);S++){auto&v=layers[p][S];want[p][S].assign(v.size(),LLONG_MAX);for(V &x:v){I random=sgn*(CAP/3+I(gen()%(CAP/3)));x=encode(random);assert(decode(x)==independent_encode(random));}}}
  vector<int>q;function<void(unsigned)> visit=[&](unsigned used){
   Proj a=project_literal(q);I total=0,A=0,B=0;for(int y=0;y<n;y++){int x=y;while(x>=0&&(used>>x&1))--x;if(x<0)continue;vector<int>next=q;if(int(q.size())==t)next.erase(next.begin());next.push_back(x);Proj b=project_literal(next);I vv=decode(layers[b.p][b.S][b.i]);total+=vv;if(x<L)A+=vv;else B+=vv;}
   auto&v=want[a.p][a.S][a.i];v=min(v,total);queues++;if(int(q.size())==t){I den=sgn*decode(layers[t][a.S][a.i]);for(int w=0;w<W;w++){auto&u=weights[w];I num=sgn*(A*u[(a.S>>1)|(1u<<(t-1))]+B*u[a.S>>1]);auto&r=ex[w][a.S];if(!r.second||(sgn>0?__int128(num)*r.second<__int128(r.first)*den:__int128(num)*r.second>__int128(r.first)*den))r={num,den};}return;}
   for(int x=0;x<n;x++)if(!(used>>x&1)){q.push_back(x);visit(used|(1u<<x));q.pop_back();}};
  visit(0);setdiv(n);needrate=true;needhull=true;Rate r;
  for(int S=0;S<(1<<t);S++)for(size_t i=0;i<layers[t][S].size();i++){assert(want[t][S][i]!=LLONG_MAX);r.add(want[t][S][i],decode(layers[t][S][i]));}
  Rate actual=step();assert(r.have&&actual.have&&__int128(r.a)*actual.b==__int128(actual.a)*r.b);
  for(int m=0;m<(1<<t);m++){assert(bool(ex[0][m].second)==!hulls[m].empty());if(hulls[m].empty())continue;for(int w=0;w<W;w++){auto&u=weights[w];I dot=sgn>0?LLONG_MAX:0;for(auto [a,b]:hulls[m]){I v=I(a)*u[(m>>1)|(1u<<(t-1))]+I(b)*u[m>>1];dot=sgn>0?min(dot,v):max(dot,v);}auto [num,den]=ex[w][m];assert(sgn>0?__int128(dot)*den<=__int128(num)*HD:__int128(dot)*den>=__int128(num)*HD);}}
  for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(size_t i=0;i<layers[p][S].size();i++){I z=want[p][S][i];assert(z!=LLONG_MAX);I floor=z/n-(z<0&&z%n!=0);int expected=independent_encode(floor);int got=decode(layers[p][S][i]);if(expected!=got){fprintf(stderr,"mismatch p=%d S=%d i=%zu literal=%lld expected=%d got=%d\n",p,S,i,(long long)z,expected,got);abort();}projections++;if(floor!=got)strict_quant++;}
 }
 printf("PASS literal ordered queues=%lld projections=%lld directed-round strict=%lld trials=%d full-only raw exact; 5 weighted mask support checks per mask and trial\n",queues,projections,strict_quant,trials);
}
