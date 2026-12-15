#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <map>
#include <sstream>
#include <unordered_map>
#include <random>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;constexpr int P=101;
int inv[P];
int rank6(const vector<int>&xs){int B[6][6]={},r=0;for(int x:xs){int a[6];for(int j=0;j<6;j++)a[j]=x>>j&1;for(int j=0;j<6;j++){if(!a[j])continue;if(B[j][j]){int k=a[j];for(int l=j;l<6;l++)a[l]=(a[l]+P-k*B[j][l]%P)%P;}else{int k=inv[a[j]];for(int l=j;l<6;l++)B[j][l]=a[l]*k%P;r++;break;}}}return r;}
vector<U> columns(U X){vector<int> xs,b;for(int x=1;x<64;x++)if(X>>x&1){xs.push_back(x);if(b.size()<6){b.push_back(x);if(rank6(b)!=(int)b.size())b.pop_back();}}assert(b.size()==6);int A[6][12]={};for(int i=0;i<6;i++){for(int j=0;j<6;j++)A[i][j]=b[i]>>j&1;A[i][i+6]=1;}for(int j=0;j<6;j++){int k=j;while(!A[k][j])k++;for(int l=0;l<12;l++)swap(A[k][l],A[j][l]);int u=inv[A[j][j]];for(int l=0;l<12;l++)A[j][l]=A[j][l]*u%P;for(int i=0;i<6;i++)if(i!=j){int k=A[i][j];for(int l=0;l<12;l++)A[i][l]=(A[i][l]+P-k*A[j][l]%P)%P;}}
vector<U> Y;for(int z=1;z<64;z++){int a[6]={};for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(z>>j&1)a[i]+=A[i][6+j];U col=0;bool ok=true;for(size_t i=0;i<xs.size();i++){int v=0;for(int j=0;j<6;j++)if(xs[i]>>j&1)v+=a[j];v%=P;if(v==1)col|=1ULL<<i;else if(v!=0){ok=false;break;}}if(ok){assert(col);Y.push_back(col);}}return Y;}
vector<U> trans(const vector<U>& cs,int n){vector<U> r(n);for(size_t j=0;j<cs.size();j++)for(int i=0;i<n;i++)if(cs[j]>>i&1)r[i]|=1ULL<<j;return r;}
// All disjoint-sum atoms, not just sums of two.
bool cover(U t,const vector<U>& parts){if(!t)return true;U b=t&-t;for(U p:parts)if((p&b)&&!(p&~t)&&cover(t^p,parts))return true;return false;}
vector<int> atoms(const vector<U>&v){vector<int> a;for(size_t i=0;i<v.size();i++){vector<U> parts;for(size_t j=0;j<v.size();j++)if(i!=j&&v[j]&&!(v[j]&~v[i]))parts.push_back(v[j]);if(!cover(v[i],parts))a.push_back(i);}return a;}
vector<U> reduce(const vector<U>& cs,int n){auto rs=trans(cs,n);auto ra=atoms(rs);vector<U> c2;for(U c:cs){U v=0;for(size_t i=0;i<ra.size();i++)if(c>>ra[i]&1)v|=1ULL<<i;c2.push_back(v);}auto ca=atoms(c2);vector<U> c3;for(int j:ca)c3.push_back(c2[j]);return trans(c3,ra.size());}

struct Graph{int n,m,N;vector<U> rows,cols;vector<vector<int>> nei;vector<vector<int>> pair;vector<int> colors;string inv;};
Graph makegraph(vector<U> rows){int n=rows.size(),m=0;for(U u:rows)m=max(m,64-countl_zero(u));if(n>m){rows=trans(rows,m);swap(n,m);}Graph g;g.n=n;g.m=m;g.N=n+m;g.rows=rows;g.cols=trans(rows,m);g.nei.resize(g.N);g.pair.assign(g.N,vector<int>(g.N));for(int i=0;i<n;i++)for(U s=rows[i];s;s&=s-1){int j=countr_zero(s)+n;g.nei[i].push_back(j);g.nei[j].push_back(i);}for(int i=0;i<g.N;i++)for(int j=0;j<g.N;j++)if((i<n)==(j<n))g.pair[i][j]=popcount(i<n?(g.rows[i]&g.rows[j]):(g.cols[i-n]&g.cols[j-n]));g.colors.resize(g.N);for(int i=0;i<g.N;i++)g.colors[i]=(i<n?0:1);for(int it=0;it<g.N;it++){vector<vector<int>> sig(g.N);for(int i=0;i<g.N;i++){auto &v=sig[i];v.push_back(g.colors[i]);vector<int> a;for(int j:g.nei[i])a.push_back(g.colors[j]);sort(a.begin(),a.end());v.insert(v.end(),a.begin(),a.end());}auto uniq=sig;sort(uniq.begin(),uniq.end());uniq.erase(unique(uniq.begin(),uniq.end()),uniq.end());vector<int> nc(g.N);for(int i=0;i<g.N;i++)nc[i]=lower_bound(uniq.begin(),uniq.end(),sig[i])-uniq.begin();if(nc==g.colors)break;g.colors=move(nc);}ostringstream oss;oss<<n<<","<<m<<"|";vector<vector<int>> sigs;for(int i=0;i<g.N;i++){vector<int> s={g.colors[i],(int)g.nei[i].size()};vector<int> a;for(int j:g.nei[i])a.push_back(g.colors[j]);sort(a.begin(),a.end());s.insert(s.end(),a.begin(),a.end());s.push_back(-1);a.clear();for(int j=0;j<g.N;j++)if(i!=j&&(i<n)==(j<n))a.push_back(64*g.colors[j]+g.pair[i][j]);sort(a.begin(),a.end());s.insert(s.end(),a.begin(),a.end());sigs.push_back(s);}sort(sigs.begin(),sigs.end());for(auto &s:sigs){for(int i:s)oss<<i<<",";oss<<";";}g.inv=oss.str();return g;}
bool adj(const Graph&g,int i,int j){if(i>=g.n)swap(i,j);return i<g.n&&j>=g.n&&(g.rows[i]>>(j-g.n)&1);}
bool compatible(const Graph&a,const Graph&b,const vector<int>&map,int i,int j){if(a.colors[i]!=b.colors[j]||(i<a.n)!=(j<b.n))return false;for(int u=0;u<a.N;u++)if(map[u]>=0){int v=map[u];if((u<a.n)==(i<a.n)){if(a.pair[i][u]!=b.pair[j][v])return false;}else if(adj(a,i,u)!=adj(b,j,v))return false;}return true;}
bool iso_search(const Graph&a,const Graph&b,vector<int>&map,U used,int count){if(count==a.N)return true;int best=-1,bn=100;U cand=0;for(int i=0;i<a.N;i++)if(map[i]<0){U z=0;for(int j=0;j<b.N;j++)if(!(used>>j&1)&&compatible(a,b,map,i,j))z|=1ULL<<j;int k=popcount(z);if(!k)return false;if(k<bn){bn=k;best=i;cand=z;if(k==1)break;}}for(U z=cand;z;z&=z-1){int j=countr_zero(z);map[best]=j;if(iso_search(a,b,map,used|(1ULL<<j),count+1))return true;map[best]=-1;}return false;}
bool iso(const Graph&a,const Graph&b){if(a.inv!=b.inv)return false;vector<int>map(a.N,-1);return iso_search(a,b,map,0,0);}
#include <fstream>
U parse_hex(istream &in){string s;assert(bool(in>>s));size_t p=0;U v=stoull(s,&p,16);assert(p==s.size());return v;}
int main(int argc,char**argv){
 assert(argc==2);for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;
 ifstream in(argv[1]);int count;assert(bool(in>>count)&&count>0);unordered_map<string,vector<Graph>> catalog;
 for(int t=0;t<count;t++){
  int n,m,k;assert(bool(in>>n>>m>>k));assert(n>0&&m>0&&n+m<64&&k>0&&k<=12);
  vector<U> rows(n),remaining;for(U &r:rows){r=parse_hex(in);assert(r&&(r>>m)==0);}remaining=rows;
  for(int j=0;j<k;j++){U R=parse_hex(in),C=parse_hex(in);assert(R&&C&&(R>>n)==0&&(C>>m)==0);for(int i=0;i<n;i++)if(R>>i&1){assert((remaining[i]&C)==C);remaining[i]^=C;}}
  for(U r:remaining)assert(!r);
  auto g=makegraph(rows);assert(g.n==min(n,m)&&g.m==max(n,m));catalog[g.inv].push_back(move(g));
 }
 string stray;assert(!(in>>stray));
 long long tested=0,trivial=0,matched=0;string h;int n,m,a,b;
 while(cin>>h){assert(bool(cin>>n>>m>>a>>b));size_t p=0;U X=stoull(h,&p,16);assert(p==h.size()&&(X&1)&&popcount(X)==n+1&&n>=13&&m>=13&&a>12&&b>12);
  auto cs=columns(X);assert((int)cs.size()==m);auto orig=reduce(cs,n);int k=orig.size(),l=0;for(U x:orig)l=max(l,64-countl_zero(x));
  ++tested;if(min(k,l)<=12){++trivial;continue;}
  Graph g=makegraph(orig);assert(g.N<64);
  auto find=[&](const Graph &q){auto it=catalog.find(q.inv);if(it==catalog.end())return false;for(const auto &old:it->second)if(iso(q,old))return true;return false;};
  bool found=find(g);if(!found&&g.n==g.m)found=find(makegraph(trans(g.rows,g.m)));
  if(!found){cerr<<"UNCERTIFIED "<<h<<" "<<n<<" "<<m<<" "<<k<<" "<<l<<"\n";return 1;}++matched;
 }
 assert(cin.eof()&&tested>0);cout<<"CERTIFIED catalog "<<count<<" exceptions "<<tested<<" trivial "<<trivial<<" matched "<<matched<<"\n";
}
