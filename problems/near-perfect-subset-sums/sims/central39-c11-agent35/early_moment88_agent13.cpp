// A13: exact early prime-moment join, on the pinned A35 C44 frontier.
#include "lift88_form.hpp"
#include "packing44.hpp"
#include <immintrin.h>
#include <cstring>
using U=uint64_t;
constexpr int MC=14641;
int power10(int a,int k){int r=1;while(k){if(k&1)r=r*a%11;a=a*a%11;k>>=1;}return r;}
struct R11{array<int,4>a{};R11 operator+(const R11&b)const{R11 z;for(int i=0;i<4;i++)z.a[i]=(a[i]+b.a[i])%11;return z;}R11 operator-(const R11&b)const{R11 z;for(int i=0;i<4;i++)z.a[i]=(a[i]+11-b.a[i])%11;return z;}R11 operator*(int m)const{R11 z;m=(m%11+11)%11;for(int i=0;i<4;i++)z.a[i]=a[i]*m%11;return z;}R11&operator+=(const R11&b){return *this=*this+b;}bool zero()const{return a==array<int,4>{};}uint16_t pack()const{return a[0]+11*a[1]+121*a[2]+1331*a[3];}R11 shift(int s)const{R11 z;for(int i=0;i<4;i++){int j=(i+s)%8;z.a[j%4]=(j>=4?11-a[i]:a[i])%11;}return z;}};
R11 rone(){R11 z;z.a[0]=1;return z;}
using Poly11=array<R11,R+1>;
Poly11 div11(const Poly11&f,int s){Poly11 a{};a[0]=f[0];for(int j=1;j<=R;j++)a[j]=f[j]-a[j-1].shift(s);return a;}
struct Tensor{array<R11,8>D,V,W;array<array<R11,8>,8>E,C;array<array<array<R11,8>,8>,8>T;Tensor(array<int,8> n){Poly11 F{};F[0]=rone();int k=0;for(int s=0;s<8;s++)for(int j=0;j<n[s];j++){k++;for(int d=min(k,R);d>0;d--)F[d]+=F[d-1].shift(s);}assert(k==78&&F[R].zero());for(int s=0;s<8;s++){auto fs=div11(F,s);D[s]=fs[R-1].shift(s);for(int t=0;t<8;t++){auto fst=div11(fs,t);E[s][t]=fst[R-2].shift(s+t);for(int u=0;u<8;u++)T[s][t][u]=div11(fst,u)[R-3].shift(s+t+u);}}for(int s=0;s<8;s++){V[s]=D[s]-E[s][s];W[s]=D[s]-E[s][s]*3+T[s][s][s]*2;for(int t=0;t<8;t++)C[s][t]=E[s][t]-T[s][t][t];}}};
array<int,4> digits(int z){array<int,4>a{};for(int i=0;i<4;i++){a[i]=z%11;z/=11;}return a;}
int fullindex(int e,int o){return e%11+11*(o%11)+121*(e/11)+1331*(o/11);}
array<int,8> fullmom(const array<int,4>&base,const array<int,4>&high){array<int,8>a{};for(int s=0;s<4;s++){a[s]=(base[s]+11-high[s])%11;a[s+4]=high[s];}return a;}
R11 linear(const array<R11,8>&D,const array<int,8>&m){R11 z;for(int s=0;s<8;s++)z+=D[s]*m[s];return z;}
struct MomentEntry{uint16_t q2=0,lin2=0,lin3=0,q3=0;bool pass=false;array<R11,4>coef3{};};
struct MTables{
 array<vector<MomentEntry>,16> tab;array<array<int,4>,3>base{};
 // allow[p][121*e1+e2] has one bit per possible odd first-moment pair.
 array<vector<Mask>,16> allow;
 array<array<array<uint16_t,121>,2>,4> masks{};
 array<uint16_t,MC> allpat{}; // union of compatible scalar patterns
 U signatures=0,tuples=0;
 MTables(const Form&f){
  for(int i=0;i<44;i++){int x=f.js[i]%11,s=i%4;for(int k=1;k<=3;k++)base[k-1][s]=(base[k-1][s]+f.nn[i]*power10(x,k))%11;}
  for(int p=0;p<16;p++){
   array<int,8>n{};for(int s=0;s<4;s++){n[s+4]=f.lo[s]+(p>>s&1);n[s]=f.total[s]-n[s+4];assert(n[s+4]<=f.hi[s]);}
   Tensor A(n);auto&t=tab[p];t.resize(MC);allow[p].resize(MC);
   // These identities follow from the finite tensors, not an independence assumption.
   for(int s:{1,3})assert((A.D[s+4]-A.D[s]).zero()&&(A.V[s+4]-A.V[s]).zero()&&(A.W[s+4]-A.W[s]).zero());
   for(int j=0;j<MC;j++){
    auto h=digits(j);auto m=fullmom(base[0],h);auto m2=fullmom(base[1],h),m3=fullmom(base[2],h);auto&v=t[j];v.lin2=linear(A.V,m2).pack();v.lin3=linear(A.W,m3).pack();v.pass=linear(A.D,m).zero();if(!v.pass)continue;
    R11 quad,cube,mix;array<R11,8>c{};
    for(int s=0;s<8;s++)if(m[s])for(int u=0;u<8;u++){c[u]+=A.C[s][u]*(3*m[s]);if(m[u]){quad+=A.E[s][u]*(m[s]*m[u]);for(int w=0;w<8;w++)if(m[w])cube+=A.T[s][u][w]*(m[s]*m[u]*m[w]);}}
    v.q2=(R11{}-quad).pack();for(int s=0;s<4;s++){mix+=c[s]*base[1][s];v.coef3[s]=c[s+4]-c[s];}v.q3=(R11{}-cube-mix).pack();
   }
   vector<vector<int>> inv2(MC);for(int e2=0;e2<121;e2++)inv2[t[fullindex(e2,0)].lin2].push_back(e2);
   for(int e1=0;e1<121;e1++)for(int o1=0;o1<121;o1++){
    const auto&v=t[fullindex(e1,o1)];if(!v.pass)continue;
    for(int e2:inv2[v.q2])allow[p][121*e1+e2]|=ONE<<o1;
   }
   for(int e1=0;e1<121;e1++)for(int e2=0;e2<121;e2++){
    int idx=121*e1+e2;auto a=allow[p][idx];if(!a)continue;signatures++;tuples+=pc(a);allpat[idx]|=1u<<p;
    masks[0][p&1][e1%11+11*(e2%11)]|=1u<<p;
    masks[2][(p>>2)&1][e1/11+11*(e2/11)]|=1u<<p;
    for(int o:inds(a)){masks[1][(p>>1)&1][o%11]|=1u<<p;masks[3][(p>>3)&1][o/11]|=1u<<p;}
   }
  }
 }
 bool third(int p,int m1,int m2,int m3)const{const auto&t=tab[p];const auto&v=t[m1];assert(v.pass&&v.q2==t[m2].lin2);auto h=digits(m2);R11 z;for(int s=0;s<4;s++)z+=v.coef3[s]*h[s];int c=t[m3].lin3;for(int i=0;i<4;i++){z.a[i]=(z.a[i]+c%11)%11;c/=11;}return z.pack()==v.q3;}
};
array<R11,4> directMom(const vector<int>&n){array<array<R11,4>,R+1>dp{};dp[0][0]=rone();const int bin[4][4]={{1,0,0,0},{1,1,0,0},{1,2,1,0},{1,3,3,1}};int m=0;for(int i=0;i<88;i++){int s=i%8,x=i%11;for(int h=0;h<n[i];h++){m++;for(int j=min(m,R);j>0;j--)for(int k=0;k<4;k++){R11 a;for(int l=0;l<=k;l++)a+=dp[j-1][l]*(bin[k][l]*power10(x,k-l));dp[j][k]+=a.shift(s);}}}return dp[R];}
struct Row{U code;uint16_t sy,pmask;uint8_t pat,m1,m2,m3;};
struct Rows{array<vector<Row>,2048>v;U raw=0,size=0;};
Rows buildrows13(const Form&f,int s,const vector<uint16_t>&col,const MTables&mt){
 vector<int>nn(11),rest(12);for(int j=0;j<11;j++)nn[j]=f.nn[s+4*j];for(int j=10;j>=0;j--)rest[j]=rest[j+1]+nn[j];Rows out;
 auto rec=[&](auto&&self,int j,int sum,int al,uint16_t sy,U code,int m1,int m2,int m3)->void{
  if(sum>f.hi[s]||sum+rest[j]<f.lo[s])return;
  if(j==11){assert(sum==f.lo[s]||sum==f.lo[s]+1);out.raw++;int b=sum-f.lo[s];uint16_t mask=mt.masks[s][b][m1+(s%2?0:11*m2)];if(mask){out.v[al].push_back({code,sy,mask,uint8_t(b<<s),uint8_t(m1),uint8_t(m2),uint8_t(m3)});out.size++;}return;}
  int i=s+4*j,x=f.js[i]%11,x2=x*x%11,x3=x2*x%11;
  for(int c=0;c<=nn[j];c++)self(self,j+1,sum+c,al|((c&1)<<j),sy^((c&2)?col[i]:0),code|(U(c)<<(3*j)),(m1+c*x)%11,(m2+c*x2)%11,(m3+c*x3)%11);
 };rec(rec,0,0,0,0,0,0,0,0);
 for(auto&v:out.v)sort(v.begin(),v.end(),[](const Row&a,const Row&b){return a.sy<b.sy;});return out;
}
vector<Mask> tab13(const vector<Mask>&v){vector<Mask>a(1ull<<v.size());for(size_t i=1;i<a.size();i++){int j=__builtin_ctzll(i);a[i]=a[i&(i-1)]^v[j];}return a;}
vector<Val> qtab13(const Form&f,int lo,int k){vector<Val>a(1ull<<k);for(size_t i=1;i<a.size();i++){int j=__builtin_ctzll(i),l=lo+j;size_t b=i&(i-1);Val v=f.L[l];for(size_t z=b;z;z&=z-1)v^=f.cross[l][lo+__builtin_ctzll(z)];a[i]=a[b]^v;}return a;}
vector<int> expand13(const Form&f,array<const Row*,4> rows){vector<int>n88(88);for(int i=0;i<44;i++){int h=(rows[i%4]->code>>(3*(i/4)))&7,j=f.js[i];assert(h<=f.nn[i]);n88[j]=f.nn[i]-h;n88[(j+44)%88]=h;}return n88;}
struct Stats{U alpha=0,nonempty=0,evenpair=0,evenpass=0,oddlookups=0,syndromepass=0,mom2=0,mom3=0,mod11=0,exact=0;void print(int id){cerr<<"RESULT "<<id<<' '<<alpha<<' '<<nonempty<<' '<<evenpair<<' '<<evenpass<<' '<<oddlookups<<' '<<syndromepass<<' '<<mom2<<' '<<mom3<<' '<<mod11<<' '<<exact<<'\n';}};
Stats lift13(const vector<int>&n,int id){
 auto f=make(n,4);assert(f.ok&&f.k==44);for(auto x:f.L)assert(!x.s);for(auto&row:f.cross)for(auto x:row)assert(!x.s);assert(!f.v0.s);
 U piv=0;for(auto v:f.E.w)piv|=(U)v;assert(pc(piv)==f.E.rank&&f.E.rank==10);vector<uint16_t>col(44);for(int i=0;i<44;i++)if(f.nn[i]>=2){Mask v=ONE<<i;for(auto k:f.E.ker)if((k>>i&1)&&!(piv>>i&1)){assert((k&~Mask(piv))==v);v^=k;break;}assert(!(v&~Mask(piv)));col[i]=_pext_u64(v,piv);}
 MTables mt(f);array<Rows,4>rs;cerr<<"profile "<<id<<" dim "<<f.az.size()<<" signatures "<<mt.signatures<<" tuples "<<mt.tuples<<" rows";for(int s=0;s<4;s++){rs[s]=buildrows13(f,s,col,mt);cerr<<' '<<rs[s].raw<<'/'<<rs[s].size;}cerr<<'\n';
 int dim=f.az.size(),lo=dim/2,hi=dim-lo;vector<Mask>lv(f.az.begin(),f.az.begin()+lo),hv(f.az.begin()+lo,f.az.end());auto lm=tab13(lv),hm=tab13(hv);auto lq=qtab13(f,0,lo),hq=qtab13(f,lo,hi);vector<Mask>lr(lo),cross(1<<lo);U gr[4]{};for(int i=0;i<44;i++)gr[i%4]|=1ull<<i;
 Stats st;int diag=0;
 for(size_t h=0;h<hm.size();h++){
  fill(lr.begin(),lr.end(),0);for(size_t a=h;a;a&=a-1){int j=__builtin_ctzll(a);for(int i=0;i<lo;i++)lr[i]^=f.cross[i][lo+j].b;}for(size_t i=1;i<lm.size();i++)cross[i]=cross[i&(i-1)]^lr[__builtin_ctzll(i)];
  U high=f.alpha^hm[h];Mask highq=f.v0.b^hq[h].b;
  for(size_t l=0;l<lm.size();l++){
   st.alpha++;U al=high^lm[l];const auto&A=rs[0].v[_pext_u64(al,gr[0])];if(A.empty())continue;const auto&C=rs[2].v[_pext_u64(al,gr[2])];if(C.empty())continue;const auto&B=rs[1].v[_pext_u64(al,gr[1])];if(B.empty())continue;const auto&D=rs[3].v[_pext_u64(al,gr[3])];if(D.empty())continue;st.nonempty++;
   int target=_pext_u64(highq^lq[l].b^cross[l],piv);
   for(const auto&a:A)for(const auto&c:C){
    st.evenpair++;int e1=a.m1+11*c.m1,e2=a.m2+11*c.m2,ei=121*e1+e2;uint16_t pm=mt.allpat[ei]&a.pmask&c.pmask;if(!pm)continue;st.evenpass++;
    int need=target^a.sy^c.sy;
    // Search only the shorter odd-row list; other row is sorted by binary syndrome.
    bool swap=B.size()>D.size();const auto&X=swap?D:B;const auto&Y=swap?B:D;
    for(const auto&x:X){uint16_t px=pm&x.pmask;if(!px)continue;st.oddlookups++;int sy=need^x.sy;
     auto it=lower_bound(Y.begin(),Y.end(),sy,[](const Row&r,int t){return r.sy<t;});for(;it!=Y.end()&&it->sy==sy;++it){
      const Row&b=swap?*it:x;const Row&d=swap?x:*it;st.syndromepass++;int pat=a.pat|b.pat|c.pat|d.pat;if(!(px&it->pmask&(1u<<pat)))continue;int o1=b.m1+11*d.m1;if(!(mt.allow[pat][ei]>>o1&1))continue;
      st.mom2++;int m1=fullindex(e1,o1),m2=fullindex(e2,b.m2+11*d.m2),m3=fullindex(a.m3+11*c.m3,b.m3+11*d.m3);
      bool ok=mt.third(pat,m1,m2,m3);
      if(diag<32||ok){auto n88=expand13(f,{&a,&b,&c,&d});auto co=directMom(n88);assert(co[0].zero()&&co[1].zero()&&co[2].zero()&&co[3].zero()==ok);diag++;}
      if(!ok)continue;st.mom3++;auto n88=expand13(f,{&a,&b,&c,&d});auto dp=cyc(n88);if(!all_of(dp[R].begin(),dp[R].end(),[](I a){return a%11==N/88%11;}))continue;st.mod11++;if(!all_of(dp[R].begin(),dp[R].end(),[](I a){return a==N/88;}))continue;st.exact++;for(int x=0;x<11;x++)for(int s=0;s<8;s++){int i=x;while(i%8!=s)i+=11;cout<<n88[i]<<' ';}cout<<'\n'<<flush;
     }
    }
   }
  }
 }
 return st;
}
int main(int argc,char**argv){int first=argc>1?stoi(argv[1]):1,last=argc>2?stoi(argv[2]):54;vector<int>a(44),n(44);set<vector<int>>seen;int id=0,packed=0;while(cin>>a[0]){for(int j=1;j<44;j++)cin>>a[j];vector<int>can=a;for(int u=2;u<11;u++){vector<int>b(44);for(int x=0;x<11;x++)for(int s=0;s<4;s++)b[4*x+s]=a[4*(u*x%11)+s];can=min(can,b);}if(!seen.insert(can).second)continue;id++;if(id<first||id>last)continue;for(int j=0;j<44;j++)n[j]=can[4*(j%11)+j%4];if(packing44(n)){packed++;cerr<<"PACKED "<<id<<'\n';continue;}auto t=chrono::steady_clock::now();auto st=lift13(n,id);st.print(id);cerr<<"elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"s\n";assert(st.exact==0);}assert(id==54);cerr<<"packed "<<packed<<'\n';}
