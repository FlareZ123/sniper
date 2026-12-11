#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// Exact q=3,4 (or small prime q) cubic tower; code a0+q*a1+q^2*a2.
struct Fld {
 int q,Q,K; vector<int> fa,fm,fn,fi,ea,em,en,ei,epow; array<int,3> er,kr;
 Fld(int q_):q(q_),Q(q*q*q),K(Q*Q*Q),fa(q*q),fm(q*q),fn(q),fi(q),ea(Q*Q),em(Q*Q),en(Q),ei(Q){
  for(int a=0;a<q;++a)for(int b=0;b<q;++b){if(q==4){fa[a*q+b]=a^b; int c=0;for(int i=0;i<2;++i)if((b>>i)&1)c^=a<<i;if(c&4)c^=7;fm[a*q+b]=c;}else{fa[a*q+b]=(a+b)%q;fm[a*q+b]=a*b%q;}}
  for(int a=0;a<q;++a)for(int b=0;b<q;++b){if(FA(a,b)==0)fn[a]=b;if(FM(a,b)==1)fi[a]=b;}
  bool found=false;for(int r0=1;r0<q&&!found;++r0)for(int r1=0;r1<q&&!found;++r1)for(int r2=0;r2<q&&!found;++r2){bool ok=true;for(int x=0;x<q;++x)if(FM(FM(x,x),x)==FA(r0,FA(FM(r1,x),FM(r2,FM(x,x))))){ok=false;break;}if(ok){er={r0,r1,r2};found=true;}}assert(found);
  for(int a=0;a<Q;++a)for(int b=0;b<Q;++b){int c=0,place=1,aa=a,bb=b;for(int i=0;i<3;++i){c+=place*FA(aa%q,bb%q);aa/=q;bb/=q;place*=q;}ea[a*Q+b]=c;array<int,5> t{};aa=a;for(int i=0;i<3;++i){bb=b;for(int j=0;j<3;++j){t[i+j]=FA(t[i+j],FM(aa%q,bb%q));bb/=q;}aa/=q;}for(int i=4;i>=3;--i)for(int j=0;j<3;++j)t[i-3+j]=FA(t[i-3+j],FM(t[i],er[j]));em[a*Q+b]=t[0]+q*t[1]+q*q*t[2];}
  for(int a=0;a<Q;++a)for(int b=0;b<Q;++b){if(EA(a,b)==0)en[a]=b;if(EM(a,b)==1)ei[a]=b;}
  found=false;for(int r0=1;r0<Q&&!found;++r0)for(int r1=0;r1<Q&&!found;++r1)for(int r2=0;r2<Q&&!found;++r2){bool ok=true;for(int x=0;x<Q;++x)if(EM(EM(x,x),x)==EA(r0,EA(EM(r1,x),EM(r2,EM(x,x))))){ok=false;break;}if(ok){kr={r0,r1,r2};found=true;}}assert(found);
  cerr<<"F="<<q<<" E cubic="<<er[0]<<","<<er[1]<<","<<er[2]<<" K cubic="<<kr[0]<<","<<kr[1]<<","<<kr[2]<<"\n";
 }
 int FA(int a,int b)const{return fa[a*q+b];} int FM(int a,int b)const{return fm[a*q+b];}
 int EA(int a,int b)const{return ea[a*Q+b];} int EM(int a,int b)const{return em[a*Q+b];}
 int ES(int a,int b)const{return EA(a,en[b]);}
 int EP(int a,int n)const{int r=1;for(;n;n>>=1,a=EM(a,a))if(n&1)r=EM(r,a);return r;}
 int trace(int a)const{return EA(a,EA(EP(a,q),EP(a,q*q)));}
 int norm(int a)const{return EP(a,q*q+q+1);}
 int KA(int a,int b)const{return EA(a%Q,b%Q)+Q*EA(a/Q%Q,b/Q%Q)+Q*Q*EA(a/Q/Q,b/Q/Q);}
 int KN(int a)const{return en[a%Q]+Q*en[a/Q%Q]+Q*Q*en[a/Q/Q];}
 int KS(int a,int b)const{return KA(a,KN(b));}
 int KM(int a,int b,const array<int,3>&r)const{int t[5]={0,0,0,0,0};int aa=a;for(int i=0;i<3;++i){int bb=b;for(int j=0;j<3;++j){t[i+j]=EA(t[i+j],EM(aa%Q,bb%Q));bb/=Q;}aa/=Q;}for(int i=4;i>=3;--i)for(int j=0;j<3;++j)t[i-3+j]=EA(t[i-3+j],EM(t[i],r[j]));return t[0]+Q*t[1]+Q*Q*t[2];}
 int KP(int a,int n,const array<int,3>&r)const{int s=1;for(;n;n>>=1,a=KM(a,a,r))if(n&1)s=KM(s,a,r);return s;}
 int KP(int a,int n)const{return KP(a,n,kr);}
 int KM(int a,int b)const{return KM(a,b,kr);}
 int mulE(int a,int b)const{return EM(a%Q,b)+Q*EM(a/Q%Q,b)+Q*Q*EM(a/Q/Q,b);}
 int proj(int a)const{if(!a)return 0;int x=a;while(x%q==0)x/=q;return mulE(a,fi[x%q]);}
 int projE(int a)const{if(!a)return 0;int x=a;while(x%q==0)x/=q;return EM(a,fi[x%q]);}
 array<int,3> cubic(int th)const{int u=KP(th,Q),v=KP(u,Q);int s2=KA(th,KA(u,v)),s1=KN(KA(KM(th,u),KA(KM(th,v),KM(u,v)))),s0=KM(KM(th,u),v);assert(s2<Q&&s1<Q&&s0<Q);return {s0,s1,s2};}
};
struct Graph{int a,b,c;vector<int> f;};
struct Product{uint16_t a0,a1,d;};
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):3;Fld F(q);int Q=F.Q,K=F.K;int p=(q==4?2:q);vector<int> H,X,ix(Q,-1);for(int x=0;x<Q;++x){if(!F.trace(x))H.push_back(x);if(x&&F.projE(x)==x){ix[x]=X.size();X.push_back(x);}}assert((int)H.size()==q*q&&(int)X.size()==q*q+q+1);
 vector<int> rep(q,-1);for(int x=1;x<Q;++x){int n=F.norm(x);assert(n>0&&n<q);if(rep[n]<0)rep[n]=x;}
 vector<int> xsQ(Q),xsQ2(Q);for(int x=0;x<Q;++x){xsQ[x]=F.EP(x,q);xsQ2[x]=F.EP(x,q*q);}
 vector<Graph> G;for(int a=0;a<Q;++a)for(int b=0;b<Q;++b)for(int c=0;c<Q;++c){if(F.norm(b)==F.norm(c))continue;if(b?b!=rep[F.norm(b)]:c!=rep[F.norm(c)])continue;Graph g{a,b,c,vector<int>(Q)};for(int x=0;x<Q;++x)g.f[x]=F.EA(F.EM(a,x),F.EA(F.EM(b,xsQ[x]),F.EM(c,xsQ2[x])));bool ok=true;for(int x:X)if(F.EM(g.f[x],F.ei[x])<q){ok=false;break;}if(ok)G.push_back(move(g));}
 long long expected=1LL*q*q*(q-2)*(q-2)*(q-1)*(q+1)*(q+1)/3; // division by 3 not always individually integral before product? expression is integral here.
 assert((long long)G.size()*3==1LL*q*q*(q-2)*(q-2)*(q-1)*(q+1)*(q+1));cerr<<"graphs="<<G.size()<<"\n";
 vector<int> theta;vector<char> covered(K);for(int th=Q;th<K;++th)if(!covered[th]){theta.push_back(th);int z=th;do{ // all F-Mobius transformations and simultaneous p-Frobenius
   for(int a=1;a<q;++a)for(int b=0;b<q;++b)covered[F.KA(F.mulE(z,a),b)]=1;
   for(int d=0;d<q;++d){int inv=F.KP(F.KA(z,d),K-2);for(int a=0;a<q;++a)for(int b=1;b<q;++b)covered[F.KA(a,F.mulE(inv,b))]=1;}
   z=F.KP(z,p);
 }while(z!=th);}for(int th=Q;th<K;++th)assert(covered[th]);cerr<<"theta orbits="<<theta.size()<<"\n";
 int begin=argc>2?atoi(argv[2]):0,end=argc>3?min((int)theta.size(),begin+atoi(argv[3])):theta.size();
 vector<int> A;for(int h:H)for(int k:H)if((h||k)&&F.proj(h+Q*k)==h+Q*k)A.push_back(h+Q*k);assert((int)A.size()==q*q*q+q*q+q+1);
 vector<int> normD(Q),scaleD(Q),dIndex(Q);for(int d=1;d<Q;++d){normD[d]=F.projE(d);scaleD[d]=F.EM(normD[d],F.ei[d]);assert(scaleD[d]<q);dIndex[d]=ix[normD[d]];}
 int N=Q*X.size();vector<int> mark(N,0);int stamp=0;long long tests=0,uncovered=0,marks=0,coveredR=0;
 for(int it=begin;it<end;++it){int th=theta[it];auto c=F.cubic(th);vector<int> ratios;vector<char> rr(K);for(int a:A){int inv=F.KP(a,K-2,c);for(int b:A){int r=F.KM(b,inv,c);if(r<Q)continue;r=F.KS(r,r%q);r=F.proj(r);if(!rr[r]){rr[r]=1;ratios.push_back(r);}}}coveredR+=ratios.size();
  // Deterministic cache; each ratio orbit accounts for r -> s*r+t.
  vector<vector<Product>> cache(X.size()*Q);for(int j=0;j<(int)X.size();++j)for(int z=0;z<Q;++z){auto&v=cache[j*Q+z];for(int r:ratios){int pr=F.KM(r,z+Q*X[j],c);int d=pr/(Q*Q);if(d){int sc=scaleD[d];v.push_back({(uint16_t)F.EM(pr%Q,sc),(uint16_t)F.EM(pr/Q%Q,sc),(uint16_t)dIndex[d]});}}}
  for(auto &g:G){++stamp;++tests;int left=N;for(int j=0;j<(int)X.size()&&left;++j){auto&v=cache[j*Q+g.f[X[j]]];for(auto pr:v){++marks;int k=F.ES(pr.a0,g.f[pr.a1]);int pos=pr.d*Q+k;if(mark[pos]!=stamp){mark[pos]=stamp;if(!--left)break;}}}if(left){uncovered+=left;for(int pos=0;pos<N;++pos)if(mark[pos]!=stamp)cout<<"WITNESS theta="<<th<<" cubic="<<c[0]<<","<<c[1]<<","<<c[2]<<" graph="<<g.a<<","<<g.b<<","<<g.c<<" extension="<<pos%Q<<","<<X[pos/Q]<<"\n";}}
  if((it-begin)%10==0||it+1==end)cerr<<"it="<<it+1<<" tests="<<tests<<" uncovered="<<uncovered<<" marks="<<marks<<"\n";
 }
 cout<<"q="<<q<<" range="<<begin<<","<<end<<" theta="<<theta.size()<<" graph="<<G.size()<<" tests="<<tests<<" extension_pairs="<<tests*N<<" uncovered="<<uncovered<<" marks="<<marks<<" ratio_orbits_sum="<<coveredR<<"\n";
}
