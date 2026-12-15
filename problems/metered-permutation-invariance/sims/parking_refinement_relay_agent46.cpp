// A46: nested Ferrers refinement relay; exact scale retained through a deterministic lift.
#define A46_MASS_NO_MAIN
#include "parking_exact_mass_relay_include_agent46.cpp"

struct Coarse{
 int k,o;Layers<V> v;vector<uint32_t> off;vector<C> pat[J][J];
};
void clear_geom_relay(){for(int b=0;b<J;b++){vector<Row>().swap(rows[b]);maps[b].clear();nc[b]=0;for(int k=0;k<J;k++){vector<C>().swap(pats[b][k]);ready[b][k]=false;}}vector<int>().swap(mrank);}
Coarse detach(Layers<V>&v){Coarse z;z.k=K;z.o=O;z.v.swap(v);z.off.resize(1u<<L);for(int b=0;b<=min(t,L);b++)for(const Row&r:rows[b])z.off[r.m]=r.off;for(int b=0;b<J;b++)for(int k=0;k<J;k++)z.pat[b][k].swap(pats[b][k]);clear_geom_relay();return z;}
C forget_pattern(int b,int k,int o,C p){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int a=(p>>(4*j))&15;if(j>=k&&a>=o){unsigned Q=U&~((1u<<min(b,o))-1);assert(Q);a=largest(Q);}assert(U>>a&1);U^=1u<<a;c|=C(a)<<(4*j);}return c;}
vector<vector<uint32_t>> relay_map(const Coarse&z){assert(K>=z.k&&O>=z.o);vector<vector<uint32_t>> out(J);for(int b=0;b<=min(t,L);b++){out[b].resize(nc[b]);int k=min(b,z.k);const auto&p=z.pat[b][k];assert(!p.empty());for(const Row&r:rows[b]){assert(r.k>=k);const auto&u=patterns(b,r.k);for(size_t a=0;a<u.size();a++){C c=forget_pattern(b,k,z.o,u[a]);auto it=lower_bound(p.begin(),p.end(),c);assert(it!=p.end()&&*it==c);out[b][r.off+a]=z.off[r.m]+(it-p.begin());}}}return out;}
Layers<V> lift_relay(Coarse&z){auto m=relay_map(z);Layers<V> v(1u<<t);
 // Replace chronological masks individually, so coarse and fine full boards never coexist.
 #pragma omp parallel for schedule(dynamic,1)
 for(unsigned S=0;S<v.size();S++){if(!feasible(t,S))continue;int b=pc(S);v[S].resize(nc[b]);for(size_t j=0;j<v[S].size();j++)v[S][j]=z.v[S][m[b][j]];typename Layers<V>::value_type().swap(z.v[S]);}return v;}
pair<int,int> extrema_relay(const Layers<V>&v){int mn=CAP+1,mx=-CAP-1;
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(unsigned S=0;S<v.size();S++)for(V z:v[S]){int x=decode(z);mn=min(mn,x);mx=max(mx,x);}assert(sgn*mn>0&&sgn*mx>0);return {mn,mx};}
#ifdef ORACLE
void relay_oracle(int k2,int o2,int b2,int q2){assert(n<=9&&t<=5);mt19937 rng(461240);auto v=alloc<V>(t,0);for(auto&z:v)for(V&x:z)x=encode(sgn*int(1+rng()%CAP));vector<vector<int>> tuples;vector<V> old;vector<int>q;
 function<void(unsigned)> walk=[&](unsigned occ){if(int(q.size())==t){auto z=project(q);tuples.push_back(q);old.push_back(v[z.S][z.idx]);return;}for(int y=0;y<n;y++)if(!(occ>>y&1)){q.push_back(y);walk(occ|(1u<<y));q.pop_back();}};walk(0);
 auto [mn,mx]=extrema_relay(v);int d=max(I(1),(I(n)*n*max(abs(mn),abs(mx))+CAP-1)/CAP);auto next=v;setdiv(d);stream_step<false>(next);vector<V> expected;for(const auto&w:tuples){auto p=project(w);expected.push_back(next[p.S][p.idx]);}auto coarse=detach(v);K=k2;O=o2;B=b2;QLOW=q2;prepare();auto fine=lift_relay(coarse);assert(extrema_relay(fine)==make_pair(mn,mx));for(size_t j=0;j<tuples.size();j++){auto p=project(tuples[j]);assert(fine[p.S][p.idx]==old[j]);}setdiv(d);stream_step<false>(fine);size_t strict=0;for(size_t j=0;j<tuples.size();j++){auto p=project(tuples[j]);int a=decode(fine[p.S][p.idx]),b=decode(expected[j]);assert(a>=b);strict+=a>b;}printf("RELAY ORACLE PASS sign=%d literal=%zu strict=%zu\n",sgn,tuples.size(),strict);
}
#endif
int main(int argc,char**argv){assert(argc==12);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);int k2=atoi(argv[6]),o2=atoi(argv[7]);sgn=atoi(argv[8]);int warm=atoi(argv[9]);H=atoi(argv[10]);B=QLOW=0;int b2=atoi(argv[11]),q2=b2?2:0;G=n-L;assert(t>=2&&t<=11&&n<=20&&G>=1&&G<=12&&L>=1&&L<=18&&n>t&&K>=0&&O>=0&&k2>=K&&o2>=O&&k2<=t&&o2<=t&&q2<=min(b2,k2+1)&&b2<=L&&abs(sgn)==1&&0<=warm&&warm<H);prepare();
#ifdef ORACLE
 relay_oracle(k2,o2,b2,q2);return 0;
#endif
 int k1=K,o1=O;size_t coarsefull=size_of(t),coarsefrozen=size_of(t-2);printf("RELAY n=%d t=%d L=%d sign=%d cap=%d K=%d O=%d warm=%d coarsefull=%zu coarsefrozen=%zu\n",n,t,L,sgn,CAP,k1,o1,warm,coarsefull,coarsefrozen);fflush(stdout);auto v=alloc<V>(t,encode(sgn*CAP));int prevdiv=0;Moments M;
 // Header for the fine projection is emitted at the switch. Prior rows retain their chronological h.
 for(int h=0;h<=H;h++){if(h==warm){auto before=extrema_relay(v);auto coarse=detach(v);K=k2;O=o2;B=b2;QLOW=q2;prepare();v=lift_relay(coarse);assert(extrema_relay(v)==before);printf("SWITCH h=%d min=%d max=%d K=%d O=%d B=%d QLOW=%d full=%zu frozen=%zu\n",h,before.first,before.second,K,O,B,QLOW,size_of(t),size_of(t-2));fflush(stdout);}
  auto [mn,mx]=extrema_relay(v);W even=0,odd=0;bool anchor=(h>=6&&h<=10)||(h>=warm&&(h==warm||h==H||(h-warm)%4==0));Rate rate;if(h==0||anchor)rate=stream_step<true>(v);if(anchor){Dot z=exact_mass(v,M);even=z.even;odd=z.odd;assert(sgn*even>0&&sgn*odd>0);}int d=max(I(1),(I(n)*n*max(abs(mn),abs(mx))+CAP-1)/CAP);setdiv(d);printf("h %d div %d min %d max %d even %s odd %s rate %lld/%lld approx %.12f\n",h,prevdiv,mn,mx,dec(even).c_str(),dec(odd).c_str(),(long long)rate.a,(long long)rate.b,double(rate.a)/rate.b);fflush(stdout);if(h==H)break;stream_step<false>(v);prevdiv=d;}
}
