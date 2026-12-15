// Agent 46: additive union-projection rate witnesses, without a union score vector.
#define A46_LIFT_NO_MAIN
#include "parking_literal_lift_agent46.cpp"

struct Snapshot{
 int k,o;Layers<V> v;vector<uint32_t> off;vector<C> pat[J][J];vector<int> divs;W even=0,odd=0;Rate rate;
};
void clear_geometry(){for(int b=0;b<J;b++){vector<Row>().swap(rows[b]);maps[b].clear();nc[b]=0;for(int k=0;k<J;k++){vector<C>().swap(pats[b][k]);ready[b][k]=false;}}vector<int>().swap(mrank);}
Snapshot seed(int k,int o,int h){K=k;O=o;B=QLOW=0;prepare();Snapshot z;z.k=k;z.o=o;z.v=alloc<V>(t,encode(sgn*CAP));z.off.resize(1u<<L);for(int b=0;b<=min(t,L);b++)for(const Row&r:rows[b])z.off[r.m]=r.off;
 printf("SEED K=%d O=%d full=%zu frozen=%zu\n",K,O,size_of(t),size_of(t-2));fflush(stdout);
 for(int j=0;j<=h;j++){int mn=CAP+1,mx=-CAP-1;
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(unsigned S=0;S<z.v.size();S++)for(V a:z.v[S]){int x=decode(a);mn=min(mn,x);mx=max(mx,x);}assert(sgn*mn>0&&sgn*mx>0);int d=max(I(1),(I(n)*n*max(abs(mn),abs(mx))+CAP-1)/CAP);printf("seed %d div %d min %d max %d\n",j,j?z.divs.back():0,mn,mx);fflush(stdout);if(j==h)break;z.divs.push_back(d);setdiv(d);stream_step<false>(z.v);}
 z.rate=stream_step<true>(z.v);z.even=pair_prefix(z.v,false);z.odd=pair_prefix(z.v,true);assert(z.rate.have&&sgn*z.even>0&&sgn*z.odd>0);printf("SEEDEND even %s odd %s rate %lld/%lld\n",dec(z.even).c_str(),dec(z.odd).c_str(),(long long)z.rate.a,(long long)z.rate.b);fflush(stdout);
 for(int b=0;b<J;b++)for(int k=0;k<J;k++)z.pat[b][k].swap(pats[b][k]);clear_geometry();return z;
}
C coarsecanon(int b,int k,int o,C p){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int a=(p>>(4*j))&15;if(j>=k&&a>=o){unsigned Q=U&~((1u<<min(b,o))-1);assert(Q);a=largest(Q);}assert(U>>a&1);U^=1u<<a;c|=C(a)<<(4*j);}return c;}
using CoarseMap=vector<vector<uint32_t>>;
CoarseMap make_coarse(const Snapshot&z){CoarseMap out(J);for(int b=0;b<=min(t,L);b++){out[b].resize(nc[b]);int k=min(b,z.k);const auto&p=z.pat[b][k];assert(!p.empty());for(const Row&r:rows[b]){const auto&u=patterns(b,r.k);for(size_t a=0;a<u.size();a++){C c=coarsecanon(b,k,z.o,u[a]);auto it=lower_bound(p.begin(),p.end(),c);assert(it!=p.end()&&*it==c);out[b][r.off+a]=z.off[r.m]+(it-p.begin());}}}return out;}
struct Interval{
 I loN=0,loD=1,hiN=0,hiD=1;bool upper=false,bad=false;uint64_t count=0;
 void lower(I a,I b){assert(a>=0&&b>0);if(W(a)*loD>W(loN)*b){loN=a;loD=b;}}
 void upperbound(I a,I b){assert(a>0&&b>0);if(!upper||W(a)*hiD<W(hiN)*b){hiN=a;hiD=b;upper=true;}}
 void add(I x,I y){count++;if(x>0){if(y<0)lower(-y,x);}else if(x<0){if(y<=0)bad=true;else upperbound(y,-x);}else if(y<0)bad=true;}
 void merge(const Interval&z){count+=z.count;bad|=z.bad;lower(z.loN,z.loD);if(z.upper)upperbound(z.hiN,z.hiD);}
 bool feasible()const{return !bad&&(!upper||W(loN)*hiD<=W(hiN)*loD);}
};
struct Coeff{I U0,U1,V0,V1,D;};
// All endpoint pairs are simultaneously realizable; the row of ANY linear mixture
// is affine in the conditional hidden endpoint parameter.
template<class Visit>void endpoints(const Coeff&a,const Coeff&b,int u,bool oldHidden,Visit visit){
 assert(0<=u&&u<=G&&(!oldHidden||u>=1));
 auto phi=[](const Coeff&c,int x,int z){return c.U0+c.U1*x+(c.V0+c.V1*x)*z;};
 if(u==G){if(oldHidden){visit(phi(a,G,0),phi(b,G,0));visit(phi(a,G,G-1),phi(b,G,G-1));}else visit(phi(a,G,G),phi(b,G,G));return;}
 for(int x=0;x<=u;x++){
  I r=phi(a,x,x),s=phi(b,x,x);
  if(!oldHidden){int p=u+1-x;int q=u==G-1?p:1;visit(r+a.D*q*q,s+b.D*q*q);visit(r+a.D*p*p,s+b.D*p*p);}
  else{if(x>=1){visit(phi(a,x,0),phi(b,x,0));visit(phi(a,x,x-1),phi(b,x,x-1));}
   if(x<u){int p=(u-x)*(u+1-x),q=u==G-1?G-x:1;visit(r+a.D*q,s+b.D*q);visit(r+a.D*p,s+b.D*p);}}
 }
}
I residual(I raw,I den,I P,I Q){W x=W(Q)*raw-W(P)*den;assert(x>numeric_limits<I>::min()&&x<=numeric_limits<I>::max());return I(x);}
Interval union_scan(const Snapshot&a,const Snapshot&b,const CoarseMap&ma,const CoarseMap&mb,I P,I Q){Interval all;
 #pragma omp parallel
 {Interval local;
 #pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<(t-2));S++){
  if(!feasible(t-2,S))continue;int k=pc(S),h=t-2-k;
  for(const Row&r:rows[k]){size_t q=r.pairs.size();const V*aa[MAXP],*bb[MAXP],*da[MAXP],*db[MAXP];const uint32_t*ia[MAXP],*ib[MAXP];I F[J][J],Hh[J][J],zero[J][J]{};Coeff ca[MAXP],cb[MAXP];
   for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];int U=S|(e.newBits<<(t-2)),D=(S<<2)|e.oldBits;aa[j]=feasible(t,U)?a.v[U].data():nullptr;bb[j]=feasible(t,U)?b.v[U].data():nullptr;da[j]=feasible(t,D)?a.v[D].data():nullptr;db[j]=feasible(t,D)?b.v[D].data():nullptr;ia[j]=ma[e.target->b].data()+e.target->off;ib[j]=mb[e.target->b].data()+e.target->off;}
   for(int i=0;i<r.P;i++){
    for(size_t j=0;j<q;j++){const auto&e=r.pairs[j];uint32_t z=e.newest(i);F[e.i][e.j]=aa[j]?decode(aa[j][ia[j][z]]):0;Hh[e.i][e.j]=bb[j]?decode(bb[j][ib[j][z]]):0;}
    scan_mixed_rows(r,F,zero,h,[&](int j,I u0,I u1,I v0,I v1,I d,int,bool,I,I){ca[j]={u0,u1,v0,v1,d};});
    scan_mixed_rows(r,Hh,zero,h,[&](int j,I u0,I u1,I v0,I v1,I d,int,bool,I,I){cb[j]={u0,u1,v0,v1,d};});
    for(size_t j=0;j<q;j++)if(da[j]){const auto&e=r.pairs[j];uint32_t z=e.oldest(i);I va=decode(da[j][ia[j][z]]),vb=decode(db[j][ib[j][z]]);int u=h+(e.i==L)+(e.j==L);
     endpoints(ca[j],cb[j],u,e.j==L,[&](I x,I y){local.add(residual(x,va,P,Q),residual(y,vb,P,Q));});}
   }
  }
 }
 #pragma omp critical
 all.merge(local);}
 return all;
}
#ifdef ORACLE
Interval literal_interval(const Snapshot&a,const Snapshot&b,const CoarseMap&ma,const CoarseMap&mb,I P,I Q){Interval z;vector<int>q;
 auto val=[&](const vector<int>&r){auto p=project(r);int k=pc(p.S);return pair<I,I>{decode(a.v[p.S][ma[k][p.idx]]),decode(b.v[p.S][mb[k][p.idx]])};};
 function<void(unsigned)>walk=[&](unsigned occ){if(int(q.size())==t){auto [va,vb]=val(q);I x=0,y=0;for(int p=0;p<n;p++){int j=park(occ,p);if(j<0)continue;unsigned m=(occ^(1u<<q[0]))|(1u<<j);for(int r=0;r<n;r++){int k=park(m,r);if(k<0)continue;vector<int>w(q.begin()+2,q.end());w.push_back(j);w.push_back(k);auto [a,b]=val(w);x+=a;y+=b;}}z.add(residual(x,va,P,Q),residual(y,vb,P,Q));return;}for(int j=0;j<n;j++)if(!(occ>>j&1)){q.push_back(j);walk(occ|(1u<<j));q.pop_back();}};walk(0);return z;
}
#endif
int main(int argc,char**argv){assert(argc==12);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);int k1=atoi(argv[4]),o1=atoi(argv[5]),k2=atoi(argv[6]),o2=atoi(argv[7]);sgn=atoi(argv[8]);int h=atoi(argv[9]);I P=atoll(argv[10]),Qd=atoll(argv[11]);G=n-L;assert(t>=2&&t<=12&&n<=30&&n>t&&L>=1&&L<=18&&G>=1&&min({k1,o1,k2,o2})>=0&&max({k1,o1,k2,o2})<=t&&abs(sgn)==1&&h>=0&&0<=P&&P<=100000000&&Qd>0&&Qd<=1000000);printf("BLEND n=%d t=%d L=%d sign=%d h=%d\n",n,t,L,sgn,h);auto a=seed(k1,o1,h),b=seed(k2,o2,h);K=max(k1,k2);O=max(o1,o2);prepare();auto ma=make_coarse(a),mb=make_coarse(b);printf("UNION K=%d O=%d full=%zu frozen=%zu no union vector\n",K,O,size_of(t),size_of(t-2));fflush(stdout);
 if(!P){auto r=(sgn>0?W(a.rate.a)*b.rate.b>W(b.rate.a)*a.rate.b:W(a.rate.a)*b.rate.b<W(b.rate.a)*a.rate.b)?a.rate:b.rate;P=I(W(Qd)*r.a/r.b)+(sgn>0?1:-1);assert(P>0);}
 auto z=union_scan(a,b,ma,mb,P,Qd);printf("INTERVAL target %lld/%lld constraints %llu lower %lld/%lld upper %lld/%lld finite %d bad %d feasible %d\n",(long long)P,(long long)Qd,(unsigned long long)z.count,(long long)z.loN,(long long)z.loD,(long long)z.hiN,(long long)z.hiD,z.upper,z.bad,z.feasible());
#ifdef ORACLE
 auto w=literal_interval(a,b,ma,mb,P,Qd);assert(z.feasible()==w.feasible());if(z.feasible()){assert(W(z.loN)*w.loD==W(w.loN)*z.loD&&z.upper==w.upper);if(z.upper)assert(W(z.hiN)*w.hiD==W(w.hiN)*z.hiD);}puts("UNION LITERAL ORACLE PASS");
#endif
}
