#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
#include <gmpxx.h>
using namespace std;using U=uint64_t;using W=__uint128_t;using Z=boost::multiprecision::uint256_t;
constexpr U S=1ULL<<48;
U ceildiv(W a,W b){assert(b);W q=(a+b-1)/b;assert(q<=numeric_limits<U>::max());return U(q);}
U mul(U a,U b){return ceildiv(W(a)*b,S);}
U powup(U a,U b){U q=S;while(b){if(b&1)q=mul(q,a);b>>=1;if(b)a=mul(a,a);}return q;}
struct Stats{U n,N,S1;W S2;};
Stats stats(const vector<U>&a,const vector<int>&e){U n=1,phi=1,p1=1;W p2=1;for(int i=0;i<(int)a.size();i++){U p=a[i];U pe=1;for(int j=0;j<e[i];j++)pe*=p;n*=pe;phi*=pe/p*(p-1);p1*=pe/p*(p+(p-1)*e[i]);W v=0;U q=1;for(int j=0;j<=e[i];j++){U r=pe/q;v+=W(q)*q*(r==1?1:r/p*(p-1));q*=p;}p2*=v;}W S2=p2-W(n)*n-2*W(p1)+3*W(n)-1;U S1=p1-2*n+1;U Q=1;for(int i=0;i<(int)a.size();i++)for(int j=0;j<e[i]/2;j++)Q*=a[i];S1-=Q-1;
 if(Q>1){W sum=1;for(int i=0;i<(int)a.size();i++){U p=a[i];U pi=1;for(int j=0;j<e[i]/2;j++)pi*=p;U pe=1;for(int j=0;j<e[i];j++)pe*=p;U b=0;for(U q=1;q<=pi;q*=p)b+=pe/q*(q==1?1:q/p*(p-1));sum*=b;}S2-=2*(sum-n)-3*W(Q-1);}
 return {n,n-phi-1,S1,S2};}
bool early(const Stats&s,U J){if(J<=1)return true;U N=s.N,T=s.S1;W N2=W(N)*N;if(W(J-1)*(2*N+4*T)<=N2&&W(2)*T*(W(J)*J-1)<W(N)*(N+1))return true;if(W(J)*(2*N+4*T)>N2)return false;W q=(W(2)*J*T+N-1)/N;if(q+J>=N)return false;U L=N-J-U(q);Z l=L,j=J;return j*j*Z(s.S2)*l+j*j*j*Z(T)*T<l*l*l*l;}
struct Shape{vector<int>E;int R,C,r,Dmin,Qeff,Bmax,A,K;};
const vector<Shape> shapes={{{4,1,1,1},96,26,4,1168,3,20,37,200},{{3,3,1},36,13,3,708,1,6,26,200},{{3,2,2},36,113,4,1204,29,36,26,250},{{3,2,1,1},218,41,5,1752,3,20,50,300},{{3,1,1,1,1},1332,1,7,6896,1,1,82,500},{{2,2,2,1},332,782,7,4556,364,332,50,500},{{2,2,1,1,1},3042,688,8,10400,74,588,101,800}};
struct Branch{U flip,req;uint32_t parent;uint8_t bit;};
struct Clique{vector<int>a;U h,o;int count;};
struct Topo{
 vector<int>E;int w,piv;vector<vector<int>>H,O;vector<Branch>branches;vector<Clique>qs;int rmax=0,ct=0,bmax=0;
 bool compat(const vector<int>&a,const vector<int>&b)const{for(int i=0;i<w;i++)if(a[i]+b[i]<E[i])return true;return false;}
 bool le(const vector<int>&a,const vector<int>&b)const{for(int i=0;i<w;i++)if(a[i]>b[i])return false;return true;}
 Topo(vector<int>ee):E(ee),w(E.size()){piv=-1;for(int i=0;i<w;i++)if((E[i]&1)&&(piv<0||E[i]>E[piv]))piv=i;assert(piv>=0);vector<int>a(w);function<void(int)>gen=[&](int i){if(i==w){if(accumulate(a.begin(),a.end(),0)==0||a==E)return;if(2*a[piv]<E[piv]){H.push_back(a);auto b=a;for(int j=0;j<w;j++)b[j]=E[j]-a[j];O.push_back(b);}else if(!compat(a,a))qs.push_back({a,0,0,0});return;}for(a[i]=0;a[i]<=E[i];a[i]++)gen(i+1);a[i]=0;};gen(0);int N=H.size();assert(N<=63);vector<array<U,2>>f0(N),f1(N);vector<U>lower(N);for(int i=0;i<N;i++){for(int k=0;k<i;k++)if(le(H[k],H[i]))lower[i]|=1ULL<<k;for(int b=0;b<2;b++){auto&v=b?O[i]:H[i];for(int j=i+1;j<N;j++){if(!compat(v,H[j]))f0[i][b]|=1ULL<<j;if(!compat(v,O[j]))f1[i][b]|=1ULL<<j;}}}function<void(int,U,U,U,U)> rec=[&](int i,U f,U req,U F0,U F1){if(i==N){rmax=max(rmax,__builtin_popcountll(req));branches.push_back({f,req,0,0});return;}U bit=1ULL<<i;for(int b=0;b<2;b++){if((b?F1:F0)&bit)continue;auto&v=b?O[i]:H[i];if(!compat(v,v))continue;U a0=F0|f0[i][b],a1=F1|f1[i][b];if(a0&a1)continue;rec(i+1,f|(b?bit:0),req|(b&&!(f&lower[i])?bit:0),a0,a1);}};rec(0,0,0,0,0);
 sort(branches.begin(),branches.end(),[](auto a,auto b){return a.flip<b.flip;});for(size_t i=1;i<branches.size();i++){auto&b=branches[i];b.bit=__builtin_ctzll(b.req);U prev=b.flip^(1ULL<<b.bit);auto it=lower_bound(branches.begin(),branches.begin()+i,prev,[](const Branch&x,U f){return x.flip<f;});assert(it!=branches.begin()+i&&it->flip==prev);b.parent=it-branches.begin();}
 for(auto&q:qs){for(int i=0;i<N;i++){if(compat(q.a,H[i]))q.h|=1ULL<<i;if(compat(q.a,O[i]))q.o|=1ULL<<i;}for(auto b:branches)if(!(b.req&~q.o)){q.count++;rmax=max(rmax,1+__builtin_popcountll(b.req));}ct+=q.count;bmax=max(bmax,q.count);}
 }
 U weight(const vector<int>&a,const vector<U>&p)const{U q=1;for(int i=0;i<w;i++){int e=E[i]-a[i];if(e){q*=p[i]-1;for(int j=1;j<e;j++)q*=p[i];}}return q;}
};
struct Row{U z,c,req;bool shift;};
struct Tuple{
 const Topo&t;vector<U>a,b,qw,heavy;vector<Row>rows;U D=0,base=0;W Cmass=0;
 Tuple(const Topo&tt,const vector<U>&p):t(tt){for(size_t j=0;j<t.H.size();j++){a.push_back(t.weight(t.H[j],p));b.push_back(t.weight(t.O[j],p));base+=a.back();D+=max(a.back(),b.back());}for(auto q:t.qs){U c=t.weight(q.a,p);qw.push_back(c);auto aa=q.a;for(int i=0;i<t.w;i++)aa[i]=t.E[i]-aa[i];heavy.push_back(t.weight(aa,p));assert(heavy.back()>=c);Cmass+=W(c)*q.count;}}
 void fill(){if(!rows.empty())return;vector<U>d(t.branches.size());d[0]=base;U maxd=base;for(size_t j=0;j<t.branches.size();j++){auto v=t.branches[j];if(j)d[j]=d[v.parent]-a[v.bit]+b[v.bit];assert(d[j]<=D);maxd=max(maxd,d[j]);rows.push_back({D-d[j],1,v.req,false});}assert(maxd==D);for(size_t q=0;q<t.qs.size();q++){auto v=t.qs[q];d[0]=1;for(U m=v.h;m;m&=m-1)d[0]+=a[__builtin_ctzll(m)];for(size_t j=0;j<t.branches.size();j++){auto x=t.branches[j];if(j){U bit=1ULL<<x.bit;d[j]=d[x.parent]-((v.h&bit)?a[x.bit]:0)+((v.o&bit)?b[x.bit]:0);}if(!(x.req&~v.o)){assert(d[j]<=D&&D-d[j]>=heavy[q]-1);rows.push_back({D-d[j],qw[q],x.req,true});}}}assert(rows.size()==t.branches.size()+t.ct);}
 U generic(U k)const{assert(k+1>U(t.rmax));return ceildiv(W(t.rmax)*(t.rmax-1)*S,2*(k+1-t.rmax));}
 U cliquebound(U k)const{W sum=0;for(size_t q=0;q<t.qs.size();q++)sum+=W(t.qs[q].count)*ceildiv(W(qw[q])*S,heavy[q]);return min(ceildiv(Cmass*S,2*D),ceildiv(3*sum,k-2));}
 U reqs(const Row&r,U*b0)const{U n=0;if(r.shift)b0[n++]=1;for(U m=r.req;m;m&=m-1)b0[n++]=b[__builtin_ctzll(m)];sort(b0,b0+n);return n;}
};
// Uniform bound for all k in [lo,hi], low half, as in SixFactors16.
U bound(U D,U z,U lo,U hi,const U*b,int r){if(z<2||lo>D-z+1)return 0;hi=min(hi,D-z+1);if(lo>hi)return 0;U best=min(ceildiv(S,2*(lo+1)),ceildiv(W(z)*S,2*D));
 for(int j=0;j<=r;j++){if(z+U(j)>D)break;U l=max(lo,U(j+1));if(l>hi)break;U k=min(hi,max(l,U(W(j+1)*D/(z+j-1))));U fact=S;bool ok=true;for(int i=0;i<j;i++){W num=W(b[i])*(k-1-i);if(num>D-2-i){ok=false;break;}fact=mul(fact,ceildiv(num*S,D-2-i));}if(!ok)continue;U exp=k-1-j;if(exp){if(D<=U(j)+2)continue;U base=ceildiv(W(D-z-j)*S,D-2-j);fact=mul(fact,powup(base,exp));}U pref=ceildiv(W(k)*z*(z-1)*S,W(2)*D*(D-1));best=min(best,mul(pref,fact));}
 return best;}
struct Count{U total=0,early=0,low=0,raw=0,entropy=0,mode=0,occupancy=0,pairs=0,interval=0,split=0,exact=0,fail=0,minJ=1000000000,maxL=0;};
// Uniform raw/entropy bound on arbitrary low tail [lo,D/2-1].
bool simple(Tuple&v,const Shape&s,U lo,Count&ct){if(lo>v.D/2-1)return true;if(lo<6||lo+1<=U(s.r))return false;U cb=v.cliquebound(lo),g=v.generic(lo);W r=ceildiv(W(s.R-1)*S,2*(lo+1));if(21*(r+g+cb)<=10*W(S)){ct.raw++;return true;}U D=v.D;U q=max(lo,(D+3)/4);U near=ceildiv(W(4)*s.A*S,q);if(lo<=D/4)near=max(near,ceildiv(W(4)*s.A*S,3*lo));U far=powup(ceildiv(W(5)*S,6),lo-1);W val=W(near)+W(s.R)*lo*far+g+cb;if(21*val<=10*W(S)){ct.entropy++;return true;}return false;}
// Exact low-interval gates using whole branch mode and occupancy.
int modegate(Tuple&v,U lo,U hi,U &val){assert(lo>=6&&hi<=4000&&hi<v.D/2);v.fill();U D=v.D;W s=v.generic(lo);for(auto r:v.rows){s+=W(r.c)*bound(D,r.z,lo,hi,nullptr,0);if(21*s>10*W(S))break;}if(21*s<=10*W(S)){val=U(s);return 0;}
 s=v.generic(lo);for(auto r:v.rows){U b0[16];int n=v.reqs(r,b0);s+=W(r.c)*bound(D,r.z,lo,hi,b0,n);if(21*s>10*W(S))break;}if(21*s<=10*W(S)){val=U(s);return 1;}
 s=0;for(auto r:v.rows){U b0[16];int n=v.reqs(r,b0);W a=bound(D,r.z,lo,hi,b0,n);for(int i=0;i<n;i++)for(int j=0;j<i;j++){U w=r.z+b0[i]+b0[j],rem[16];int k=0;for(int l=0;l<n;l++)if(l!=i&&l!=j)rem[k++]=b0[l];a+=mul(ceildiv(W(2)*b0[i]*b0[j]*S,W(w)*(w-1)),bound(D,w,lo,hi,rem,k));}s+=W(r.c)*a;if(21*s>10*W(S))break;}if(21*s<=10*W(S)){val=U(s);return 2;}return -1;}
// Exact signed binomial coefficient fallback (only used for a failed singleton).
struct Exact{map<pair<U,bool>,int64_t> terms;bool init=false;void fill(Tuple&v){if(init)return;v.fill();for(auto r:v.rows){U d=v.D-r.z-r.shift;U b[16];int n=0;for(U m=r.req;m;m&=m-1)b[n++]=v.b[__builtin_ctzll(m)];function<void(int,U,int)>rec=[&](int i,U x,int sign){if(i==n){terms[{x,r.shift}]+=sign*int64_t(r.c);return;}rec(i+1,x,sign);rec(i+1,x-b[i],-sign);};rec(0,d,1);}init=true;}bool check(Tuple&v,U k){fill(v);mpz_class c[3];for(auto [ds,m]:terms){if(!m)continue;auto [d,sh]=ds;for(int j=0;j<3;j++){U l=k+j-1;if(l<U(sh)||l-sh>d)continue;mpz_class x;mpz_bin_uiui(x.get_mpz_t(),d,l-sh);c[j]+=x*m;}}return c[1]*c[1]>c[0]*c[2];}};
bool verify(Tuple&v,U lo,U hi,Count&ct,Exact&ex){if(lo>hi)return true;assert(hi<=4000);if(lo<6||lo+1<=U(v.t.rmax)){ct.exact++;if(!ex.check(v,lo))return false;return verify(v,lo+1,hi,ct,ex);}ct.interval++;U val=0;int x=modegate(v,lo,hi,val);if(x>=0){if(x==0)ct.mode++;if(x==1)ct.occupancy++;if(x==2)ct.pairs++;ct.maxL=max(ct.maxL,val);return true;}if(lo==hi){ct.exact++;if(ex.check(v,lo))return true;cerr<<"LOWFAIL k="<<lo<<" D="<<v.D<<endl;return false;}ct.split++;U m=lo+(hi-lo)/2;return verify(v,lo,m,ct,ex)&&verify(v,m+1,hi,ct,ex);}
U largestlim(const vector<int>&e,U C){vector<U>p={2,3,5,7,11,13,17};W q=1;for(size_t i=0;i+1<e.size();i++){int exp=e[i];if(i==0)exp=max(0,exp-2);if(i==1&&e[0]==1)exp--;for(int j=0;j<exp;j++)q*=p[i];}U x=C/U(q),lo=0,hi=x+1;while(lo+1<hi){U mid=(lo+hi)/2;W v=1;for(int j=0;j<e.back()&&v<=x;j++)v*=mid;if(v<=x)lo=mid;else hi=mid;}return lo+1;}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1,onlyperm=argc>2?atoi(argv[2]):-1;for(int type=0;type<(int)shapes.size();type++){if(only>=0&&only!=type)continue;auto s=shapes[type];U K=s.K,C=8*K*K;auto E=s.E;sort(E.begin(),E.end());int w=E.size(),perm=0;do{int pi=perm++;if(onlyperm>=0&&pi!=onlyperm)continue;Topo t(E);assert(t.branches.size()==U(s.R)&&t.ct==s.C&&t.rmax==s.r&&t.bmax==s.Bmax);vector<U>minp={2,3,5,7,11,13,17};Tuple mint(t,minp);assert(mint.D>=U(s.Dmin));W qeff=0;for(size_t i=0;i<t.qs.size();i++)qeff+=W(t.qs[i].count)*ceildiv(W(mint.qw[i])*S,mint.heavy[i]);assert(qeff<=W(s.Qeff)*S);
 U lim=largestlim(E,C);vector<U>P;vector<bool> sieve(lim+1,true);sieve[0]=sieve[1]=false;for(U i=2;i<=lim;i++)if(sieve[i]){P.push_back(i);if(i*i<=lim)for(U j=i*i;j<=lim;j+=i)sieve[j]=false;}
 Count ct;vector<U>p(w);function<void(int,int,U,U)>dfs=[&](int i,int st,U prod,U cutoff){if(i==w){ct.total++;auto st=stats(p,E);if(early(st,K-1)){// For finite moduli we still need the low tail starting at K.
  ct.early++;
 }Tuple v(t,p);U hi=v.D/2-1;if(hi<1)return;U J=min(K-1,hi);if(!early(st,J)){U l=1,h=J;while(l+1<h){U m=l+(h-l)/2;if(early(st,m))l=m;else h=m;}J=l;}if(J==hi)return;ct.low++;ct.minJ=min(ct.minJ,J);if(simple(v,s,J+1,ct))return;
 // Seek a certified simple high end, using monotonically increasing trial endpoints.
 U upper=hi+1,lower=J+1;while(lower+1<upper){U mid=(lower+upper)/2;Count dummy;if(simple(v,s,mid,dummy))upper=mid;else lower=mid;}
 // If upper was initialized to hi+1, it is the vacuous tail. Otherwise tested.
 Exact ex;if(!verify(v,J+1,upper-1,ct,ex)){ct.fail++;cerr<<"FAIL type="<<type<<" perm="<<pi<<" n="<<st.n<<" J="<<J<<" primes=";for(U q:p)cerr<<q<<',';cerr<<endl;}return;}
 for(int j=st;j<(int)P.size();j++){U q=P[j];W next=prod;for(int z=0;z<E[i];z++)next*=q;U b=i==0?C*q*q:cutoff;int rem=accumulate(E.begin()+i+1,E.end(),0);W mp=next;for(int z=0;z<rem&&mp<b;z++)mp*=q;if(mp>=b){if(i==0){if(W(q)*q*q*q*q>=C)break;continue;}break;}p[i]=q;dfs(i+1,j+1,U(next),b);}};dfs(0,0,1,0);
 cout<<type<<' '<<pi<<" E=";for(int e:E)cout<<e;cout<<" lim="<<lim<<" tuples="<<ct.total<<" early="<<ct.early<<" low="<<ct.low<<" raw="<<ct.raw<<" entropy="<<ct.entropy<<" mode="<<ct.mode<<" occupancy="<<ct.occupancy<<" pairs="<<ct.pairs<<" intervals="<<ct.interval<<" splits="<<ct.split<<" exact="<<ct.exact<<" fail="<<ct.fail<<" minJ="<<ct.minJ<<" maxL="<<ct.maxL<<endl;
 }while(next_permutation(E.begin(),E.end()));}}
