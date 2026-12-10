#include <bits/stdc++.h>
using namespace std; using Mask=uint32_t;using U=__uint128_t;
struct Rat{U n,d;};
// Exact comparison: most operands fit 64 bits. Euclid handles larger ones.
static inline bool greaterR(Rat a,Rat b){if((a.n|a.d|b.n|b.d)>>64==0)return a.n*b.d>b.n*a.d;bool flip=false;while(true){U q=a.n/a.d,r=b.n/b.d;if(q!=r)return flip?q<r:q>r;U x=a.n%a.d,y=b.n%b.d;if(!x||!y){if(!x&&!y)return false;return flip?!x:!y;}a={a.d,x};b={b.d,y};flip=!flip;}}
static U gcdU(U a,U b){while(b){U c=a%b;a=b;b=c;}return a;}
static string out(U x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
struct Trans{
 int n,h,lo,hi;Mask m;
 vector<vector<Mask>> l,r;
 Trans(int n):n(n),h(n/2),lo(1<<h),hi(1<<(n-h)),m(lo-1),l(n,vector<Mask>(lo)),r(n,vector<Mask>(hi)){}
 void fill(int a,const vector<int>&perm){for(int k=1;k<lo;k++){int b=__builtin_ctz(k);l[a][k]=l[a][k&(k-1)]|(1u<<perm[b]);}for(int k=1;k<hi;k++){int b=__builtin_ctz(k);r[a][k]=r[a][k&(k-1)]|(1u<<perm[h+b]);}}
 inline Mask get(int a,Mask x)const{return l[a][x&m]|r[a][x>>h];}
};
struct Group{
 int n; vector<vector<int>> mult;vector<int> inv; Trans L,R;vector<int> lc,rc;vector<Mask> lp,rp;vector<int> lsize,rsize;Mask full;
 vector<int> dclass,toD;vector<Mask> dp;vector<int> dsize;vector<vector<int>> stab;
 Group(int n,vector<vector<int>> t):n(n),mult(move(t)),inv(n),L(n),R(n),lc(1<<n,-1),rc(1<<n,-1),full((1u<<n)-1){
  for(int a=0;a<n;a++){vector<int> r(n);for(int b=0;b<n;b++){if(mult[a][b]==0)inv[a]=b;r[b]=mult[b][a];}L.fill(a,mult[a]);R.fill(a,r);}
  auto build=[&](auto &trans,auto &can,auto &reps,auto &sz){for(int k=1;k<=n;k++)for(Mask m=1;m<=full;m+=2)if(can[m]<0&&__builtin_popcount(m)==k){int id=reps.size();reps.push_back(m);sz.push_back(k);for(int a=0;a<n;a++)can[trans.get(a,m)]=id;}for(Mask m=1;m<=full;m++)assert(can[m]>=0);};
  build(L,lc,lp,lsize);build(R,rc,rp,rsize);
  dclass.assign(lp.size(),-1);toD.assign(lp.size(),-1);
  for(int i=0;i<(int)lp.size();i++)if(dclass[i]<0){int k=dp.size();Mask p=lp[i];dp.push_back(p);dsize.push_back(lsize[i]);stab.emplace_back();for(int a=0;a<n;a++){int j=lc[R.get(a,p)];dclass[j]=k;toD[j]=inv[a];if(j==i)stab[k].push_back(a);}toD[i]=0;}
  for(int i=0;i<(int)lp.size();i++)assert(dclass[i]>=0&&lp[lc[R.get(toD[i],lp[i])]]==dp[dclass[i]]);
 }
 Mask prod(Mask p,Mask q)const{Mask z=0;while(p){int a=__builtin_ctz(p);p&=p-1;z|=L.get(a,q);}return z;}
 int canonQ(int i,Mask q)const{int j=rc[q];for(int t:stab[i])if(t)j=min(j,rc[L.get(t,q)]);return j;}
 pair<int,int> canon(Mask p,Mask q)const{int k=lc[p],i=dclass[k],t=toD[k];q=L.get(inv[t],q);return {i,canonQ(i,q)};}
};
struct Cand{Mask slice,p,q;int size;};
struct Solver{
 const Group& G;int n,ln,rn;vector<unordered_map<int,Rat>> improved;uint64_t tests=0,pairs=0,nodes=0,updates=0,prunes=0;Rat rho{1,1};int cap=0;Rat best{1,1};int bi=0,bj=0;int i,j;Mask P,Q;Cand cs[32];int nc;Mask priv[32],pa[32];vector<Mask> plo,phi;
 Solver(const Group&g):G(g),n(g.n),ln(g.dp.size()),rn(g.rp.size()),improved(ln),plo(G.R.lo),phi(G.R.hi){}
 inline Mask fixedprod(Mask q)const{return plo[q&G.R.m]|phi[q>>G.R.h];}
 void prepare(Mask p){for(int a=0;a<n;a++)pa[a]=G.R.get(a,p);for(int k=1;k<G.R.lo;k++)plo[k]=plo[k&(k-1)]|pa[__builtin_ctz(k)];for(int k=1;k<G.R.hi;k++)phi[k]=phi[k&(k-1)]|pa[G.R.h+__builtin_ctz(k)];}
 Rat get(int a,int b,int s){auto k=improved[a].find(b);return k==improved[a].end()?Rat{U(s),U(G.rsize[b])}:k->second;}
 void dfs(int a,Mask un,Mask pp,Mask qq,int maxslice,int k){
  ++nodes;
  if(k>=2){int jq=G.canonQ(i,qq);auto [ip,jp]=G.canon(pp,Q);assert(G.dsize[ip]>G.dsize[i]&&G.rsize[jq]>G.rsize[j]);int s=__builtin_popcount(un);auto old=get(i,jq,s);Rat v{old.n*U(s),old.d*U(maxslice)};auto cur=get(ip,jp,s);if(greaterR(v,cur)){U g=gcdU(v.n,v.d);v={v.n/g,v.d/g};improved[ip][jp]=v;++updates;Rat r={v.n,v.d*U(G.dsize[ip])};if(greaterR(r,best)){best=r;bi=ip;bj=jp;}}}
  if(!greaterR(rho,{U(__builtin_popcount(qq)+1)*U(maxslice),U(cap)*U(G.rsize[j])})){++prunes;return;}
  for(int b=a;b<nc;b++){auto c=cs[b];Mask fresh=c.slice&~un;if(!fresh)continue;bool ok=true;for(int z=0;z<k;z++)if(!(priv[z]&~c.slice)){ok=false;break;}if(!ok)continue;Mask save[32];for(int z=0;z<k;z++){save[z]=priv[z];priv[z]&=~c.slice;}priv[k]=fresh;dfs(b+1,un|c.slice,pp|c.p,qq|c.q,max(maxslice,c.size),k+1);for(int z=0;z<k;z++)priv[z]=save[z];}
 }
 void process(){
    Q=G.rp[j];++tests;Mask base=fixedprod(Q);if(base==G.full)return;int baseSize=__builtin_popcount(base);
    if(!greaterR(rho,{U(G.rsize[j]+1)*U(baseSize),U(n)*U(G.rsize[j])})){++prunes;return;}
    nc=0;for(int a=1;a<n;a++){Mask p=pa[a],aq=G.L.get(a,Q),sl=fixedprod(aq);if(!(sl&~base)||!(base&~sl))continue;cs[nc++]={sl,p,aq,__builtin_popcount(sl)};}
    if(!nc)return; ++pairs;Mask universe=base;for(int a=0;a<nc;a++)universe|=cs[a].slice;cap=__builtin_popcount(universe);priv[0]=base;dfs(0,base,P,Q,baseSize,1);
 }
 void solve(){
  vector<int> stamp(rn,-1), js;
  // Initial weight |PQ|/|Q|, final contribution 1/|P|; their ratio <=1.
  for(i=1;i<ln;i++){
   P=G.dp[i];prepare(P);rho={1,1};for(auto &[b,r]:improved[i]){Rat z{r.n*U(G.rsize[b]),r.d*U(__builtin_popcount(fixedprod(G.rp[b])))};if(greaterR(z,rho))rho=z;}
   // Every incomplete product P Q has a missing element g. Right translate Q by g^-1,
   // so Q is disjoint from P^-1. External-right canonicalization preserves the state.
   Mask in=0;for(Mask m=P;m;m&=m-1)in|=1u<<G.inv[__builtin_ctz(m)];Mask allowed=G.full^in;
   if((1u<<(n-G.dsize[i]))<uint32_t(rn)){
    js.clear();for(Mask q=allowed;q;q=(q-1)&allowed){if((q&(q-1))==0)continue;int b=G.canonQ(i,q);if(stamp[b]!=i){stamp[b]=i;js.push_back(b);}}
    sort(js.begin(),js.end());for(int b:js){j=b;process();}
   }else{
    for(j=1;j<rn;j++){Q=G.rp[j];if(G.dsize[i]+G.rsize[j]>n)break;if(G.canonQ(i,Q)!=j)continue;process();}
   }
   if(i%500==0)cerr<<"progress "<<i<<"/"<<ln<<" pairs="<<pairs<<" nodes="<<nodes<<" updates="<<updates<<"\n";
  }
  U d=gcdU(best.n,best.d);cout<<"RESULT n="<<n<<" left="<<G.lp.size()<<" right="<<rn<<" double="<<ln<<" tests="<<tests<<" pairs="<<pairs<<" nodes="<<nodes<<" prunes="<<prunes<<" updates="<<updates<<" max="<<out(best.n/d)<<"/"<<out(best.d/d)<<" terminal="<<G.dp[bi]<<","<<G.rp[bj]<<"\n";
 }
};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int n;while(cin>>n){vector<vector<int>> t(n,vector<int>(n));for(auto& row:t)for(auto &a:row)cin>>a;assert(n<=24);Group g(n,t);Solver s(g);s.solve();}}
