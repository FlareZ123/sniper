// Agent 68: two-sided prefix calibration of spatial product witnesses.
#define main product13_main
#include "parking_product_agent13.cpp"
#undef main
#include <unordered_map>
using Bank=unordered_map<u64,u64>;
// Exact sums of all marked local parking masses, with a nibble per stage.
// This small occupancy-only DP does not enumerate ordered tuples.
Bank totals(int n,int final,int degree,bool low){
 using Rows=unordered_map<u64,vector<u64>>;
 Local C(n,0,0); assert(final<=n&&final<=T&&degree<=T&&T<=12);
 Rows cur;cur[0]={1};
 for(int p=0;p<final;p++){
  Rows nxt;
  for(const auto& kv:cur){u64 key=kv.first;int used=0;for(int j=0;j<p;j++)used+=(key>>(4*j))&15;
   int maxmark=min(degree-used,low?1:degree);
   for(int k=0;k<=maxmark;k++){
    u64 kk=key|(u64(k)<<(4*p));auto& z=nxt[kk];assert(z.empty());z.assign(C.masks[p+1].size(),0);
    for(size_t mi=0;mi<C.masks[p].size();mi++){
     u32 mask=C.masks[p][mi],holes=((1u<<n)-1)^mask;
     while(holes){int y=first(holes);holes&=holes-1;u32 next=mask|(1u<<y);
      u64 weight=(holes?first(holes):n)-y;
      if(low&&k)weight=!holes;
      if(!low&&k){u32 rem=((1u<<n)-1)^next;int r=rem?first(rem):n;for(int j=0;j<k;j++)weight*=r;}
      u128 val=u128(weight)*kv.second[mi]+z[C.rank[p+1][next]];assert(val<=UINT64_MAX);z[C.rank[p+1][next]]=val;
     }
    }
   }
  }
  cur.swap(nxt);
 }
 Bank out;for(const auto& kv:cur){u128 sum=0;for(u64 q:kv.second)sum+=q;assert(sum<=UINT64_MAX);out.emplace(kv.first,u64(sum));}return out;
}
struct PrefixBank{
 Marked X,Y; vector<Bank> ax,ay; vector<u64> total,partial;
 PrefixBank(const Board&A,const Board&B):X(A.loc,true,2),Y(B.loc,false,2),ax(T+1),ay(T+1),total(NS),partial(NS){
  for(int b=max(0,T-G);b<=min(L,T);b++){
   ax[b]=totals(L,b,b,true);ay[T-b]=totals(G,T-b,b,false);
  }
  u128 all=0;
  for(int s=0;s<NS;s++)if(feasible(s)){
   int b=pc(s),h=T-b,stage[16]={},k=0,j=0;
   for(int i=0;i<T;i++)if(s&(1<<i))stage[k++]=j;else j++;
   u128 z=0,p=0;
   for(int m=0;m<(1<<b);m++){
    u64 x=0,y=0;bool ok=true;
    for(int i=0;i<b;i++)if(m&(1<<i)){if(!stage[i]){ok=false;break;}x|=1ull<<(4*i);y+=1ull<<(4*(stage[i]-1));}
    if(!ok)continue;
    u128 term=u128(ax[b].at(x))*ay[h].at(y);z+=term;if(pc(m)<=2)p+=term;
   }
   assert(p<=z&&z<=UINT64_MAX);total[s]=z;partial[s]=p;all+=z;
  }
  u128 expected=N-T+1;for(int j=1;j<T;j++)expected*=N+1;
  assert(all==expected);cerr<<"classical_prefix="<<dec(all)<<" PASS\n";
 }
 tuple<u128,u128,u64,u64> bounds(const Board&A,const Board&B)const{
  vector<u128> lo(NS),hi(NS);vector<u64> mn(NS,UINT64_MAX),mx(NS);
  #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)if(feasible(s)){
   int b=pc(s),h=T-b,stage[16]={},k=0,j=0;for(int i=0;i<T;i++)if(s&(1<<i))stage[++k]=j;else j++;
   const auto& v=A.v[s];const auto& w=B.v[s];
   mn[s]=u64(*min_element(v.begin(),v.end()))**min_element(w.begin(),w.end());
   mx[s]=u64(*max_element(v.begin(),v.end()))**max_element(w.begin(),w.end());
   assert(mn[s]>0);
   u128 p=X.dot(b,0,0,v)*Y.dot(h,0,0,w);
   for(int i=1;i<=b;i++)if(stage[i])p+=X.dot(b,i,0,v)*Y.dot(h,stage[i],0,w);
   for(int i=1;i<=b;i++)if(stage[i])for(int j=i+1;j<=b;j++)if(stage[j])p+=X.dot(b,i,j,v)*Y.dot(h,stage[i],stage[j],w);
   assert(p>=u128(mn[s])*partial[s]&&p<=u128(mx[s])*partial[s]);
   u64 residual=total[s]-partial[s];
   lo[s]=p+u128(mn[s])*residual;hi[s]=p+u128(mx[s])*residual;
  }
  if(N<=8){
   vector<u128> exact(NS);vector<u64> count(NS);vector<int> q;
   auto rec=[&](auto&& rec,u32 occupied,u64 mult)->void{
    if(int(q.size())==T){
     int s=0;for(int i=0;i<T;i++)if(q[i]<L)s|=1<<i;
     auto val=[&](const Board&C){int b=C.count(s),k=0;vector<pair<int,int>> u;for(int i=0;i<T;i++)if((q[i]<L)==C.low)u.push_back({q[i]-(C.low?0:L),k++});sort(u.begin(),u.end());u64 code=0;u32 m=0;for(int j=0;j<b;j++){m|=1u<<u[j].first;code|=u64(u[j].second)<<(4*j);}return C.v[s][(size_t)C.loc.rank[b][m]*C.loc.pat[b].size()+C.loc.find(b,C.loc.canon(b,code))];};
     exact[s]+=u128(mult)*val(A)*val(B);count[s]+=mult;return;
    }
    u32 holes=((1u<<N)-1)^occupied;while(holes){int y=first(holes);holes&=holes-1;int g=(holes?first(holes):N)-y;q.push_back(y);rec(rec,occupied|(1u<<y),mult*g);q.pop_back();}
   };rec(rec,0,1);
   for(int s=0;s<NS;s++){assert(count[s]==total[s]);assert(lo[s]<=exact[s]&&exact[s]<=hi[s]);}
   cout<<" prefix_oracle=PASS";
  }
  u128 low=0,high=0;u64 small=UINT64_MAX,large=0;
  for(int s=0;s<NS;s++){low+=lo[s];high+=hi[s];small=min(small,mn[s]);large=max(large,mx[s]);}
  return {low,high,small,large};
 }
};
int main(int argc,char**argv){
 // The first n arguments agree with A13. All steps are directed fits,
 // with exact two-sided prefix bounds for every old iterate.
 assert(argc==12);N=atoi(argv[1]);T=atoi(argv[2]);L=atoi(argv[3]);G=N-L;NS=1<<T;
 int kl=atoi(argv[4]),ol=atoi(argv[5]),kh=atoi(argv[6]),oh=atoi(argv[7]),it=atoi(argv[8]);upper=atoi(argv[9]);omp_set_num_threads(atoi(argv[10]));
 assert(N<=24&&T<=12&&L>0&&G>0&&T<N);
 Board A(true,L,kl,ol),B(false,G,kh,oh);
 if(string(argv[11])!="-")restore(argv[11],A,B);
 PrefixBank prefix(A,B);
 for(int i=0;i<=it;i++){
  auto [lo,hi,mn,mx]=prefix.bounds(A,B);
  auto hs=extract(B);auto a=scan(A,hs,i<it,true);Scan b;Rate r=a.rate;
  if(i<it){auto ls=extract(A,&a.next);b=scan(B,ls,true,true);}
  if(N<=8){auto ls=extract(A);auto alt=scan(B,ls,false);oracle(A,B,r,alt.rate,i<it?&a.next:nullptr,i<it?&b.next:nullptr,b.scale_num);}
  cout<<" iter="<<i<<" rate="<<r.a<<"/"<<r.b<<" approx="<<(long double)r.a/r.b<<" prefix_lo="<<dec(lo)<<" prefix_hi="<<dec(hi)<<" min="<<mn<<" max="<<mx<<" scale="<<b.scale_num<<"/"<<CAP<<"\n"<<flush;
  if(i<it){A.v.swap(a.next);B.v.swap(b.next);}
 }
}
