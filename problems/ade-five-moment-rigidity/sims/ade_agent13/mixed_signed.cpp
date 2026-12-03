// Exact signed ADE collision search, descending effective Coxeter parameter.
// A-pivot integrality, two cyclic distance quotients, mixed-sign Bernstein DP.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;using I=__int128_t;using U=uint64_t;using V=array<I,10>;
const int NMAX=251,XMAX=501;int N,J,T;I L;long long B[XMAX][10]{};
struct Type{int r,x;char ty;V v{};int z7,z8,k=0;};vector<Type>A;
struct Form{int a,b;};vector<Form> forms;
int Q7=1018710,Q8=539539;vector<uint16_t>D7,D8;vector<int>nonA;
I parse(string s){I v=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');v=v*10+s[i]-'0';}return neg?-v:v;}
int mod(I x,int q){int z=x%q;return z<0?z+q:z;}
uint16_t* ptr(vector<uint16_t>&D,int k,int q){return D.data()+size_t(k)*q;}
void residues(vector<uint16_t>&D,int Q,bool seven){
 D.assign(size_t(nonA.size()+1)*Q,2*N+1);D[0]=0;
 for(int h=1;h<=int(nonA.size());h++){
  const auto&t=A[nonA[h-1]];int z=seven?t.z7:t.z8,r=t.r;auto*d=ptr(D,h,Q),*old=ptr(D,h-1,Q);copy(old,old+Q,d);
  if(z){int g=gcd(z,Q),len=Q/g;for(int a=0;a<g;a++){
   int x=a;for(int j=0;j<2*len;j++){int y=x+z;if(y>=Q)y-=Q;d[y]=min<int>(d[y],d[x]+r);x=y;}assert(x==a);
   for(int j=0;j<2*len;j++){int y=x-z;if(y<0)y+=Q;d[y]=min<int>(d[y],d[x]+r);x=y;}assert(x==a);
  }}
  for(int x=0;x<Q;x++){int y=x+z;if(y>=Q)y-=Q;assert(d[x]<=old[x]&&d[y]<=d[x]+r&&d[x]<=d[y]+r);}
 }
}
struct Bound{vector<I> lo,hi;V c{};};
// Bounds indexed by allowed prefix i (types 0..i-1), then coordinate/form.
vector<vector<Bound>> bounds;
int DPX=110;
void prepare(){
 int mx=0;for(auto&a:A)mx=max(mx,a.x);assert(mx<XMAX);
 for(int k=0;k<=mx;k++){B[k][0]=1;for(int j=1;j<=J&&j<=k;j++)B[k][j]=B[k-1][j-1]+B[k-1][j];}
 for(int a=1;a<J;a++)for(int b=J-a;b>=1;b--)forms.push_back({a,b});
 bounds.resize(T+1);for(int i=0;i<=T;i++){bounds[i].resize(J-1+forms.size());for(auto&f:bounds[i]){f.lo.resize(N+1);f.hi.resize(N+1);}}
 // Exact incremental coordinate maxima/minima.
 for(int i=1;i<=T;i++)for(int j=2;j<=J;j++){
  auto&f=bounds[i][j-2];f.c[j]=1;f.lo=bounds[i-1][j-2].lo;f.hi=bounds[i-1][j-2].hi;
  int r=A[i-1].r;I v=A[i-1].v[j];for(int b=r;b<=N;b++){f.lo[b]=min(f.lo[b],f.lo[b-r]+v);f.hi[b]=max(f.hi[b],f.hi[b-r]+v);}
 }
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=J;i<=T;i++){
  int m=max(J,A[i-1].x);
  for(int h=0;h<int(forms.size());h++){
   auto[a,b]=forms[h];auto&f=bounds[i][J-1+h];I tab[10]{};for(int k=0;k<=J;k++)tab[k]=I(B[m-k][a])*B[k][b];
   for(int j=0;j<=J;j++){f.c[j]=tab[0];for(int k=0;k<J-j;k++)tab[k]=tab[k+1]-tab[k];}assert(f.c[0]==0);
   if(m<=DPX){
    // Exact budget knapsack; allow either family and every exceptional type in prefix.
    for(int k=0;k<i;k++){I v=0;for(int j=1;j<=a+b;j++)v+=f.c[j]*A[k].v[j];int r=A[k].r;
     for(int s=r;s<=N;s++){f.lo[s]=min(f.lo[s],f.lo[s-r]+v);f.hi[s]=max(f.hi[s],f.hi[s-r]+v);}}
   }else{
    // Valid looser rank-ratio bounds at very high effective cap.
    I lo=0,hi=0;int rl=1,rh=1;
    for(int k=0;k<i;k++){I v=0;for(int j=1;j<=a+b;j++)v+=f.c[j]*A[k].v[j];int r=A[k].r;
     if(v*rl<lo*r){lo=v;rl=r;}if(v*rh>hi*r){hi=v;rh=r;}}
    for(int s=0;s<=N;s++){f.lo[s]=(lo*s)/rl-((lo*s)%rl<0);f.hi[s]=(hi*s)/rh+((hi*s)%rh>0);}
   }
  }
 }
}
struct Counts{U nodes=0,coord=0,res7=0,res8=0,bern=0,leaves=0,hits=0;Counts&operator+=(const Counts&o){nodes+=o.nodes;coord+=o.coord;res7+=o.res7;res8+=o.res8;bern+=o.bern;leaves+=o.leaves;hits+=o.hits;return *this;}};
struct Search{Counts c;vector<int>x=vector<int>(T);U cap=0;bool stop=false;
 void report(int p,int n){++c.hits;
 #pragma omp critical
 {cout<<"HIT rank="<<N-p<<" plus=";for(int k=0;k<T;k++)for(int j=0;j<x[k];j++)cout<<A[k].ty<<A[k].r<<",";cout<<" minus=";for(int k=0;k<T;k++)for(int j=0;j<-x[k];j++)cout<<A[k].ty<<A[k].r<<",";cout<<"\n";cout.flush();}}
 void dfs(int i,int p,int n,const V&t,int z7,int z8){
  ++c.nodes;if(cap&&c.nodes>=cap){stop=true;return;}if(stop)return;assert(t[1]==L*(p-n));while(i>J&&A[i-1].r>max(p,n))--i;
  const auto& b=bounds[i];for(int j=J;j>=2;j--){auto&f=b[j-2];if(t[j]>f.hi[p]-f.lo[n]||t[j]<f.lo[p]-f.hi[n]){++c.coord;return;}}
  int k=A[i-1].k;if(ptr(D7,k,Q7)[z7]>p+n){++c.res7;return;}if(ptr(D8,k,Q8)[z8]>p+n){++c.res8;return;}
  for(int h=0;h<int(forms.size());h++){auto[a,b0]=forms[h];auto&f=b[J-1+h];I z=0;for(int j=1;j<=a+b0;j++)z+=f.c[j]*t[j];if(z>f.hi[p]-f.lo[n]||z<f.lo[p]-f.hi[n]){++c.bern;return;}}
  if(i==J){++c.leaves;V w=t;for(int j=1;j<=J;j++)if(w[j]%L)return;for(int j=1;j<=J;j++)w[j]/=L;
   for(int j=J;j>=1;j--){I y=w[j];if(y>p/j||y<-n/j)return;x[j-1]=int(y);if(y>0)p-=int(y)*j;else n+=int(y)*j;for(int h=1;h<=j;h++)w[h]-=y*B[j][h];}assert(p==n);for(int h=1;h<=J;h++)assert(w[h]==0);report(p,n);return;}
  const auto&a=A[i-1];int r=a.r;for(int y=-n/r;y<=p/r&&!stop;y++){
   x[i-1]=y;V w=t;for(int j=1;j<=J;j++)w[j]-=I(y)*a.v[j];dfs(i-1,p-max(0,y)*r,n-max(0,-y)*r,w,mod(z7-I(y)*a.z7,Q7),mod(z8-I(y)*a.z8,Q8));}x[i-1]=0;
 }
};
int main(int argc,char**argv){string ls;cin>>N>>J>>ls>>T;L=parse(ls);assert(N<NMAX&&J==8&&L%Q7==0&&L%Q8==0);vector<Type>in;
 for(int i=0;i<T;i++){Type a;cin>>a.r>>a.ty;for(int j=1;j<=J;j++){string s;cin>>s;a.v[j]=parse(s);}assert(a.v[1]==L*a.r&&a.v[7]%(L/Q7)==0);a.z7=mod(a.v[7]/(L/Q7),Q7);a.z8=mod(a.v[8],Q8);a.x=a.ty=='A'?a.r:a.ty=='D'?2*a.r-3:a.r==6?11:a.r==7?17:29;in.push_back(a);}
 sort(in.begin(),in.end(),[&](const Type&a,const Type&b){bool pa=a.ty=='A'&&a.r<=J,pb=b.ty=='A'&&b.r<=J;if(pa!=pb)return pa;if(pa)return a.r<b.r;return tie(a.x,a.ty,a.r)<tie(b.x,b.ty,b.r);});A=in;
 for(int i=0;i<T;i++){if(A[i].ty!='A')nonA.push_back(i);else assert(A[i].z7==0&&A[i].z8==0);A[i].k=nonA.size();}for(int i=0;i<J;i++)assert(A[i].ty=='A'&&A[i].r==i+1);
 if(argc>4)DPX=atoi(argv[4]);int lo=argc>1?atoi(argv[1]):J,hi=argc>2?atoi(argv[2]):T;U cap=argc>3?strtoull(argv[3],nullptr,10):0;
 #pragma omp parallel sections
 {
 #pragma omp section
 {residues(D7,Q7,true);cout<<"res7 prepared\n";cout.flush();}
 #pragma omp section
 {residues(D8,Q8,false);cout<<"res8 prepared\n";cout.flush();}
 }
 prepare();cout<<"bounds prepared N="<<N<<" J="<<J<<" T="<<T<<" L8="<<ls<<"\n";cout.flush();Counts total;int incomplete=0;
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=lo;i<hi;i++){
  Search s;s.cap=cap;const auto&a=A[i];for(int y=1;y<=N/a.r&&!s.stop;y++){V w{};for(int j=1;j<=J;j++)w[j]=-I(y)*a.v[j];s.x[i]=y;s.dfs(i,N-y*a.r,N,w,mod(-I(y)*a.z7,Q7),mod(-I(y)*a.z8,Q8));s.x[i]=0;}
 #pragma omp critical
 {total+=s.c;incomplete+=s.stop;cout<<"top="<<i<<" "<<a.ty<<a.r<<" x="<<a.x<<" nodes="<<s.c.nodes<<" coord="<<s.c.coord<<" r7="<<s.c.res7<<" r8="<<s.c.res8<<" bern="<<s.c.bern<<" leaves="<<s.c.leaves<<" hits="<<s.c.hits<<" complete="<<!s.stop<<"\n";cout.flush();}}
 cout<<"range="<<lo<<","<<hi<<" nodes="<<total.nodes<<" coord="<<total.coord<<" r7="<<total.res7<<" r8="<<total.res8<<" bern="<<total.bern<<" leaves="<<total.leaves<<" hits="<<total.hits<<" incomplete="<<incomplete<<"\n";
}
