// Exact norm-three good-relation basis search.  See singleton-projection-gadgets-agent144.md.
// Derived from incidence_gadget144.cpp; canonical support dedup, private-path pruning,
// and quotient pair lookup.  --connected is complete only with the component argument.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <numeric>
#include <functional>
#include <unordered_map>
#include <unordered_set>
#include <bitset>
#include <string>
#include <cstdlib>
using namespace std;
constexpr int M=28,H=12,P=32749,S=1024;
using R=array<int,M>;
struct Mat { vector<R> rows,coef; vector<int> piv; };
int m,h,invs[P],audit=0;
bool connected_only=false,stopfirst=false;
uint64_t supports=0,structuralbad=0,disconnected=0,duplicates=0,supportbad=0,signeds=0,rankbad=0,collapsebad=0,relbad=0,passes=0,feas=0,audited=0;
int norm(long long x){x%=P;return x<0?x+P:x;}
bool zero(const R&x){return all_of(x.begin(),x.begin()+m,[](int a){return a==0;});}
void reduce(R &x,const Mat&A,R*co=nullptr){
 for(size_t i=0;i<A.rows.size();i++){int c=x[A.piv[i]];if(!c)continue;
  for(int j=0;j<m;j++)x[j]=norm(x[j]-1LL*c*A.rows[i][j]);
  if(co)for(int j=0;j<h;j++)(*co)[j]=norm((*co)[j]+1LL*c*A.coef[i][j]);
 }
}
bool extend(Mat &A,R row,int k){
 for(int j=0;j<m;j++)row[j]=norm(row[j]);R removed{};reduce(row,A,&removed);
 int q=0;while(q<m&&!row[q])q++;if(q==m)return false;int f=invs[row[q]];
 for(int j=0;j<m;j++)row[j]=norm(1LL*f*row[j]);
 R coeff{};for(int j=0;j<h;j++)coeff[j]=norm(1LL*f*((j==k)-removed[j]));
 A.rows.push_back(row);A.coef.push_back(coeff);A.piv.push_back(q);return true;
}
struct RHash { size_t operator()(const R&x) const {size_t a=1469598103934665603ull;for(int j=0;j<m;j++)a=(a^unsigned(x[j]))*1099511628211ull;return a;} };
struct Rel{R c;uint32_t pos,neg;};
vector<R> bruteRows;
void init_brute(){
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++)for(int a:{1,-1})for(int b:{1,-1}){R r{};r[i]=1;r[j]=a;r[k]=b;bruteRows.push_back(r);}
 for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(i!=j)for(int s:{1,-1}){R r{};r[i]=2;r[j]=s;if(i>j&&s==-1)for(int k=0;k<m;k++)r[k]=-r[k];bruteRows.push_back(r);}
}
void inspect(const vector<R>&B){
 signeds++;Mat A;for(int i=0;i<h;i++)if(!extend(A,B[i],i)){rankbad++;return;}
 vector<R> t(m);unordered_map<R,int,RHash> quotient;quotient.reserve(4*m);
 for(int i=0;i<m;i++){
  R x{};x[i]=1;reduce(x,A);if(zero(x)||quotient.count(x)){collapsebad++;return;}
  t[i]=x;quotient[x]=i+1;for(int j=0;j<m;j++)x[j]=norm(-x[j]);
  if(quotient.count(x)){collapsebad++;return;}quotient[x]=-i-1;
 }
 vector<Rel> rs;vector<R> exactRows;int counts[M]={};
 auto add=[&](R r){R rr=r,c{};for(int j=0;j<m;j++)rr[j]=norm(rr[j]);reduce(rr,A,&c);assert(zero(rr));Rel z{c,0,0};
  for(int j=0;j<m;j++)if(r[j]){counts[j]++;if(r[j]>0)z.pos|=1u<<j;else z.neg|=1u<<j;}
  rs.push_back(z);if(audited<(uint64_t)audit)exactRows.push_back(r);
 };
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int s:{1,-1}){
  R x{};for(int k=0;k<m;k++)x[k]=norm(-t[i][k]-s*t[j][k]);auto q=quotient.find(x);if(q==quotient.end())continue;
  int k=abs(q->second)-1;if(k<=j)continue;R r{};r[i]=1;r[j]=s;r[k]=q->second>0?1:-1;add(r);
 }
 for(int i=0;i<m;i++){
  R x{};for(int k=0;k<m;k++)x[k]=norm(-2*t[i][k]);auto q=quotient.find(x);if(q==quotient.end())continue;
  int j=abs(q->second)-1;if(j==i)continue;R r{};r[i]=2;r[j]=q->second>0?1:-1;
  if(j<i&&r[j]<0)for(int k=0;k<m;k++)r[k]=-r[k];add(r);
 }
 if(audited<(uint64_t)audit){
  vector<R> expected;for(const R&r:bruteRows){R x=r;for(int j=0;j<m;j++)x[j]=norm(x[j]);reduce(x,A);if(zero(x))expected.push_back(r);}
  sort(expected.begin(),expected.end());sort(exactRows.begin(),exactRows.end());assert(expected==exactRows);audited++;
 }
 if(*min_element(counts,counts+m)<2){relbad++;return;}passes++;
 array<bitset<S>,M> pos{},neg{};unsigned total=1u<<(h-1);
 for(const auto&r:rs){
  bitset<S> plus,minus;int v=r.c[0];for(int j=1;j<h;j++)v=norm(v-r.c[j]);unsigned prev=0;
  for(unsigned i=0;i<total;i++){
   unsigned g=i^(i>>1);if(i){int k=__builtin_ctz(g^prev);v=norm(v+((g>>k&1)?2:-2)*r.c[k+1]);}prev=g;
   if(v==1)plus.set(g);else if(v==P-1)minus.set(g);
  }
  for(int j=0;j<m;j++)if(r.pos>>j&1)pos[j]|=plus,neg[j]|=minus;else if(r.neg>>j&1)pos[j]|=minus,neg[j]|=plus;
 }
 bitset<S> valid;for(unsigned i=0;i<total;i++)valid.set(i);
 for(int j=0;j<m;j++)valid&=pos[j]&neg[j];if(valid.none())return;
 unsigned sign=0;while(!valid.test(sign))sign++;feas++;
 cout<<"FEASIBLE B ";for(auto&r:B){for(int j=0;j<m;j++)cout<<r[j]<<",";cout<<";";}cout<<" SIGNS 1,";
 for(int j=1;j<h;j++)cout<<((sign>>(j-1)&1)?1:-1)<<",";cout<<"\n";cout.flush();if(stopfirst)exit(0);
}
struct DSU{int a[H+M];DSU(){iota(a,a+H+M,0);}int root(int x){return a[x]==x?x:a[x]=root(a[x]);}bool join(int x,int y){x=root(x);y=root(y);if(x==y)return false;a[x]=y;return true;}};
vector<int> rowlen,privateflag,cols;unsigned need=0;vector<unsigned> subsets;
unordered_set<string> seen;
// Necessary support conditions proved by the private-path theorem.
bool structure(){
 DSU g2,gp,full;int privateEdges[H]={};vector<int> adj[H];
 for(int c:cols){int first=__builtin_ctz((unsigned)c);for(int i=first+1;i<h;i++)if(c>>i&1)full.join(first,i);
  if(__builtin_popcount((unsigned)c)==2){int j=__builtin_ctz((unsigned)c&((unsigned)c-1));g2.join(first,j);adj[first].push_back(j);adj[j].push_back(first);
   if(privateflag[first]&&privateflag[j])gp.join(first,j),privateEdges[first]++,privateEdges[j]++;
  }
 }
 if(connected_only)for(int i=1;i<h;i++)if(full.root(i)!=full.root(0)){disconnected++;return false;}
 int pc[H]={},pd[H]={},fp[H]={},fu[H]={};
 for(int i=0;i<h;i++)if(privateflag[i])pc[gp.root(i)]++,pd[gp.root(i)]+=privateEdges[i],fp[g2.root(i)]++;else fu[g2.root(i)]++;
 for(int i=0;i<h;i++)if(pc[i]){
  if(pc[i]>3||pd[i]>=2*pc[i]){structuralbad++;return false;}
  if(pc[i]==3){int v=-1;for(int j=0;j<h;j++)if(privateflag[j]&&gp.root(j)==i){v=j;break;}assert(v>=0);int c=g2.root(v);
   if(fp[c]!=3){structuralbad++;return false;}
   if(!fu[c])for(int j=0;j<h;j++)if(privateflag[j]&&gp.root(j)==i&&privateEdges[j]==1){
    if(rowlen[j]!=3){structuralbad++;return false;}bool heavyU=false;
    for(int col:cols)if((col>>j&1)&&__builtin_popcount((unsigned)col)>=3&&((unsigned)col&~need))heavyU=true;
    if(!heavyU){structuralbad++;return false;}
   }
  }
 }
 return true;
}
// Canonicalize the row/column incidence support.  Equitable color refinement is
// isomorphism-invariant; exhaustive permutations within final row colors make
// the key exact.  Equality of keys gives a literal row permutation of masks.
vector<int> compress(const vector<vector<int>>& sig){auto a=sig;sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());vector<int> out;for(auto&s:sig)out.push_back(lower_bound(a.begin(),a.end(),s)-a.begin());return out;}
string canonical(){
 vector<int> rc(h);for(int i=0;i<h;i++)rc[i]=2*rowlen[i]+privateflag[i];
 for(;;){
  vector<vector<int>> cs(m);for(int j=0;j<m;j++){for(int i=0;i<h;i++)if(cols[j]>>i&1)cs[j].push_back(rc[i]);sort(cs[j].begin(),cs[j].end());}
  auto cc=compress(cs);vector<vector<int>> rs(h);
  for(int i=0;i<h;i++){vector<int>a;for(int j=0;j<m;j++)if(cols[j]>>i&1)a.push_back(cc[j]);sort(a.begin(),a.end());rs[i].push_back(rc[i]);rs[i].insert(rs[i].end(),a.begin(),a.end());}
  auto next=compress(rs);auto old=rc;sort(old.begin(),old.end());old.erase(unique(old.begin(),old.end()),old.end());int n=*max_element(next.begin(),next.end())+1;rc=next;if(n==(int)old.size())break;
 }
 vector<vector<int>> groups(*max_element(rc.begin(),rc.end())+1);for(int i=0;i<h;i++)groups[rc[i]].push_back(i);
 int map[H]={};vector<int> best;
 function<void(int,int)> perm=[&](int g,int start){if(g==(int)groups.size()){
  vector<int> a;for(int c:cols){int v=0;for(int i=0;i<h;i++)if(c>>i&1)v|=1<<map[i];a.push_back(v);}sort(a.begin(),a.end());if(best.empty()||a<best)best=move(a);return;}
  auto v=groups[g];do{for(int j=0;j<(int)v.size();j++)map[v[j]]=start+j;perm(g+1,start+v.size());}while(next_permutation(v.begin(),v.end()));
 };perm(0,0);string k;for(int c:best){k.push_back(char(c&255));k.push_back(char(c>>8));}return k;
}
void signed_support(){
 supports++;assert((int)cols.size()==m);if(!structure())return;
 if(!seen.insert(canonical()).second){duplicates++;return;}
 unsigned covered=0;
 for(unsigned J:subsets){int boundary=0;unsigned once=0,twice=0;
  for(int c:cols){unsigned x=J&c;if(x&&!(x&(x-1))){if(++boundary>3)break;twice|=once&x;once|=x;}}
  if(boundary<=3)covered|=J&need&~twice;if(covered==need)break;
 }
 if(covered!=need){supportbad++;return;}
 vector<R>B(h);vector<vector<int>> inc(h);DSU d;vector<pair<int,int>> free;
 for(int j=0;j<m;j++)for(int i=0;i<h;i++)if(cols[j]>>i&1){B[i][j]=1;inc[i].push_back(j);if(!d.join(i,h+j))free.push_back({i,j});}
 vector<int> twos;for(int i=0;i<h;i++){assert((int)inc[i].size()==rowlen[i]);if(rowlen[i]==2)twos.push_back(i);}
 assert(free.size()<32);
 for(uint32_t dbl=0;dbl<(1u<<twos.size());dbl++){
  for(int z=0;z<(int)twos.size();z++){int i=twos[z];B[i][inc[i][0]]=1;B[i][inc[i][1]]=1;B[i][inc[i][dbl>>z&1]]=2;}
  for(auto [i,j]:free)B[i][j]=abs(B[i][j]);uint32_t prev=0;
  for(uint32_t mask=0;mask<(1u<<free.size());mask++){uint32_t gray=mask^(mask>>1);if(mask){int k=__builtin_ctz(gray^prev);auto [i,j]=free[k];B[i][j]=-B[i][j];}prev=gray;inspect(B);}
  for(auto[i,j]:free)B[i][j]=abs(B[i][j]);
 }
}
// A partial-support row signature determines a provably interchangeable class.
// A permutation within such a class fixes every column already appended.
vector<int> previousTwin(int start,const vector<int>&cap){
 vector<int> prev(h,-1);for(int j=start;j<h;j++)if(cap[j])for(int k=j-1;k>=start;k--){
  if(cap[k]!=cap[j]||rowlen[k]!=rowlen[j]||privateflag[k]!=privateflag[j])continue;
  bool same=true;for(int c:cols){
   // Private columns are interchangeable with one another, not distinguished.
   if(!(c&(c-1)))continue;
   if(((c>>j)^(c>>k))&1){same=false;break;}
  }
  if(same){prev[j]=k;break;}
 }return prev;
}
void edges(vector<int>&cap,int i){
 while(i<h&&!cap[i])i++;if(i==h){signed_support();return;}
 int n=cap[i];cap[i]=0;auto prev=previousTwin(i+1,cap);vector<int> mult(h);
 function<void(int,int)>choose=[&](int j,int left){
  if(!left){for(int k=i+1;k<h;k++)if(prev[k]>=0&&mult[prev[k]]<mult[k])return;edges(cap,i+1);return;}
  int total=0;for(int k=j;k<h;k++)total+=cap[k];if(total<left)return;
  for(int k=j;k<h;k++)if(cap[k]){cap[k]--;mult[k]++;cols.push_back((1<<i)|(1<<k));choose(k,left-1);cols.pop_back();mult[k]--;cap[k]++;}
 };choose(i+1,n);cap[i]=n;
}
vector<int> heavy;
void heavycols(vector<int>&cap,int z,int unused){
 if(z==(int)heavy.size()){int sum=accumulate(cap.begin(),cap.end(),0);int maxc=*max_element(cap.begin(),cap.end());if(sum%2||maxc>sum/2)return;edges(cap,0);return;}
 int d=heavy[z];auto prev=previousTwin(0,cap);
 // No ordering constraint between equal-degree columns: doing so could
 // conflict with the row orbit representatives.  Residual duplicates are safe.
 for(int mask=1;mask<(1<<h);mask++)if(__builtin_popcount((unsigned)mask)==d){
  bool ok=1;for(int i=0;i<h;i++)if(mask>>i&1){if(!cap[i]||(prev[i]>=0&&!(mask>>prev[i]&1))){ok=0;break;}}
  if(!ok)continue;for(int i=0;i<h;i++)if(mask>>i&1)cap[i]--;cols.push_back(mask);heavycols(cap,z+1,0);cols.pop_back();for(int i=0;i<h;i++)if(mask>>i&1)cap[i]++;
 }
}
void partitions(int extra,int maxpart,int maxcols,const function<void()>&f){if(!extra){f();return;}if(!maxcols)return;for(int x=min(extra,maxpart);x>=1;x--){heavy.push_back(x+2);partitions(extra-x,x,maxcols-1,f);heavy.pop_back();}}
int main(int argc,char**argv){
 m=argc>1?atoi(argv[1]):14;h=argc>2?atoi(argv[2]):8;assert(m<=M&&h<=10&&m<32&&h>0);
 for(int i=3;i<argc;i++){string a=argv[i];if(a=="--connected")connected_only=true;else if(a=="--stopfirst")stopfirst=true;else if(a.rfind("--audit=",0)==0)audit=stoi(a.substr(8));else return 2;}
 for(int i=2;i*i<=P;i++)assert(P%i);invs[1]=1;for(int i=2;i<P;i++)invs[i]=P-(P/i)*invs[P%i]%P;
 if(audit)init_brute();int delta=4*h-2*m;if(delta<0){cerr<<"private bound excludes\n";return 0;}
 for(int s=0;s<=min(h,delta);s++)for(int u=0;u<=min(h,delta-s);u++){
  int p=h-u,q=m-p,extra=delta-s-u;if(q<0||extra<0||p>3*u+3*extra+s||(!u&&3*m>5*h))continue;
  for(int p2=max(0,p-(h-s));p2<=min(s,p);p2++){
   int p3=p-p2;rowlen.clear();privateflag.clear();for(int i=0;i<s;i++)rowlen.push_back(2),privateflag.push_back(i<p2);for(int i=0;i<h-s;i++)rowlen.push_back(3),privateflag.push_back(i<p3);
   vector<int>cap(h);cols.clear();need=0;for(int i=0;i<h;i++){cap[i]=rowlen[i]-privateflag[i];if(privateflag[i])cols.push_back(1<<i),need|=1u<<i;}
   subsets.clear();for(unsigned J=1;J<(1u<<h);J++)if(__builtin_popcount(J)>=2&&__builtin_popcount(J&need)<=3)subsets.push_back(J);
   heavy.clear();partitions(extra,h-2,q,[&](){heavycols(cap,0,0);});
  }
  cerr<<"category s="<<s<<" u="<<u<<" E="<<extra<<" supports="<<supports<<" signed="<<signeds<<" feasible="<<feas<<"\n";
 }
 cerr<<"m="<<m<<" h="<<h<<" supports="<<supports<<" structuralbad="<<structuralbad<<" disconnected="<<disconnected<<" duplicates="<<duplicates<<" canonical="<<seen.size()<<" supportbad="<<supportbad<<" signed="<<signeds<<" rankbad="<<rankbad<<" collapsebad="<<collapsebad<<" relbad="<<relbad<<" passes="<<passes<<" audited="<<audited<<" feasible="<<feas<<"\n";
}
