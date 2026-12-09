#include "primary_incidence.hpp"
#include <bitset>
#include <cstdint>
#include <chrono>
#include <fstream>
using Mask=unsigned __int128;
using Bits=bitset<256>;
const Mask ONE=1;
int pop(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int ctz(Mask x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
vector<int> inds(Mask x){vector<int> v;while(x){int i=ctz(x);v.push_back(i);x&=x-1;}return v;}
vector<Mask> spans(const vector<Mask>&z){vector<Mask> a{0};for(auto b:z){size_t t=a.size();for(size_t i=0;i<t;i++)a.push_back(a[i]^b);}return a;}
struct Aff {bool ok;Mask x;vector<Mask> z;};
Aff solve(vector<pair<Mask,bool>> a,int n){int k=0,m=a.size();vector<int>p;for(int j=0;j<n;j++){int i=k;while(i<m&&!(a[i].first>>j&1))i++;if(i==m)continue;swap(a[k],a[i]);for(int l=0;l<m;l++)if(l!=k&&(a[l].first>>j&1)){a[l].first^=a[k].first;a[l].second^=a[k].second;}p.push_back(j);k++;}for(int i=k;i<m;i++)if(a[i].second)return {false};Mask x=0,pm=0;for(int i=0;i<k;i++){pm|=ONE<<p[i];if(a[i].second)x|=ONE<<p[i];}vector<Mask> z;for(int j=0;j<n;j++)if(!(pm>>j&1)){Mask w=ONE<<j;for(int i=0;i<k;i++)if(a[i].first>>j&1)w|=ONE<<p[i];z.push_back(w);}return {true,x,z};}
struct ColBasis{int q;vector<Bits> b;vector<Mask> v,z;ColBasis(int q):q(q),b(q),v(q){};pair<Bits,Mask> reduce(Bits x)const{Mask u=0;for(int j=q-1;j>=0;j--)if(x[j]&&b[j].any()){x^=b[j];u^=v[j];}return {x,u};}void add(Bits x,Mask u){auto [r,w]=reduce(x);u^=w;if(r.none()){z.push_back(u);return;}int j=q-1;while(!r[j])j--;b[j]=r;v[j]=u;}};
struct Val{Bits syndrome;Mask beta=0;Val operator^(const Val&v)const{return {syndrome^v.syndrome,beta^v.beta};}Val&operator^=(const Val&v){syndrome^=v.syndrome;beta^=v.beta;return *this;}};
Bits pack(const vector<int>&a,int bit){Bits b;for(int i=0;i<a.size();i++)if(a[i]>>bit&1)b.set(i);return b;}
Bits rot(const Bits&a,int j,int q,const Bits&mask){j%=q;if(!j)return a;return ((a<<j)|(a>>(q-j)))&mask;}
vector<int> shift(const vector<int>&a,int j,int q){j%=2*q;vector<int>b(q);int sg=j>=q?-1:1;j%=q;for(int x=0;x<q;x++){int y=x+j;if(y>=q)b[y-q]=-sg*a[x];else b[y]=sg*a[x];}return b;}
vector<vector<int>> divf(const vector<vector<int>>&F,int j,int q){vector<vector<int>>a(R+1,vector<int>(q));a[0]=F[0];for(int s=1;s<=R;s++){auto x=shift(a[s-1],j,q);for(int y=0;y<q;y++)a[s][y]=(F[s][y]-x[y])&7;}return a;}
int modpow(int x,int a,int p){int r=1;while(a){if(a&1)r=(long long)r*x%p;x=(long long)x*x%p;a>>=1;}return r;}
bool prime(int x){for(int d=2;d*d<=x;d++)if(x%d==0)return false;return true;}
struct Filter{int q;vector<int>ps;vector<vector<int>>pows;Filter(int q):q(q){for(int p=q+1;ps.size()<4;p+=q){if(!prime(p))continue;int w=0;for(int i=2;i<p;i++)if(modpow(i,q,p)==1&&modpow(i,q/2,p)!=1&&modpow(i,q/5,p)!=1){w=i;break;}assert(w);ps.push_back(p);vector<int>a(q,1);for(int j=1;j<q;j++)a[j]=(long long)a[j-1]*w%p;pows.push_back(a);}}
 int test(const vector<int>&n){for(int k=0;k<ps.size();k++){int p=ps[k];array<int,R+1>a{};a[0]=1;int t=0;for(int j=0;j<q;j++)for(int u=0;u<n[j];u++){t++;for(int s=min(R,t);s>=1;s--)a[s]=(a[s]+pows[k][j]*a[s-1])%p;}if(a[R])return k;}return ps.size();}
 bool exact(const vector<int>&n){vector<vector<I>> a(R+1,vector<I>(q));a[0][0]=1;int t=0;for(int j=0;j<q;j++)for(int u=0;u<n[j];u++){t++;for(int s=min(R,t);s>=1;s--)for(int y=0;y<q;y++)a[s][y]+=a[s-1][(y-j+q)%q];}for(int y=1;y<q;y++)if(a[R][y]!=a[R][0])return false;return true;}};
struct Stats{uint64_t profiles=0,alpha=0,bounds=0,quadratic=0,cand=0,root[4]{},exact=0,first=0;void print(){cerr<<" profiles "<<profiles<<" alpha "<<alpha<<" bounds "<<bounds<<" quadratic "<<quadratic<<" candidates "<<cand<<" roots ";for(auto x:root)cerr<<x<<" ";cerr<<"exact "<<exact<<" first "<<first<<"\n";}};
void lift(const vector<int>&n,int q,int dyad,Filter&filter,Stats&stats,ostream&out){
 stats.profiles++;auto inc=check(n,q,dyad);if(!inc.ok)return;const auto&labels=inc.labels;int k=labels.size();assert(k<=78);vector<int>js(k),nn(k);vector<Mask>groups(dyad);vector<int>total(dyad),lo(dyad),hi(dyad);Mask doubled=0,restricted=0;
 for(int i=0;i<k;i++){int j=labels[i];nn[i]=n[j];assert(nn[i]<=3);js[i]=(j%(2*dyad)<dyad?j:j+q);int s=j%dyad;groups[s]|=ONE<<i;total[s]+=nn[i];if(nn[i]>=2)doubled|=ONE<<i;if(nn[i]==2)restricted|=ONE<<i;}
 int par[2]{};for(int s=0;s<dyad;s++)par[s%2]+=total[s];for(int s=0;s<dyad;s++){assert((par[s%2]-(dyad-1))%dyad==0);lo[s]=(par[s%2]-(dyad-1))/dyad;hi[s]=total[s]-lo[s];if(s<2)hi[s]=min(hi[s],total[s]/2);if(lo[s]>hi[s])return;}
 vector<vector<int>> F(R+1,vector<int>(q));F[0][0]=1;int t=0;for(int i=0;i<k;i++)for(int u=0;u<nn[i];u++){t++;for(int s=min(R,t);s>=1;s--){auto v=shift(F[s-1],js[i],q);for(int y=0;y<q;y++)F[s][y]=(F[s][y]+v[y])&7;}}
 if(pack(F[R],0).any())return;Bits f0=pack(F[R],1),f1=pack(F[R],2),qmask;for(int y=0;y<q;y++)qmask.set(y);
 vector<Bits>d0(k),d1(k);vector<vector<Bits>> del(k,vector<Bits>(R+1));ColBasis E(q);for(int i=0;i<k;i++){
  auto a=divf(F,js[i],q);auto d=shift(a[R-1],js[i],q);for(auto& x:d)x&=7;d0[i]=pack(d,0);d1[i]=pack(d,1);for(int s=0;s<=R;s++)del[i][s]=pack(a[s],0);
  if(nn[i]>=2){auto a2=divf(a,js[i],q);auto e=shift(a2[R-1],js[i],q);E.add(pack(e,0),ONE<<i);}
 }
 vector<pair<Mask,bool>> eq;for(int i=0;i<inc.diagonal.size();i++){Mask m=0;for(int j=0;j<k;j++)if(inc.inv[i][j]&1)m|=ONE<<j;eq.push_back({m,bool(inc.solution[i]&1)});}for(int y=0;y<q;y++){Mask m=0;for(int i=0;i<k;i++)if(d0[i][y])m|=ONE<<i;eq.push_back({m,f0[y]});}
 // If the high-count interval has a fixed parity, impose it before enumeration.
 for(int s=0;s<dyad;s++)if(lo[s]==hi[s])eq.push_back({groups[s],bool(lo[s]&1)});
 auto aff=solve(eq,k);if(!aff.ok)return;int dim=aff.z.size();assert(dim<=30);auto nullbeta=spans(E.z);
 vector<vector<Bits>> Q(k,vector<Bits>(k));for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){
  Bits e=del[i][0];for(int s=1;s<=R-2;s++)e=del[i][s]^rot(e,js[j],q,qmask);Bits dij=rot(e,js[i]+js[j],q,qmask);Q[i][j]=dij^(d0[i]&d0[j]);
 }
 auto raw=[&](Mask a){Bits v=f1;auto w=inds(a);for(int i=0;i<w.size();i++){v^=d1[w[i]];for(int j=i+1;j<w.size();j++)v^=Q[w[i]][w[j]];}return v;};
 auto project=[&](Bits b){auto [r,w]=E.reduce(b);return Val{r,w};};
 Bits c0=raw(aff.x);Val v0=project(c0);vector<Bits> Lr(dim);vector<Val>L(dim);vector<vector<Val>>cross(dim,vector<Val>(dim));for(int i=0;i<dim;i++){Lr[i]=raw(aff.x^aff.z[i])^c0;L[i]=project(Lr[i]);}for(int i=0;i<dim;i++)for(int j=i+1;j<dim;j++)cross[i][j]=project(raw(aff.x^aff.z[i]^aff.z[j])^c0^Lr[i]^Lr[j]);
 int a=dim/2,b=dim-a;vector<Mask>zl(aff.z.begin(),aff.z.begin()+a),zh(aff.z.begin()+a,aff.z.end());auto ml=spans(zl),mh=spans(zh);
 auto eval=[&](unsigned m,int off,int dim){Val v;for(int i=0;i<dim;i++)if(m>>i&1){v^=L[off+i];for(int j=i+1;j<dim;j++)if(m>>j&1)v^=cross[off+i][off+j];}return v;};vector<Val>vl(ml.size()),vh(mh.size());for(unsigned i=0;i<ml.size();i++)vl[i]=eval(i,0,a);for(unsigned i=0;i<mh.size();i++)vh[i]=eval(i,a,b)^v0;
 int cut=a/2;vector<Val>c1(1u<<cut),c2(1u<<(a-cut));unsigned cm=(1u<<cut)-1;stats.alpha+=1ull<<dim;
 for(unsigned h=0;h<mh.size();h++){
  vector<Val>g(a);for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(h>>j&1)g[i]^=cross[i][a+j];
  for(unsigned i=1;i<c1.size();i++)c1[i]=c1[i&(i-1)]^g[__builtin_ctz(i)];for(unsigned i=1;i<c2.size();i++)c2[i]=c2[i&(i-1)]^g[cut+__builtin_ctz(i)];
  Mask ma=aff.x^mh[h];for(unsigned l=0;l<ml.size();l++){
   Mask alpha=ma^ml[l];int cnt[16];Mask available=doubled&~(restricted&alpha);bool ok=true;for(int s=0;s<dyad;s++){cnt[s]=pop(alpha&groups[s]);int lower=max(lo[s],cnt[s]);if((lower-cnt[s])&1)lower++;if(lower>hi[s]||lower>cnt[s]+2*pop(available&groups[s])){ok=false;break;}}if(!ok)continue;stats.bounds++;
   Val v=vl[l]^vh[h]^c1[l&cm]^c2[l>>cut];if(v.syndrome.any())continue;stats.quadratic++;
   for(Mask z:nullbeta){Mask beta=v.beta^z;if(beta&~available)continue;ok=true;for(int s=0;s<dyad;s++){int x=cnt[s]+2*pop(beta&groups[s]);if(x<lo[s]||x>hi[s]){ok=false;break;}}if(!ok)continue;stats.cand++;
    vector<int>nn2(2*q);for(int i=0;i<k;i++){int x=(alpha>>i&1)+2*(beta>>i&1);assert(x<=nn[i]);nn2[js[i]]=nn[i]-x;nn2[(js[i]+q)%(2*q)]=x;}
    int pass=filter.test(nn2);for(int i=0;i<pass;i++)stats.root[i]++;if(pass<4)continue;if(!filter.exact(nn2))continue;stats.exact++;
    if(2*dyad<16&&!check(nn2,2*q,2*dyad).ok)continue;stats.first++;for(int j=0;j<2*q;j++)out<<nn2[j]<<(j==2*q-1?'\n':' ');
   }
  }
 }
}
int main(int argc,char**argv){int q=stoi(argv[1]),dyad=stoi(argv[2]),begin=argc>3?stoi(argv[3]):1,end=argc>4?stoi(argv[4]):1000000000;Filter filter(2*q);Stats stats;vector<int>n(q);int idx=0;while(cin>>n[0]){for(int j=1;j<q;j++)cin>>n[j];idx++;if(idx<begin||idx>end)continue;auto start=chrono::steady_clock::now();lift(n,q,dyad,filter,stats,cout);cerr<<"profile "<<idx<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count();stats.print();}stats.print();}
