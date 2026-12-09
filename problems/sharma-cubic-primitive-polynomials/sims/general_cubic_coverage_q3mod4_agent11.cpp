// Agent11: q=3 mod 4 coverage, adapted from general_cubic_coverage.cpp, blob a44da29d3184a81bd6623626008aff176d515545.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <numeric>
#include <string>
#include <limits>
using namespace std;using u64=uint64_t;
vector<u64> factors(u64 n){vector<u64>a;for(u64 d=2;d*d<=n;d+=(d==2?1:2))if(n%d==0){a.push_back(d);while(n%d==0)n/=d;}if(n>1)a.push_back(n);return a;}
int modint(long long x,int m){if(m==1)return 0;int a=x%m;return a<0?a+m:a;}
int inv(int a,int n){if(n==1)return 0;long long t=0,u=1;int r=n,s=a%n;while(s){int d=r/s;int x=r-d*s;r=s;s=x;long long z=t-d*u;t=u;u=z;}assert(r==1);return modint(t,n);}
struct Field{
 int p,e,q,B,h0;vector<int> md,lg,ex;
 Field(int p_,int q_):p(p_),e(0),q(q_),B(q-1){int t=q;while(t%p==0){t/=p;e++;}assert(t==1&&e>0&&e<=32);auto fs=factors(B);if(e>1){bool found=false;for(int c=1;c<q;c++){if(c%p==0)continue;md=digits(c);if(rawpow(p,B)!=1)continue;bool good=true;for(u64 l:fs)if(rawpow(p,B/l)==1){good=false;break;}if(good){found=true;break;}}assert(found);h0=p;}else{h0=0;for(int c=1;c<q;c++){bool good=true;for(u64 l:fs)if(rawpow(c,B/l)==1){good=false;break;}if(good){h0=c;break;}}assert(h0);}
 lg.assign(q,-1);ex.resize(2*B);int a=1;for(int i=0;i<B;i++){assert(lg[a]<0);lg[a]=i;ex[i]=ex[i+B]=a;a=rawmul(a,h0);}assert(a==1);}
 vector<int> digits(int a)const{vector<int>v(e);for(int i=0;i<e;i++){v[i]=a%p;a/=p;}return v;}
 int add(int a,int b)const{if(e==1){int s=a+b;return s>=p?s-p:s;}if(p==2)return a^b;if(e==2){int a0=a%p+b%p,a1=a/p+b/p;return (a0>=p?a0-p:a0)+(a1>=p?a1-p:a1)*p;}int v=0,t=1;for(int i=0;i<e;i++){v+=((a%p+b%p)%p)*t;t*=p;a/=p;b/=p;}return v;}
 int neg(int a)const{if(e==1)return a?p-a:0;if(p==2)return a;int v=0,t=1;for(int i=0;i<e;i++){int b=a%p;v+=(b?p-b:0)*t;a/=p;t*=p;}return v;}
 int sub(int a,int b)const{return add(a,neg(b));}
 int rawmul(int a,int b)const{if(e==1)return (u64)a*b%p;int A[32]={},B[32]={};long long c[64]={};for(int i=0;i<e;i++){A[i]=a%p;a/=p;B[i]=b%p;b/=p;}for(int i=0;i<e;i++)for(int j=0;j<e;j++)c[i+j]+=(long long)A[i]*B[j];for(int j=2*e-2;j>=e;j--){long long z=(c[j]%p+p)%p;for(int i=0;i<e;i++)c[j-e+i]-=z*md[i];}int v=0;for(int i=e-1;i>=0;i--)v=v*p+(c[i]%p+p)%p;return v;}
 int rawpow(int a,u64 k)const{int b=1;while(k){if(k&1)b=rawmul(a,b);k>>=1;if(k)a=rawmul(a,a);}return b;}
 int mul(int a,int b)const{return a&&b?ex[lg[a]+lg[b]]:0;}
 int power(int a,u64 k)const{if(!k)return 1;if(!a)return 0;return ex[(u64)lg[a]*(k%B)%B];}
 int ratio(int b,int a)const{assert(a);if(!b)return 0;int i=lg[b]-2*lg[a];if(i<0)i+=2*B;if(i>=B)i-=B;return ex[i];}
};
using V=array<int,3>;
struct Cubic{
 const Field&F;int a,b,c;Cubic(const Field&f,int aa,int bb,int cc):F(f),a(aa),b(bb),c(cc){}
 V mul(V x,V y)const{array<int,5> z{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)z[i+j]=F.add(z[i+j],F.mul(x[i],y[j]));for(int j=4;j>=3;j--){int r=F.neg(z[j]);z[j-1]=F.add(z[j-1],F.mul(r,a));z[j-2]=F.add(z[j-2],F.mul(r,b));z[j-3]=F.add(z[j-3],F.mul(r,c));}return {z[0],z[1],z[2]};}
 V pow(V a,u64 k)const{V b{1,0,0};while(k){if(k&1)b=mul(a,b);k>>=1;if(k)a=mul(a,a);}return b;}
};
Cubic primitive_cubic(const Field&F){u64 q=F.q,M=q*q*q-1;auto fs=factors(q-1), fQ=factors(q*q+q+1);fs.insert(fs.end(),fQ.begin(),fQ.end());sort(fs.begin(),fs.end());fs.erase(unique(fs.begin(),fs.end()),fs.end());u64 rem=M;for(u64 l:fs)while(rem%l==0)rem/=l;assert(rem==1);
 for(int a=0;a<min(F.q,4);a++)for(int b=0;b<min(F.q,4);b++){
  // Avoid the structurally impossible a=b=0 case and prefer familiar small coefficients.
  int aa=(a+1)%min(F.q,4),bb=(b+1)%min(F.q,4);if(!aa&&!bb)continue;
  for(int c=1;c<F.q;c++){
   if(gcd(F.lg[F.neg(c)],F.B)!=1)continue;
   Cubic G(F,aa,bb,c);const V X{0,1,0},ONE{1,0,0};if(G.pow(X,M)!=ONE)continue;bool ok=true;for(u64 l:fs)if(G.pow(X,M/l)==ONE){ok=false;break;}if(ok)return G;
  }
 }
 cerr<<"No small-coefficient primitive cubic q="<<q<<"\n";abort();}
// Exact set-cover test: there is a bad CRT shift iff choosing at most one
// residue group for each prime can cover all sample indices.
struct CRTCheck{
 vector<int> ps;int R=1;vector<vector<u64>> byres;vector<u64> good;int count=0;
 CRTCheck(vector<int> p):ps(move(p)){for(int l:ps){R*=l;byres.emplace_back(l);}assert(ps.size()<=8);if(R<=64){good.resize(R);for(int e=0;e<R;e++)for(int s=0;s<R;s++)if(gcd((e+s)%R,R)==1)good[e]|=1ull<<s;}}
 u64 all()const{return R==64?~0ull:((1ull<<R)-1);}
 bool bad(u64 rem,unsigned mask,const u64 groups[8][64])const{if(!rem)return true;if(!mask)return false;int i=__builtin_ctzll(rem);if(!(mask&(mask-1)))return (rem&~groups[__builtin_ctz(mask)][i])==0;for(unsigned m=mask;m;m&=m-1){int j=__builtin_ctz(m);if(bad(rem&~groups[j][i],mask^(1u<<j),groups))return true;}return false;}
 bool complete(const vector<int>&es){if(es.empty())return false;if(R<=64){u64 u=0;for(int e:es)u|=good[e];return u==all();}if(es.size()>64){for(int s=0;s<R;s++){bool found=false;for(int e:es)if(gcd(e+s,R)==1){found=true;break;}if(!found)return false;}return true;}
  u64 g[8][64];int n=es.size();for(int j=0;j<(int)ps.size();j++){int l=ps[j];auto &r=byres[j];for(int i=0;i<n;i++)r[es[i]%l]|=1ull<<i;for(int i=0;i<n;i++)g[j][i]=r[es[i]%l];for(int i=0;i<n;i++)r[es[i]%l]=0;}
  return !bad(n==64?~0ull:(1ull<<n)-1,(1u<<ps.size())-1,g);
 }
};
struct Slot{vector<int> es;u64 mask=0;bool done=false;};
struct Result{int p,q,missing;u64 scanned;bool exhaustive;};
Result run(int q,int p,u64 multiplier){assert(q%4==3);Field F(p,q);u64 Q=(u64)q*q+q+1,M=Q*F.B;Cubic G=primitive_cubic(F);V hv=G.pow({0,1,0},Q);assert(hv[0]&&hv[1]==0&&hv[2]==0);int h=hv[0],hInv=inv(F.lg[h],F.B);vector<int> logh(q,-1);for(int i=1;i<q;i++)logh[i]=(u64)F.lg[i]*hInv%F.B;
 vector<int> ps;for(u64 l:factors(F.B))if(Q%l)ps.push_back(l);CRTCheck full(ps);vector<int> ops;for(int l:ps)if(l!=2)ops.push_back(l);CRTCheck odd(ops);int R=full.R,Qinv=inv(Q%R,R),Rodd=odd.R;
 int zc=2;vector<Slot> slots(q+zc);int remaining=q+zc;int one=1,three=3%p;int impossible=-1;if(p!=3&&q%3==2)impossible=F.power(three,q-2);if(impossible>=0){slots[impossible].done=true;remaining--;}
 // -1 is nonsquare, so -b square requires b nonsquare.
 if(p==3){slots[q].done=true;remaining--;}
 // For a=0, the two scalings with the same b differ by B/2 (odd).
 // Select the sign to satisfy 2-freeness, so only odd CRT primes remain.
 auto which=[&](int i)->CRTCheck&{return (i>=q || (p==3&&(i==0||i==1)))?odd:full;};
 auto insert=[&](int i,int e){auto &s=slots[i];if(s.done)return;auto &C=which(i);e%=C.R;if(C.R<=64){s.mask|=C.good[e];if(s.mask==C.all()){s.done=true;remaining--;return;}}else{if(find(s.es.begin(),s.es.end(),e)!=s.es.end())return;int n=s.es.size()+1;s.es.push_back(e);if(n==4||n==8||n==12||n==16||n==24||n==32||n==48||n==64||n>64){if(C.complete(s.es)){s.done=true;remaining--;vector<int>().swap(s.es);}}return;}if(find(s.es.begin(),s.es.end(),e)==s.es.end())s.es.push_back(e);};
 // Precompute multiplication by -a,-b,-c and evaluate the first two
 // characteristic coefficients from trace/subtrace identities.
 int A=G.a,B=G.b,C=G.c,T1=F.neg(A),T2=F.sub(F.mul(A,A),F.mul(2%p,B));
 int S22=F.sub(F.mul(B,B),F.mul(2%p,F.mul(A,C))),S12=F.add(F.neg(F.mul(A,B)),F.mul(three,C));
 vector<int> ma(q),mb(q),mc(q),tu(q),tv(q),tw(q),su(q),sv(q),sw(q),mix(q);
 for(int x=0;x<q;x++){ma[x]=F.mul(T1,x);mb[x]=F.mul(F.neg(B),x);mc[x]=F.mul(F.neg(C),x);tu[x]=F.mul(three,x);tv[x]=F.mul(T1,x);tw[x]=F.mul(T2,x);int x2=F.mul(x,x);su[x]=F.mul(three,x2);sv[x]=F.mul(B,x2);sw[x]=F.mul(S22,x2);mix[x]=F.mul(S12,x);}
 auto qs=factors(Q);u64 limit=min(Q-1,multiplier*(u64)q);V v{1,0,0};u64 j=0;
 for(j=1;j<=limit&&remaining;j++){
  int x=v[0],y=v[1],z=v[2];v={mc[z],F.add(x,mb[z]),F.add(y,ma[z])};
  bool good=true;for(u64 l:qs)if(j%l==0){good=false;break;}if(!good)continue;
  x=v[0];y=v[1];z=v[2];int t=F.add(tv[y],tw[z]);int a=F.neg(F.add(tu[x],t));int b;
  if(F.e==1){ // prime-field hot loop; all intermediates nonnegative < 2^64
   u64 tmp=(u64)su[x]+sv[y]+sw[z]+(u64)mix[y]*z+(u64)(2%p)*x*t;b=tmp%p;
  }else b=F.add(F.add(F.add(su[x],sv[y]),sw[z]),F.add(F.mul(mix[y],z),F.mul(F.mul(2%p,x),t)));
  int e=(u64)(j%R)*Qinv%R;
  if(a){int k=F.ratio(b,a);if(slots[k].done)continue;e=modint((long long)e-logh[a],R);if(p==3&&(k==0||k==1))assert(e%2==0);insert(k,e);}
  else if(b){int k=logh[b]%2;if(slots[q+k].done)continue;int s0=modint((k-logh[b])/2,F.B/2);insert(q+k,(e+s0)%R);}
 }
 bool exhaustive=j>Q-1;
 // Check every residual class exactly; some may have become covered at a
 // sample count between scheduled CRT checks.
 for(int i=0;i<q+zc;i++){auto&s=slots[i];if(s.done)continue;auto&Ck=which(i);if(Ck.complete(s.es)){s.done=true;remaining--;}}
 cout<<q<<" "<<p<<" scanned="<<j-1<<" missing="<<remaining<<" exhaustive="<<exhaustive<<" cubic="<<A<<","<<B<<","<<C<<" h="<<h<<" R="<<R<<"\n";
 if(remaining&&exhaustive){for(int i=0;i<q+zc;i++){auto&s=slots[i];if(s.done)continue;auto&Ck=which(i);cout<<"  class "<<i<<" modulus "<<Ck.R<<" missing:";for(int shift=0;shift<Ck.R;shift++){bool ok=false;for(int e:s.es)if(gcd(e+shift,Ck.R)==1){ok=true;break;}if(!ok)cout<<" "<<shift;}cout<<"\n";}}
 return {p,q,remaining,j-1,exhaustive};
}
int main(int argc,char**argv){u64 mult=argc>1?stoull(argv[1]):200;int q,p;int fields=0,miss=0,unc=0;u64 scans=0;while(cin>>q>>p){auto r=run(q,p,mult);fields++;miss+=r.missing;unc+=r.missing&&!r.exhaustive;scans+=r.scanned;}cerr<<"fields "<<fields<<" missing-classes "<<miss<<" unresolved-fields "<<unc<<" scans "<<scans<<"\n";return unc!=0;}
