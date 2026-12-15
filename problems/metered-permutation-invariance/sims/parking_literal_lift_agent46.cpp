// Agent 46: literal-correlated one/two-arrival stopping-rate certificate.
// Depends on exact saturated-tail engine blob a270b0af68b3a02f613768feedcee939ed80b0b2.
#define main saturated_base_main
#include "parking_two_step_saturated_agent46.cpp"
#undef main

// For a fixed first hidden hole a, minimize over all remaining hidden geometry.
// The same initial completion determines both the one- and two-arrival rows.
inline I geom_at(I U0,I U1,I V0,I V1,I D,int u,bool oldHidden,int a){
 assert(0<=u&&u<=G&&0<=a&&a<=u&&(!oldHidden||u>=1));
 I base=U0+U1*a,slope=V0+V1*a;
 if(u==G){assert(a==G);return base+(oldHidden?min(I(0),slope*(G-1)):slope*G);}
 I z=base+slope*a;
 if(!oldHidden){I gap=D>=0&&u<G-1?1:u+1-a;return z+D*gap*gap;}
 I ans=numeric_limits<I>::max();
 if(a>=1)ans=base+min(I(0),slope*(a-1));
 if(a<u){I prod=D<0?I(u-a)*(u+1-a):(u==G-1?G-a:1);ans=min(ans,z+D*prod);}
 assert(ans!=numeric_limits<I>::max());return ans;
}
struct SqRate{
 W a=0,b=1;bool have=false;
 void add(I r1,I r2,I den){r1*=sgn;r2*=sgn;den*=sgn;assert(r1>0&&r2>0&&den>0);W p=W(r1)*r1,q=W(den)*den;
  // Positive: choose max horizon rate. Negative: choose min magnitude rate.
  if(sgn>0?p<W(r2)*den:p>W(r2)*den){p=r2;q=den;}
  if(!have||(sgn>0?p*b<a*q:p*b>a*q)){a=p;b=q;have=true;}}
 void merge(const SqRate&z){if(z.have&&(!have||(sgn>0?z.a*b<a*z.b:z.a*b>a*z.b)))*this=z;}
};
struct Mixed{Rate one,two,lift,blendN,blend1;SqRate mixed;void merge(const Mixed&z){one.merge(z.one);two.merge(z.two);lift.merge(z.lift);blendN.merge(z.blendN);blend1.merge(z.blend1);mixed.merge(z.mixed);}};
inline uint32_t hybrid(const PairMap&e,uint32_t a){if(e.a)a=e.a[a].oldest;if(e.b)a=e.b[a].newest;return a;}

// Coefficient generation shares the quadratic M2 geometry. F1[w][y] is the
// score after retaining second-oldest w and inserting newest y (one arrival).
// For each possible oldest x the one-arrival row is R0+R1*a.
template<class Visit>void scan_mixed_rows(const Row&r,const I F[J][J],const I F1[J][J],int h,Visit visit){
 int q=int(r.vac.size()),Hidx=q-1;const int*holes=r.vac.data();I C0[J],D0[J],C[J],D[J];
 for(int iy=0;iy<q;iy++){
  int y=holes[iy];I c=G*F[y][L],last=0;
  for(int iz=0;iz<Hidx;iz++)if(iz!=iy){int nx=iz+1;if(nx==iy&&iy<Hidx)nx++;int z=holes[iz];last=F[y][z];c+=(holes[nx]-z)*last;}
  C0[iy]=c;D0[iy]=last-F[y][L];
 }
 int j=0;
 for(int iw=0;iw<q;iw++){
  int w=holes[iw];
  for(int iy=0;iy<q;iy++)if(iw!=iy||iw==Hidx){I c=C0[iy],d=D0[iy];
   if(iw<Hidx){int pr=iw-1,nx=iw+1;if(pr==iy)pr--;if(nx==iy&&iy<Hidx)nx++;int y=holes[iy];I delta=(pr>=0?F[y][holes[pr]]:0)-F[y][w];c+=(holes[nx]-w)*delta;if(nx==Hidx)d+=delta;}C[iy]=c;D[iy]=d;}
  I U0=G*C[Hidx],V0=G*D[Hidx],U1=-C[Hidx],V1=-D[Hidx];
  I R0=G*F1[w][L],R1=-F1[w][L];
  for(int iy=0;iy<Hidx;iy++)if(iy!=iw){int nx=iy+1;if(nx==iw&&iw<Hidx)nx++;int gap=holes[nx]-holes[iy];U0+=gap*C[iy];V0+=gap*D[iy];R0+=gap*F1[w][holes[iy]];if(nx==Hidx){U1+=C[iy];V1+=D[iy];R1+=F1[w][holes[iy]];}}
  for(int ix=0;ix<q;ix++)if(ix!=iw||iw==Hidx){I a=U0,b=U1,c=V0,d=V1,r0=R0,r1=R1;
   if(ix<Hidx){int pr=ix-1,nx=ix+1;if(pr==iw)pr--;if(nx==iw&&iw<Hidx)nx++;I dc=(pr>=0?C[pr]:0)-C[ix],dd=(pr>=0?D[pr]:0)-D[ix],dr=(pr>=0?F1[w][holes[pr]]:0)-F1[w][holes[ix]];int gap=holes[nx]-holes[ix];a+=gap*dc;c+=gap*dd;r0+=gap*dr;if(nx==Hidx){b+=dc;d+=dd;r1+=dr;}}
   visit(j++,a,b,c,d,D[Hidx],h+(iw==Hidx)+(ix==Hidx),ix==Hidx,r0,r1);
  }
 }
 assert(j==int(r.pairs.size()));
}

Mixed mixed_rate(const Layers<V>&v){Mixed all;
 #pragma omp parallel
 {Mixed rr;
 #pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<(t-2));S++){
  if(!feasible(t-2,S))continue;int b=pc(S),h=t-2-b;
  for(const Row&r:rows[b]){size_t q=r.pairs.size();const V*vin[MAXP],*vin1[MAXP],*den[MAXP];I F[J][J],F1[J][J];
   for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];int U=S|(e.newBits<<(t-2)),U1=(S<<1)|(e.i<L)|((e.j<L)<<(t-1)),P=(S<<2)|e.oldBits;
    vin[j]=feasible(t,U)?v[U].data()+e.target->off:nullptr;vin1[j]=feasible(t,U1)?v[U1].data()+e.target->off:nullptr;den[j]=feasible(t,P)?v[P].data()+e.target->off:nullptr;}
   for(int a=0;a<r.P;a++){
    for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];F[e.i][e.j]=vin[j]?decode(vin[j][e.newest(a)]):0;F1[e.i][e.j]=vin1[j]?decode(vin1[j][hybrid(e,a)]):0;}
    scan_mixed_rows(r,F,F1,h,[&](int j,I U0,I U1,I V0,I V1,I D,int u,bool oldHidden,I R0,I R1){
     if(!den[j])return;I v0=decode(den[j][r.pairs[j].oldest(a)]);int lo=u==G?G:0;I r2min=numeric_limits<I>::max();
     rr.one.add(min(R0+R1*lo,R0+R1*u),v0);
     for(int z=lo;z<=u;z++){I x=R0+R1*z,y=geom_at(U0,U1,V0,V1,D,u,oldHidden,z);r2min=min(r2min,y);rr.mixed.add(x,y,v0);rr.lift.add(y,x);rr.blendN.add(n*x+y,n*v0+x);rr.blend1.add(x+y,v0+x);}
     #ifdef ORACLE
     assert(r2min==geom_min(U0,U1,V0,V1,D,u,oldHidden));
     #endif
     rr.two.add(r2min,v0);
    });
   }
  }
 }
 #pragma omp critical
 all.merge(rr);}
 assert(all.one.have&&all.two.have&&all.mixed.have&&all.lift.have&&all.blendN.have&&all.blend1.have);return all;
}

#ifdef ORACLE
void mixed_oracle(){
 assert(n<=9&&t<=5);mt19937 rng(461215);int strict=0;
 int reps=n==4&&t==2&&L==1&&sgn==1?5:4;
 for(int rep=0;rep<reps;rep++){
  auto v=alloc<V>(t,0);for(auto&z:v)for(V&x:z){int value=rep==0?CAP:rep==1?int((Q+int(rng()%Q))<<E):int(1+rng()%CAP);x=encode(sgn*value);}
  if(rep==4){assert(v[0].size()==1&&v[1].size()==1&&v[2].size()==1);v[0][0]=encode(1000);v[1][0]=encode(600);v[2][0]=encode(290);}
  auto got=mixed_rate(v);Mixed want;auto [m2,r2]=step2<I>(v);auto m1=step1(v);size_t full=0;vector<int>q;
  function<void(unsigned)> walk=[&](unsigned occ){if(int(q.size())==t){full++;I r1=0,r2=0;auto P=project(q);I v0=decode(v[P.S][P.idx]);
   for(int a=0;a<n;a++){int y=park(occ,a);if(y<0)continue;vector<int>q1(q.begin()+1,q.end());q1.push_back(y);auto R=project(q1);r1+=decode(v[R.S][R.idx]);unsigned occ1=(occ^(1u<<q[0]))|(1u<<y);
    for(int b=0;b<n;b++){int z=park(occ1,b);if(z<0)continue;vector<int>q2(q1.begin()+1,q1.end());q2.push_back(z);auto R2=project(q2);r2+=decode(v[R2.S][R2.idx]);}}
   want.one.add(r1,v0);want.two.add(r2,v0);want.mixed.add(r1,r2,v0);want.lift.add(r2,r1);want.blendN.add(n*r1+r2,n*v0+r1);want.blend1.add(r1+r2,v0+r1);return;
  }for(int y=0;y<n;y++)if(!(occ>>y&1)){q.push_back(y);walk(occ|(1u<<y));q.pop_back();}};walk(0);
  assert(W(got.one.a)*want.one.b==W(want.one.a)*got.one.b&&W(got.two.a)*want.two.b==W(want.two.a)*got.two.b);
  assert(got.mixed.a*want.mixed.b==want.mixed.a*got.mixed.b);
  for(auto q:{make_pair(got.lift,want.lift),make_pair(got.blendN,want.blendN),make_pair(got.blend1,want.blend1)})assert(W(q.first.a)*q.second.b==W(q.second.a)*q.first.b);
  SqRate separate;for(unsigned S=0;S<v.size();S++)for(size_t a=0;a<v[S].size();a++)separate.add(m1[S][a],m2[S][a],decode(v[S][a]));
  W delta=got.mixed.a*separate.b-separate.a*got.mixed.b;assert(sgn*delta>=0);strict+=sgn*delta>0;
  assert(sgn*(got.mixed.a*got.two.b-W(got.two.a)*got.mixed.b)>=0);
  if(rep==4){assert(50*got.mixed.a==309*got.mixed.b&&50*separate.a==307*separate.b);assert(50*W(got.two.a)==307*W(got.two.b));}
  printf("MIXED ORACLE PASS rep=%d literal=%zu correlated=%s/%s separate=%s/%s\n",rep,full,dec(got.mixed.a).c_str(),dec(got.mixed.b).c_str(),dec(separate.a).c_str(),dec(separate.b).c_str());
 }
 printf("MIXED STRICT %d/%d\n",strict,reps);
}
#endif

#ifndef A46_LIFT_NO_MAIN
int main(int argc,char**argv){assert(argc==8||argc==10);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);H=atoi(argv[7]);B=argc==10?atoi(argv[8]):0;QLOW=argc==10?atoi(argv[9]):0;G=n-L;assert(t>=2&&t<=12&&n<=30&&L>=1&&L<=18&&G>=1&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&0<=QLOW&&QLOW<=min(B,K+1)&&B<=L&&abs(sgn)==1&&H>=0);prepare();printf("n=%d t=%d L=%d K=%d old=%d B=%d QLOW=%d sign=%d cap=%d full=%zu frozen=%zu count=2\n",n,t,L,K,O,B,QLOW,sgn,CAP,size_of(t),size_of(t-2));fflush(stdout);
#ifdef ORACLE
 mixed_oracle();return 0;
#endif
 auto v=alloc<V>(t,encode(sgn*CAP));int prevdiv=0;
 for(int h=0;h<=H;h++){int mn=CAP+1,mx=-CAP-1;
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(V z:v[S]){int x=decode(z);mn=min(mn,x);mx=max(mx,x);}assert(sgn*mn>0&&sgn*mx>0);
 W even=0,odd=0;bool anchor=h>=6&&(h<=12||h%3==0||h==H);Rate rate;Mixed mix;
 bool lifted=h>=18&&(h%6==0||h==H);
 if(lifted){mix=mixed_rate(v);rate=mix.two;}else if(h==0||anchor)rate=stream_step<true>(v);if(anchor){even=pair_prefix(v,false);odd=pair_prefix(v,true);assert(sgn*even>0&&sgn*odd>0);}
 int d=max(I(1),(I(n)*n*max(abs(mn),abs(mx))+CAP-1)/CAP);setdiv(d);
 printf("h %d div %d min %d max %d even %s odd %s rate %lld/%lld approx %.12f",h,prevdiv,mn,mx,dec(even).c_str(),dec(odd).c_str(),(long long)rate.a,(long long)rate.b,double(rate.a)/rate.b);
 if(lifted)printf(" one %lld/%lld mixed2 %s/%s lift %lld/%lld blendN %lld/%lld blend1 %lld/%lld",(long long)mix.one.a,(long long)mix.one.b,dec(mix.mixed.a).c_str(),dec(mix.mixed.b).c_str(),(long long)mix.lift.a,(long long)mix.lift.b,(long long)mix.blendN.a,(long long)mix.blendN.b,(long long)mix.blend1.a,(long long)mix.blend1.b);printf("\n");fflush(stdout);if(h==H)break;stream_step<false>(v);prevdiv=d;
 }
}
#endif
