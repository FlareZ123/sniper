// Correlated one/two-arrival stopping repair. The two rows share a single
// initial completion, so one-step row depends only on the first hidden hole.
I cond_geom(const Geom&g,int a){auto phi=[&](int z){return g.U0+g.U1*a+(g.V0+g.V1*a)*z;};if(g.u==G)return g.oh?min(phi(0),phi(G-1)):phi(G);if(!g.oh){I d=(g.D>=0&&g.u<G-1)?1:g.u+1-a;return phi(a)+g.D*d*d;}I ans=INT64_MAX;if(a>=1)ans=min(phi(0),phi(a-1));if(a<g.u){I d=g.D>=0?(g.u==G-1?G-a:1):I(g.u-a)*(g.u+1-a);ans=min(ans,phi(a)+g.D*d);}assert(ans!=INT64_MAX);return ans;}
struct OneRow{I c,d;};
OneRow onerow(const Row&r,const I F1[J][J],int w,int x){I c=G*F1[w][L],last=0;int prev=-1;for(int y:r.vac)if(y<L&&y!=w&&y!=x){if(prev>=0)c+=(y-prev)*F1[w][prev];prev=y;last=F1[w][y];}if(prev>=0)c+=(L-prev)*last;return {c,last-F1[w][L]};}
W stopmin(const Geom&g,const OneRow&r,I P,I Q0){W ans=(W(1)<<126);int lo=g.u==G?G:0;for(int a=lo;a<=g.u;a++){W z=max(W(r.c+r.d*a)*P*Q0,W(cond_geom(g,a))*Q0*Q0);ans=min(ans,z);}return ans;}
struct StopStat{Rate r1,r2;uint64_t one=0,two=0,cor=0,viol=0,seen=0,changed=0;};
// Immutable old snapshot also provides mixed terminal (w,R,y) vectors,
// which generally do not belong to the disjoint two-step input group.
StopStat stopstep(Layers<V>&v,I P,I Q0,bool repair){assert(P>0&&Q0>0);Snapshot*ss=repair?new Snapshot(v):nullptr;StopStat all;
 #pragma omp parallel
 {StopStat st;
 #pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<(t-2));S++){int b=pc(S);if(!legal(t-2,b))continue;int h=t-2-b;vector<V>scratch[4],denom[4],mix[4];const V*mixbase[4]{};for(int j=0;j<4;j++){int A=(S<<2)|j,M=(S<<1)|(j&1)|((j>>1)<<(t-1));if(repair){size_t az=legal(t,pc(A))?nc[pc(A)]:0,mz=legal(t,pc(M))?nc[pc(M)]:0;denom[j].resize(az);ss->get(A,denom[j]);scratch[j]=denom[j];mix[j].resize(mz);ss->get(M,mix[j]);mixbase[j]=mix[j].empty()?nullptr:mix[j].data();}else mixbase[j]=v[M].empty()?nullptr:v[M].data();}
  for(const Row&r:rows[b]){size_t q=r.pairs.size();const V*vin[MAXP],*den[MAXP],*v1[MAXP];V*vout[MAXP];I F[J][J],F1[J][J],raws[MAXP];Geom gp[MAXP];for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];int U=S|(e.newBits<<(t-2)),A=(S<<2)|e.oldBits;vin[j]=v[U].empty()?nullptr:v[U].data()+e.target->off;den[j]=repair?(denom[e.oldBits].empty()?nullptr:denom[e.oldBits].data()+e.target->off):(v[A].empty()?nullptr:v[A].data()+e.target->off);vout[j]=repair&&!scratch[e.oldBits].empty()?scratch[e.oldBits].data()+e.target->off:nullptr;v1[j]=mixbase[e.newBits]?mixbase[e.newBits]+e.target->off:nullptr;}
   for(int a=0;a<r.P;a++){for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];F[e.i][e.j]=vin[j]?decode(vin[j][e.newest(a)]):0;uint32_t k=a;if(e.a)k=e.a[k].oldest;if(e.b)k=e.b[k].newest;F1[e.i][e.j]=v1[j]?decode(v1[j][k]):0;}fast_rows(r,F,h,raws,gp);
    for(size_t j=0;j<q;j++){if(!den[j])continue;const auto&e=r.pairs[j];uint32_t k=e.oldest(a);I f=decode(den[j][k]),z2=raws[j];auto g=gp[j];auto row1=onerow(r,F1,e.i,e.j);I z1=row1.c+(g.u==G?G*row1.d:g.u*min(I(0),row1.d));st.r1.add(z1,f);st.r2.add(z2,f);st.seen++;if(W(z2)*Q0*Q0>=W(f)*P*P){st.two++;continue;}if(W(z1)*Q0>=W(f)*P){st.one++;continue;}W raw=stopmin(g,row1,P,Q0);if(raw>=W(f)*P*P){st.cor++;continue;}st.viol++;if(repair){I z=I(flw(raw,W(P)*P));assert(sgn*z>0&&abs(z)<=CAP);V code=encode(z);if(code<vout[j][k]){vout[j][k]=code;st.changed++;}}}
   }
  }
  if(repair)for(int j=0;j<4;j++)v[S|(j<<(t-2))].swap(scratch[j]);
 }
 #pragma omp critical
 {all.r1.merge(st.r1);all.r2.merge(st.r2);all.one+=st.one;all.two+=st.two;all.cor+=st.cor;all.viol+=st.viol;all.seen+=st.seen;all.changed+=st.changed;}}
 delete ss;if(repair){Layers<V>rot(1u<<t);unsigned mask=(1u<<t)-1;for(unsigned S=0;S<(1u<<t);S++)rot[((S<<2)&mask)|(S>>(t-2))].swap(v[S]);v.swap(rot);}assert(all.one+all.two+all.cor+all.viol==all.seen);return all;}
