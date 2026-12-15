#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint64_t;constexpr int P=101;
int inv[P];U bit(int x){return U(1)<<x;}
vector<int> points(U mask){vector<int> out;for(;mask;mask&=mask-1)out.push_back(countr_zero(mask));return out;}
int rank6(const vector<int>&xs){int B[6][6]={},r=0;for(int x:xs){int a[6];for(int j=0;j<6;j++)a[j]=x>>j&1;for(int j=0;j<6;j++){if(!a[j])continue;if(B[j][j]){int k=a[j];for(int l=j;l<6;l++)a[l]=(a[l]+P-k*B[j][l]%P)%P;}else{int k=inv[a[j]];for(int l=j;l<6;l++)B[j][l]=a[l]*k%P;r++;break;}}}return r;}
struct Matrix{vector<U> rows;int m;};
Matrix trans(Matrix M){vector<U> c(M.m);for(int i=0;i<(int)M.rows.size();i++)for(int j:points(M.rows[i]))c[j]|=bit(i);return {c,(int)M.rows.size()};}
// All disjoint-sum decompositions, not only pairs. Strictly smaller supports
// suffice because summands in a nontrivial decomposition are nonempty.
bool cover(U t,const vector<U>& parts){if(!t)return true;U b=t&-t;for(U p:parts)if((p&b)&&!(p&~t)&&cover(t^p,parts))return true;return false;}
vector<int> atoms(const vector<U>&v){vector<int> a;for(size_t i=0;i<v.size();i++){vector<U> parts;for(size_t j=0;j<v.size();j++)if(i!=j&&v[j]&&!(v[j]&~v[i]))parts.push_back(v[j]);if(!cover(v[i],parts))a.push_back(i);}return a;}
Matrix reduce(Matrix M){for(int side=0;side<2;side++){auto a=atoms(M.rows);vector<U> r;for(int i:a)r.push_back(M.rows[i]);M.rows=move(r);M=trans(M);}return M;}
// Reconstruct from row coordinates without using the enumerator's cached
// basis or compatible-form sets. Exact modulo 101 by determinant bound.
Matrix reconstruct(U X){vector<int> xs=points(X&~U(1)),b;for(int x:xs)if(b.size()<6){b.push_back(x);if(rank6(b)!=(int)b.size())b.pop_back();}assert(b.size()==6);int A[6][12]={};for(int i=0;i<6;i++){for(int j=0;j<6;j++)A[i][j]=b[i]>>j&1;A[i][6+i]=1;}
 for(int j=0;j<6;j++){int t=j;while(t<6&&!A[t][j])t++;assert(t<6);for(int k=0;k<12;k++)swap(A[j][k],A[t][k]);int z=inv[A[j][j]];for(int k=0;k<12;k++)A[j][k]=A[j][k]*z%P;for(int i=0;i<6;i++)if(i!=j){int z=A[i][j];for(int k=0;k<12;k++)A[i][k]=(A[i][k]+P*P-z*A[j][k])%P;}}
 vector<U> cs;for(int y=1;y<64;y++){int w[6]{};for(int j:points(y))for(int i=0;i<6;i++)w[i]=(w[i]+A[i][6+j])%P;U c=0;bool ok=true;for(int i=0;i<(int)xs.size();i++){int v=0;for(int j:points(xs[i]))v+=w[j];v%=P;if(v==1)c|=bit(i);else if(v){ok=false;break;}}if(ok){assert(c);cs.push_back(c);}}
 return trans({cs,(int)xs.size()});
}
struct Graph{Matrix M;vector<U> cols;vector<int> rd,cd;vector<vector<int>> sig;vector<vector<int>> intersect;string key;};
Graph makegraph(Matrix M){Graph g;g.M=M;g.cols=trans(M).rows;int n=M.rows.size();for(U x:M.rows)g.rd.push_back(popcount(x));for(U x:g.cols)g.cd.push_back(popcount(x));g.intersect.assign(n,vector<int>(n));
 for(int i=0;i<n;i++){vector<int>s;for(int j=0;j<n;j++){g.intersect[i][j]=popcount(M.rows[i]&M.rows[j]);if(i!=j)s.push_back(64*g.rd[j]+g.intersect[i][j]);}sort(s.begin(),s.end());s.insert(s.begin(),g.rd[i]);g.sig.push_back(s);}
 auto ss=g.sig;sort(ss.begin(),ss.end());auto cc=g.cd;sort(cc.begin(),cc.end());string k=to_string(n)+","+to_string(M.m)+":";for(int x:cc)k+=to_string(x)+",";k+='|';for(auto&s:ss){for(int x:s)k+=to_string(x)+",";k+=';';}g.key=k;return g;}
// A complete row bijection yields a column bijection iff the multisets
// of columns, written in that row order, agree. At partial steps compare
// the pattern multisets refined by each column's total degree.
bool patterns(const Graph&A,const Graph&B,const vector<int>&a,const vector<int>&b){vector<pair<U,int>> x,y;for(int j=0;j<A.M.m;j++){U u=0,v=0;for(int k=0;k<(int)a.size();k++){if(A.M.rows[a[k]]>>j&1)u|=bit(k);if(B.M.rows[b[k]]>>j&1)v|=bit(k);}x.emplace_back(u,A.cd[j]);y.emplace_back(v,B.cd[j]);}sort(x.begin(),x.end());sort(y.begin(),y.end());return x==y;}
bool iso_dfs(const Graph&A,const Graph&B,vector<int>&a,vector<int>&b,U ua,U ub){int n=A.M.rows.size();if((int)a.size()==n)return true;int best=-1;vector<int> opts;
 for(int i=0;i<n;i++)if(!(ua&bit(i))){vector<int>v;for(int j=0;j<n;j++)if(!(ub&bit(j))&&A.sig[i]==B.sig[j]){bool ok=true;for(int k=0;k<(int)a.size();k++)if(A.intersect[i][a[k]]!=B.intersect[j][b[k]]){ok=false;break;}if(ok)v.push_back(j);}if(v.empty())return false;if(best<0||v.size()<opts.size()){best=i;opts=move(v);}}
 a.push_back(best);for(int j:opts){b.push_back(j);if(patterns(A,B,a,b)&&iso_dfs(A,B,a,b,ua|bit(best),ub|bit(j)))return true;b.pop_back();}a.pop_back();return false;}
bool iso(const Graph&A,const Graph&B){if(A.key!=B.key)return false;vector<int>a,b;return iso_dfs(A,B,a,b,0,0);}
U hexread(istream&in){string s;assert(bool(in>>s));size_t p=0;U x=stoull(s,&p,16);assert(p==s.size());return x;}
int main(int argc,char**argv){assert(argc==2);for(int x=1;x<P;x++)for(int y=1;y<P;y++)if(x*y%P==1)inv[x]=y;
 ifstream in(argv[1]);int count;assert(bool(in>>count)&&count>0);unordered_map<string,vector<Graph>> catalog;
 for(int t=0;t<count;t++){int n,m,k;assert(bool(in>>n>>m>>k)&&n>0&&m>0&&n<64&&m<64&&k>0&&k<=12);Matrix M{{},m};for(int i=0;i<n;i++){U x=hexread(in);assert(x&&!(x>>m));M.rows.push_back(x);}auto rem=M.rows;
  for(int j=0;j<k;j++){U R=hexread(in),C=hexread(in);assert(R&&C&&!(R>>n)&&!(C>>m));for(int i:points(R)){assert((rem[i]&C)==C);rem[i]^=C;}}for(U x:rem)assert(!x);
  for(int i=0;i<2;i++){Graph g=makegraph(M);catalog[g.key].push_back(move(g));M=trans(M);}}
 string stray;assert(!(in>>stray));long long tested=0,trivial=0,matched=0;string h;int n,m,a,b;
 while(cin>>h){assert(bool(cin>>n>>m>>a>>b));U X=stoull(h,nullptr,16);assert((X&1)&&popcount(X)==n+1&&n>=13&&m>=13&&a>12&&b>12);Matrix M=reconstruct(X);assert((int)M.rows.size()==n&&M.m==m);M=reduce(M);tested++;
  if(min((int)M.rows.size(),M.m)<=12){trivial++;continue;}
  Graph g=makegraph(M);bool ok=false;auto it=catalog.find(g.key);if(it!=catalog.end())for(auto&c:it->second)if(iso(g,c)){ok=true;break;}
  if(!ok){cerr<<"UNCERTIFIED "<<h<<" "<<n<<" "<<m<<" reduced "<<M.rows.size()<<" "<<M.m<<"\n";for(U x:M.rows)cerr<<hex<<x<<" ";cerr<<dec<<"\n";return 2;}matched++;
 }
 assert(cin.eof()&&tested>0);cout<<"CERTIFIED catalog "<<count<<" exceptions "<<tested<<" trivial "<<trivial<<" matched "<<matched<<"\n";
}
