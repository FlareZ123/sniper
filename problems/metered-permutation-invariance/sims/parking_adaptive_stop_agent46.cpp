// Agent 46: search for a literal-correlated stopping potential, retaining
// an exact finite-horizon seed for calibration of every adaptive iterate.
#define A46_LIFT_NO_MAIN
#include "parking_literal_lift_agent46.cpp"

I targetP,targetQ;
// Exact nonlinear common-completion operator, scaled by targetP^2:
// min_q max(targetP*targetQ*T f(q), targetQ^2*T^2 f(q)).
Layers<V> adaptive_update(const Layers<V>&v,I div){auto out=alloc<V>(t,SENT);
 assert(targetP>0&&targetQ>0&&targetP<=100000&&targetQ<=1000&&div>0);
 #pragma omp parallel for schedule(dynamic,1)
 for(int S=0;S<(1<<(t-2));S++){
  if(!feasible(t-2,S))continue;int b=pc(S),h=t-2-b;
  for(const Row&r:rows[b]){size_t q=r.pairs.size();const V*vin[MAXP],*vin1[MAXP];V*dst[MAXP];I F[J][J],F1[J][J];
   for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];int U=S|(e.newBits<<(t-2)),U1=(S<<1)|(e.i<L)|((e.j<L)<<(t-1)),P=(S<<2)|e.oldBits;
    vin[j]=feasible(t,U)?v[U].data()+e.target->off:nullptr;vin1[j]=feasible(t,U1)?v[U1].data()+e.target->off:nullptr;dst[j]=feasible(t,P)?out[P].data()+e.target->off:nullptr;}
   for(int a=0;a<r.P;a++){
    for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];F[e.i][e.j]=vin[j]?decode(vin[j][e.newest(a)]):0;F1[e.i][e.j]=vin1[j]?decode(vin1[j][hybrid(e,a)]):0;}
    scan_mixed_rows(r,F,F1,h,[&](int j,I U0,I U1,I V0,I V1,I D,int u,bool oldHidden,I R0,I R1){
     if(!dst[j])return;int lo=u==G?G:0;I raw=numeric_limits<I>::max();
     for(int z=lo;z<=u;z++){I x=R0+R1*z,y=geom_at(U0,U1,V0,V1,D,u,oldHidden,z);raw=min(raw,max(targetP*targetQ*x,targetQ*targetQ*y));}
     I q=floorDiv(raw,div);assert(sgn*q>0&&abs(q)<=CAP);uint32_t idx=r.pairs[j].oldest(a);dst[j][idx]=min(dst[j][idx],encode(int(q)));
    });
   }
  }
 }
 for(auto&z:out)assert(find(z.begin(),z.end(),SENT)==z.end());return out;
}
pair<int,int> extrema(const Layers<V>&v){int mn=CAP+1,mx=-CAP-1;
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(V z:v[S]){int x=decode(z);mn=min(mn,x);mx=max(mx,x);}assert(sgn*mn>0&&sgn*mx>0);return {mn,mx};}
Rate calibration(const Layers<V>&base,const Layers<V>&v){Rate all;
 #pragma omp parallel
 {Rate rr;
 #pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(size_t a=0;a<v[S].size();a++)rr.add(decode(base[S][a]),decode(v[S][a]));
 #pragma omp critical
 all.merge(rr);}return all;}
I normalization(int mx){I w=max(I(n)*targetP*targetQ,I(n)*n*targetQ*targetQ);return I((W(w)*mx+CAP-1)/CAP);}
#ifdef ORACLE
void adaptive_oracle(){assert(n<=9&&t<=5);mt19937 rng(461216);auto v=alloc<V>(t,0);for(auto&z:v)for(V&x:z)x=encode(sgn*int((Q+int(rng()%Q))<<E));auto [mn,mx]=extrema(v);I d=normalization(max(abs(mn),abs(mx)));auto got=adaptive_update(v,d);auto want=alloc<V>(t,SENT);vector<int>q;size_t literal=0;
 function<void(unsigned)> walk=[&](unsigned occ){if(int(q.size())==t){literal++;I r1=0,r2=0;auto P=project(q);
   for(int a=0;a<n;a++){int y=park(occ,a);if(y<0)continue;vector<int>q1(q.begin()+1,q.end());q1.push_back(y);auto R=project(q1);r1+=decode(v[R.S][R.idx]);unsigned occ1=(occ^(1u<<q[0]))|(1u<<y);
    for(int b=0;b<n;b++){int z=park(occ1,b);if(z<0)continue;vector<int>q2(q1.begin()+1,q1.end());q2.push_back(z);auto R2=project(q2);r2+=decode(v[R2.S][R2.idx]);}}
   I raw=max(targetP*targetQ*r1,targetQ*targetQ*r2);want[P.S][P.idx]=min(want[P.S][P.idx],encode(int(floorDiv(raw,d))));return;
  }for(int y=0;y<n;y++)if(!(occ>>y&1)){q.push_back(y);walk(occ|(1u<<y));q.pop_back();}};walk(0);assert(want==got);auto r=calibration(v,got);for(unsigned S=0;S<v.size();S++)for(size_t a=0;a<v[S].size();a++)assert(W(r.a)*decode(got[S][a])<=W(r.b)*decode(v[S][a]));printf("ADAPTIVE ORACLE PASS literal=%zu calibration=%lld/%lld\n",literal,(long long)r.a,(long long)r.b);
}
#endif
int main(int argc,char**argv){assert(argc==13);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);int seed=atoi(argv[7]),steps=atoi(argv[8]);B=atoi(argv[9]);QLOW=atoi(argv[10]);targetP=atoll(argv[11]);targetQ=atoll(argv[12]);G=n-L;assert(t>=2&&t<=12&&n<=30&&L>=1&&L<=18&&G>=1&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&0<=QLOW&&QLOW<=min(B,K+1)&&B<=L&&abs(sgn)==1&&seed>=0&&steps>=0&&targetP>0&&targetQ>0&&targetP<=100000&&targetQ<=1000);prepare();printf("n=%d t=%d L=%d K=%d old=%d B=%d QLOW=%d sign=%d cap=%d full=%zu frozen=%zu count=2\n",n,t,L,K,O,B,QLOW,sgn,CAP,size_of(t),size_of(t-2));fflush(stdout);
#ifdef ORACLE
 adaptive_oracle();return 0;
#endif
 auto v=alloc<V>(t,encode(sgn*CAP));int prevdiv=0;
 for(int h=0;h<=seed;h++){auto [mn,mx]=extrema(v);W even=0,odd=0;Rate rate;bool anchor=h>=6&&(h<=12||h%3==0||h==seed);if(h==0||anchor)rate=stream_step<true>(v);if(anchor){even=pair_prefix(v,false);odd=pair_prefix(v,true);}int d=max(I(1),(I(n)*n*max(abs(mn),abs(mx))+CAP-1)/CAP);setdiv(d);
  printf("h %d div %d min %d max %d even %s odd %s rate %lld/%lld approx %.12f\n",h,prevdiv,mn,mx,dec(even).c_str(),dec(odd).c_str(),(long long)rate.a,(long long)rate.b,double(rate.a)/rate.b);fflush(stdout);if(h==seed)break;stream_step<false>(v);prevdiv=d;}
 auto base=v;printf("ADAPT seed=%d target=%lld/%lld\n",seed,(long long)targetP,(long long)targetQ);I div=0;
 for(int j=0;j<=steps;j++){auto [mn,mx]=extrema(v);bool anchor=j==0||j%3==0||j==steps;Rate cal;Mixed mix;W even=0,odd=0;if(anchor){cal=calibration(base,v);mix=mixed_rate(v);even=pair_prefix(v,false);odd=pair_prefix(v,true);}
  printf("a %d div %lld min %d max %d cal %lld/%lld even %s odd %s one %lld/%lld two %lld/%lld mixed2 %s/%s lift %lld/%lld blendN %lld/%lld blend1 %lld/%lld\n",j,(long long)div,mn,mx,(long long)cal.a,(long long)cal.b,dec(even).c_str(),dec(odd).c_str(),(long long)mix.one.a,(long long)mix.one.b,(long long)mix.two.a,(long long)mix.two.b,dec(mix.mixed.a).c_str(),dec(mix.mixed.b).c_str(),(long long)mix.lift.a,(long long)mix.lift.b,(long long)mix.blendN.a,(long long)mix.blendN.b,(long long)mix.blend1.a,(long long)mix.blend1.b);fflush(stdout);if(j==steps)break;div=normalization(max(abs(mn),abs(mx)));v=adaptive_update(v,div);}
}
