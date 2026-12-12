// Exact robust first-K-vacancy projection retaining r oldest physical positions.
// Agent 68. Common reveal of the next tracked age; only reveal to the first
// hidden vacancy OR the released oldest. Remaining spillover minimizes affinely.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <vector>
#include <omp.h>
using namespace std; using U=uint64_t;using I=int64_t;using Mask=uint32_t;
#ifdef WIDE
using Code=int32_t;
#else
using Code=int16_t;
#endif
static constexpr I CAP=numeric_limits<Code>::max()-4;
static constexpr int HOLE=-1,UNKNOWN=-2,MAX=26;
static Mask bit(int x){assert(x>=0&&x<32);return Mask(1)<<x;}
static int pop(Mask x){return __builtin_popcount(x);}static int low(Mask x){assert(x);return __builtin_ctz(x);}
static int top(Mask x){assert(x);return 31-__builtin_clz(x);}
static U fall(int n,int k){if(k>n)return 0;U z=1;for(int i=0;i<k;i++){assert(z<=UINT64_MAX/U(n-i));z*=n-i;}return z;}
static I floorDiv(I x,I d){assert(d>0);return x/d-(x<0&&x%d!=0);}
struct Meta{U base=0,perm=0,inj=0;Mask hidden=0;};
struct Task{Mask S,hm;int first;U begin,end;};
struct Stat{I mn=numeric_limits<I>::max(),mx=numeric_limits<I>::min();U rows=0,reveals=0;void add(I v,U r){mn=min(mn,v);mx=max(mx,v);rows++;reveals+=r;}void merge(const Stat&x){mn=min(mn,x.mn);mx=max(mx,x.mx);rows+=x.rows;reveals+=x.reveals;}};
struct Layer{
 int n,p,K,r;Mask ages,tracked,full;U size=0;vector<Meta>meta;vector<vector<Mask>>holes;vector<int>hrank;vector<Task>tasks;unique_ptr<Code[]>f;
 Layer(int N,int P,int k,int R):n(N),p(P),K(k),r(min(P,R)),ages(bit(p)-1),tracked(bit(r)-1),full(bit(n)-1){
  meta.resize(bit(p));holes.resize(p+1);hrank.assign(bit(p+K),-1);
  for(int V=0;V<=p;V++){int h=V+K-1;for(Mask m=0;m<bit(h);m++)if(pop(m)==K-1){Mask hm=m|bit(h);hrank[hm]=holes[V].size();holes[V].push_back(hm);}}
  for(Mask S=0;S<=ages;S++){int V=pop(S),h=V+K-1;Meta a{size,fall(V,V),fall(n-h-1,pop(tracked&~S)),tracked&~S};assert(a.inj>0);meta[S]=a;for(Mask hm:holes[V]){if(!V){tasks.push_back({S,hm,-1,size,size+a.inj});size+=a.inj;}else{U z=fall(V-1,V-1)*a.inj;for(Mask A=S;A;A&=A-1){tasks.push_back({S,hm,low(A),size,size+z});size+=z;}}}}
  assert(size>0&&size<=numeric_limits<size_t>::max()/sizeof(Code));f.reset(new Code[size]);
 }
 // All initial occupancies up to the needed cutoff are known; unknown sites
 // beyond it are never examined. park=-1 means an untracked park above cutoff.
 U rankAfter(const int*site,const int*loc,int park,int oldpos,bool depart,int oldp)const{
  assert(p==oldp+1-int(depart));Mask S=0,hm=0;int V=0,h=-1,seq[17],hc=0;
  for(int x=0;x<n;x++){int a;if(x==park)a=p-1;else if(depart&&x==oldpos)a=HOLE;else{a=site[x];assert(a!=UNKNOWN);if(depart&&a>=0){assert(a>0);--a;}}
   if(a<0){hm|=bit(x);if(++hc==K){h=x;break;}}else{assert(a<p&&!(S&bit(a)));S|=bit(a);seq[V++]=a;}}
  assert(h>=0&&h==V+K-1&&hrank[hm]>=0);const Meta&m=meta[S];Mask av=S;U pr=0;for(int j=0;j<V;j++){int a=seq[j];pr=pr*(V-j)+pop(av&(bit(a)-1));av^=bit(a);}assert(pr<m.perm);
  Mask avail=full&~(bit(h+1)-1);U ir=0;for(Mask H=m.hidden;H;H&=H-1){int a=low(H),orig=a+depart,x=orig==oldp?park:loc[orig];assert(x>h&&x<n&&(avail&bit(x)));ir=ir*pop(avail)+pop(avail&(bit(x)-1));avail^=bit(x);}assert(ir<m.inj);
  U ix=m.base+(U(hrank[hm])*m.perm+pr)*m.inj+ir;assert(ix<size);return ix;
 }
 void init(int sign,int a,int b,I scale){
  #pragma omp parallel for schedule(dynamic,1)
  for(U j=0;j<tasks.size();j++){auto z=tasks[j];I val=scale*sign*(a-I(b)*low(z.hm));assert(abs(val)<=CAP);fill(f.get()+z.begin,f.get()+z.end,Code(val));}
 }
};
struct Eval{
 const Layer &src,&dst;Code*out;I D;int n,p,K,r,h;bool depart;Mask hm,full;int site[MAX],loc[17],holes[17],vs[17];I best;U reveals;Stat st;
 I score(int park)const{return dst.f[dst.rankAfter(site,loc,park,depart?loc[0]:-1,depart,p)];}
 // First original hidden hole can be any position between the first
 // unforced suffix cell and the (unknownCount+1)th such cell, inclusively
 // except the forced cells. The two endpoints are attainable.
 pair<int,int> spill(int start,int unknownCount)const{int lo=-1,hi=-1;for(int x=start;x<n;x++)if(site[x]==UNKNOWN){if(lo<0)lo=x;if(!unknownCount--){hi=x;break;}}assert(lo>=0&&hi>=lo);return{lo,hi};}
 void row(int zlo,int zhi){assert(zlo>h&&zlo<=zhi&&zhi<n);I raw=0;for(int i=0;i<K-1;i++)raw+=I(holes[i+1]-holes[i])*score(holes[i]);I a=score(holes[K-1]),b=score(-1);int z=a>=b?zlo:zhi;raw+=I(z-h)*a+I(n-z)*b;best=min(best,raw);reveals++;}
 void reveal(int x,Mask unseen){assert(x<n);if(depart&&x==loc[0]){auto z=spill(x+1,pop(unseen));row(z.first,z.second);return;}if(site[x]>=0){reveal(x+1,unseen);return;}assert(site[x]==UNKNOWN);site[x]=HOLE;row(x,x);site[x]=UNKNOWN;for(Mask A=unseen;A;A&=A-1){int a=low(A);assert(loc[a]<0);loc[a]=x;site[x]=a;reveal(x+1,unseen^bit(a));loc[a]=-1;site[x]=UNKNOWN;}}
 void fine(Mask unseen){if(depart&&loc[0]<=h){assert(loc[0]>=0);auto z=spill(h+1,pop(unseen));row(z.first,z.second);}else reveal(h+1,unseen);}
 I evaluate(){best=numeric_limits<I>::max();reveals=0;Mask unseen=0;for(int a=0;a<p;a++)if(loc[a]<0)unseen|=bit(a);
  if(p<r){ // not used: r is global, p<r means all ages are tracked
   assert(!depart&&!unseen);Mask vac=0;for(int x=0;x<n;x++)if(site[x]<0){site[x]=HOLE;vac|=bit(x);}I raw=0;for(Mask A=vac;A;A&=A-1){int x=low(A);Mask rest=A&(A-1);int y=rest?low(rest):n;raw+=I(y-x)*score(x);}best=raw;reveals=1;for(int x=h+1;x<n;x++)if(site[x]==HOLE)site[x]=UNKNOWN;
  }else if(depart&&(unseen&bit(r))){int a=r;assert(a<p);for(int x=h+1;x<n;x++)if(site[x]==UNKNOWN){site[x]=a;loc[a]=x;fine(unseen^bit(a));site[x]=UNKNOWN;loc[a]=-1;}}
  else fine(unseen);
  assert(best!=numeric_limits<I>::max()&&reveals);I v=floorDiv(best,D);assert(abs(v)<=CAP);return v;
 }
 void hidden(Mask H,Mask free,U&idx){if(!H){I v=evaluate();out[idx++]=Code(v);st.add(v,reveals);return;}int a=low(H);for(Mask A=free;A;A&=A-1){int x=low(A);assert(site[x]==UNKNOWN&&loc[a]<0);site[x]=a;loc[a]=x;hidden(H^bit(a),free^bit(x),idx);site[x]=UNKNOWN;loc[a]=-1;}}
 void visible(int j,int V,Mask A,Mask H,U&idx){if(j==V){hidden(H,full&~(bit(h+1)-1),idx);return;}int x=vs[j];for(Mask m=A;m;m&=m-1){int a=low(m);site[x]=a;loc[a]=x;visible(j+1,V,A^bit(a),H,idx);loc[a]=-1;site[x]=UNKNOWN;}}
 Stat run(Task q){hm=q.hm;h=top(hm);fill(site,site+MAX,UNKNOWN);fill(loc,loc+17,-1);int V=0,k=0;for(int x=0;x<=h;x++)if(hm&bit(x)){site[x]=HOLE;holes[k++]=x;}else vs[V++]=x;assert(k==K&&V==pop(q.S));U ix=q.begin;Mask H=src.meta[q.S].hidden,A=q.S;if(q.first>=0){int a=q.first,x=vs[0];site[x]=a;loc[a]=x;visible(1,V,A^bit(a),H,ix);}else visible(0,V,A,H,ix);assert(ix==q.end);return st;}
};
int main(int argc,char**argv){if(argc!=9){cerr<<"usage: n t K r sign a b maxH\n";return 2;}int n=atoi(argv[1]),t=atoi(argv[2]),K=atoi(argv[3]),r=atoi(argv[4]),sign=atoi(argv[5]),a=atoi(argv[6]),b=atoi(argv[7]),H=atoi(argv[8]);assert(n>t+K&&n<=24&&t>=2&&t<=12&&K>=1&&t+K<=20&&r>=0&&r<t&&H>=1&&abs(sign)==1&&a>=0&&a<=100000&&b>=0&&b<=100000);
 vector<unique_ptr<Layer>>L;for(int p=0;p<=t;p++)L.push_back(make_unique<Layer>(n,p,K,r));unique_ptr<Code[]>next(new Code[L[t]->size]);I scale=CAP/max<I>(1,max<I>(a,abs(a-I(b)*t)));assert(scale>0);I mx=scale*max<I>(a,abs(a-I(b)*t));for(auto&l:L)l->init(sign,a,b,scale);cerr<<"n="<<n<<" t="<<t<<" K="<<K<<" r="<<r<<" states="<<L[t]->size<<" cap="<<CAP<<" init="<<scale<<"\n";
 for(int h=1;h<=H;h++){auto tic=chrono::steady_clock::now();I D=max<I>(1,(n*mx+CAP-1)/CAP);Stat all,fs;for(int p=0;p<=t;p++){Layer&s=*L[p],&d=*L[min(t,p+1)];Code*out=p==t?next.get():s.f.get();vector<Stat>rows(s.tasks.size());
   #pragma omp parallel for schedule(dynamic,1)
   for(U j=0;j<s.tasks.size();j++){Eval e{s,d,out,D,n,p,K,r,0,p==t,0,bit(n)-1};rows[j]=e.run(s.tasks[j]);}
   Stat st;for(auto&x:rows)st.merge(x);assert(st.rows==s.size);all.merge(st);if(p==t){s.f.swap(next);fs=st;}}
  mx=max(abs(all.mn),abs(all.mx));cout<<"h="<<h<<" min="<<all.mn<<" fullmin="<<fs.mn<<" fullmax="<<fs.mx<<" empty="<<I(L[0]->f[0])<<" div="<<D<<" absmax="<<mx<<" rows="<<all.rows<<" reveals="<<all.reveals<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-tic).count()<<'\n'<<flush;
#ifdef CHECK_ROWS
  for(int p=0;p<=t;p++){cout<<"rows "<<p;for(U j=0;j<L[p]->size;j++)cout<<' '<<I(L[p]->f[j]);cout<<'\n';}
#endif
  if(all.mn>0&&b){cout<<"POSITIVE H="<<h<<'\n';return 0;}}
 cout<<"NO_CERTIFICATE H="<<H<<'\n';
}
