// Agent 1: projected formal-factor obstruction for 13 compressed pair sums.
// C++17, no floating point, no subset-sum search. Input: frozen puncture domains.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Vec=array<int,4>; using Poly=vector<uint8_t>; using Row=array<uint8_t,20>;
using Mat=vector<vector<int>>; using Num=uint64_t;
const int p5[5]={1,5,25,125,625}, inv[5]={0,1,3,2,4};
int mod(int x){ x%=5; return x<0?x+5:x; }
Vec digit(int x){ Vec a{}; for(int& i:a) i=x%5,x/=5; return a; }
int enc(Vec a){ int r=0; for(int j=0;j<4;j++) r+=p5[j]*mod(a[j]); return r; }
int plus5(int a,int b){auto u=digit(a),v=digit(b); for(int j=0;j<4;j++)u[j]+=v[j]; return enc(u);}
vector<int> mons[17],slices[5],kernel;
int idx[625],nex[625][4],exps[625][4];
const Vec xvar{0,0,0,1};
void init(){
 for(int m=0;m<625;m++){
  auto a=digit(m); int d=accumulate(a.begin(),a.end(),0);
  idx[m]=mons[d].size(); mons[d].push_back(m);
  for(int j=0;j<4;j++){exps[m][j]=a[j];nex[m][j]=a[j]<4?m+p5[j]:-1;}
  if(d==13)slices[a[3]].push_back(idx[m]);
 }
 for(int m=0;m<4096;m++){
  int x=0;for(int g=0;g<12;g++)if(m>>g&1)x^=g+4;
  if(!x)kernel.push_back(m);
 }
 assert(kernel.size()==256 && mons[13].size()==20);
}
Poly mul(const Poly&p,int d,const Vec&v){
 Poly q(mons[d+1].size());
 for(int i=0;i<(int)p.size();i++)if(p[i])for(int j=0;j<4;j++)if(v[j]&&nex[mons[d][i]][j]>=0){
  int k=idx[nex[mons[d][i]][j]]; q[k]=(q[k]+p[i]*v[j])%5;
 }
 return q;
}
Poly powmul(Poly p,int d,const Vec&v,int n){for(int i=0;i<n;i++)p=mul(p,d+i,v);return p;}
bool zero(const Poly&p){return none_of(p.begin(),p.end(),[](auto c){return c;});}
struct Basis{
 array<Row,20>b{};
 void add(const Poly&p){Row a{};copy(p.begin(),p.end(),a.begin());
  for(int i=0;i<20;i++)if(a[i]){
   if(!b[i][i]){int c=inv[a[i]];for(int j=i;j<20;j++)a[j]=a[j]*c%5;b[i]=a;return;}
   int c=a[i];for(int j=i;j<20;j++)a[j]=(a[j]+(5-c)*b[i][j])%5;
  }
 }
 bool contains(Row a)const{
  for(int i=0;i<20;i++)if(a[i]){if(!b[i][i])return false;int c=a[i];for(int j=i;j<20;j++)a[j]=(a[j]+(5-c)*b[i][j])%5;}
  return true;
 }
};
// Solve A x = b with a restricted set of residues for each variable.
// E records elementary row operations, so it is applied to each new RHS.
struct Linear{
 int m,k,rank=0; Mat A,E; vector<int>piv,free;
 Linear(Mat a,int m_):m(m_),k(a.size()),A(move(a)),E(k,vector<int>(k)){
  for(int i=0;i<k;i++)E[i][i]=1;
  for(int j=0;j<m;j++){
   int r=rank;while(r<k&&!A[r][j])r++;
   if(r==k){free.push_back(j);continue;}
   swap(A[rank],A[r]);swap(E[rank],E[r]);int c=inv[A[rank][j]];
   for(int&x:A[rank])x=x*c%5;
   for(int&x:E[rank])x=x*c%5;
   for(int i=0;i<k;i++)if(i!=rank&&A[i][j]){
    c=5-A[i][j];for(int h=0;h<m;h++)A[i][h]=(A[i][h]+c*A[rank][h])%5;
    for(int h=0;h<k;h++)E[i][h]=(E[i][h]+c*E[rank][h])%5;
   }
   piv.push_back(j);rank++;
  }
 }
 template<class F> void solve(const vector<int>&b,const vector<int>&masks,F&&fun)const{
  assert((int)b.size()==k);vector<int>c(k),x(m);
  for(int i=0;i<k;i++){int s=0;for(int j=0;j<k;j++)s+=E[i][j]*b[j];c[i]=s%5;if(i>=rank&&c[i])return;}
  auto visit=[&](auto&&self,int r)->void{
   if(r==(int)free.size()){
    for(int i=0;i<rank;i++){int y=c[i];for(int j:free)y-=A[i][j]*x[j];x[piv[i]]=mod(y);if(!(masks[piv[i]]>>x[piv[i]]&1))return;}
    fun(x);return;
   }
   int j=free[r];for(int t=0;t<5;t++)if(masks[j]>>t&1){x[j]=t;self(self,r+1);}
  };visit(visit,0);
 }
};
struct Target{Row p;Vec lin;};
// Literal 256 centered moment evaluations, with all 24 odd coefficients free.
vector<Target> targets(const array<int,12>&y){
 vector<int> mon=mons[3];for(int j=0;j<4;j++)mon.push_back(p5[j]);
 Mat A;vector<int>b;
 for(int mask:kernel){Vec v{};for(int g=0;g<12;g++)for(int j=0;j<4;j++)v[j]+=3*(1-2*(mask>>g&1))*exps[y[g]][j];for(int&z:v)z=mod(z);
  vector<int>r;for(int m:mon){int z=1;for(int j=0;j<4;j++)for(int h=0;h<exps[m][j];h++)z=z*v[j]%5;r.push_back(z);}A.push_back(r);b.push_back(mask==0?1:mask==4095?4:0);
 }
 // E is large here but only formed once per input case.
 Linear L(A,24);vector<Target>out;
 L.solve(b,vector<int>(24,31),[&](const vector<int>&c){
  Target t{};for(int i=0;i<20;i++){
   int m=mon[i],a=624-m,z=c[i];for(int j=0;j<4;j++)for(int h=2;h<=exps[m][j];h++)z=z*h%5;t.p[idx[a]]=z;
  }
  for(int j=0;j<4;j++)t.lin[j]=c[20+j];
  // If P=0, the finite-difference identity forces q=0, contrary to q(0)=1.
  if(any_of(t.p.begin(),t.p.end(),[](int a){return a!=0;}))out.push_back(t);
 });return out;
}
Vec linquad(const Row&P,const Vec&a,const Vec&b){
 Vec out{};for(int i=0;i<20;i++)if(P[i]){
  int m=mons[13][i];for(int j=0;j<4;j++)if(a[j]&&nex[m][j]>=0){int h=nex[m][j];
   for(int k=0;k<4;k++)if(b[k]&&nex[h][k]>=0){int t=nex[h][k];for(int l=0;l<4;l++)if(exps[t][l]==3)out[l]=(out[l]+4*P[i]*a[j]*b[k])%5;}
  }
 }return out;
}
struct Group{Vec u;vector<int>lifts;int cap;};
struct Term{vector<uint8_t>r;Row w;int maxr;};
struct Stats{
 Num profiles=0,spanpass=0,targets=0,stage[4]={};
 void merge(const Stats&s){profiles+=s.profiles;spanpass+=s.spanpass;targets+=s.targets;for(int i=0;i<4;i++)stage[i]+=s.stage[i];}
};
struct Case{
 int k,S;vector<Group>g;vector<Target>target;vector<int>n;Stats st;
 vector<int>vgs,fix,ecode;vector<Term>terms;Basis basis;
 void buildterms(int i,int d,int used,const Poly&p,vector<uint8_t>&r){
  if(zero(p))return;
  if(i==(int)vgs.size()){
   assert(d==13&&p.size()==20);Term t;t.r=r;t.maxr=0;for(auto a:r)t.maxr=max(t.maxr,(int)a);copy(p.begin(),p.end(),t.w.begin());terms.push_back(move(t));basis.add(p);return;
  }
  int j=vgs[i],c=n[j];
  for(int z=max(0,c-4);z<=min(c,4-used);z++){
   r[i]=z;auto q=powmul(p,d,g[j].u,c-z);q=powmul(q,d+c-z,xvar,z);buildterms(i+1,d+c,used+z,q,r);
  }
 }
 void exact(const Target&t){
  int m=vgs.size();Vec c0{},c2=linquad(t.p,xvar,xvar);vector<Vec>c1(m);int stot=digit(S)[3];
  for(int a:fix){Vec aa=digit(a),h=linquad(t.p,aa,aa);for(int j=0;j<4;j++)c0[j]=(c0[j]+h[j])%5;stot=mod(stot-aa[3]);}
  for(int i=0;i<m;i++){
   int gi=vgs[i];Vec h=linquad(t.p,g[gi].u,g[gi].u);for(int j=0;j<4;j++)c0[j]=(c0[j]+n[gi]*h[j])%5;
   c1[i]=linquad(t.p,g[gi].u,xvar);for(int&a:c1[i])a=2*a%5;
  }
  bool c2zero=all_of(c2.begin(),c2.end(),[](int a){return a==0;});vector<Linear>L;
  for(int k=1;k<=4;k++){
   Mat A(slices[k].size(),vector<int>(m));
   for(auto&term:terms)if(term.maxr==k){int sum=0,j=-1;for(int h=0;h<m;h++){sum+=term.r[h];if(term.r[h]==k)j=h;}if(sum!=k)continue;assert(j>=0);for(int h=0;h<(int)slices[k].size();h++)A[h][j]=(A[h][j]+term.w[slices[k][h]])%5;}
   if(k==1){A.push_back(vector<int>(m,1));if(c2zero)for(int j=0;j<4;j++){vector<int>a(m);for(int h=0;h<m;h++)a[h]=c1[h][j];A.push_back(a);}}
   if(k==2&&!c2zero)for(int j=0;j<4;j++)A.push_back(vector<int>(m,mod(-2*c2[j])));
   L.emplace_back(A,m);
  }
  auto stage=[&](auto&&self,int k)->void{
   if(k==5)return;
   vector<int>b;for(int i:slices[k])b.push_back(t.p[i]);
   for(auto&term:terms)if(term.maxr<k){int c=1;for(int j=0;j<m;j++)if(term.r[j])c=c*(ecode[j]/p5[term.r[j]-1]%5)%5;if(c)for(int i=0;i<(int)b.size();i++)b[i]=mod(b[i]-c*term.w[slices[k][i]]);}
   if(k==1){b.push_back(stot);if(c2zero)for(int j=0;j<4;j++)b.push_back(mod(t.lin[j]-c0[j]));}
   if(k==2&&!c2zero)for(int j=0;j<4;j++){int a=t.lin[j]-c0[j];for(int h=0;h<m;h++){int e=ecode[h]%5;a-=e*c1[h][j]+e*e*c2[j];}b.push_back(mod(a));}
   // Relax every non-singleton lift group to arbitrary formal e_1,...,e_min(n,4).
   // No splitting or root/multiset constraints are imposed.
   vector<int>masks(m);for(int j=0;j<m;j++)masks[j]=n[vgs[j]]>=k?31:1;
   L[k-1].solve(b,masks,[&](const vector<int>&sol){st.stage[k-1]++;for(int j=0;j<m;j++)ecode[j]+=p5[k-1]*sol[j];self(self,k+1);for(int j=0;j<m;j++)ecode[j]-=p5[k-1]*sol[j];});
  };ecode.assign(m,0);stage(stage,1);
 }
 void test(){
  st.profiles++;basis=Basis{};terms.clear();vgs.clear();fix.clear();Poly p{1};int d=0;
  for(int j=0;j<k;j++)if(n[j]){
   if(g[j].lifts.size()==1){auto u=g[j].u;u[3]=g[j].lifts[0];p=powmul(p,d,u,n[j]);d+=n[j];for(int r=0;r<n[j];r++)fix.push_back(enc(u));}
   else vgs.push_back(j);
  }
  vector<uint8_t>r(vgs.size());buildterms(0,d,0,p,r);vector<int>ts;
  for(int i=0;i<(int)target.size();i++)if(basis.contains(target[i].p))ts.push_back(i);
  if(ts.empty())return;
  st.spanpass++;
  for(int i:ts){st.targets++;exact(target[i]);}
 }
 void rec(int i,int rem,Vec s){
  if(i==k){if(!rem&&s[0]==0&&s[1]==0&&s[2]==0)test();return;}
  for(int c=0;c<=min(g[i].cap,rem);c++){
   if(i==k-1&&c!=rem)continue;
   n[i]=c;auto t=s;for(int j=0;j<3;j++)t[j]=(t[j]+c*g[i].u[j])%5;rec(i+1,rem-c,t);
  }
 }
};
Vec normalize(Vec a){for(int z:a)if(z){int c=inv[z];for(int&v:a)v=v*c%5;break;}return a;}
int first(Vec a){for(int j=0;j<4;j++)if(a[j])return j;assert(false);return -1;}
int project(int a,int d){Vec v=digit(a),u=digit(d),w{};int j=first(u),k=0;for(int i=0;i<4;i++)if(i!=j)w[k++]=mod(v[i]-v[j]*u[i]);w[3]=v[j];return enc(w);}
int direction(const vector<vector<int>>&ds,const set<int>&D){
 set<int>dirs;for(auto&z:ds)if(z.size()==5){Vec a=digit(z[1]),b=digit(z[0]);for(int j=0;j<4;j++)a[j]=mod(a[j]-b[j]);dirs.insert(enc(normalize(a)));}
 if(dirs.size()==1)return *dirs.begin();
 int best=0,n=126;
 for(int d=1;d<625;d++)if(enc(normalize(digit(d)))==d){set<int>u;for(int a:D)u.insert(project(a,d)%125);if((int)u.size()<n){best=d;n=u.size();}}
 assert(best);return best;
}
void print(const Stats&s,ostream&o){o<<s.profiles<<" "<<s.spanpass<<" "<<s.targets;for(auto x:s.stage)o<<" "<<x;}
int main(int argc,char**argv){
 init();if(argc<2){cerr<<"usage: grouped-factorization domains.txt [domains.txt ...]\n";return 2;}Stats all;int total=0,badcases=0;
 for(int file=1;file<argc;file++){
  ifstream f(argv[file]);if(!f){cerr<<"cannot open "<<argv[file]<<"\n";return 2;}int i=0;
  for(;;){
   array<int,12>y{};if(!(f>>y[0]))break;for(int j=1;j<12;j++){f>>y[j];assert(f);}
   vector<vector<int>>ds(12);set<int>D;
   for(int g=0;g<12;g++){int m;f>>m;assert(f&&m>0);for(int j=0;j<m;j++){int a;f>>a;assert(f&&a>=0&&a<625);ds[g].push_back(a);}assert(find(ds[g].begin(),ds[g].end(),y[g])!=ds[g].end());for(int a:ds[g])for(int b:ds[g])D.insert(plus5(a,b));}
   // Raw within-type pair sumset, without any forbidden-subsum filtering.
   int d=direction(ds,D);Case c;Vec S{};for(int&a:y){a=project(a,d);for(int j=0;j<4;j++)S[j]-=exps[a][j];}c.S=enc(S);
   array<set<int>,125>groups;for(int a:D){int x=project(a,d);groups[x%125].insert(x/125);}
   for(int u=0;u<125;u++)if(!groups[u].empty()){Group g;g.u=digit(u);g.lifts.assign(groups[u].begin(),groups[u].end());g.cap=g.lifts.size()==1||u==0?4:8;c.g.push_back(g);}
   c.k=c.g.size();c.n.resize(c.k);c.target=targets(y);
   Vec s=digit(c.S);for(int j=0;j<3;j++)s[j]=mod(-s[j]);if(!c.target.empty())c.rec(0,13,s);
   all.merge(c.st);total++;badcases+=c.st.stage[3]!=0;
   cout<<file<<" "<<i++<<" "<<d<<" "<<c.target.size()<<" ";print(c.st,cout);cout<<"\n";
  }
 }
 cerr<<"CASES "<<total<<" SURVIVORS "<<badcases<<" TOTAL ";print(all,cerr);cerr<<"\n";return badcases?1:0;
}
