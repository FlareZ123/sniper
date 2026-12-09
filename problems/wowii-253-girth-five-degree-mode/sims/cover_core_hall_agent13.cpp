#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);} int lo(Mask x){return __builtin_ctz(x);} 
vector<int> bits(Mask x){vector<int> r;while(x){int a=lo(x);r.push_back(a);x&=x-1;}return r;}
using Perm=vector<int>;using Fam=vector<Mask>;using Graph=vector<Mask>;
struct Core{Graph A;vector<Perm> aut;};
Mask permute(Mask m,const Perm&p){Mask z=0;while(m){int i=lo(m);m&=m-1;z|=1u<<p[i];}return z;}
Fam pf(const Fam&f,const Perm&p){Fam g;for(auto m:f)g.push_back(permute(m,p));sort(g.begin(),g.end());return g;}
Mask pairmask(Mask s,int c){int ix=0;Mask r=0;for(int a=0;a<c;a++)for(int b=a+1;b<c;b++,ix++)if((s>>a&1)&&(s>>b&1))r|=1u<<ix;return r;}
Graph make_core(int c,const Fam&F,Mask E){Graph A(c+F.size());int ix=0;for(int i=0;i<c;i++)for(int j=i+1;j<c;j++,ix++)if(E>>ix&1){A[i]|=1u<<j;A[j]|=1u<<i;}for(int i=0;i<(int)F.size();i++){A[c+i]=F[i];for(int j:bits(F[i]))A[j]|=1u<<(c+i);}return A;}
bool girth6(const Graph&A){Graph B(A.size());for(int i=0;i<(int)A.size();i++)for(int j:bits(A[i]&((1u<<i)-1))){Mask r=1u<<i;for(int z=0;z<4;z++){Mask q=r;for(int a:bits(r))q|=B[a];r=q;}if(r>>j&1)return false;B[i]|=1u<<j;B[j]|=1u<<i;}return true;}
Mask pe(Mask E,const Perm&p,int c){Mask z=0;int ix=0;for(int i=0;i<c;i++)for(int j=i+1;j<c;j++,ix++)if(E>>ix&1)z|=pairmask((1u<<p[i])|(1u<<p[j]),c);return z;}
vector<Core> cores(int c){vector<Perm> ps;Perm p(c);iota(p.begin(),p.end(),0);do{ps.push_back(p);}while(next_permutation(p.begin(),p.end()));vector<Mask> fs;for(Mask m=1;m<(1u<<c);m++)if(pc(m)>=2)fs.push_back(m);vector<Core> out;set<Fam> seen;Fam F;
function<void(int,Mask)> rec=[&](int i,Mask used){if(!seen.count(F)){vector<Perm> au;for(auto&pp:ps){Fam g=pf(F,pp);seen.insert(g);if(g==F)au.push_back(pp);}if(girth6(make_core(c,F,0))){Mask avail=((1u<<(c*(c-1)/2))-1)^used;set<Mask> ee;for(Mask e=avail;;e=(e-1)&avail){if(!ee.count(e)){Graph A=make_core(c,F,e);if(girth6(A)){vector<Perm> a;for(auto&pp:au){auto z=pe(e,pp,c);ee.insert(z);if(z==e)a.push_back(pp);}out.push_back({move(A),move(a)});}}if(!e)break;}}}for(int j=i;j<(int)fs.size();j++){Mask u=pairmask(fs[j],c);if(!(u&used)){F.push_back(fs[j]);rec(j+1,used|u);F.pop_back();}}};rec(0,0);return out;}
struct ProfileData{
 int k,c;Mask V,CM;Graph A,B2,B3,E;vector<int>d,cap;vector<pair<Mask,Mask>> indepC;vector<int> priv;
 ProfileData(Graph a,int c_):k(a.size()),c(c_),V((1u<<k)-1),CM((1u<<c)-1),A(move(a)),B2(k),B3(k),E(k),d(k),cap(k),priv(k){
  for(Mask I=0;I<=CM;I++){Mask nb=0;for(int i:bits(I))nb|=A[i];if(!(nb&I))indepC.push_back({I,nb});}
  for(int i=0;i<k;i++){Mask b=(1u<<i)|A[i];for(int j:bits(A[i]))b|=A[j];B2[i]=b;for(int j:bits(b))b|=A[j];B3[i]=b;E[i]=V^b;d[i]=k-pc(A[i]);cap[i]=1+alpha(V^B2[i]);priv[i]=1;for(int j:bits(A[i]))if(A[j]==(1u<<i))priv[i]=0;}
 }
 int alpha(Mask M)const{int z=0;Mask mc=M&CM,ml=M&~CM;for(auto [I,N]:indepC)if(!(I&~mc))z=max(z,pc(I)+pc(ml&~N));return z;}
 int demand(Mask M)const{int z=0;while(M){int i=lo(M);M&=M-1;z+=d[i];}return z;}
 int capmax(Mask M)const{int z=0;while(M){int i=lo(M);M&=M-1;z=max(z,cap[i]);}return min(k-c,z);}
 int mpair(Mask M)const{int z=0;Mask U=M;while(U){int i=lo(U);U&=U-1;z+=pc(M&E[i]);}return z/2;}
 int rad(Mask M)const{int z=0;while(M){int i=lo(M);M&=M-1;z+=k-pc(B2[i]);}return z;}
};
struct Slot{Mask R;int r,b;};
vector<Slot> allslots(const ProfileData&D,Mask H){vector<Slot> out;function<void(Mask,Mask,Mask,int)> go=[&](Mask M,Mask R,Mask U,int r){if(R){int b=min(D.k-D.c,r+D.alpha(D.V^U));if(b>=r)out.push_back({R,r,b});}while(M){int a=lo(M);M&=M-1;go(M&D.E[a],R|(1u<<a),U|D.B2[a],r+1);}};go(H,0,0,0);return out;}
// All-subset quadratic bound, including mandatory private high singleton marks.
bool quadratic(const ProfileData&D,Mask H,Mask U,const vector<Slot>&Rs){
 int k=D.k,t=pc(H),B=D.capmax(U),d=D.demand(U);vector<int>M(B+1);
 for(auto R:Rs){int z=pc(R.R&U);if(z)for(int j=R.r;j<=min(R.b,B);j++)M[j]=max(M[j],z);}
 int total=0;for(int j=1;j<=B;j++)total+=M[j]*(t-1);if(total<d)return false;
 vector<int>L;for(int j=1;j<=B;j++)for(int m=1;m<=M[j];m++)L.push_back(j-1+2*(k-2)*(m-1));sort(L.begin(),L.end());
 int rhs=(k-1)*D.rad(U),r=d,lb=0,lambda=0;for(int z:L){int v=min(r,t-1);lb+=v*z;r-=v;lambda=z;if(!r)break;}if(lb>rhs)return false;
 vector<int> lam{lambda};for(int z:L)if(z>=max(0,lambda-2*k)&&z<=lambda+2*k)lam.push_back(z);sort(lam.begin(),lam.end());lam.erase(unique(lam.begin(),lam.end()),lam.end());
 int forcedS=max(0,k-t-(k-1-B)*(t-1));
 for(int l:lam){vector<int> ph(B+1),p0(B+1),p1(B+1);for(int j=1;j<=B;j++){for(int m=1;m<=M[j];m++)ph[j]+=max(0,l-(j-1+2*(k-2)*(m-1)));int q0=ph[j],q1=ph[j]-l+j-1;p0[j]=j==1?q0:min(p0[j-1],q0);p1[j]=j==1?q1:min(p1[j-1],q1);}int cost=l*d-(t-1)*accumulate(ph.begin(),ph.end(),0)+forcedS*p0[B];for(int a=0;a<k;a++)if(D.priv[a]){if(U>>a&1)cost+=p1[min(B,D.cap[a])];else if(D.cap[a]<=B)cost+=p0[D.cap[a]];}if(cost>rhs)return false;}
 return true;
}
// General degree-band singleton lower bound, including non-clique J.
bool band_general(const ProfileData&D,Mask H,int q,int beta,int slack,const vector<Slot>&Rs){int k=D.k,t=pc(H),T=k-t,al=k-D.c,dem=D.demand(H),M=beta*(t-1),B=slack-q;if(B<0)return false;int pall=0;for(int a:bits(D.V^H))if(D.priv[a]&&D.cap[a]<=beta)pall++;pall+=max(0,k-t-(k-1-beta)*(t-1));if(pall>B)return false;
 for(int j0=1;j0<=beta;j0++){Mask J=0;for(int a=0;a<k;a++)if(D.cap[a]>=j0)J|=1u<<a;int h=D.alpha(J);if(!h)continue;int p=0;for(int a:bits(D.V^H))if(D.priv[a]&&D.cap[a]<j0)p++;
 vector<int> single(beta+1,1);for(auto R:Rs)if(R.r>=2)for(int j=max(j0,R.r);j<=min(beta,R.b);j++)single[j]=0;
 vector<int> w;int sum=0;for(int j=j0;j<=beta;j++){int z=h*single[j]+max(0,2*j-al-h-T);w.push_back(z);sum+=z*(t-1);}sort(w.begin(),w.end(),greater<int>());bool ok=false;for(int dn=pall;dn<=B;dn++){int loss=0,left=dn-p;for(int z:w){int m=min(left,t-1);loss+=m*z;left-=m;if(!left)break;}int L=max(0,(sum-loss+h-1)/h);if(dem<=2*(M-dn)-L+(B-dn)){ok=true;break;}}if(!ok)return false;
 }
 return true;}
struct Stat{map<string,long long>m;long long &operator[](string s){return m[s];}};
string profile(const ProfileData&D,Mask H){int k=D.k,t=pc(H),B=D.capmax(H),al=k-D.c,dem=D.demand(H);if(t<2*(k-B)+2||al+2*B<2*k+1)return "count";int C=D.c,w=al+2*B-2*k-1,Lambda=0;for(int a=0;a<k;a++)Lambda+=pc(D.A[a]&H)*(3-pc(D.A[a]));int Z=Lambda-2*B+t*w;long long bandZ=1LL*(B-C+1)*(B-C)/2-1;if(Z<0||(t-1)*bandZ>1LL*(k-1)*Z)return "saturation";int mp=D.mpair(H),N=(t-1)*B;if(dem-mp>N)return "union";int pp=0;for(int a:bits(H))pp+=D.alpha(D.E[a]&H);if(dem-min(mp,pp/2)>N)return "partner";
 auto Rs=allslots(D,H);vector<int> M(B+1);for(auto R:Rs)for(int j=R.r;j<=min(B,R.b);j++)M[j]=max(M[j],R.r);int cap=0,Pfull=0;for(int j=1;j<=B;j++){cap+=(t-1)*M[j];Pfull+=(t-1)*M[j]*(M[j]-1)/2;}if(cap<dem)return "slots";
 // Exact marginal relaxation of saturation inequality (6).
 vector<int> marg;long long satcost=2LL*(k-1)*B*(t-1);
 for(int j=1;j<=B;j++){
   auto cost=[&](int r){return r? r*max(0,j-r-C+1)+(k-1)*(r-1)*(r-2)+(k+C-1)*r:2*(k-1);};
   int prev=cost(0),last=-1000000;for(int r=1;r<=M[j];r++){int inc=cost(r)-prev;assert(inc>=last);last=inc;marg.push_back(inc);prev=cost(r);}
 }
 sort(marg.begin(),marg.end());int remain=dem;
 for(int inc:marg){int take=inc<0?t-1:min(t-1,max(0,remain));satcost+=1LL*take*inc;remain-=take;}
 assert(remain<=0);if(satcost>1LL*(k-1)*Z+1LL*(k+C-1)*dem)return "saturation_slots";
 int left=cap-dem,loss=0;for(int m=k;m>=1;m--){int n=0;for(int j=1;j<=B;j++)if(M[j]>m)n+=t-1;int z=min(left,n);left-=z;loss+=z*m;}int minP=max(0,Pfull-loss),s=N-dem+mp,qmax=min(mp-minP,s),qmin=max(0,mp-pp/2);if(qmin>qmax)return "pair";
 if(!quadratic(D,H,H,Rs))return "quad";
 auto weighted=[&](Mask U){vector<int> mu(B+1),mr(B+1);int du=D.demand(U);for(auto R:Rs){int z=pc(R.R&U);if(z)for(int j=R.r;j<=min(B,R.b);j++){mu[j]=max(mu[j],z);mr[j]=max(mr[j],R.r);}}vector<pair<int,int>> slot;for(int j=1;j<=B;j++)slot.push_back({max(0,j-mr[j]-(k-t)),(t-1)*mu[j]});sort(slot.begin(),slot.end());int W=0,rem=du;for(auto [cost,n]:slot){int z=min(rem,n);W+=cost*z;rem-=z;}if(rem)return false;int rhs=0;for(int a:bits(U))rhs+=D.d[a]*pc(H&(D.B3[a]^D.B2[a]));vector<int> ew;for(int a:bits(H))for(int b:bits(D.E[a]&H&~((1u<<(a+1))-1)))ew.push_back(((U>>a&1)?D.d[a]:0)+((U>>b&1)?D.d[b]:0));sort(ew.begin(),ew.end(),greater<int>());for(int i=0;i<min(qmax,(int)ew.size());i++)rhs+=ew[i];return W<=rhs;};
 if(!weighted(H))return "weighted";
 // Check all subset union bounds only after cheap tests.
 for(Mask U=H;U;U=(U-1)&H)if(D.demand(U)-D.mpair(U)>(t-1)*D.capmax(U))return "subset";
 set<Mask> us;for(int a:bits(H)){us.insert(H&D.B2[a]);us.insert(H&(D.A[a]|(1u<<a)));}for(int j=1;j<=B;j++){Mask U=0;for(int a:bits(H))if(D.cap[a]<=j)U|=1u<<a;us.insert(U);}for(auto U:us)if(U&&U!=H){if(!weighted(U))return "weighted_subset";if(!quadratic(D,H,U,Rs))return "quad_subset";}
 for(int q=qmin;q<=qmax;q++)if(band_general(D,H,q,B,s,Rs))return "survive";return "band";
}
int main(int argc,char**argv){int k=argc>1?stoi(argv[1]):17;int c0=argc>2?stoi(argv[2]):1,c1=argc>3?stoi(argv[3]):(k-1)/3;string output=argc>4?argv[4]:"/tmp/cover17.jsonl";int shard=argc>5?stoi(argv[5]):0,nshards=argc>6?stoi(argv[6]):1;assert(k<=30&&c1<=8&&0<=shard&&shard<nshards);ofstream out(output);assert(out);Stat ct;auto start=chrono::steady_clock::now();for(int c=c0;c<=c1;c++){auto cs=cores(c);cerr<<"cores "<<c<<" "<<cs.size()<<"\n";for(size_t ci=0;ci<cs.size();ci++){if(ci%nshards!=(size_t)shard)continue;auto& core=cs[ci];int n=core.A.size();if(n>k)continue;vector<int>L(c);function<void(int,int)> attach=[&](int i,int remain){if(i<c-1){for(int x=0;x<=remain;x++){L[i]=x;attach(i+1,remain-x);}return;}L[i]=remain;for(int j=0;j<c;j++)if(!core.A[j]&&!L[j])return;for(auto&p:core.aut){vector<int> q;for(int j=0;j<c;j++)q.push_back(L[p[j]]);if(q<L)return;}ct["raw"]++;Graph A=core.A;vector<Mask>groups(c);for(int j=0;j<c;j++)for(int z=0;z<L[j];z++){int a=A.size();A[j]|=1u<<a;A.push_back(1u<<j);groups[j]|=1u<<a;}assert((int)A.size()==k);ProfileData D(A,c);int al=D.alpha(D.V);if(al!=k-c)return;ct["minimum"]++;int B=D.capmax(D.V);if(al+2*B<2*k+1)return;ct["F"]++;int maxlow=k-2*(k-B)-2;vector<vector<Mask>>opts(c);for(int j=0;j<c;j++){opts[j].push_back(0);auto b=bits(groups[j]);reverse(b.begin(),b.end());Mask r=0;for(int a:b){r|=1u<<a;if(pc(r)<=maxlow)opts[j].push_back(r);}}function<void(int,Mask,int)> masks=[&](int j,Mask low,int z){if(j<c){for(auto b:opts[j])if(z+pc(b)<=maxlow)masks(j+1,low|b,z+pc(b));return;}for(Mask m=0;m<(1u<<n);m++){if(pc(m)>maxlow-z)continue;Mask H=D.V^(low|m);ct["profiles"]++;auto r=profile(D,H);ct[r]++;if(r=="survive"){out<<"[ [";for(int ii=0;ii<k;ii++)out<<A[ii]<<(ii+1<k?",":"");out<<"],"<<H<<"]\n";}}};masks(0,0,0);};attach(0,k-n);}cerr<<"DONE c="<<c<<" shard="<<shard<<"/"<<nshards<<" ";for(auto [s,n]:ct.m)cerr<<s<<"="<<n<<" ";cerr<<"seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";out.flush();} }
