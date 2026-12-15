// Reciprocal full-layer transfer and mask-extremal weighted prefix anchor.
namespace recip12 {
void weighted_job(int S,Scratch &scratch,Rate &rr){
 int p=t-1,b=pc(S),h=p-b,T=S|(1u<<p);auto&far=layers[t][S];auto&src=plans[p][S];auto&newf=plans[t][S];auto&newl=plans[t][T];const V*low=b<L?layers[t][T].data():nullptr;
 int SF=rot(S),SL=rot(T);const Plan *oldf=&plans[t][SF],*oldl=&plans[t][SL];
 V*of=nullptr,*ol=nullptr;const V*pf=nullptr,*pl=nullptr;
 if(h<G){scratch.reset(scratch.f,oldf->cells);of=scratch.f.data();if(needrate){readprev(SF,scratch.oldf);pf=scratch.oldf.data();}}else scratch.reset(scratch.f,0);
 if(b<L){scratch.reset(scratch.l,oldl->cells);ol=scratch.l.data();if(needrate){readprev(SL,scratch.oldl);pl=scratch.oldl.data();}}
 for(size_t i=0;i<rows[b].size();i++){
  const auto&r=rows[b][i];int k=r.nh,detail=src.k[i],P=src.off[i+1]-src.off[i];const V*in[J];V*out[J];const V*old[J];const Pair*nm[J];const Pair*om[J];
  const V*fin=nullptr;V*fout=nullptr;const V*fold=nullptr;const uint32_t*fnmap=nullptr,*fomap=nullptr;
  if(h<G){int l=newf.k[i];assert(l<=detail);fin=far.data()+newf.off[i];if(l<detail)fnmap=hm[b][detail][l].data();l=oldf->k[i];assert(l<=detail);fout=of+oldf->off[i];if(needrate)fold=pf+oldf->off[i];if(l<detail)fomap=hm[b][detail][l].data();}
  for(int j=0;j<k;j++){int target=r.target[j],l=newl.k[target];in[j]=low+newl.off[target];nm[j]=mp[b][detail][l][r.rank[j]];assert(nm[j]);l=oldl->k[target];out[j]=ol+oldl->off[target];if(needrate)old[j]=pl+oldl->off[target];om[j]=mp[b][detail][l][r.rank[j]];assert(om[j]);}
  for(int a=0;a<P;a++){
   I f=h<G?decode(fin[fnmap?fnmap[a]:a]):0,A=0,w[J+1];w[0]=0;
   for(int j=0;j<k;j++){I v=decode(in[j][nm[j][a].newest]);w[j+1]=v;A+=r.gaps[j]*v;}
   if(h<G){I val=raw(SF,A,w[k],f);int q=fomap?fomap[a]:a;assert(sgn*val>0);if(needrate)rr.add(val,I(D)*decode(fold[q]));V a=roundraw(val);if(a<fout[q])fout[q]=a;}
   for(int j=0;j<k;j++){I d=w[j]-w[j+1];I val=raw(SL,A+r.gaps[j]*d,w[k]+(j+1==k?d:0),f);int q=om[j][a].oldest;assert(sgn*val>0);if(needrate)rr.add(val,I(D)*decode(old[j][q]));V&v=out[j][q];V a=roundraw(val);if(a<v)v=a;}
  }
 }
 far.swap(scratch.f);if(b<L)layers[t][T].swap(scratch.l);
}
Rate weighted_step(){
 Rate all;if(needrate)snapshot();int p=t-1;
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(feasible(p,S))weighted_job(S,scratch,rr);
#pragma omp critical
 all.merge(rr);}
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1<<t);S++)rotated[rot(S)].swap(layers[t][S]);layers[t].swap(rotated);
 if(needrate){assert(close(fd)==0);fd=-1;}return all;
}
void prefix_job(int p,int S,U D0){
 int b=pc(S),h=p-b,T=S|(1u<<p);auto&cur=layers[p][S];auto&far=layers[p+1][S];auto&src=plans[p][S];auto&newf=plans[p+1][S];auto&newl=plans[p+1][T];const V*low=b<L?layers[p+1][T].data():nullptr;cur.resize(src.cells);
 U fw=1,lw=1;if(p==t-1){fw=sgn>0?wmin[S]:wmax[S];lw=sgn>0?wmin[T]:wmax[T];if(h<G)assert(fw>0);if(b<L)assert(lw>0);}
 for(size_t i=0;i<rows[b].size();i++){
  const auto&r=rows[b][i];int k=r.nh,detail=src.k[i],P=src.off[i+1]-src.off[i];const V*in[J];const Pair*nm[J];const V*fin=nullptr;const uint32_t*fnmap=nullptr;
  if(h<G){int l=newf.k[i];assert(l<=detail);fin=far.data()+newf.off[i];if(l<detail)fnmap=hm[b][detail][l].data();}
  for(int j=0;j<k;j++){int target=r.target[j],l=newl.k[target];in[j]=low+newl.off[target];nm[j]=mp[b][detail][l][r.rank[j]];assert(nm[j]);}
  for(int a=0;a<P;a++){I f=h<G?I(fw)*decode(fin[fnmap?fnmap[a]:a]):0,z=G*f,last=0;for(int j=0;j<k;j++){last=I(lw)*decode(in[j][nm[j][a].newest]);z+=r.gaps[j]*last;}I val=z+rmin(h,last-f);cur[src.off[i]+a]=down(unscale(val,D0));}
 }
}
int maxabs_layer(int p){int mx=0;
#pragma omp parallel for reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)for(V x:layers[p][S])mx=max(mx,abs(decode(x)));
 assert(mx>0);return mx;}
int minabs_layer(int p){int mn=CAP;
#pragma omp parallel for reduction(min:mn) schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)for(V x:layers[p][S])mn=min(mn,abs(decode(x)));
 assert(mn>0);return mn;}
pair<I,vector<int>> prefix_anchor(int k){
 vector<int>ds;U D0=tail12::WMAX;int maxw=*max_element(wmax.begin(),wmax.end());
 for(int p=t-1;p>=0;p--){
  int mx=maxabs_layer(p+1);U mult=p==t-1?U(maxw):1,den=p==t-1?D0:1;U top=U(n)*mx*mult;U bot=U(CAP)*den;int d=max<U>(1,(top+bot-1)/bot);setdiv(d);ds.push_back(d);
#pragma omp parallel for schedule(dynamic,1)
  for(int S=0;S<(1<<p);S++)if(feasible(p,S))prefix_job(p,S,den);
  if(p+1<t)for(auto&v:layers[p+1])vector<V>().swap(v);
 }
 int e=decode(layers[0][0][0]);assert(sgn*e>0);printf("# reciprocal anchor k=%d D0=%llu norm=%u empty=%d divs=",k,(unsigned long long)D0,norm,e);for(size_t j=0;j<ds.size();j++)printf("%s%d",j?",":"",ds[j]);puts("");fflush(stdout);vector<V>().swap(layers[0][0]);return {e,ds};
}
int recurrent_divisor(int mx){
 U lo=UINT32_MAX,hi=0;for(size_t S=0;S<wmin.size();S++)if(wmin[S]){lo=min(lo,U(wmin[S]));hi=max(hi,U(wmax[S]));}
 assert(lo>0&&hi>=lo);
 __uint128_t num=(__uint128_t(n+G)*hi*D+__uint128_t(n+2)*lo)*mx+__uint128_t(lo);
 __uint128_t den=__uint128_t(lo)*D*CAP;
 U d=U((num+den-1)/den);assert(d>0&&d<=INT_MAX);return int(d);
}
void run(){
 restore_full();Rate rr;
 for(int k=0;k<=rounds;k++){
  int mn=minabs_layer(t),mx=maxabs_layer(t);printf("# reciprocal h=%d div=%d minabs=%d maxabs=%d rate=%lld/%lld approx=%.12f\n",k,k?divi:0,mn,mx,(long long)rr.a,(long long)rr.b,double(rr.a)/rr.b);fflush(stdout);
  if(k%anchorEvery==0||k==rounds){prefix_anchor(k);}
  if(k==rounds)break;needrate=k%anchorEvery==0||k==rounds-1;setdiv(recurrent_divisor(mx));rr=weighted_step();
 }
}
}
