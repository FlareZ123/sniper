#define main parking_calibration_main
#include "parking_affine_agent30.cpp"
#undef main

// Independent exhaustive ordered-queue oracle, for small streets only.
struct Proj{int p,S,i,a;};
Proj project_literal(const vector<int>&q){int p=q.size(),S=0,b=0,m=0;vector<pair<int,int>> spatial;
 for(int j=0;j<p;j++)if(q[j]<L){S|=1u<<j;m|=1u<<q[j];spatial.emplace_back(q[j],b++);}
 sort(spatial.begin(),spatial.end());int age[J];for(int j=0;j<b;j++)age[j]=spatial[j].second;
 const auto&P=plans[p][S];int i=mrank[m];return {p,S,i,int(rankcode(b,P.k[i],age))};
}
I lit_value(Proj q){const auto&f=layers[q.p][q.S];return decode(f.v.data()+plans[q.p][q.S].off[q.i],f.m[q.i],q.a);}
int main(int argc,char**argv){assert(argc==11);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);int trials=atoi(argv[7]);B=atoi(argv[8]);QLOW=atoi(argv[9]);CHRONO=atoi(argv[10]);G=n-L;assert(n<=11&&t<=5&&G>=0&&n>t&&L>=1&&abs(sgn)==1);prepare();
 // Independently derive step from the inequality (65534)*step>=width;
 // and choose largest representable value <= target by binary search.
 auto independent=[&](I x,I lo,I hi){I a=1,b=1+hi-lo;while(a<b){I m=(a+b)/2;if(m*MAXCODE>=hi-lo)b=m;else a=m+1;}I step=a;int l=0,r=MAXCODE;while(l<r){int m=(l+r+1)/2;if(lo+step*m<=x)l=m;else r=m-1;}return lo+step*l;};
 mt19937 gen(20261215);long long queues=0,projections=0,strict_quant=0;
 for(int trial=0;trial<trials;trial++){
  vector<vector<vector<I>>> want(t+1);
  for(int p=0;p<=t;p++){want[p].resize(1u<<p);for(int S=0;S<(1<<p);S++){auto&v=layers[p][S];auto&plan=plans[p][S];want[p][S].assign(v.v.size(),LLONG_MAX);for(size_t i=0;i<plan.k.size();i++){int P=plan.off[i+1]-plan.off[i];vector<int32_t> raw(P);for(auto&x:raw)x=sgn*(CAP/4+I(gen()%(CAP/2)));I lo=*min_element(raw.begin(),raw.end()),hi=*max_element(raw.begin(),raw.end());encode_row(raw.data(),P,v.v.data()+plan.off[i],v.m[i]);for(int a=0;a<P;a++)assert(lit_value({p,S,int(i),a})==independent(raw[a],lo,hi));}}}
  vector<int>q;function<void(unsigned)> visit=[&](unsigned used){
   Proj a=project_literal(q);I total=0;for(int y=0;y<n;y++){int x=y;while(x>=0&&(used>>x&1))--x;if(x<0)continue;vector<int>next=q;if(int(q.size())==t)next.erase(next.begin());next.push_back(x);total+=lit_value(project_literal(next));}
   auto&v=want[a.p][a.S][plans[a.p][a.S].off[a.i]+a.a];v=min(v,total);queues++;if(int(q.size())==t)return;
   for(int x=0;x<n;x++)if(!(used>>x&1)){q.push_back(x);visit(used|(1u<<x));q.pop_back();}};
  visit(0);setdiv(n);Rate r;
  for(int S=0;S<(1<<t);S++){auto&plan=plans[t][S];for(size_t i=0;i<plan.k.size();i++)for(unsigned a=0;a<plan.off[i+1]-plan.off[i];a++){I z=want[t][S][plan.off[i]+a];assert(z!=LLONG_MAX);r.add(z,lit_value({t,S,int(i),int(a)}));}}
  Rate actual=rate();assert(r.have&&actual.have&&__int128(r.a)*actual.b==__int128(actual.a)*r.b);step();
  I mn=CAP+1,mx=-CAP-1;
  for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){auto&plan=plans[p][S];for(size_t i=0;i<plan.k.size();i++){int P=plan.off[i+1]-plan.off[i];vector<I> raw(P);for(int a=0;a<P;a++){I z=want[p][S][plan.off[i]+a];assert(z!=LLONG_MAX);raw[a]=z/n-(z<0&&z%n!=0);}I lo=*min_element(raw.begin(),raw.end()),hi=*max_element(raw.begin(),raw.end());for(int a=0;a<P;a++){I got=lit_value({p,S,int(i),a}),expected=independent(raw[a],lo,hi);if(expected!=got){fprintf(stderr,"mismatch p=%d S=%d i=%zu a=%d literal=%lld expected=%lld got=%lld\n",p,S,i,a,(long long)raw[a],(long long)expected,(long long)got);abort();}projections++;if(raw[a]!=got)strict_quant++;mn=min(mn,got);mx=max(mx,got);}}}
  auto e=extrema();assert(e.first==mn&&e.second==mx);
 }
 printf("PASS literal ordered queues=%lld projections=%lld directed-round strict=%lld trials=%d full-only raw exact\n",queues,projections,strict_quant,trials);
}
