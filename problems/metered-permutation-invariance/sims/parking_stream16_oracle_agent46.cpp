#define main parking_calibration_main
#include "parking_stream16_agent46.cpp"
#undef main

struct Proj{int p,S;size_t i;};
Proj project_literal(const vector<int>&q){int p=q.size(),S=0,b=0,h=0,m=0,a1=0,tailmask=0;vector<pair<int,int>> spatial;
 for(int j=0;j<p;j++)if(q[j]<L){S|=1<<j;m|=1<<q[j];spatial.emplace_back(q[j],b++);}else{if(q[j]<L+G1){a1++;tailmask|=1<<h;}h++;}
 sort(spatial.begin(),spatial.end());int age[J];for(int j=0;j<b;j++)age[j]=spatial[j].second;
 const auto&r=rows[b][mrank[m]];return {p,S,size_t(tailrank[h].at({a1,tailmask&selected(h)}))*nc[b]+r.off+rankcode(b,r.k,age)};
}
int main(int argc,char**argv){assert(argc==14);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);G1=atoi(argv[4]);K=atoi(argv[5]);O=atoi(argv[6]);Y=atoi(argv[7]);TO=atoi(argv[8]);TY=atoi(argv[9]);sgn=atoi(argv[10]);int trials=atoi(argv[11]);B=atoi(argv[12]);QLOW=atoi(argv[13]);G=n-L;G2=G-G1;assert(n<=11&&t<=5&&G1>=0&&G2>=0&&n>t&&L>=1&&abs(sgn)==1);prepare();
 vector<int>grid;for(int e=0;e<E;e++)for(int a=Q;a<2*Q;a++)grid.push_back(a<<(BS+e));assert(grid.size()==E*Q&&grid.back()==CAP);
 auto independent_encode=[&](I x){assert(sgn*x>0&&abs(x)<=CAP);int mag=abs(x);auto it=sgn>0?upper_bound(grid.begin(),grid.end(),mag):lower_bound(grid.begin(),grid.end(),mag);if(sgn>0){assert(it!=grid.begin());--it;}assert(it!=grid.end());return sgn*(*it);};
 mt19937 gen(20261215);long long queues=0,projections=0,strict_quant=0;
 for(int trial=0;trial<trials;trial++){
  vector<vector<Z>> want(1u<<t);for(int S=0;S<(1<<t);S++){auto&v=layers[t][S];want[S].assign(v.size(),Z(1)<<126);vector<V> raw(v.size());for(V &x:raw){I random=sgn*(CAP/3+I(gen()%(CAP/3)));x=encode(random);assert(decode(x)==independent_encode(random));}v.pack(raw);for(size_t i=0;i<v.size();i++)assert(v[i]==raw[i]);}
  pmagic=UINT64_MAX/n+1;poffset=uint64_t(CAP)*n;vector<vector<vector<Z>>> pr(t+1);for(int p=0;p<=t;p++){pr[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(feasible(p,S)){auto&v=pr[p][S];v.assign(count(p,S),Z(1)<<126);if(p==t)for(size_t i=0;i<v.size();i++)v[i]=decode(layers[t][S][i]);}}
  vector<int>q;for(int p=t;p>=0;p--){function<void(unsigned)> visit=[&](unsigned used){if(int(q.size())==p){Proj a=project_literal(q);Z total=0;for(int y=0;y<n;y++){int x=y;while(x>=0&&(used>>x&1))--x;if(x<0)continue;vector<int>next=q;if(p==t)next.erase(next.begin());next.push_back(x);Proj b=project_literal(next);total+=pr[b.p][b.S][b.i];}
     auto&v=p==t?want[a.S][a.i]:pr[p][a.S][a.i];Z z=p==t?total:total/n-(total<0&&total%n!=0);v=min(v,z);queues++;return;}for(int x=0;x<n;x++)if(!(used>>x&1)){q.push_back(x);visit(used|(1u<<x));q.pop_back();}};visit(0);}
  auto pref=prefix_stream(0,0);assert(pref.x.size()==1&&pref.x[0]==pr[0][0][0]);setdiv(n);needrate=true;Rate r;
  for(int S=0;S<(1<<t);S++)for(size_t i=0;i<layers[t][S].size();i++){assert(want[S][i]!=(Z(1)<<126));I z=I(want[S][i]);I floor=z/n-(z<0&&z%n!=0);r.add(I(n)*independent_encode(floor),decode(layers[t][S][i]));}
  Rate actual=step();assert(r.have&&actual.have&&Z(r.a)*actual.b==Z(actual.a)*r.b);
  for(int S=0;S<(1<<t);S++)for(size_t i=0;i<layers[t][S].size();i++){I z=I(want[S][i]);I floor=z/n-(z<0&&z%n!=0);int expected=independent_encode(floor);int got=decode(layers[t][S][i]);if(expected!=got){fprintf(stderr,"mismatch S=%d i=%zu literal=%lld expected=%d got=%d\n",S,i,(long long)z,expected,got);abort();}projections++;if(floor!=got)strict_quant++;}
 }
 printf("PASS literal ordered queues=%lld full projections=%lld directed-round strict=%lld trials=%d full-only rounded-rate and directed-prefix exact\n",queues,projections,strict_quant,trials);
}
