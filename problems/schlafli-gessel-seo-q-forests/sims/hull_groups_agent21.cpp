#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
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
int E,W;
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
void gen_rec(int H,int k,const vector<Col>& cols,int i,int left,int tot,vector<Col>& curr,vector<Sel>& out){
 if(!left){if(tot||curr.front().a!=0)return;VI a,p;bool chain=true;int last=-1;for(auto c:curr){a.push_back(c.a);p.push_back(c.a+c.l);if(p.back()<last)chain=false;last=p.back();}sort(p.begin(),p.end());if(p.back()!=H)return;for(int j=0;j<k-1;j++)if(p[j]<=a[j+1])return;out.push_back({curr,a,p,chain});return;}
 for(int j=i;j<=(int)cols.size()-left;j++){auto c=cols[j];if(c.l+left-1>tot)continue;if(curr.empty()&&c.a!=0)break;curr.push_back(c);gen_rec(H,k,cols,j+1,left-1,tot-c.l,curr,out);curr.pop_back();}
}
vector<Sel> selections(int H,int k,int e){vector<Col> cols,c;vector<Sel> out;for(int a=0;a<H;a++)for(int l=1;l<=H-a;l++)cols.push_back({a,l});gen_rec(H,k,cols,0,k,k+e,c,out);return out;}
bool feasible(const VI&U,const Sel&S){for(int i=0;i<(int)U.size();i++)if(U[i]<S.a[i]||U[i]>S.p[i])return false;return true;}
bool no_core(const VI&u,const VI&v){for(int i=0;i<(int)u.size();i++)for(int j=0;j<(int)v.size();j++)if(i!=j && u[i]==v[j])return false;return true;}
void mulG(BPoly& x,int h){if(h==0)return;int n=x.size();x.push_back(0);for(int i=n;i>=1;i--)x[i]+=shift(x[i-1],h)-x[i-1];}
void addscaled(BPoly& x,const BPoly& y,const Z&z){if(x.size()<y.size())x.resize(y.size());for(int j=0;j<(int)y.size();j++)if(y[j]!=0)x[j]+=y[j]*z;}
// After removing the common B^L and G factors, evaluate a local group at q=2^W.
BPoly eval(const vector<Sel>&ss,const vector<pair<int,Z>>& terms,const VI&u,const VI&v,int n){
 int k=u.size(); VI m(k),M(k);for(int i=0;i<k;i++){m[i]=min(u[i],v[i]);M[i]=max(u[i],v[i]);}
 BPoly ans(1);for(auto& [idx,dd]:terms){auto&S=ss[idx];bool valid=true;for(auto c:S.c)if(c.l>n+c.a)valid=false;if(!valid||dd==0)continue;
  int exp=0;Z z=dd;
  for(int i=0;i<k;i++){
   exp+=c2(n+S.p[i])-c2(n+M[i]);
   z*=gb[n+S.c[i].a][S.c[i].l];
   for(int h=n+S.a[i]+1;h<=n+m[i];h++)z=shift(z,h)-z;
  }
  z=shift(z,exp);
  BPoly g(1,Z(1));for(int i=0;i<k;i++)for(int h=S.c[i].l;h<min(n+m[i],E+1);h++)mulG(g,h);
  addscaled(ans,g,z);
 }
 return ans;
}
// Unpack exact q polynomial with balanced radix. Taylor coefficients at q=1 are
// then peeled by synthetic division by q-1. Removing a common q monomial
// is merely a sufficient shortcut; the complete check retains original powers.
vector<Z> unpack(Z z){vector<Z>a;Z radix=Qpow(1),half=radix/2,d;
 while(z!=0){mpz_fdiv_r_2exp(d.get_mpz_t(),z.get_mpz_t(),W);if(d>=half)d-=radix;a.push_back(d);z-=d;mpz_tdiv_q_2exp(z.get_mpz_t(),z.get_mpz_t(),W);}
 return a;
}
bool qpositive(const vector<Z>&a){return all_of(a.begin(),a.end(),[](auto&x){return x>=0;});}
bool taylor(vector<Z> a,int &bad){int d=0;while(!qpositive(a)){
  Z sum=0;for(auto&x:a)sum+=x;if(sum<0){bad=d;return false;}
  // Synthetic division of f(q)-f(1) by q-1: suffix sums.
  for(int j=(int)a.size()-2;j>=0;j--)a[j]+=a[j+1];
  a.erase(a.begin());d++;
 }
 return true;
}
bool positive(const Z&z,int &bad){if(z<0){bad=-1;return false;}auto a=unpack(z);if(qpositive(a))return true;int cut=0;while(cut<(int)a.size()&&a[cut]==0)cut++;if(cut>0){vector<Z>b(a.begin()+cut,a.end());if(taylor(move(b),bad))return true;}return taylor(move(a),bad);}
void printvec(const VI&u){cout<<"(";for(int i=0;i<(int)u.size();i++)cout<<(i?",":"")<<u[i];cout<<")";}
int main(int argc,char**argv){E=argc>1?atoi(argv[1]):4;bool nocore=argc<=2||string(argv[2])!="all";int Kmax=E+2,Lmax=Kmax+E,Dmax=2*Lmax,Nmax=E+1+Dmax+E+1;
 // Product of norm bounds: #selections<=2^{(E+1)(E+2)/2},
 // (Kmax!)^2 2^{2Lmax} for two determinants, 2^{Lmax} for cut factors,
 // 2^{Kmax*Nmax} for Gaussian factors, 3^{Kmax(E+1)} for G, 2^Dmax transforms.
 Z fac;mpz_fac_ui(fac.get_mpz_t(),Kmax);Z p3;mpz_ui_pow_ui(p3.get_mpz_t(),3,Kmax*(E+1));Z bound=fac*fac*p3;bound<<=((E+1)*(E+2)/2+3*Lmax+Kmax*Nmax+Dmax);
 W=((mpz_sizeinbase(bound.get_mpz_t(),2)+2+63)/64)*64;
 cout<<"e="<<E<<" nocore="<<nocore<<" W="<<W<<" Nmax="<<Nmax<<endl;
 gb.resize(Nmax+1);for(int n=0;n<=Nmax;n++){gb[n].resize(min(n,E+1)+1);gb[n][0]=1;for(int l=1;l<(int)gb[n].size();l++){gb[n][l]=gb[n-1][l-1];if(l<n)gb[n][l]+=shift(gb[n-1][l],l);}}
 long long checked=0,groups=0,fail=0,selcount=0;
 for(int H=1;H<=E+1;H++)for(int k=1;k<=H+1;k++){
  if(argc>3&&H!=atoi(argv[3]))continue; if(argc>4&&k!=atoi(argv[4]))continue;
  auto ss=selections(H,k,E);if(ss.empty())continue;selcount+=ss.size();vector<VI> rows;VI tmp;combinations(H,k,0,tmp,rows);vector<vector<Z>> ds(ss.size(),vector<Z>(rows.size()));for(int j=0;j<(int)ss.size();j++)for(int i=0;i<(int)rows.size();i++)if(feasible(rows[i],ss[j]))ds[j][i]=minor(rows[i],ss[j]);
  long long g0=groups, c0=checked;int L=k+E;
  for(int i=0;i<(int)rows.size();i++)for(int j=i;j<(int)rows.size();j++){
   auto&u=rows[i];auto&v=rows[j];if(nocore&&!no_core(u,v))continue;
   vector<pair<int,Z>> terms;bool nonchain=false;for(int t=0;t<(int)ss.size();t++)if(ds[t][i]!=0&&ds[t][j]!=0){terms.emplace_back(t,ds[t][i]*ds[t][j]);if(!ss[t].chain)nonchain=true;}if(!nonchain)continue;groups++;
   int delta=0;for(int t=0;t<k;t++)delta+=abs(u[t]-v[t]);int D=2*L-delta;
   bool ok=true;auto check=[&](const BPoly&p,int n,int level){for(int b=0;b<(int)p.size();b++){checked++;int bad;if(!positive(p[b],bad)){cout<<"FAIL H="<<H<<" k="<<k<<" u=";printvec(u);cout<<" v=";printvec(v);cout<<" n="<<n<<" level="<<level<<" b="<<b<<" r="<<bad<<" terms="<<terms.size()<<endl;return false;}}return true;};
   for(int n=0;n<E+1 && ok;n++)ok=check(eval(ss,terms,u,v,n),n,0);
   vector<BPoly> vals;for(int n=E+1;n<=E+1+D;n++)vals.push_back(eval(ss,terms,u,v,n));
   for(int lev=0;lev<=D&&ok;lev++){
    ok=check(vals[0],E+1,lev);if(lev==D)break;
    for(int t=0;t<D-lev;t++){
     BPoly p=vals[t+1];if(p.size()<vals[t].size())p.resize(vals[t].size());for(int b=0;b<(int)vals[t].size();b++)p[b]-=shift(vals[t][b],lev);vals[t]=move(p);
    }
   }
   if(!ok){fail++;if(fail>=20)return 2;}
  }
  cout<<"H="<<H<<" k="<<k<<" selections="<<ss.size()<<" groups="<<groups-g0<<" tests="<<checked-c0<<" cumulative failures="<<fail<<endl;
 }
 cout<<"TOTAL e="<<E<<" selections="<<selcount<<" groups="<<groups<<" coefficients="<<checked<<" failures="<<fail<<endl;
 return fail?1:0;
}
