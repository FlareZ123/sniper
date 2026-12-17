#define main cohort25_main
#include "cohort25.cpp"
#undef main
#include <omp.h>
// y1,y2 are projected larger outcomes of first two post-classical arrivals.
// c=-1 cancels a matched pair; c=-2 retains a ghost with cap -1.
struct Key {int y1,y2,c1,c2; bool operator<(const Key&b)const{return tie(y1,y2,c1,c2)<tie(b.y1,b.y2,b.c1,b.c2);} };
struct Near2 {int H,j,N,u;U Q;vector<int> sites;vector<U> sub;vector<V> f;
 Near2(U Q_,int H_):H(H_),j(pc(Q_)),N(n-H-(H<n)),u(s-j),Q(Q_){assert(u>=0&&u<=N);for(U q=Q;q;q&=q-1)sites.push_back(lo(q));sub.resize(1u<<j);f.resize(1u<<j);for(U x=1;x<(1u<<j);x++)sub[x]=sub[x&(x-1)]|(1u<<sites[lo(x)]);U all=(1u<<j)-1;f[all]=1;for(int x=all-1;x>=0;x--){for(U rr=all^x;rr;rr&=rr-1){int i=lo(rr);f[x]+=V(gap(sub[x],sites[i],H))*f[x|(1u<<i)];}}}
};
// near masks contain all sites strictly before second exterior final hole H.
// if <=1 exterior hole, H=n. All other final masks are counted by far B.
template<class F> void near2loop(U P,F fun){
 for(int h=L;h<=n;h++){for(int H=h+1;H<=n+1;H++){
  if(H==n+1&&h<n)continue;int len=min(H,n);U Q=P|((((1u<<(len-L))-1)<<L));if(h<n)Q^=1u<<h;
  int u=s-pc(Q),N=n-len-(len<n);if(u>=0&&u<=N)fun(Near2(Q,len));
 }}
}
int parkN(U M,int p){U v=~M&((1u<<(p+1))-1);return v?hi(v):-1;}
U relN(U M,int d,int H){if(d<H){assert(M>>d&1);M^=1u<<d;}return M;}
U nexN(U M,int d,int z,int H){M=relN(M,d,H);if(z<H){assert(!(M>>z&1));M|=1u<<z;}return M;}
// enumerate pair of successful outcomes below H and one far group [H,n).
// first early step: both far outcomes certainly >=H, because H was vacant.
// second early step: far outcomes guaranteed >=L by two originally vacant exterior sites.
// near states exact for p<H; outcome comparison in far group may be unknown.
template<class F> void nearrows(U A,U D,int H,F f){
 U cuts=(~A|~D)&((1u<<H)-1);int start=0;
 while(start<H){int a=parkN(A,start),d=parkN(D,start);U v=cuts&~((1u<<(start+1))-1);int end=v?lo(v):H;if(a>=0&&d>=0)f(a,d,end-start,false);start=end;}
 if(H<n)f(H,H,n-H,true);
}
using Mass=map<Key,map<U,V>>;
void add_early(const Near2&a,int q1,int q2,V w,Mass& mass,bool cap){
 int H=a.H;U A=relN(a.Q,q1,H),D=a.Q;
 nearrows(A,D,H,[&](int x1,int y1,int mult1,bool far1){
  int c1=-1;if(x1!=y1||(far1&&q1>=H))c1=cap?(x1==0?-2:min(t-1,x1-1)):t-1;
  U A1=nexN(A,q2,x1,H),D1=nexN(D,q1,y1,H);
  nearrows(A1,D1,H,[&](int x2,int y2,int mult2,bool far2){
   int c2=-1;if(x2!=y2||far2)c2=cap?(x2==0?-2:min(t-1,x2-1)):t-1;
   if(c1==-1&&c2==-1)return;
   U M=nexN(D1,q2,y2,H)&ALL;Key key{min(y1,L),min(y2,L),c1,c2};mass[key][M]+=w*mult1*mult2;
  });
 });
}
bool keep(int c){return c!=-1;}
int limit(int c){return c==-2?-1:c;}
struct Two : Cohort {
 Key K; vector<V> bases;
 Two(Key k):Cohort(s,0,0,t-1),K(k),bases(1u<<L,UINT64_MAX){}
 U bit(int y){return y<L?1u<<y:0;}
 // Count actual larger successes in next step with failure already possible at 24,
 // or count only successful p<=t-1 if smaller first failure must occur at 25.
 V failterm(U M,int p,int c){int r=first(M);return p<=c?V(n-r):V(max(0,t-r));}
 // terminal augmented failure at 25 after successful augmentation at 24.
 V terminal(U M,U G,int c){if(!G||c<0)return 0;assert(!(M&G));return max(0,min(c,first(M|G)-1)-lo(G)+1);}
 V step24(U M){
  int y=K.y1,z=K.y2, c1=limit(K.c1),c2=limit(K.c2); bool f1=keep(K.c1),f2=keep(K.c2);
  int cap=t-1;if(f1)cap=min(cap,c1);if(f2)cap=min(cap,c2);
  U add=f2?bit(z):0;
  if(!f1)return row(M,z,[&](U N){return terminal(N,add,cap);});
  U G=bit(y);int b=s-pc(M),out=n-L;assert(b>=0&&b<=out);assert(!(M&G));
  V fixed=0;for(int p=0;p<L;p++){
   int a=park(M,p);if(a<0)continue;int v=park(M|G,p);U N=next(M,z,a);
   if(v<0)fixed+=failterm(N,p,c1);
   else{U g=G;if(G&&(G>>a&1))g=1u<<v;fixed+=terminal(N,g|add,cap);}
  }
  // exterior p>=L. Conditional on the first one/two exterior vacancies,
  // aggregate the literal outcomes. If first ghost outside but not first hole,
  // augmentation has same first hole and any retag stays outside.
  int holes=out-b;int a=park(M,L-1),v=park(M|G,L-1);V best=0;
  auto bothVisible=[&](int count)->V{if(!count||a<0)return 0;U N=next(M,z,a);if(v<0)return V(count)*failterm(N,L,c1);U g=G;if(G&&(G>>a&1))g=1u<<v;return V(count)*terminal(N,g|add,cap);};
  auto bothOutside=[&](int count)->V{if(!count)return 0;return V(count)*terminal(next(M,z,L),G|add,cap);};
  if(G){int h0=holes?L:n,h1=holes?L+b:n;for(int h=h0;h<=h1;h++)best=max(best,bothVisible(h-L)+bothOutside(n-h));}
  else {assert(holes>=1); // exterior ghost occupies an actual hole.
   for(int h=L;h<=L+b;h++){
    if(holes>=2)best=max(best,bothVisible(h-L)+bothOutside(n-h)); // ghost not first hole
    int h2lo=holes>=2?h+1:n,h2hi=holes>=2?L+b+1:n;
    for(int h2=h2lo;h2<=h2hi;h2++){
     V mid=0;if(h2>h){U N=next(M,z,L);if(v<0)mid=V(h2-h)*failterm(N,L,c1);else mid=V(h2-h)*terminal(N,(1u<<v)|add,cap);}
     best=max(best,bothVisible(h-L)+mid+bothOutside(n-h2));
    }
   }
  }
  return fixed+best;
 }
 V base2(U M){V& ans=bases[M];if(ans!=UINT64_MAX)return ans;return ans=row(M,K.y1,[&](U N){return step24(N);});}
 V go(U M,U O,int o){assert((O&~M)==0&&o>=0&&o<=s-pc(M));assert((M&bit(K.y1))==bit(K.y1)&&(M&bit(K.y2))==bit(K.y2));assert(!(O&(bit(K.y1)|bit(K.y2))));size_t idx=size_t(tern[M]+tern[O])*(s+1)+o;V& ans=mem[idx];if(ans!=UINT64_MAX)return ans;if(!(O||o))return ans=base2(M);ans=0;for(U dd=O;dd;dd&=dd-1){int d=lo(dd);ans=max(ans,row(M,d,[&](U N){return go(N,O^(1u<<d),o);}));}if(o)ans=max(ans,row(M,L,[&](U N){return go(N,O,o-1);}));return ans;
 }
 V initial(U M){U O=M&~(bit(K.y1)|bit(K.y2));return go(M,O,t-1-pc(O));}
};
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);if(argc>2)t=atoi(argv[2]);if(argc>3)L=atoi(argv[3]);bool cap=argc<=4||atoi(argv[4]);s=t+1;assert(n<=20&&t>=2&&t<=11&&t+1<n&&L>=t&&L<=min(n,14));ALL=(1u<<L)-1;tern.resize(1u<<L);vector<int>pw(L);p3=1;for(int i=0;i<L;i++){pw[i]=p3;p3*=3;}for(U x=1;x<=ALL;x++)tern[x]=tern[x&(x-1)]+pw[lo(x)];
 vector<Mass> masses(omp_get_max_threads());vector<I> totals(omp_get_max_threads());
 #pragma omp parallel for schedule(dynamic)
 for(U P=0;P<=ALL;P++){if(pc(P)>s||s-pc(P)>n-L)continue;int thread=omp_get_thread_num();Mass& mass=masses[thread];near2loop(P,[&](const Near2&a){
  for(int i=-1;i<a.j;i++)for(int j=-1;j<a.j;j++){if(i>=0&&i==j)continue;int far=(i<0)+(j<0);if(far>a.u)continue;U K=0;V w=1;int q1=a.H,q2=a.H;if(i>=0){q1=a.sites[i];K|=1u<<i;w*=gap(0,q1,a.H);}if(j>=0){q2=a.sites[j];w*=gap(a.sub[K],q2,a.H);K|=1u<<j;}w*=a.f[K]*binom(s-2,a.j-pc(K))*B(a.N,a.u);totals[thread]+=w;if(w)add_early(a,q1,q2,w,mass,cap);
  }
 });}
 I pref=0;for(I v:totals)pref+=v;assert(pref==B(n,s));Mass mass;for(auto&m:masses)for(auto&[k,rows]:m)for(auto&[M,w]:rows)mass[k][M]+=w;cout<<"n "<<n<<" t "<<t<<" L "<<L<<" keys "<<mass.size()<<"\n"<<flush;
 vector<pair<Key,map<U,V>>> jobs;for(auto&v:mass)jobs.push_back(v);vector<I> vals(jobs.size());
 #pragma omp parallel for schedule(dynamic)
 for(size_t j=0;j<jobs.size();j++){auto&[k,rows]=jobs[j];Two F(k);I v=0;for(auto[M,w]:rows)v+=I(w)*F.initial(M);vals[j]=v;}
 I ans=0;for(I v:vals)ans+=v;cout<<"reverse25 total "<<dec(ans)<<"\n";return 0;
}
