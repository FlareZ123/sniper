#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <climits>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Z=mpz_class;
using VI=vector<int>;
using BPoly=vector<Z>;
struct Col{int a,l;};
struct Sel{vector<Col> c;VI a,p;bool chain;};
int E,W,LEFTMAX=0,CMAX=1,HMAX=0,DMAX=1000;bool REPAIR=false,CONSTANT=false;
vector<vector<Z>> gb;
Z Qpow(int k){assert(k>=0);return Z(1)<<(W*k);}
Z shift(const Z &x,int k){assert(k>=0);return x<<(W*k);}
Z chooseint(int n,int k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
int c2(int x){return x*(x-1)/2;}
Z det(vector<vector<Z>> A){int k=A.size();if(!k)return 1;Z last=1;int s=1;
 for(int j=0;j<k-1;j++){
  if(A[j][j]==0){int i=j+1;while(i<k && A[i][j]==0)i++;if(i==k)return 0;swap(A[i],A[j]);s=-s;}
  Z p=A[j][j];
  for(int i=j+1;i<k;i++){for(int h=j+1;h<k;h++){Z z=p*A[i][h]-A[i][j]*A[j][h];assert(mpz_divisible_p(z.get_mpz_t(),last.get_mpz_t()));mpz_divexact(A[i][h].get_mpz_t(),z.get_mpz_t(),last.get_mpz_t());}A[i][j]=0;}
  last=p;
 }
 return s*A[k-1][k-1];
}
Z minor(const VI& U,const Sel&S){int k=U.size();vector<vector<Z>> A(k,vector<Z>(k));for(int i=0;i<k;i++)for(int j=0;j<k;j++){int d=U[i]-S.c[j].a,l=S.c[j].l;if(d>=0&&d<=l)A[i][j]=shift(gb[l][d],c2(d));}return det(move(A));}
void combinations(int H,int k,int a,VI& curr,vector<VI>&out){if(k==0){out.push_back(curr);return;}for(int x=a;x<=H-k+1;x++){curr.push_back(x);combinations(H,k-1,x+1,curr,out);curr.pop_back();}}

void gen_rec(int H,int k,const vector<Col>& cols,int i,int left,int tot,int z,vector<Col>& curr,vector<Sel>& out){
 if(!left){
  if(tot)return;int lo=H,hi=-1;VI a,p;bool chain=true;int last=-1;bool connected=true;
  for(auto c:curr){a.push_back(c.a);p.push_back(c.a+c.l);if(p.back()<last)chain=false;last=p.back();if(c.l){if(hi>=0&&hi<c.a)connected=false;lo=min(lo,c.a);hi=max(hi,c.a+c.l);}}
  if(!connected||(!REPAIR?hi!=H:(hi!=H&&hi!=H-1))||lo>LEFTMAX||z>CMAX||lo>=hi||(REPAIR&&H==7&&hi==H&&lo<1))return;
  for(auto c:curr)if(c.l==0&&(c.a<=lo||c.a>=hi))return;
  sort(p.begin(),p.end());out.push_back({curr,a,p,chain});return;
 }
 for(int j=i;j<=(int)cols.size()-left;j++){auto c=cols[j];int nz=z+(c.l==0);if(nz>CMAX||c.l+max(0,left-1-(CMAX-nz))>tot)continue;
 curr.push_back(c);gen_rec(H,k,cols,j+1,left-1,tot-c.l,nz,curr,out);curr.pop_back();}
}
vector<Sel> selections(int H,int k,int e){vector<Col> cols,c;vector<Sel> out;for(int a=0;a<H;a++)for(int l=(a==0?1:0);l<=H-a;l++)cols.push_back({a,l});gen_rec(H,k,cols,0,k,k+e,0,c,out);return out;}
int core_count(const VI&u,const VI&v){int c=0;for(int i=0;i<(int)u.size();i++)for(int j=0;j<(int)v.size();j++)if(i!=j&&u[i]==v[j])c++;return c;}
bool is_core(const VI&u,const VI&v,int h){auto i=lower_bound(u.begin(),u.end(),h),j=lower_bound(v.begin(),v.end(),h);return i!=u.end()&&j!=v.end()&&*i==h&&*j==h&&i-u.begin()!=j-v.begin();}
bool allowed_zero(const VI&u,const VI&v,const Sel&S){int hi=-1;for(auto c:S.c){if(!c.l){if(!is_core(u,v,c.a))return false;}else{if(hi==c.a&&!is_core(u,v,c.a))return false;hi=max(hi,c.a+c.l);}}return true;}
bool feasible(const VI&U,const Sel&S){for(int i=0;i<(int)U.size();i++)if(U[i]<S.a[i]||U[i]>S.p[i])return false;return true;}
bool no_core(const VI&u,const VI&v){for(int i=0;i<(int)u.size();i++)for(int j=0;j<(int)v.size();j++)if(i!=j && u[i]==v[j])return false;return true;}
void mulG(BPoly& x,int h){if(h==0)return;int n=x.size();x.push_back(0);for(int i=n;i>=1;i--)x[i]+=shift(x[i-1],h)-x[i-1];}
void addscaled(BPoly& x,const BPoly& y,const Z&z){if(x.size()<y.size())x.resize(y.size());for(int j=0;j<(int)y.size();j++)if(y[j]!=0)x[j]+=y[j]*z;}
// After removing the common B^L and G factors, evaluate a local group at q=2^W.
struct Factor {VI a,l;int C,Q,D;};
Factor common(const vector<Sel>&ss,const vector<pair<int,Z>>& terms,const VI&u,const VI&v,int L){
 int k=u.size();Factor f{VI(k),VI(k),INT_MAX,INT_MAX,0};int delta=0;
 for(int i=0;i<k;i++)delta+=abs(u[i]-v[i]);
 for(auto&[idx,dd]:terms){const auto&S=ss[idx];int c=0,q=0;for(int i=0;i<k;i++){f.a[i]=max(f.a[i],S.a[i]);f.l[i]=max(f.l[i],S.c[i].l);int M=max(u[i],v[i]);c+=S.p[i]-M;q+=c2(S.p[i])-c2(M);}f.C=min(f.C,c);f.Q=min(f.Q,q);}
 f.D=2*L-delta-f.C;for(int i=0;i<k;i++)f.D-=min(u[i],v[i])-f.a[i];assert(f.D>=0);return f;
}
BPoly eval(const vector<Sel>&ss,const vector<pair<int,Z>>& terms,const VI&u,const VI&v,int n,const Factor&f){
 int k=u.size(); VI m(k),M(k);for(int i=0;i<k;i++){m[i]=min(u[i],v[i]);M[i]=max(u[i],v[i]);}
 BPoly ans(1);for(auto& [idx,dd]:terms){auto&S=ss[idx];bool valid=true;for(auto c:S.c)if(c.l>n+c.a)valid=false;if(!valid||dd==0)continue;
  int exp=-n*f.C-f.Q;Z z=dd;
  for(int i=0;i<k;i++){
   exp+=c2(n+S.p[i])-c2(n+M[i]);
   z*=gb[n+S.c[i].a][S.c[i].l];
   for(int h=n+S.a[i]+1;h<=n+f.a[i];h++)z=shift(z,h)-z;
  }
  z=shift(z,exp);
  BPoly g(1,Z(1));if(!CONSTANT)for(int i=0;i<k;i++)for(int h=S.c[i].l;h<min(n+m[i],f.l[i]);h++)mulG(g,h);
  addscaled(ans,g,z);
 }
 return ans;
}

// Work in the Gaussian binomial basis C(t,j) with X=q^t, n=N+t.
// X*C(t,j)=q^j C(t,j)+q^j(q^(j+1)-1) C(t,j+1).
// Consequently multiplication by q^a X-1 is only radix shifts.
void mulX(vector<Z>& x,int a,bool minus){
 int d=x.size();x.push_back(0);
 for(int j=d;j>=1;j--){Z v=shift(x[j-1],a+j-1);Z nv=shift(v,j)-v;if(j<d){nv+=shift(x[j],a+j);if(minus)nv-=x[j];}x[j]=move(nv);}
 Z nv=shift(x[0],a);if(minus)nv-=x[0];x[0]=move(nv);
}
vector<Z> baseBasis(const Sel&S,int N){
 vector<Z> x(1,Z(1));Z denom=1;
 for(auto c:S.c){for(int h=0;h<c.l;h++){mulX(x,N+c.a-h,true);denom=shift(denom,h+1)-denom;}}
 for(auto &z:x){if(z!=0){assert(mpz_divisible_p(z.get_mpz_t(),denom.get_mpz_t()));mpz_divexact(z.get_mpz_t(),z.get_mpz_t(),denom.get_mpz_t());}}
 return x;
}
vector<BPoly> direct(const vector<Sel>&ss,const vector<vector<Z>>&bases,const vector<pair<int,Z>>& terms,const VI&u,const VI&v,int N,const Factor&f){
 int k=u.size();VI m(k),M(k);for(int i=0;i<k;i++){m[i]=min(u[i],v[i]);M[i]=max(u[i],v[i]);}
 vector<BPoly> ans(f.D+1,BPoly(1));
 for(auto&[idx,dd]:terms){const auto&S=ss[idx];auto x=bases[idx];int C=-f.C,Q=-f.Q;
  for(int i=0;i<k;i++){
   C+=S.p[i]-M[i];Q+=c2(S.p[i])-c2(M[i]);
   for(int h=S.a[i]+1;h<=f.a[i];h++)mulX(x,N+h,true);
  }
  assert(C>=0&&Q>=0);for(int i=0;i<C;i++)mulX(x,0,false);
  assert((int)x.size()<=f.D+1);
  BPoly g(1,Z(1));if(!CONSTANT)for(int i=0;i<k;i++)for(int h=S.c[i].l;h<f.l[i];h++)mulG(g,h);
  Z w=shift(dd,N*C+Q);for(int j=0;j<(int)x.size();j++)if(x[j]!=0)addscaled(ans[j],g,x[j]*w);
 }
 return ans;
}
// Unpack exact q polynomial with balanced radix. Taylor coefficients at q=1 are
// then peeled by synthetic division by q-1. Removing a common q monomial
// is merely a sufficient shortcut; the complete check retains original powers.
vector<Z> unpack(Z z,int bits=W){
 assert(z>=0&&bits%64==0);if(z==0)return {};
 size_t n=(mpz_sizeinbase(z.get_mpz_t(),2)+63)/64, got=0;
 vector<uint64_t> w(n);mpz_export(w.data(),&got,-1,8,0,0,z.get_mpz_t());w.resize(got);
 int chunk=bits/64;w.resize(((w.size()+chunk-1)/chunk)*chunk,0);
 vector<Z>a;Z radix=Z(1)<<bits,half=radix/2;bool carry=false;
 for(size_t i=0;i<w.size();i+=chunk){Z d;mpz_import(d.get_mpz_t(),chunk,-1,8,0,0,w.data()+i);if(carry)d+=1;carry=d>=half;if(carry)d-=radix;a.push_back(move(d));}
 if(carry)a.push_back(1);while(!a.empty()&&a.back()==0)a.pop_back();return a;
}
bool qpositive(const vector<Z>&a){return all_of(a.begin(),a.end(),[](auto&x){return x>=0;});}
Z evalpoly(vector<Z> a,Z x){if(a.empty())return 0;while(a.size()>1){size_t m=(a.size()+1)/2;for(size_t i=0;i<m;i++){if(2*i+1<a.size())a[i]=a[2*i]+x*a[2*i+1];else if(i!=2*i)a[i]=move(a[2*i]);}a.resize(m);if(m>1)x*=x;}return a[0];}
bool taylor(vector<Z> a,int &bad){int d=0;while(!qpositive(a)){
  Z sum=0;for(auto&x:a)sum+=x;if(sum<0){bad=d;return false;}
  if(d>=48&&sum!=0){Z norm=0;for(auto&x:a)norm+=abs(x);int bits=((mpz_sizeinbase(norm.get_mpz_t(),2)+a.size()+2+63)/64)*64;Z x=(Z(1)<<bits)+1;Z val=evalpoly(move(a),x);if(val<0){bad=-1;return false;}
   auto b=unpack(val,bits);for(size_t i=0;i<b.size();i++)if(b[i]<0){bad=d+i;return false;}return true;
  }
  for(int j=(int)a.size()-2;j>=0;j--)a[j]+=a[j+1];
  a.erase(a.begin());d++;
 }
 return true;
}
bool positive(const Z&z,int &bad){if(z<0){bad=-1;return false;}auto a=unpack(z);if(qpositive(a))return true;int cut=0;while(cut<(int)a.size()&&a[cut]==0)cut++;if(cut>0){vector<Z>b(a.begin()+cut,a.end());if(taylor(move(b),bad))return true;}return taylor(move(a),bad);}
void printvec(const VI&u){cout<<"(";for(int i=0;i<(int)u.size();i++)cout<<(i?",":"")<<u[i];cout<<")";}
int main(int argc,char**argv){E=argc>1?atoi(argv[1]):1;CMAX=argc>2?atoi(argv[2]):1;REPAIR=argc>8&&string(argv[8])=="repair";CONSTANT=argc>8&&string(argv[8])=="constant";HMAX=E+CMAX+1+REPAIR;LEFTMAX=HMAX;DMAX=argc>7?atoi(argv[7]):1000;int Kmax=HMAX+1,Lmax=Kmax+E,Dmax=2*Lmax,Nmax=2*HMAX+Dmax;
 // Product of norm bounds: #selections<=2^{(E+1)(E+2)/2},
 // (Kmax!)^2 2^{2Lmax} for two determinants, 2^{Lmax} for cut factors,
 // 2^{Kmax*Nmax} for Gaussian factors, 3^{Kmax(E+1)} for G, 2^Dmax transforms.
 Z fac;mpz_fac_ui(fac.get_mpz_t(),Kmax);Z p3;mpz_ui_pow_ui(p3.get_mpz_t(),3,Kmax*HMAX);Z bound=fac*fac;if(!CONSTANT)bound*=p3;bound<<=((HMAX+1)*(HMAX+2)/2+3*Lmax+Kmax*Nmax+Dmax);
 W=((mpz_sizeinbase(bound.get_mpz_t(),2)+2+63)/64)*64;
 cout<<"e="<<E<<" CMAX="<<CMAX<<" DMAX="<<DMAX<<" W="<<W<<" Nmax="<<Nmax<<endl;
 gb.resize(Nmax+1);for(int n=0;n<=Nmax;n++){gb[n].resize(min(n,HMAX)+1);gb[n][0]=1;for(int l=1;l<(int)gb[n].size();l++){gb[n][l]=gb[n-1][l-1];if(l<n)gb[n][l]+=shift(gb[n-1][l],l);}}
 long long checked=0,groups=0,fail=0,selcount=0;
 for(int H=1;H<=HMAX;H++)for(int k=1;k<=H+1;k++){
  if(argc>3&&atoi(argv[3])&&H!=atoi(argv[3]))continue; if(argc>4&&atoi(argv[4])&&k!=atoi(argv[4]))continue;
  auto ss=selections(H,k,E);if(ss.empty())continue;selcount+=ss.size();vector<vector<Z>> bases;for(auto&S:ss)bases.push_back(baseBasis(S,HMAX));vector<VI> rows;VI tmp;combinations(H,k,0,tmp,rows);vector<vector<Z>> ds(ss.size(),vector<Z>(rows.size()));for(int j=0;j<(int)ss.size();j++)for(int i=0;i<(int)rows.size();i++)if(feasible(rows[i],ss[j]))ds[j][i]=minor(rows[i],ss[j]);
  long long g0=groups, c0=checked,eligible=0;int L=k+E;int shard=argc>5?atoi(argv[5]):0,stride=argc>6?atoi(argv[6]):1;
  for(int i=0;i<(int)rows.size();i++)for(int j=i;j<(int)rows.size();j++){
   auto&u=rows[i];auto&v=rows[j];int cc=core_count(u,v);if(cc!=CMAX||(!REPAIR&&H>E+cc+1))continue;if(REPAIR){if(H==6){if(u!=VI{0,1,2}||v!=VI{0,2,3})continue;}else if(H==7){if(u!=VI{1,2,3}||v!=VI{1,3,4})continue;}else continue;}int delta=0;for(int a=0;a<k;a++)delta+=abs(u[a]-v[a]);if(delta>DMAX)continue;
   vector<pair<int,Z>> terms;bool nonchain=false;for(int t=0;t<(int)ss.size();t++)if(ds[t][i]!=0&&ds[t][j]!=0&&allowed_zero(u,v,ss[t])){terms.emplace_back(t,ds[t][i]*ds[t][j]);if(!ss[t].chain)nonchain=true;}if(!nonchain)continue;if((eligible++)%stride!=shard)continue;groups++;
   auto f=common(ss,terms,u,v,L);int D=f.D;
   bool ok=true;auto check=[&](const BPoly&p,int n,int level){for(int b=0;b<(int)p.size();b++){checked++;int bad;if(!positive(p[b],bad)){cout<<"FAIL H="<<H<<" k="<<k<<" u=";printvec(u);cout<<" v=";printvec(v);cout<<" n="<<n<<" level="<<level<<" b="<<b<<" r="<<bad<<" terms="<<terms.size()<<endl;return false;}}return true;};
   for(int n=0;n<HMAX && ok;n++)ok=check(eval(ss,terms,u,v,n,f),n,0);
   if(ok){auto vals=direct(ss,bases,terms,u,v,HMAX,f);for(int lev=0;lev<=D&&ok;lev++)ok=check(vals[lev],HMAX,lev);}
   if(!ok){fail++;if(fail>=100)return 2;}if(groups%20==0)cerr<<"progress "<<H<<" "<<k<<" shard "<<shard<<" groups "<<groups<<" tests "<<checked<<endl;
  }
  cout<<"H="<<H<<" k="<<k<<" selections="<<ss.size()<<" groups="<<groups-g0<<" tests="<<checked-c0<<" cumulative failures="<<fail<<endl;
 }
 cout<<"TOTAL e="<<E<<" selections="<<selcount<<" groups="<<groups<<" coefficients="<<checked<<" failures="<<fail<<endl;
 return fail?1:0;
}
