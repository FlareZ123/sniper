// Exact certificate of the sharp asymptotic alternating 7-set bound.
// g++ -O3 -std=c++17 check_alternating7_agent5.cpp -o check7
// ./check7 alternating7_certificate_agent5.txt
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
constexpr int n=7,e=21,M=1<<e,s=5,er=10;
void req(bool v,const char* msg){if(!v)throw runtime_error(msg);}
int edge(int k,int a,int b){return a*(2*k-1-a)/2+b-a-1;}
int arc(int k,int m,int a,int b){req(a!=b,"loop");return a<b?((m>>edge(k,a,b))&1):1-((m>>edge(k,b,a))&1);}
struct Row{int m,c;array<int,64> f{};};
struct H{int b,m,y;};
struct P{array<int,e> from;int inv=0;};
using Perm=array<int,s>;
struct Match{Perm p;const vector<int>* ids;};
vector<int> byType[1<<er][1<<s];
vector<Match> matches[1<<er][1<<s];
vector<H> reps(){
 vector<H> hs;int ct=0,ca=0;
 for(int b=0;b<=3;b++){
  array<int,n> p{};for(int u=0;u<n;u++)p[u]=u;vector<P> ps;
  do{bool valid=true;for(int u=0;u<n;u++)if((u<b)!=(p[u]<b))valid=false;if(!valid)continue;
   P q{};int k=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,k++){
    int a=p[u],z=p[v];if(a>z){swap(a,z);q.inv|=1<<k;}q.from[k]=edge(n,a,z);
   }ps.push_back(q);
  }while(next_permutation(p.begin(),p.end()));
  vector<uint8_t> seen(M);int count=0;
  for(int m=0;m<M;m++)if(!seen[m]){
   for(auto&q:ps){int mm=q.inv;for(int k=0;k<e;k++)mm^=((m>>q.from[k])&1)<<k;seen[mm]=seen[mm^(M-1)]=1;}
   int ds[n]{};for(int u=0;u<n;u++)for(int v=0;v<n;v++)if(u!=v)ds[u]+=arc(n,m,u,v);
   for(int u=0;u<n;u++)p[u]=u;sort(p.begin(),p.end(),[&](int u,int v){return ds[u]>ds[v];});
   bool trans=true,alt=true;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!arc(n,m,p[i],p[j]))trans=false;
   for(int i=1;i<n;i++)if((p[i]<b)==(p[i-1]<b))alt=false;alt&=trans;
   hs.push_back({b,m,1-64*int(alt)});count++;ct+=trans;ca+=alt;
  }
  req(all_of(seen.begin(),seen.end(),[](int a){return a==1;}),"orbit coverage");
  cerr<<"b="<<b<<" representatives="<<count<<" permutations="<<ps.size()<<" covered="<<M<<'\n';
 }
 req(hs.size()==13908&&ct==36&&ca==1,"representative counts");return hs;
}
void prepareMatches(){
 Perm p{};for(int u=0;u<s;u++)p[u]=u;vector<Perm> allp;
 do{allp.push_back(p);}while(next_permutation(p.begin(),p.end()));
 for(int rm=0;rm<(1<<er);rm++)for(auto&p:allp){
  int mm=0,k=0;for(int u=0;u<s;u++)for(int v=u+1;v<s;v++,k++)mm|=arc(s,rm,p[u],p[v])<<k;
  for(int c=0;c<(1<<s);c++){
   int cc=0;for(int u:p)cc=2*cc+((c>>(s-1-u))&1);
   if(!byType[mm][cc].empty())matches[rm][c].push_back({p,&byType[mm][cc]});
  }
 }
}
vector<int> coeff(const H&h,const vector<Row>&rs){
 vector<int>a(rs.size());
 for(int rev=0;rev<2;rev++)for(int flip=0;flip<2;flip++){
  int m=h.m^(rev?(M-1):0);auto col=[&](int u){return int(u>=h.b)^flip;};
  for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){
   Perm root{};int z=0;for(int w=0;w<n;w++)if(w!=u&&w!=v)root[z++]=w;
   int rm=0,k=0,cc=0;for(int w:root)cc=2*cc+col(w);
   for(int i=0;i<s;i++)for(int j=i+1;j<s;j++,k++)rm|=arc(n,m,root[i],root[j])<<k;
   for(auto &mt:matches[rm][cc]){
    int i=col(u),j=col(v);for(int w:mt.p){i=2*i+arc(n,m,root[w],u);j=2*j+arc(n,m,root[w],v);}
    for(int r:*mt.ids)a[r]+=2*rs[r].f[i]*rs[r].f[j];
   }
  }
 }
 return a;
}
vector<cpp_int> solve(vector<vector<cpp_int>> A){
 const int k=A.size();cpp_int prev=1;
 // Fraction-free Bareiss elimination on the augmented integer matrix.
 for(int j=0;j<k-1;j++){
  int p=j;while(p<k&&A[p][j]==0)p++;req(p<k,"singular equations");if(p!=j)swap(A[p],A[j]);
  cpp_int piv=A[j][j];
  for(int i=j+1;i<k;i++){
   cpp_int x=A[i][j];for(int c=j+1;c<=k;c++){
    cpp_int z=A[i][c]*piv-x*A[j][c];req(z%prev==0,"Bareiss exact division");A[i][c]=z/prev;
   }A[i][j]=0;
  }prev=piv;
 }
 vector<cpp_int>w(k);
 for(int j=k-1;j>=0;j--){cpp_int r=A[j][k];for(int i=j+1;i<k;i++)r-=A[j][i]*w[i];req(A[j][j]!=0&&r%A[j][j]==0,"integer weight reconstruction");w[j]=r/A[j][j];req(w[j]>0,"nonpositive weight");}
 return w;
}
int main(int argc,char**argv){
 try{
  ifstream f(argc>1?argv[1]:"alternating7_certificate_agent5.txt");req(bool(f),"open certificate");
  int k;f>>k;req(k==204,"number of rows");vector<Row> rs(k);const string alpha="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_";
  for(int i=0;i<k;i++){
   string a;f>>rs[i].m>>rs[i].c>>a;req(bool(f)&&rs[i].m>=0&&rs[i].m<1024&&rs[i].c>=0&&rs[i].c<32&&a.size()%2==0,"row format");
   for(size_t j=0;j<a.size();j+=2){auto ix=alpha.find(a[j]);int v=int(a[j+1])-'i';req(ix<64&&v!=0&&v>=-8&&v<=8&&rs[i].f[ix]==0,"flag encoding");rs[i].f[ix]=v;}
   byType[rs[i].m][rs[i].c].push_back(i);
  }
  int z;f>>z;req(z==k,"number of equations");vector<int> inds(k);for(int&i:inds)f>>i;cpp_int D;f>>D;req(bool(f)&&D>0,"denominator");
  auto hs=reps();prepareMatches();vector<vector<cpp_int>> A(k,vector<cpp_int>(k+1));
  for(int j=0;j<k;j++){req(inds[j]>=0&&inds[j]<int(hs.size()),"equation index");auto a=coeff(hs[inds[j]],rs);for(int i=0;i<k;i++)A[j][i]=a[i];A[j][k]=D*hs[inds[j]].y;}
  auto w=solve(A);cpp_int bound=0;for(int i=0;i<k;i++){int v=0;for(int x:rs[i].f)v=max(v,abs(x));bound+=w[i]*v*v;}
  int tight=0;cpp_int mn=0;
  for(size_t j=0;j<hs.size();j++){
   auto a=coeff(hs[j],rs);cpp_int slack=D*hs[j].y;for(int i=0;i<k;i++)if(a[i])slack-=w[i]*a[i];
   if(slack<0){cerr<<"negative slack at representative "<<j<<" "<<slack<<'\n';return 1;}
   if(slack==0)tight++;if(j==0||slack<mn)mn=slack;
  }
  cout<<"PASS "<<hs.size()<<" representatives; orbit coverage 4*2097152; "<<k<<" positive rational squares; tight "<<tight<<"; min slack "<<mn<<"\nD="<<D<<"\nsum weight*maxflag^2 numerator="<<bound<<'\n';
 }catch(const exception&e){cerr<<e.what()<<'\n';return 1;}
}
