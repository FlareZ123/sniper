#include <bits/stdc++.h>
using namespace std;
using I=long long; using W=__int128_t; using U=__uint128_t;
constexpr int MAXD=7, MAXN=256;
using Vec=array<int,MAXD>;
struct Hash { size_t operator()(U a)const{uint64_t x=(uint64_t)a, y=(uint64_t)(a>>64); x^=y+0x9e3779b97f4a7c15ULL+(x<<6)+(x>>2);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);} };
struct Part {Vec w{},x{}; int s=0,n=0; U key()const {U a=0;for(int i=0;i<s;i++)a=(a<<16)|(w[i]<<8)|x[i];return a;} Part del(int i)const{Part p=*this;p.n-=w[i]*x[i];--p.s;for(int j=i;j<p.s;j++){p.w[j]=p.w[j+1];p.x[j]=p.x[j+1];}p.w[p.s]=p.x[p.s]=0;return p;}};
struct Sol {int count=0; vector<pair<int,I>> weights;I denom=1;};
long long lp_calls=0, lp_pivots=0, short_calls=0, short_nodes=0;
I narrow(W a){assert(a>=LLONG_MIN&&a<=LLONG_MAX);return (I)a;}
I div_exact(W a,I b){assert(b!=0 && a%b==0);return narrow(a/b);}
bool lex_ratio_less(int i,int j,const I*b,const I*d,I A[][MAXD],int s){
 W a=(W)b[i]*d[j],z=(W)b[j]*d[i];if(a!=z)return a<z;
 for(int k=0;k<s;k++){a=(W)A[i][k]*d[j];z=(W)A[j][k]*d[i];if(a!=z)return a<z;}
 assert(false);return false; // distinct independent inverse rows cannot be proportional
}
// Exact phase I: columns of Y have the same positive weighted sum as x.
Sol phase1(const Part &p,const vector<Vec>&Y){
 ++lp_calls; const int s=p.s; I A[MAXD][MAXD]={},D=1; int bas[MAXD];
 for(int i=0;i<s;i++){bas[i]=i;A[i][i]=1;}
 for(;;){
  I b[MAXD]={},dual[MAXD]={};I obj=0;
  for(int i=0;i<s;i++){
   W bv=0;for(int j=0;j<s;j++)bv+=(W)A[i][j]*p.x[j];b[i]=narrow(bv);
   assert(b[i]>=0);
   if(bas[i]<s){obj=narrow((W)obj+b[i]);for(int j=0;j<s;j++)dual[j]=narrow((W)dual[j]+A[i][j]);}
  }
  if(obj==0){Sol z;z.denom=D;for(int i=0;i<s;i++)if(b[i]){assert(bas[i]>=s);++z.count;z.weights.push_back({bas[i]-s,b[i]});}for(int j=0;j<s;j++){W v=0;for(auto [k,bv]:z.weights)v+=(W)bv*Y[k][j];assert(v==(W)D*p.x[j]);}return z;}
  int enter=-1;Vec col{};I best=0;
  for(int j=0;j<s;j++)if(dual[j]-D>best){best=dual[j]-D;enter=j;col={};col[j]=1;}
  for(int j=0;j<(int)Y.size();j++){
   W v=0;for(int i=0;i<s;i++)v+=(W)dual[i]*Y[j][i];I t=narrow(v);
   if(t>best){best=t;enter=j+s;col=Y[j];}
  }
  if(enter<0)return {};
  I d[MAXD]={};int leave=-1;
  for(int i=0;i<s;i++){
   W dv=0;for(int j=0;j<s;j++)dv+=(W)A[i][j]*col[j];d[i]=narrow(dv);
   if(d[i]>0&&(leave<0||lex_ratio_less(i,leave,b,d,A,s)))leave=i;
  }
  assert(leave>=0);I q=d[leave];
  for(int i=0;i<s;i++)if(i!=leave)for(int j=0;j<s;j++)A[i][j]=div_exact((W)q*A[i][j]-(W)d[i]*A[leave][j],D);
  D=q;bas[leave]=enter;++lp_pivots;
 }
}
// Knapsack pricing oracle for exact phase I; keep two distinct optimal columns
// to exclude x even when x is one of the optimizers.
using Key=uint64_t;
Key pack8(const Vec&v,int s){Key k=0;for(int i=0;i<s;i++)k|=(Key)v[i]<<(8*i);return k;}
Vec unpack8(Key k,int s){Vec v{};for(int i=0;i<s;i++)v[i]=(k>>(8*i))&255;return v;}
struct Node{I val;Key key;};
constexpr I BAD=LLONG_MIN;
struct Pricing{
 const Part&p;const I*dual;Node f[MAXD][MAXN][2];Key xkey;
 Pricing(const Part&p,const I*dual):p(p),dual(dual),xkey(pack8(p.x,p.s)){
  for(int i=0;i<p.s;i++)for(int n=0;n<=p.n;n++){
   Node a[4]={{BAD,0},{BAD,0},{BAD,0},{BAD,0}};
   if(i){a[0]=f[i-1][n][0];a[1]=f[i-1][n][1];}else if(n==0)a[0]={0,0};
   if(n>=p.w[i])for(int j=0;j<2;j++){a[j+2]=f[i][n-p.w[i]][j];if(a[j+2].val!=BAD){a[j+2].val=narrow((W)a[j+2].val+dual[i]);a[j+2].key+=(Key)1<<(8*i);}}
   auto better=[](const Node&a,const Node&b){return a.val>b.val||(a.val==b.val&&a.key<b.key);};
   int best=0;for(int j=1;j<4;j++)if(better(a[j],a[best]))best=j;f[i][n][0]=a[best];a[best]={BAD,0};
   best=0;for(int j=1;j<4;j++)if(better(a[j],a[best]))best=j;f[i][n][1]=a[best];
  }
 }
 Node top(){Node z=f[p.s-1][p.n][0];if(z.key==xkey)z=f[p.s-1][p.n][1];return z;}

};
struct OracleSol{vector<pair<Vec,I>> weights;I denom=1;int count()const{return weights.size();}};
long long oracle_calls=0,oracle_pivots=0;
OracleSol phase_oracle(const Part&p){
 ++oracle_calls;int s=p.s;I A[MAXD][MAXD]={},D=1;Key bas[MAXD];Vec B[MAXD]{};
 for(int i=0;i<s;i++){bas[i]=i;B[i][i]=1;A[i][i]=1;}
 for(int iter=0;;iter++){
  I b[MAXD]={},dual[MAXD]={},obj=0;
  for(int i=0;i<s;i++){W z=0;for(int j=0;j<s;j++)z+=(W)A[i][j]*p.x[j];b[i]=narrow(z);assert(b[i]>=0);if(bas[i]<(Key)s){obj=narrow((W)obj+b[i]);for(int j=0;j<s;j++)dual[j]=narrow((W)dual[j]+A[i][j]);}}
  if(obj==0){OracleSol z;z.denom=D;for(int i=0;i<s;i++)if(b[i]){assert(bas[i]>=(Key)s);z.weights.push_back({B[i],b[i]});}for(int j=0;j<s;j++){W v=0;for(auto [col,bv]:z.weights)v+=(W)bv*col[j];assert(v==(W)D*p.x[j]);}return z;}
  I best=0;Key enter=0;Vec col{};bool improve=false;
  for(int j=0;j<s;j++)if(dual[j]-D>best){best=dual[j]-D;enter=j;col={};col[j]=1;improve=true;}
  {
   Pricing price(p,dual);Node top=price.top();
   if(top.val>best){Key k=top.key;best=top.val;enter=k+s;col=unpack8(k,s);improve=true;}
  }
  if(!improve)return {};
  I d[MAXD]={};int leave=-1;
  for(int i=0;i<s;i++){W z=0;for(int j=0;j<s;j++)z+=(W)A[i][j]*col[j];d[i]=narrow(z);if(d[i]>0&&(leave<0||lex_ratio_less(i,leave,b,d,A,s)))leave=i;}
  assert(leave>=0);I q=d[leave];for(int i=0;i<s;i++)if(i!=leave)for(int j=0;j<s;j++)A[i][j]=div_exact((W)q*A[i][j]-(W)d[i]*A[leave][j],D);
  D=q;bas[leave]=enter;B[leave]=col;++oracle_pivots;
 }
}
void fiber_rec(const Part&p,vector<Vec>&Y,Vec&v,int i,int n){
 if(i==0){if(n%p.w[0]==0){v[0]=n/p.w[0];if(v!=p.x)Y.push_back(v);}return;}
 for(int c=0;c*p.w[i]<=n;c++){v[i]=c;fiber_rec(p,Y,v,i-1,n-c*p.w[i]);}
}
vector<Vec> fiber(const Part&p){Vec v{};vector<Vec> Y;fiber_rec(p,Y,v,p.s-1,p.n);return Y;}
// Check all proper positive circuits of size <= limit by augmented Bareiss elimination.
struct Circuits {
 const Part&p;const vector<Vec>&Y;int lim,dim,L,all;I basis[7][14]{};int piv[7]{}, ids[7]{};vector<int> witness;vector<I> coeff;vector<int> masks,need;
 Circuits(const Part& p,const vector<Vec>&Y,int lim):p(p),Y(Y),lim(lim),dim(p.s-1),L(dim+lim),all((1<<(2*p.s))-1){
  assert(lim<=7 && dim<=6 && L<=14);
  for(auto&v:Y){int m=0;for(int i=0;i<p.s;i++){if(v[i]>p.x[i])m|=1<<i;if(v[i]<p.x[i])m|=1<<(p.s+i);}masks.push_back(m);}
  vector<int> unique=masks;sort(unique.begin(),unique.end());unique.erase(std::unique(unique.begin(),unique.end()),unique.end());
  need.assign(all+1,100);need[0]=0;for(int m=1;m<=all;m++)for(int s:unique)if(m&s)need[m]=min(need[m],1+need[m&~s]);
 }
 bool explore(int depth,const vector<int>&R,int mask){
  assert(depth<lim);int missing=all&~mask;if(depth+need[missing]>lim)return false;
  int branch=0,best=INT_MAX;
  if(missing){int counts[14]={};for(int j:R){int t=masks[j]&missing;while(t){int b=__builtin_ctz((unsigned)t);++counts[b];t&=t-1;}}
   for(int b=0;b<2*p.s;b++)if((missing>>b&1)&&counts[b]<best){best=counts[b];branch=1<<b;}if(!best)return false;
  }
  for(size_t jj=0;jj<R.size();jj++){
   int j=R[jj];if(branch&&!(masks[j]&branch))continue;
   int nm=mask|masks[j];if(depth+1+need[all&~nm]>lim)continue;
   ++short_nodes;I c[14]={};for(int i=0;i<dim;i++)c[i]=Y[j][i]-p.x[i];c[dim+depth]=1;
   I prev=1;
   for(int h=0;h<depth;h++){
    I pivot=basis[h][piv[h]],v=c[piv[h]];
    for(int t=0;t<L;t++)c[t]=div_exact((W)pivot*c[t]-(W)v*basis[h][t],prev);
    prev=pivot;
   }
   int r=0;while(r<dim&&c[r]==0)++r;
   if(r==dim){bool good=c[dim+depth]!=0;for(int h=0;h<depth&&good;h++)good=(c[dim+h]>0)==(c[dim+depth]>0)&&c[dim+h]!=0;
    if(good){witness.assign(ids,ids+depth);witness.push_back(j);coeff.assign(c+dim,c+dim+depth+1);return true;}
   }else if(depth+1<lim){
    vector<int> next;next.reserve(R.size());for(size_t kk=0;kk<R.size();kk++)if(kk!=jj&&(kk>jj||(branch&&!(masks[R[kk]]&branch))))next.push_back(R[kk]);
    copy(c,c+L,basis[depth]);piv[depth]=r;ids[depth]=j;if(explore(depth+1,next,nm))return true;
   }
  }return false;
 }
 bool rec(int depth,int start){assert(depth==0&&start==0);vector<int> R(Y.size());iota(R.begin(),R.end(),0);return explore(0,R,0);}
};
// Peeling: if any coordinate has values only on one side of x, only the slice at x can be used.
void peel(const Part&p,vector<Vec>&Y){bool changed=true;while(changed&&!Y.empty()){changed=false;for(int i=0;i<p.s;i++){bool lo=false,hi=false;for(auto&v:Y){lo|=v[i]<p.x[i];hi|=v[i]>p.x[i];if(lo&&hi)break;}if(!lo||!hi){auto it=remove_if(Y.begin(),Y.end(),[&](const Vec&v){return v[i]!=p.x[i];});if(it!=Y.end()){Y.erase(it,Y.end());changed=true;}}}}}
OracleSol solve(const Part&p){
 // Enumerating a small fiber is faster than the pricing oracle.
 long long est=1;for(int i=1;i<p.s;i++){est*=1+p.n/p.w[i];if(est>15000)break;}
 if(est>15000)return phase_oracle(p);
 auto Y=fiber(p);peel(p,Y);if(Y.empty())return {};
 auto sol=phase1(p,Y);OracleSol z;z.denom=sol.denom;for(auto [j,k]:sol.weights)z.weights.push_back({Y[j],k});return z;
}
void printvec(const Vec&v,int s){for(int i=0;i<s;i++)cout<<v[i]<<(i+1==s?'\n':' ');}
long long fastshort=0;
bool cheap_rep(const Part&p,const vector<Vec>&Y){
 // All additions below have digit sums <= 8*n < 2048, so no carries.
 U guard=0,target=0;for(int i=0;i<p.s;i++){guard|=(U)2048<<(12*i);target|=(U)p.x[i]<<(12*i);}
 vector<U> V;V.reserve(Y.size());for(auto&v:Y){U a=0;for(int i=0;i<p.s;i++)a|=(U)v[i]<<(12*i);V.push_back(a);}
 auto ok=[&](U x,U t){return ((t+guard-x)&guard)==guard;};
 auto test=[&](vector<int> q)->bool{
  int Q=accumulate(q.begin(),q.end(),0),r=q.size();U t=Q*target;
  vector<U> A[5];for(int i=0;i<r;i++)for(U v:V){U a=q[i]*v;if(ok(a,t))A[i].push_back(a);}
  // pair hash for r>=4; singleton hash for r=3
  int l=r==3?1:2;unordered_set<U,Hash> H;
  if(l==1){for(U a:A[0])H.insert(a);}else{for(U a:A[0])for(U b:A[1])if(ok(a+b,t))H.insert(a+b);}
  if(H.empty())return false;
  if(r-l==2){for(U a:A[l])for(U b:A[l+1])if(ok(a+b,t)&&H.count(t-a-b))return true;}
  else{unordered_set<U,Hash> H2;for(U a:A[l])for(U b:A[l+1])if(ok(a+b,t))H2.insert(a+b);for(U c:A[l+2])for(U d:H2)if(ok(c+d,t)&&H.count(t-c-d))return true;}
  return false;
 };
 return test({1,1,1})||test({1,1,1,1})||test({1,1,1,2})||test({1,1,1,1,1})||test({1,1,1,1,2})||test({1,1,2,2})||test({1,1,1,3})||test({1,1,1,2,2})||test({1,1,1,1,3});
}
int classify_full(const Part&p,bool verbose=false){auto z=solve(p);if(!z.count())return 0;if(z.count()<=5)return z.count();auto Y=fiber(p);peel(p,Y);assert(!Y.empty());
 // A solution may use fewer points than this basis; exactly exclude all <=5.
 if(cheap_rep(p,Y)){++fastshort;return 5;}++short_calls;cerr<<"hard "<<p.n<<" fiber "<<Y.size()<<" :";for(int i=0;i<p.s;i++)cerr<<" "<<p.w[i]<<"x"<<p.x[i];cerr<<"\n";Circuits c(p,Y,5);if(c.rec(0,0))return c.witness.size();
 int count=z.count();if(count==7){++short_calls;Circuits c6(p,Y,6);if(c6.rec(0,0)){count=6;z.weights.clear();z.denom=0;for(int j=0;j<(int)c6.witness.size();j++){I a=llabs(c6.coeff[j]);z.weights.push_back({Y[c6.witness[j]],a});z.denom+=a;}}}
 if(verbose||count>=6){cout<<"FOUND "<<p.n<<" index "<<count<<" fiber "<<Y.size()<<"\nw ";printvec(p.w,p.s);cout<<"x ";printvec(p.x,p.s);cout<<"basis denom "<<z.denom<<"\n";for(auto [v,k]:z.weights){cout<<k<<": ";printvec(v,p.s);}cout.flush();}
 return count;
}
int N=167,K=6,lower=0,MINW=1,MAXW=255;long long tested=0, passed=0, capfail=0, subfail=0;bool found=false; Part p;
unordered_map<U,bool,Hash> memo;
long long memo_hits=0,nonv_tests=0;
long long resume_from=0,ordinal=0;bool paused=false;int secs=12;string statepath;
chrono::steady_clock::time_point started;
void save_state(){if(statepath.empty())return;ofstream f(statepath,ios::binary|ios::trunc);f.write((char*)&ordinal,sizeof(ordinal));size_t m=memo.size();f.write((char*)&m,sizeof(m));for(auto&[k,v]:memo){f.write((char*)&k,sizeof(k));f.write((char*)&v,sizeof(v));}assert(f.good());}
void load_state(){if(statepath.empty())return;ifstream f(statepath,ios::binary);if(!f)return;f.read((char*)&resume_from,sizeof(resume_from));size_t m=0;f.read((char*)&m,sizeof(m));memo.reserve(m+1000);for(size_t i=0;i<m;i++){U k;bool v;f.read((char*)&k,sizeof(k));f.read((char*)&v,sizeof(v));memo.emplace(k,v);}assert(f.good());}

bitset<MAXN> reachable(const Part&p){bitset<MAXN> R(1);for(int i=0;i<p.s;i++)for(int a=p.w[i];a<=p.n;a*=2)R|=R<<a;return R;}
int capped(const Part&p){auto R=reachable(p);for(int i=p.s-1;i>=0;i--){int r=p.n-(p.x[i]+1)*p.w[i];if(r<0||!R[r])return i;}
 for(int i=p.s-1;i>=0;i--){auto S=bitset<MAXN>(1);for(int j=0;j<p.s;j++)if(j!=i)for(int a=p.w[j];a<=p.n;a*=2)S|=S<<a;
  bool can=false;for(int t=0;t<p.x[i];t++)if(S[p.n-t*p.w[i]]){can=true;break;}if(!can)return i;
 }
 return -1;
}
bool nonvertex(const Part&p){
 if(p.s<=2)return false;U key=p.key();auto it=memo.find(key);if(it!=memo.end()){++memo_hits;return it->second;}++nonv_tests;
 bool b=false;int i=capped(p);if(i>=0)b=nonvertex(p.del(i));else{
  for(int j=p.s-1;j>=0&&!b;j--)b=nonvertex(p.del(j));
  if(!b)b=solve(p).count()!=0;
 }
 memo.emplace(key,b);return b;
}
bool minimal_support(const Part&p){int g=0;for(int j=0;j<p.s;j++)g=gcd(g,p.w[j]);if(g>1){++capfail;return false;}int i=capped(p);if(i>=0){++capfail;return false;}for(int i=p.s-1;i>=0;i--)if(nonvertex(p.del(i))){++subfail;return false;}return true;}

void rec(bitset<MAXN>B,int vol){
 if(found||paused)return;
 int s=p.s,n=p.n,last=s?p.w[s-1]:MINW-1;
 if(s>=K&&n>=lower){++ordinal;if(ordinal>resume_from){++tested;if(minimal_support(p)){++passed;if(classify_full(p)>=6){found=true;return;}}if(tested%100000==0)cerr<<"progress "<<tested<<" passed "<<passed<<" fast "<<fastshort<<" LP "<<oracle_calls<<" short "<<short_calls<<" nodes "<<short_nodes<<" memo "<<memo.size()<<"\n";if(!statepath.empty()&&tested%1024==0&&chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-started).count()>=secs){paused=true;return;}}}
 if(s==MAXD)return;int rem=max(0,K-s-1);
 for(int a=last+1;n+a+rem*a+rem*(rem+1)/2<=N&&!found&&!paused&&(s||a<=MAXW);++a){auto bb=B,shift=B<<a;
  for(int m=1;n+m*a+rem*a+rem*(rem+1)/2<=N&&vol*(m+1)<=N+1&&!found&&!paused;m++){
   if((bb&shift).any())break;bb|=shift;shift<<=a;
   p.w[s]=a;p.x[s]=m;p.s=s+1;p.n=n+m*a;
   rec(bb,vol*(m+1));
   p.w[s]=p.x[s]=0;p.s=s;p.n=n;
  }
 }
}
int main(int argc,char**argv){if(argc>1&&string(argv[1])=="witness"){Part q;for(int i=2;i<argc;i++){q.w[q.s]=atoi(argv[i]);q.x[q.s]=1;q.n+=q.w[q.s];++q.s;}assert(q.s>=6&&q.s<=7&&q.n<MAXN);assert(minimal_support(q));int idx=classify_full(q,true);cerr<<"witness index "<<idx<<" exact circuit nodes "<<short_nodes<<"\n";return idx>=6?0:1;}if(argc>1)N=atoi(argv[1]);if(argc>2)MINW=atoi(argv[2]);if(argc>3)lower=atoi(argv[3]);if(argc>4)MAXW=atoi(argv[4]);if(argc>5)statepath=argv[5];if(argc>6)secs=atoi(argv[6]);assert(N>=1&&N<=186&&MINW>=1&&MAXW>=MINW);load_state();started=chrono::steady_clock::now();rec(bitset<MAXN>(1),1);if(paused)save_state();else if(!statepath.empty()){remove(statepath.c_str());}cerr<<(found?"FOUND":paused?"PAUSED":"COMPLETE")<<" ordinal "<<ordinal<<" resumed "<<resume_from<<"\n";cerr<<"tested "<<tested<<" LP "<<oracle_calls+lp_calls<<" pivots "<<oracle_pivots+lp_pivots<<" short "<<short_calls<<" nodes "<<short_nodes<<" fast "<<fastshort<<" passed "<<passed<<" capfail "<<capfail<<" subfail "<<subfail<<" memo "<<memo.size()<<" hits "<<memo_hits<<"\n";}
