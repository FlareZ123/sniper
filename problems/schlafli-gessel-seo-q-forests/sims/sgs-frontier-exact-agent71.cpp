#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <omp.h>
#include <stdexcept>
using Z=mpz_class;using Q=mpq_class;using namespace std;
static unsigned P;static Z S;
struct I{Z l,h;};
Z fl(const Z&a,const Z&b){Z c;mpz_fdiv_q(c.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return c;}
Z ce(const Z&a,const Z&b){Z c;mpz_cdiv_q(c.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return c;}
Z fls(const Z&a){Z c;mpz_fdiv_q_2exp(c.get_mpz_t(),a.get_mpz_t(),P);return c;}
Z ces(const Z&a){Z c;mpz_cdiv_q_2exp(c.get_mpz_t(),a.get_mpz_t(),P);return c;}
I zero(){return {0,0};}I one(){return {S,S};}I add(I a,I b){return {a.l+b.l,a.h+b.h};}I sub(I a,I b){return {a.l-b.h,a.h-b.l};}
I rat(Q q){q.canonicalize();return {fl(q.get_num()*S,q.get_den()),ce(q.get_num()*S,q.get_den())};}
I mul(I a,I b){if(a.l<0||b.l<0)throw runtime_error("negative factor");return {fls(a.l*b.l),ces(a.h*b.h)};}
I smul(I a,I b){Z x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {fls(min(min(x,y),min(z,w))),ces(max(max(x,y),max(z,w)))};}
I sc(I a,Q q){q.canonicalize();if(q<0)return sc({-a.h,-a.l},-q);return {fl(a.l*q.get_num(),q.get_den()),ce(a.h*q.get_num(),q.get_den())};}
I divp(I a,I b){if(a.l<0||b.l<=0)throw runtime_error("division");return {fl(a.l*S,b.h),ce(a.h*S,b.l)};}
I powi(I a,int n){I v=one();while(n){if(n&1)v=mul(v,a);n>>=1;if(n)a=mul(a,a);}return v;}
Z binom(int n,int k){Z a;mpz_bin_uiui(a.get_mpz_t(),n,k);return a;}
void req(bool x,const char*m){if(!x)throw runtime_error(m);}
Q qr(char*s){Q q(s);q.canonicalize();return q;}
Q powq(Q a,int n){Q z=1;while(n){if(n&1)z*=a;n>>=1;if(n)a*=a;}return z;}
size_t ix(int i,int j,int W){return size_t(i)*(W+1)+i-j;}
double dbl(Z a){mpf_class v(a,128),s(S,128);v/=s;return v.get_d();}
struct Head{
 int n,W,maxn;Q p,Zmax,alpha,eta;I C,O;Z g;vector<I> pp,G,T,schur;Z off;
 Head(int n_,int W_,Q p_,Q Zmax_,Q alpha_,Q eta_):n(n_),W(W_),maxn(2*n+3),p(p_),Zmax(Zmax_),alpha(alpha_),eta(eta_){
  int J=max(500,int(ce(Z(P)*p.get_den(),2*(p.get_den()-p.get_num())).get_ui())+2);
  pp.resize(max(maxn,2*J+2)+1);pp[0]=one();for(int k=1;k<(int)pp.size();k++)pp[k]=sc(pp[k-1],p);
  C=O=one();for(int j=1;j<=J;j++){C=mul(C,sub(one(),pp[2*j]));O=mul(O,sub(one(),pp[2*j-1]));}
  I ct=sub(one(),sc(pp[2*J+2],1/(1-p*p))),ot=sub(one(),sc(pp[2*J+1],1/(1-p*p)));req(ct.l>0&&ot.l>0,"product tail");C.l=mul(C,ct).l;O.l=mul(O,ot).l;g=mul(C,mul(O,O)).l;req(g>0,"gap precision");
  Q R0=1+2*(1+p*p/(1-p*p*p*p));Q R=2*R0*(2*n+3)*(Zmax+alpha)*powq(p,2*n);
  req(Zmax*n*powq(p,n)<Q(1,2)&&p*(n+1)<n&&p*p*(2*n+5)<2*n+3,"tail monotone");req(rat(R).h<sc({g,g},eta/4).l,"tail reserve");
  G.resize(W+2);G[0]=one();for(int d=1;d<=W+1;d++)G[d]=mul(G[d-1],pp[2*d-1]);
  T.resize(n);T[0]=one();for(int d=1;d<n;d++)T[d]=divp(mul(T[d-1],pp[2*d-1]),sub(one(),pp[2*d]));
  schur.resize(size_t(n)*(W+1));for(int d=0;d<=W;d++){I acc=zero();for(int i=n-1;i>=d;i--){int l=n-1-i;acc=add(acc,mul(T[l],T[l+d]));schur[ix(i,i-d,W)]=sc(mul(C,acc),1-2*eta);}}
  // S_N <= C^{-1} p^(d*d)/(1-p^2), and uniform |L_n-1-alpha L_n'|.
  I mx=zero();for(int k=1;k<=maxn;k++){I x=add(one(),sc(pp[k],Zmax));I v=powi(x,k-1);if(k>=2)v=add(v,sc(mul(pp[k],powi(x,k-2)),alpha*(k-1)));if(v.h>mx.h)mx.h=v.h;}
  I schb=divp(one(),mul(C,rat(1-p*p)));off=mul(G[W+1],add(schb,add(mx,one()))).h;
  cerr<<"N="<<n<<" W="<<W<<" g="<<dbl(g)<<" reserve="<<dbl(sc({g,g},eta).l)<<" tail="<<R.get_d()<<" off="<<dbl(off)<<endl;
 }
 bool cert(int shift,Q a,Q b,int D){
  vector<vector<I>> coef(maxn+1,vector<I>(D+1,zero()));vector<Z> rem(maxn+1);Q h=b-a;
  #pragma omp parallel for schedule(dynamic,8)
  for(int m=0;m<=maxn;m++){
   if(m==0){coef[m][0]=zero();continue;}
   I A=add(one(),sc(pp[m],a)),B=sc(pp[m],h),end=add(A,B);vector<I> f(D+2,zero());
   // Exact truncated binomial coefficients by ratio recurrence.
   f[0]=powi(A,m-1);for(int k=1;k<=min(m-1,D+1);k++)f[k]=sc(divp(mul(f[k-1],B),A),Q(m-k,k));
   Z sum=0;for(int k=0;k<=D;k++)sum+=f[k].l;Z r=max(Z(0),Z(powi(end,m-1).h-sum));
   if(alpha>0&&m>=2){I AA=add(one(),sc(pp[m],a));vector<I> df(D+1,zero());df[0]=powi(AA,m-2);for(int k=1;k<=min(m-2,D);k++)df[k]=sc(divp(mul(df[k-1],B),AA),Q(m-1-k,k));I fac=sc(pp[m],alpha*(m-1));Z sumd=0;for(int k=0;k<=D;k++){df[k]=mul(fac,df[k]);sumd+=df[k].l;coef[m][k]=sub(f[k],df[k]);}r+=max(Z(0),Z(mul(fac,powi(end,m-2)).h-sumd));}
   else for(int k=0;k<=D;k++)coef[m][k]=f[k];coef[m][0]=sub(coef[m][0],one());rem[m]=r;
  }
  Z tail=0;for(auto&r:rem)tail=max(tail,r);Z allowance=sc({g,g},eta).l;
  if(Z(n)*(tail+off)>allowance)return false;
  vector<Z> den(D+1);for(int k=0;k<=D;k++)den[k]=binom(D,k);
  int fail=0;
  #pragma omp parallel for schedule(dynamic,1) reduction(+:fail)
  for(int j=0;j<=D;j++){
   vector<Z> num(j+1);for(int k=0;k<=j;k++)num[k]=binom(j,k);vector<I> H(maxn+1);for(int m=0;m<=maxn;m++){I v=coef[m][0];for(int k=1;k<=j;k++){v.l+=fl(coef[m][k].l*num[k],den[k]);v.h+=ce(coef[m][k].h*num[k],den[k]);}H[m]=v;}
   vector<Z>A(size_t(n)*(W+1)),mult(n);Z width=0,maxcol=0;bool ok=true;
   for(int i=0;i<n;i++)for(int k=max(0,i-W);k<=i;k++){I v=add(schur[ix(i,k,W)],smul(G[i-k],H[shift+i+k]));A[ix(i,k,W)]=v.l;width=max(width,Z(v.h-v.l));}
   for(int k=0;k<n&&ok;k++){const Z&d=A[ix(k,k,W)];if(d<=0){ok=false;break;}maxcol=max(maxcol,d);int last=min(n-1,k+W);for(int i=k+1;i<=last;i++){const Z&v=A[ix(i,k,W)];maxcol=max(maxcol,Z(abs(v)));mpz_mul_2exp(mult[i].get_mpz_t(),v.get_mpz_t(),P);mpz_tdiv_q(mult[i].get_mpz_t(),mult[i].get_mpz_t(),d.get_mpz_t());}Z tmp;for(int i=k+1;i<=last;i++)for(int h=k+1;h<=i;h++){mpz_mul(tmp.get_mpz_t(),mult[i].get_mpz_t(),A[ix(h,k,W)].get_mpz_t());mpz_tdiv_q_2exp(tmp.get_mpz_t(),tmp.get_mpz_t(),P);A[ix(i,h,W)]-=tmp;}}
   if(ok){Z bnd=ce(maxcol,S)+1,err=Z(n)*(width+Z(W+1)*(2*bnd+2)+tail+off);ok=err<=allowance;}if(!ok)fail++;
  }
  return fail==0;
 }
};
struct Neg{
 int n,maxn,D;Q p;vector<I>pp,G;
 Neg(int n_,Q p_,int D_):n(n_),maxn(2*n),D(D_),p(p_){pp.resize(maxn+1);pp[0]=one();for(int k=1;k<=maxn;k++)pp[k]=sc(pp[k-1],p);G.resize(n);G[0]=one();for(int k=1;k<n;k++)G[k]=mul(G[k-1],pp[2*k-1]);}
 vector<Z> cache;
 vector<Z> witness(Q z,int r){vector<I>h(maxn+1);for(int m=1;m<=maxn;m++)h[m]=powi(add(one(),sc(pp[m],z)),m-1);vector<Z>A(size_t(n)*n),L(size_t(n)*n);for(int i=0;i<n;i++)for(int j=0;j<=i;j++)A[i*n+j]=mul(G[i-j],h[1+i+j]).l+(i==j?(S>>r):Z(0));
  for(int k=0;k<n;k++){
   const Z&d=A[k*n+k];if(d<=0){if(d==0)return {};vector<Z>v(k+1);v[k]=S;for(int i=k-1;i>=0;i--){Z sum=0;for(int j=i+1;j<=k;j++)sum+=L[j*n+i]*v[j];mpz_tdiv_q_2exp(v[i].get_mpz_t(),sum.get_mpz_t(),P);v[i]=-v[i];}return v;}
   for(int i=k+1;i<n;i++){Z&l=L[i*n+k];mpz_mul_2exp(l.get_mpz_t(),A[i*n+k].get_mpz_t(),P);mpz_tdiv_q(l.get_mpz_t(),l.get_mpz_t(),d.get_mpz_t());}
   Z tmp;for(int i=k+1;i<n;i++)for(int j=k+1;j<=i;j++){mpz_mul(tmp.get_mpz_t(),L[i*n+k].get_mpz_t(),A[j*n+k].get_mpz_t());mpz_tdiv_q_2exp(tmp.get_mpz_t(),tmp.get_mpz_t(),P);A[i*n+j]-=tmp;}
  }return {};
 }
 bool verify(Q a,Q b,const vector<Z>&v){if(v.empty())return false;int dim=v.size();int M=2*dim-1;vector<I>w(M+1,zero());for(int i=0;i<dim;i++)for(int j=0;j<=i;j++)w[1+i+j]=add(w[1+i+j],sc(G[i-j],Q(v[i]*v[j]*(i==j?1:2))));vector<I>coef(D+1,zero());Z rem=0;
  for(int m=1;m<=M;m++){I A=add(one(),sc(pp[m],a)),B=sc(pp[m],b-a),end=add(A,B);I f=powi(A,m-1);Z sum=f.l;coef[0]=add(coef[0],smul(w[m],f));for(int k=1;k<=min(D,m-1);k++){f=sc(divp(mul(f,B),A),Q(m-k,k));coef[k]=add(coef[k],smul(w[m],f));sum+=f.l;}Z r=max(Z(0),Z(powi(end,m-1).h-sum));rem+=ces(max(Z(abs(w[m].l)),Z(abs(w[m].h)))*r);}
  vector<Z>den(D+1);for(int k=0;k<=D;k++)den[k]=binom(D,k);for(int j=0;j<=D;j++){Z val=coef[0].h+rem;for(int k=1;k<=j;k++)val+=ce(coef[k].h*binom(j,k),den[k]);if(val>=0)return false;}return true;
 }
 bool cert(Q a,Q b,int &dim){if(verify(a,b,cache)){dim=cache.size();return true;}for(int r:{50,60,70,80,100,130,159}){auto v=witness((a+b)/2,r);if(verify(a,b,v)){cache=move(v);dim=cache.size();return true;}}return false;}
};
void check_cutoff(Q p,Q b){
 vector<Q> c(7);vector<int> perm={0,1,2};do{int inversions=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)inversions+=perm[i]>perm[j];vector<Q> f(7);f[0]=1;for(int i=0;i<3;i++){int j=perm[i],m=i+j;vector<Q> h(7);for(int u=0;u<=6;u++)for(int k=0;k<=m&&u+k<=6;k++)h[u+k]+=f[u]*binom(m,k)*powq(p,(1+i+j)*k+(i-j)*(i-j));f=move(h);}for(int k=0;k<=6;k++)c[k]+=(inversions%2?-f[k]:f[k]);}while(next_permutation(perm.begin(),perm.end()));
 for(int j=0;j<=6;j++){Q a=0;for(int k=j;k<=6;k++)a+=c[k]*binom(k,j)*powq(b,k-j);req(j==0?a<0:a<=0,"permanent cutoff failed");}cout<<"PERMANENT "<<b<<endl;
}
int posmain(int argc,char**argv){try{req(argc==10,"usage den shift lo hi alpha N W precision D");int d=atoi(argv[1]),s=atoi(argv[2]),n=atoi(argv[6]),W=atoi(argv[7]),D=atoi(argv[9]);P=atoi(argv[8]);S=Z(1)<<P;Q p(d,d+1),a=qr(argv[3]),b=qr(argv[4]),alpha=qr(argv[5]);p.canonicalize();req(d>=1&&a>=0&&a<=b&&alpha>=0&&s>=0&&s<=3&&W<n&&W>0&&D>=0&&P>=64,"input");Q eta(1,1000000000000L);Head H(n,W,p,b,alpha,eta);struct Box{Q a,b;int dep;};vector<Box>todo={{a,b,0}};int pass=0,maxdep=0;while(!todo.empty()){auto t=todo.back();todo.pop_back();if(H.cert(s,t.a,t.b,D)){pass++;maxdep=max(maxdep,t.dep);cout<<"PASS "<<t.a<<" "<<t.b<<" depth="<<t.dep<<endl;}else{req(t.dep<22&&t.a<t.b,"subdivision failed");Q m=(t.a+t.b)/2;todo.push_back({m,t.b,t.dep+1});todo.push_back({t.a,m,t.dep+1});}}cout<<"COMPLETE "<<pass<<" boxes depth="<<maxdep<<endl;return 0;}catch(const exception&e){cerr<<"ERROR "<<e.what()<<endl;return 1;}}
int negmain(int argc,char**argv){try{req(argc==7,"usage den lo hi N precision D");int d=atoi(argv[1]),n=atoi(argv[4]),D=atoi(argv[6]);P=atoi(argv[5]);S=Z(1)<<P;Q p(d,d+1),a=qr(argv[2]),b=qr(argv[3]);p.canonicalize();req(d>=1&&a>=0&&a<=b&&n>=3&&D>=0&&P>=64,"input");check_cutoff(p,b);Neg N(n,p,D);struct Box{Q a,b;int dep;};vector<Box>todo={{a,b,0}};int pass=0,maxdep=0,maxdim=0;while(!todo.empty()){auto t=todo.back();todo.pop_back();int dim=0;if(N.cert(t.a,t.b,dim)){pass++;maxdep=max(maxdep,t.dep);maxdim=max(maxdim,dim);cout<<"NEG "<<t.a<<" "<<t.b<<" depth="<<t.dep<<" dim="<<dim<<endl;}else{req(t.dep<40&&t.a<t.b,"subdivision failed");Q m=(t.a+t.b)/2;todo.push_back({m,t.b,t.dep+1});todo.push_back({t.a,m,t.dep+1});}}cout<<"COMPLETE "<<pass<<" boxes depth="<<maxdep<<" maxdim="<<maxdim<<endl;return 0;}catch(const exception&e){cerr<<"ERROR "<<e.what()<<endl;return 1;}}
int main(int argc,char**argv){if(argc<2){cerr<<"usage: pos|neg ...\n";return 1;}string mode=argv[1];if(mode=="pos")return posmain(argc-1,argv+1);if(mode=="neg")return negmain(argc-1,argv+1);return 1;}
